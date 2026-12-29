# Commuting between one Italian province and all the others
# Run from the repository root.
source("R/functions.R")

# ---- Settings to change ------------------------------------------------------
province_code <- "006"   # any province code used in 2021; example: 006 = Alessandria
top_n         <- 20      # provinces shown in each ranking

# ---- Data --------------------------------------------------------------------
province_names <- read_province_names("data/raw/provinces.csv")
flows          <- read_flows("data/raw/matrix_pendoLAVORO_2021.txt")
if (!province_code %in% flows$home) stop("Unknown province code: ", province_code)

province_name <- province_names$province[province_names$code == province_code]
label         <- file_label(province_name)

# ---- Analysis ----------------------------------------------------------------
outgoing <- rank_flows(flows, province_names, province_code, "out", top_n)
incoming <- rank_flows(flows, province_names, province_code, "in", top_n)

is_home <- flows$home == province_code
is_work <- flows$work == province_code
summary_table <- data.frame(
  province           = province_name,
  within_province    = sum(flows$commuters[is_home & is_work]),
  outgoing_commuters = sum(flows$commuters[is_home & !is_work]),
  incoming_commuters = sum(flows$commuters[is_work & !is_home])
)
summary_table$net_balance <- summary_table$incoming_commuters - summary_table$outgoing_commuters

# ---- Output ------------------------------------------------------------------
save_table <- function(data, name) {
  write.csv(data, file.path("output", paste0(label, "_", name, ".csv")), row.names = FALSE)
  cat("\n", province_name, " - ", name, "\n", sep = "")
  print(data, row.names = FALSE)
}
save_table(summary_table, "summary")
save_table(outgoing, "outgoing_commuters")
save_table(incoming, "incoming_commuters")
