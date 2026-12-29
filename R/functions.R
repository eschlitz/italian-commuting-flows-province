# Functions to extract the commuting flows of any Italian province

# Province codes as three-character text, for example 6 -> "006"
format_code <- function(x) sprintf("%03d", as.integer(x))

# Province codes and names. The matrix uses the 2021 codes, while the Istat list has
# the new Sardinian provinces: the five codes used in Sardinia in 2021 are added here.
read_province_names <- function(file) {
  names_2026 <- read.csv2(file, stringsAsFactors = FALSE)
  sardinia_2021 <- data.frame(
    code     = c("090", "091", "092", "095", "111"),
    province = c("Sassari", "Nuoro", "Cagliari", "Oristano", "Sud Sardegna")
  )
  rbind(
    data.frame(code     = format_code(names_2026$Codice.Provincia..storico.),
               province = names_2026$Provincia.Uts),
    sardinia_2021
  )
}

# Commuters between provinces: one row for each pair of provinces
read_flows <- function(file) {
  matrix <- read.delim(file)
  flows <- aggregate(Pendolari ~ Prov_res + Prov_lav, data = matrix, FUN = sum)
  data.frame(home      = format_code(flows$Prov_res),
             work      = format_code(flows$Prov_lav),
             commuters = flows$Pendolari)
}

# Main provinces linked to the chosen one.
# direction = "out": residents who work in another province
# direction = "in":  workers who live in another province
rank_flows <- function(flows, province_names, code, direction = c("out", "in"), top_n = 20) {
  direction <- match.arg(direction)
  chosen <- if (direction == "out") flows$home else flows$work
  other  <- if (direction == "out") flows$work else flows$home
  keep   <- chosen == code & other != code

  result <- data.frame(province_code = other[keep], commuters = flows$commuters[keep])
  result$province <- province_names$province[match(result$province_code, province_names$code)]
  if (anyNA(result$province)) stop("Some province codes have no name.")

  result$percent <- round(100 * result$commuters / sum(result$commuters), 2)
  result <- result[order(-result$commuters, result$province_code), ]
  rownames(result) <- NULL
  head(result[c("province_code", "province", "commuters", "percent")], top_n)
}

# Name that is safe to use in a file name
file_label <- function(x) {
  x <- chartr("\u00e0\u00e8\u00e9\u00ec\u00f2\u00f9", "aeeiou", tolower(sub("/.*", "", x)))
  gsub("[^a-z0-9]+", "_", x)
}
