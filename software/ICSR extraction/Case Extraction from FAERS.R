# Load necessary libraries
library(dplyr)
library(stringr)
library(readr)

# Define file paths for FAERS datasets
path_demo <- "C:/Users/despo/Desktop/Master Thesis/data/DEMO24Q3.txt" # Patient demographic information
path_drug <- "C:/Users/despo/Desktop/Master Thesis/data/DRUG24Q3.txt"  # Drug information
path_reac <- "C:/Users/despo/Desktop/Master Thesis/data/REAC24Q3.txt"  # Reaction information

# Define file paths for additional FAERS datasets
path_indi <- "C:/Users/despo/Desktop/Master Thesis/data/INDI24Q3.txt"  # Indication information
path_outc <- "C:/Users/despo/Desktop/Master Thesis/data/OUTC24Q3.txt"  # Outcome information
path_rpsr <- "C:/Users/despo/Desktop/Master Thesis/data/RPSR24Q3.txt" # Report source information
path_ther <- "C:/Users/despo/Desktop/Master Thesis/data/THER24Q3.txt"  # Therapy information


# Load the datasets
demo <- read_delim(path_demo, 
                   delim = "$", escape_double = FALSE, trim_ws = TRUE)  # Patient demographics
drug <- read_delim(path_drug, 
                    delim = "$", escape_double = FALSE, trim_ws = TRUE)  # Drug data
reac <- read_delim(path_reac, 
                   delim = "$", escape_double = FALSE, trim_ws = TRUE) # Adverse events
# Load the additional datasets
indi <- read_delim(path_indi, delim = "$", escape_double = FALSE, trim_ws = TRUE)
outc <- read_delim(path_outc, delim = "$", escape_double = FALSE, trim_ws = TRUE)
rpsr <- read_delim(path_rpsr, delim = "$", escape_double = FALSE, trim_ws = TRUE)
ther <- read_delim(path_ther, delim = "$", escape_double = FALSE, trim_ws = TRUE)

# Helper function to sample cases from specific drug groups
sample_cases <- function(drug_data, drug_substrings, n_cases) {
  drug_data %>%
    filter(
      # Partial match for drug names (case insensitive) and the required role_cod values
      rowSums(sapply(drug_substrings, function(sub) grepl(sub, toupper(prod_ai), ignore.case = TRUE))) > 0,
      role_cod %in% c("I", "PS", "SS")  # Add condition for role_cod
    ) %>%
    distinct(primaryid) %>%
    sample_n(n_cases, replace = FALSE)
}

# Define the drug lists for each category
newly_approved <- c("semaglutide", "tirzepatide", "teprotumumab", "mobocertinib")
gene_cell_therapies <- c("tisagenlecleucel", "axicabtagene ciloleucel", "patisiran", "inclisiran")
high_prevalence <- c("acetaminophen", "ibuprofen", "omeprazole", "sertraline")
vaccines <- c("comirnaty", "spikevax", "influenza vaccine", "yellow fever vaccine")
specialized_drugs <- c("ciprofloxacin", "isoniazid", "lamotrigine")
rare_disease <- c("agalsidase beta", "nusinersen")
high_risk_drugs <- c("oxycodone", "alprazolam", "warfarin")

# Sampling cases from each category
cases_newly_approved <- sample_cases(drug, newly_approved, 35)
cases_gene_cell <- sample_cases(drug, gene_cell_therapies, 25)
cases_high_prevalence <- sample_cases(drug, high_prevalence, 75)
#cases_vaccines <- sample_cases(drug, vaccines, 50)
cases_specialized <- sample_cases(drug, specialized_drugs, 30)
cases_rare_disease <- sample_cases(drug, rare_disease, 15)
cases_high_risk <- sample_cases(drug, high_risk_drugs, 20)

# Combine all sampled cases into one list
all_sampled_cases <- bind_rows(
  cases_newly_approved,
  cases_gene_cell,
  cases_high_prevalence,
 # cases_vaccines,
  cases_specialized,
  cases_rare_disease,
  cases_high_risk
)

# Merge with demographic and reaction data to get complete case information
final_cases <- all_sampled_cases %>%
  left_join(demo, by = "primaryid") %>%
  left_join(reac, by = "primaryid")%>%
left_join(drug, by = "primaryid")

# Save the selected cases to a CSV
write_csv(final_cases, "selected_FAERS_cases.csv")

# Summary of selected cases by category
summary_by_category <- list(
  Newly_Approved = final_cases %>% 
    filter(primaryid %in% cases_newly_approved$primaryid) %>%
    select(primaryid, prod_ai),
  
  Gene_Cell_Therapies = final_cases %>% 
    filter(primaryid %in% cases_gene_cell$primaryid) %>%
    select(primaryid, prod_ai),
  
  High_Prevalence = final_cases %>% 
    filter(primaryid %in% cases_high_prevalence$primaryid) %>%
    select(primaryid, prod_ai),
  
  Specialized = final_cases %>% 
    filter(primaryid %in% cases_specialized$primaryid) %>%
    select(primaryid, prod_ai),
  
  Rare_Disease = final_cases %>% 
    filter(primaryid %in% cases_rare_disease$primaryid) %>%
    select(primaryid, prod_ai),
  
  High_Risk = final_cases %>% 
    filter(primaryid %in% cases_high_risk$primaryid) %>%
    select(primaryid, prod_ai)
)

# Print the summary for each category
summary_by_category

summary_df <- bind_rows(
  lapply(names(summary_by_category), function(category_name) {
    # Get the dataframe for the category
    df <- summary_by_category[[category_name]]
    
    # Add a new column for the category name
    df <- df %>% mutate(category = category_name)
    
    return(df)
  })
)

filtered_df <- summary_df %>%
  filter(
    str_detect(toupper(prod_ai), paste(toupper(newly_approved), collapse = "|")) |
      str_detect(toupper(prod_ai), paste(toupper(gene_cell_therapies), collapse = "|")) |
      str_detect(toupper(prod_ai), paste(toupper(high_prevalence), collapse = "|")) |
      str_detect(toupper(prod_ai), paste(toupper(vaccines), collapse = "|")) |
      str_detect(toupper(prod_ai), paste(toupper(specialized_drugs), collapse = "|")) |
      str_detect(toupper(prod_ai), paste(toupper(rare_disease), collapse = "|")) |
      str_detect(toupper(prod_ai), paste(toupper(high_risk_drugs), collapse = "|"))
  )

filtered_df <- unique(filtered_df)

# Print the filtered dataframe
filtered_df


# Merge the sampled cases with the additional datasets using 'primaryid' as the key

colnames(final_cases)[2] = "caseid"
final_cases2 = final_cases[,-2]

outc2 = outc [,-2]
outc2 = unique(outc2)

rpsr2 = rpsr [,-2]
rpsr2 = unique(rpsr2)

outc2_aggregated <- outc2 %>%
  select(primaryid, outc_cod) %>%
  distinct(primaryid, .keep_all = TRUE)  # Keep only the first occurrence for each primaryid

rpsr2_aggregated <- rpsr2 %>%
  select(primaryid, rpsr_cod) %>%
  distinct(primaryid, .keep_all = TRUE)  # Keep only the first occurrence for each primaryid

# Now, merge the aggregated datasets with final_cases2
final_cases_with_additional_info <- final_cases2 %>%
  left_join(outc2_aggregated, by = "primaryid") %>%
  left_join(rpsr2_aggregated, by = "primaryid")


# Aggregating and selecting necessary columns from INDI and THER datasets
indi_aggregated <- indi %>%
  select(primaryid, indi_drug_seq, indi_pt) %>%
  distinct(primaryid, indi_drug_seq, .keep_all = TRUE)  # Ensure unique combination of primaryid and indi_drug_seq

ther_aggregated <- ther %>%
  select(primaryid, dsg_drug_seq, start_dt,   end_dt,   dur, dur_cod) %>%
  distinct(primaryid, dsg_drug_seq, .keep_all = TRUE)  # Ensure unique combination of primaryid and dsg_drug_seq


# Merge the aggregated INDI and THER with final_cases2
final_cases2 = final_cases2 [,-25]
colnames(final_cases2)


final_cases_with_additional_info <- final_cases2 %>%
  left_join(outc2_aggregated, by = "primaryid") %>%
  left_join(rpsr2_aggregated, by = "primaryid") %>%
  left_join(indi_aggregated, by = c("primaryid", "drug_seq" = "indi_drug_seq")) %>%
  left_join(ther_aggregated, by = c("primaryid", "drug_seq" = "dsg_drug_seq"))

# Check the first few rows to ensure everything is correct
colnames(final_cases_with_additional_info)


# Function to create a narrative description for each case
# Function to create a narrative description for each case
create_case_narrative <- function(case_data) {
  # Extract relevant information from the case
  case_id <- case_data$primaryid
  case_version <- case_data$caseversion
  i_f_code <- case_data$i_f_code
  event_date <- case_data$event_dt
  mfr_date <- case_data$mfr_dt
  init_fda_dt <- case_data$init_fda_dt
  fda_date <- case_data$fda_dt
  rept_code <- case_data$rept_cod
  auth_num <- case_data$auth_num
  mfr_num <- case_data$mfr_num
  mfr_sndr <- case_data$mfr_sndr
  lit_ref <- case_data$lit_ref
  age <- case_data$age
  age_code <- case_data$age_cod
  age_grp <- case_data$age_grp
  sex <- case_data$sex
  e_sub <- case_data$e_sub
  wt <- case_data$wt
  wt_code <- case_data$wt_cod
  rept_dt <- case_data$rept_dt
  to_mfr <- case_data$to_mfr
  occp_cod <- case_data$occp_cod
  reporter_country <- case_data$reporter_country
  occr_country <- case_data$occr_country
  reaction <- case_data$pt
  drug_rec_act <- case_data$drug_rec_act
  caseid <- case_data$caseid
  drug_seq <- case_data$drug_seq
  role_code <- case_data$role_cod
  drug_name <- case_data$drugname
  prod_ai <- case_data$prod_ai
  val_vbm <- case_data$val_vbm
  route <- case_data$route
  dose_vbm <- case_data$dose_vbm
  cum_dose_chr <- case_data$cum_dose_chr
  cum_dose_unit <- case_data$cum_dose_unit
  dechal <- case_data$dechal
  rechal <- case_data$rechal
  lot_num <- case_data$lot_num
  exp_dt <- case_data$exp_dt
  nda_num <- case_data$nda_num
  dose_amt <- case_data$dose_amt
  dose_unit <- case_data$dose_unit
  dose_form <- case_data$dose_form
  dose_freq <- case_data$dose_freq
  outc_cod <- case_data$outc_cod
  rpsr_cod <- case_data$rpsr_cod
  indi_pt <- case_data$indi_pt
  start_dt <- case_data$start_dt
  end_dt <- case_data$end_dt
  dur <- case_data$dur
  dur_cod <- case_data$dur_cod
  
  # Outcome and RPSR codings
  outc_cod <- case_data$outc_cod
  rpsr_cod <- case_data$rpsr_cod
  
  # Create a comprehensive narrative description
  narrative <- paste(
    "Case ID:", case_id, "\n",
    "Case Version:", case_version, "\n",
    "FDA Code:", i_f_code, "\n",
    "Event Date:", event_date, "\n",
    "Manufacture Date:", mfr_date, "\n",
    "Initial FDA Date:", init_fda_dt, "\n",
    "FDA Date:", fda_date, "\n",
    "Report Code:", rept_code, "\n",
    "Authorization Number:", auth_num, "\n",
    "Manufacturer Number:", mfr_num, "\n",
    "Manufacturer Sender:", mfr_sndr, "\n",
    "Literature Reference:", lit_ref, "\n",
    "Age:", age, "\n",
    "Age Code:", age_code, "\n",
    "Age Group:", age_grp, "\n",
    "Sex:", sex, "\n",
    "E Sub:", e_sub, "\n",
    "Weight:", wt, "\n",
    "Weight Code:", wt_code, "\n",
    "Report Date:", rept_dt, "\n",
    "To Manufacturer:", to_mfr, "\n",
    "Occupation Code:", occp_cod, "\n",
    "Reporter Country:", reporter_country, "\n",
    "Occurrence Country:", occr_country, "\n",
    "Adverse Reaction(s):", reaction, "\n",
    "Drug Record Action:", drug_rec_act, "\n",
    "Case ID Number:", caseid, "\n",
    "Drug Sequence:", drug_seq, "\n",
    "Role Code:", role_code, "\n",
    "Drug Name:", drug_name, "\n",
    "Product AI:", prod_ai, "\n",
    "Val VBM:", val_vbm, "\n",
    "Route:", route, "\n",
    "Dose VBM:", dose_vbm, "\n",
    "Cumulative Dose (Char):", cum_dose_chr, "\n",
    "Cumulative Dose (Unit):", cum_dose_unit, "\n",
    "Dechal:", dechal, "\n",
    "Rechal:", rechal, "\n",
    "Lot Number:", lot_num, "\n",
    "Expiration Date:", exp_dt, "\n",
    "NDA Number:", nda_num, "\n",
    "Dose Amount:", dose_amt, "\n",
    "Dose Unit:", dose_unit, "\n",
    "Dose Form:", dose_form, "\n",
    "Dose Frequency:", dose_freq, "\n",
    "Outcome Code:", outc_cod, "\n",
    "Report Source Code:", rpsr_cod, "\n",
    "Indication for Use:", indi_pt, "\n",
    "Therapy Start Date:", start_dt, "\n",
    "Therapy End Date:", end_dt, "\n",
    "Duration:", dur, "\n",
    "Duration Code:", dur_cod, "\n"
  )
  
  return(narrative)
}

#Case narrative version 2


# Example usage - Display the narrative for one case (e.g., the first row in the final dataset)
ids = as.data.frame(final_cases_with_additional_info[,1])
ids = unique(ids)
idsofint = ids[3,] #CHANGE HERE
example_case <- final_cases_with_additional_info[which(final_cases_with_additional_info$primaryid==idsofint), ]  # Take the first case as an example
case_narrative <- create_case_narrative(example_case)
cat(case_narrative)

library(openxlsx)
# Function to create narratives for all cases
create_narratives <- function(final_cases_with_additional_info, ids) {
  narratives <- data.frame(
    primaryid = character(),
    case_narrative = character(),
    stringsAsFactors = FALSE
  )
  
  for (id in ids$primaryid) {
    case_data <- final_cases_with_additional_info[which(final_cases_with_additional_info$primaryid == id), ]
    case_narrative <- create_case_narrative(case_data)
    narratives <- rbind(narratives, data.frame(primaryid = id, case_narrative = case_narrative))
  }
  
  return(narratives)
}

# Generate narratives
narratives_df <- create_narratives(final_cases_with_additional_info, ids)

# Write the narratives to an Excel file
output_file <- "C:/Users/despo/Desktop/Master Thesis/data/cases.xlsx"
write.xlsx(narratives_df, file = output_file, rowNames = FALSE)






library(openxlsx)
library(dplyr)

# Updated function to handle multiple rows for the same primaryid
create_case_narrative <- function(case_data) {
  # Combine information for multiple rows of the same primaryid
  case_id <- unique(case_data$primaryid)
  case_version <- unique(case_data$caseversion)
  i_f_code <- unique(case_data$i_f_code)
  event_date <- unique(case_data$event_dt)
  mfr_date <- unique(case_data$mfr_dt)
  init_fda_dt <- unique(case_data$init_fda_dt)
  fda_date <- unique(case_data$fda_dt)
  rept_code <- unique(case_data$rept_cod)
  auth_num <- unique(case_data$auth_num)
  mfr_num <- unique(case_data$mfr_num)
  mfr_sndr <- unique(case_data$mfr_sndr)
  lit_ref <- unique(case_data$lit_ref)
  age <- unique(case_data$age)
  age_code <- unique(case_data$age_cod)
  age_grp <- unique(case_data$age_grp)
  sex <- unique(case_data$sex)
  e_sub <- unique(case_data$e_sub)
  wt <- unique(case_data$wt)
  wt_code <- unique(case_data$wt_cod)
  rept_dt <- unique(case_data$rept_dt)
  to_mfr <- unique(case_data$to_mfr)
  occp_cod <- unique(case_data$occp_cod)
  reporter_country <- unique(case_data$reporter_country)
  occr_country <- unique(case_data$occr_country)
  reaction <- paste(unique(case_data$pt), collapse = "; ")
  drug_rec_act <- unique(case_data$drug_rec_act)
  caseid <- unique(case_data$caseid)
  drug_seq <- paste(unique(case_data$drug_seq), collapse = "; ")
  role_code <- paste(unique(case_data$role_cod), collapse = "; ")
  drug_name <- paste(unique(case_data$drugname), collapse = "; ")
  prod_ai <- paste(unique(case_data$prod_ai), collapse = "; ")
  val_vbm <- unique(case_data$val_vbm)
  route <- paste(unique(case_data$route), collapse = "; ")
  dose_vbm <- unique(case_data$dose_vbm)
  cum_dose_chr <- unique(case_data$cum_dose_chr)
  cum_dose_unit <- unique(case_data$cum_dose_unit)
  dechal <- unique(case_data$dechal)
  rechal <- unique(case_data$rechal)
  lot_num <- unique(case_data$lot_num)
  exp_dt <- unique(case_data$exp_dt)
  nda_num <- unique(case_data$nda_num)
  dose_amt <- unique(case_data$dose_amt)
  dose_unit <- unique(case_data$dose_unit)
  dose_form <- unique(case_data$dose_form)
  dose_freq <- unique(case_data$dose_freq)
  outc_cod <- paste(unique(case_data$outc_cod), collapse = "; ")
  rpsr_cod <- paste(unique(case_data$rpsr_cod), collapse = "; ")
  indi_pt <- paste(unique(case_data$indi_pt), collapse = "; ")
  start_dt <- paste(unique(case_data$start_dt), collapse = "; ")
  end_dt <- paste(unique(case_data$end_dt), collapse = "; ")
  dur <- paste(unique(case_data$dur), collapse = "; ")
  dur_cod <- unique(case_data$dur_cod)
  drug_name <- paste(unique(case_data$drug_name), collapse = "; ")
  
  
  # Create a comprehensive narrative
  narrative <- paste(
    "Case ID:", case_id, "\n",
    "Case Version:", case_version, "\n",
    "FDA Code:", i_f_code, "\n",
    "Event Date:", event_date, "\n",
    "Manufacture Date:", mfr_date, "\n",
    "Initial FDA Date:", init_fda_dt, "\n",
    "FDA Date:", fda_date, "\n",
    "Report Code:", rept_code, "\n",
    "Authorization Number:", auth_num, "\n",
    "Manufacturer Number:", mfr_num, "\n",
    "Manufacturer Sender:", mfr_sndr, "\n",
    "Literature Reference:", lit_ref, "\n",
    "Age:", age, "\n",
    "Age Code:", age_code, "\n",
    "Age Group:", age_grp, "\n",
    "Sex:", sex, "\n",
    "E Sub:", e_sub, "\n",
    "Weight:", wt, "\n",
    "Weight Code:", wt_code, "\n",
    "Report Date:", rept_dt, "\n",
    "To Manufacturer:", to_mfr, "\n",
    "Occupation Code:", occp_cod, "\n",
    "Reporter Country:", reporter_country, "\n",
    "Occurrence Country:", occr_country, "\n",
    "Adverse Reaction(s):", reaction, "\n",
    "Drug Record Action:", drug_rec_act, "\n",
    "Case ID Number:", caseid, "\n",
    "Drug Sequence:", drug_seq, "\n",
    "Role Code:", role_code, "\n",
    "Drug Name:", drug_name, "\n",
    "Product AI:", prod_ai, "\n",
    "Val VBM:", val_vbm, "\n",
    "Route:", route, "\n",
    "Dose VBM:", dose_vbm, "\n",
    "Cumulative Dose (Char):", cum_dose_chr, "\n",
    "Cumulative Dose (Unit):", cum_dose_unit, "\n",
    "Dechal:", dechal, "\n",
    "Rechal:", rechal, "\n",
    "Lot Number:", lot_num, "\n",
    "Expiration Date:", exp_dt, "\n",
    "NDA Number:", nda_num, "\n",
    "Dose Amount:", dose_amt, "\n",
    "Dose Unit:", dose_unit, "\n",
    "Dose Form:", dose_form, "\n",
    "Dose Frequency:", dose_freq, "\n",
    "Outcome Code:", outc_cod, "\n",
    "Report Source Code:", rpsr_cod, "\n",
    "Indication for Use:", indi_pt, "\n",
    "Therapy Start Date:", start_dt, "\n",
    "Therapy End Date:", end_dt, "\n",
    "Duration:", dur, "\n",
    "Duration Code:", dur_cod, "\n"
  )
  
  return(narrative)
}

# Generate case narratives for all unique primary IDs
generate_case_narratives <- function(final_cases_with_additional_info) {
  unique_ids <- unique(final_cases_with_additional_info$primaryid)
  narratives <- data.frame(primaryid = character(), case_narrative = character(), stringsAsFactors = FALSE)
  
  for (id in unique_ids) {
    case_data <- final_cases_with_additional_info[final_cases_with_additional_info$primaryid == id, ]
    case_narrative <- create_case_narrative(case_data)
    narratives <- rbind(narratives, data.frame(primaryid = id, case_narrative = case_narrative))
  }
  
  
 return(narratives)
}

# Generate the narratives
narratives_df <- generate_case_narratives(final_cases_with_additional_info)

# Write to Excel
write.xlsx(narratives_df, "C:/Users/despo/Desktop/Master Thesis/data/200cases_narratives_combined.xlsx", rowNames = FALSE)

cat("Narratives written to '200cases_narratives_combined.xlsx'")

