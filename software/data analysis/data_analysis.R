# Load necessary libraries
library(dplyr)
library(ggplot2)
library(readxl)
library(Publish)
library(caret)
library(gt)
library(ggplot2)
library(reshape2)
library(gridExtra)
library(readxl)
library(stringr)
library(writexl)
library(tidyr)


File_used_by_Nena <- read_excel ("C:/Users/zmh600/Documents/Burocracy MSC KU/Despoina/Software/Data/Case_summary_DLP_12052025_at_1227.xlsx")
Real_cases <- read_excel ("C:/Users/zmh600/Documents/Burocracy MSC KU/Despoina/Software/Data/Data_DLP_12052025_at_1227.xlsx")
load("C:/Users/zmh600/Documents/Burocracy MSC KU/Despoina/Software/Data/Datafile_DLP_12052025_at_1227.RData")

# Aggregate data per primaryid
agg_data <- final_cases_with_additional_info %>%
  group_by(primaryid) %>%
  summarise(
    age = mean(age, na.rm = TRUE),
    sex = first(sex[!is.na(sex)]),  # Take first non-NA value
    weight = mean(wt, na.rm = TRUE),
    seriousness = first(outc_cod[!is.na(outc_cod)]),
    outcome = first(outc_cod[!is.na(outc_cod)]),
    numb_conc_drugs = n_distinct(drugname),
    numb_conc_diseases = n_distinct(indi_pt),
    therapeutic_indication = first(indi_pt[!is.na(indi_pt)]),
    year_of_inclusion = first(substr(as.character(fda_dt), 1, 4)),
    from_literature = sum(!is.na(lit_ref)),  # Count cases from literature
    number_of_adrs = n_distinct(pt)  # Count unique ADRs
  )

temp = File_used_by_Nena [,c(1,4)]

agg_data = merge(agg_data,temp, by="primaryid")

case_ids <- as.data.frame(Real_cases$FAERS_ID) 
colnames(case_ids) <- "primaryid"

names(agg_data)

agg_data = merge(case_ids,agg_data, by="primaryid", all.x = T)
length(unique(agg_data$primaryid))

colnames(agg_data)

names(agg_data)[13] = "Drug_category"

agg_data[1,1] <- "1392765"
agg_data[2,1] <- "1409661"

table(agg_data$outcome)
table(agg_data$seriousness)


new_values <- list(
  age = 16,
  sex = "M",
  weight = NA,
  seriousness = "HO",
  outcome = "HO",
  numb_conc_drugs = 3,
  numb_conc_diseases = 1,
  therapeutic_indication = "COVID_19",
  year_of_inclusion = "2021",
  from_literature = FALSE,
  number_of_adrs = 4,
  Drug_category = "Vaccine"
)

# Find the row index where primaryid is 1392765
row_index <- which(agg_data$primaryid == "1392765")

# Update each column
for (col_name in names(new_values)) {
  agg_data[row_index, col_name] <- new_values[[col_name]]
}


new_values <- list(
  age = 39,
  sex = "M",
  weight = NA,
  seriousness = "HO",
  outcome = "HO",
  numb_conc_drugs = 0,
  numb_conc_diseases = 0,
  therapeutic_indication = "COVID_19",
  year_of_inclusion = "2021",
  from_literature = FALSE,
  number_of_adrs = 20,
  Drug_category = "Vaccine"
)

row_index <- which(agg_data$primaryid == "1221330")

# Update each column
for (col_name in names(new_values)) {
  agg_data[row_index, col_name] <- new_values[[col_name]]
}


new_values <- list(
  age = NA,
  sex = "M",
  weight = NA,
  seriousness = "HO",
  outcome = "HO",
  numb_conc_drugs = 6,
  numb_conc_diseases = 3,
  therapeutic_indication = "COVID_19",
  year_of_inclusion = "2021",
  from_literature = FALSE,
  number_of_adrs = 8,
  Drug_category = "Vaccine"
)

row_index <- which(agg_data$primaryid == "1226429")

# Update each column
for (col_name in names(new_values)) {
  agg_data[row_index, col_name] <- new_values[[col_name]]
}


new_values <- list(
  age = 20,
  sex = "F",
  weight = NA,
  seriousness = "HO",
  outcome = "HO",
  numb_conc_drugs = 2,
  numb_conc_diseases = 1,
  therapeutic_indication = "COVID_19",
  year_of_inclusion = "2021",
  from_literature = FALSE,
  number_of_adrs = 8,
  Drug_category = "Vaccine"
)

row_index <- which(agg_data$primaryid == "1253234")

# Update each column
for (col_name in names(new_values)) {
  agg_data[row_index, col_name] <- new_values[[col_name]]
}


new_values <- list(
  age = 43,
  sex = "M",
  weight = NA,
  seriousness = "HO",
  outcome = "HO",
  numb_conc_drugs = 0,
  numb_conc_diseases = 3,
  therapeutic_indication = "COVID_19",
  year_of_inclusion = "2021",
  from_literature = FALSE,
  number_of_adrs = 7,
  Drug_category = "Vaccine"
)

row_index <- which(agg_data$primaryid == "1255183")

# Update each column
for (col_name in names(new_values)) {
  agg_data[row_index, col_name] <- new_values[[col_name]]
}

new_values <- list(
  age = NA,
  sex = NA,
  weight = NA,
  seriousness = "HO",
  outcome = "HO",
  numb_conc_drugs = 0,
  numb_conc_diseases = 0,
  therapeutic_indication = "COVID_19",
  year_of_inclusion = "2021",
  from_literature = FALSE,
  number_of_adrs = 4,
  Drug_category = "Vaccine"
)

row_index <- which(agg_data$primaryid == "1395260")

# Update each column
for (col_name in names(new_values)) {
  agg_data[row_index, col_name] <- new_values[[col_name]]
}

new_values <- list(
  age = 22,
  sex = "M",
  weight = NA,
  seriousness = "HO",
  outcome = "HO",
  numb_conc_drugs = 2,
  numb_conc_diseases = 1,
  therapeutic_indication = "COVID_19",
  year_of_inclusion = "2021",
  from_literature = FALSE,
  number_of_adrs = 5,
  Drug_category = "Vaccine"
)

row_index <- which(agg_data$primaryid == "1408230")

# Update each column
for (col_name in names(new_values)) {
  agg_data[row_index, col_name] <- new_values[[col_name]]
}

new_values <- list(
  age = 28,
  sex = "M",
  weight = NA,
  seriousness = "HO",
  outcome = "HO",
  numb_conc_drugs = 0,
  numb_conc_diseases = 1,
  therapeutic_indication = "COVID_19",
  year_of_inclusion = "2021",
  from_literature = FALSE,
  number_of_adrs = 6,
  Drug_category = "Vaccine"
)

row_index <- which(agg_data$primaryid == "937932")

# Update each column
for (col_name in names(new_values)) {
  agg_data[row_index, col_name] <- new_values[[col_name]]
}

new_values <- list(
  age = 14,
  sex = "M",
  weight = NA,
  seriousness = "HO",
  outcome = "HO",
  numb_conc_drugs = 0,
  numb_conc_diseases = 3,
  therapeutic_indication = "COVID_19",
  year_of_inclusion = "2021",
  from_literature = FALSE,
  number_of_adrs = 8,
  Drug_category = "Vaccine"
)

row_index <- which(agg_data$primaryid == "1409661")

# Update each column
for (col_name in names(new_values)) {
  agg_data[row_index, col_name] <- new_values[[col_name]]
}

ind = 2
agg_data[ind,1] <- "1242420"

new_values <- list(
  age = NA,
  sex = NA,
  weight = NA,
  seriousness = "HO",
  outcome = "HO",
  numb_conc_drugs = 4,
  numb_conc_diseases = 2,
  therapeutic_indication = "COVID_19",
  year_of_inclusion = "2021",
  from_literature = FALSE,
  number_of_adrs = 8,
  Drug_category = "Vaccine"
)

row_index <- which(agg_data$primaryid == "1242420")

# Update each column
for (col_name in names(new_values)) {
  agg_data[row_index, col_name] <- new_values[[col_name]]
}


table1 = summary(univariateTable(Drug_category~age+sex+weight+seriousness+outcome+numb_conc_drugs+numb_conc_diseases+number_of_adrs,
                                 data=agg_data,
                                 summary.format="median(x) (range(x))"))

# Esporta in un file Excel con due fogli
write_xlsx(
  list(
    "Table1" = table1
   ),
  path = "C:/Users/zmh600/Documents/Burocracy MSC KU/Despoina/Software/Tables/Table1.xlsx"
)


# Summary statistics
summary_stats <- agg_data %>%
  summarise(
    avg_age = mean(age, na.rm = TRUE),
    median_age = median(age, na.rm = TRUE),
    sex_distribution = table(sex),
    avg_weight = mean(weight, na.rm = TRUE),
    median_weight = median(weight, na.rm = TRUE),
    avg_numb_conc_drugs = mean(numb_conc_drugs, na.rm = TRUE),
    avg_numb_conc_diseases = mean(numb_conc_diseases, na.rm = TRUE),
    avg_adrs_per_case = mean(number_of_adrs, na.rm = TRUE)
  )

# Visualizations

# Age Distribution
ggplot(agg_data, aes(x = age)) +
  geom_density( fill = "blue", alpha = 0.7) +
  labs(title = "Age Distribution", x = "Age", y = "Count") +
  facet_wrap(~ Drug_category)

ggsave("Plots/age.png")

# Sex Distribution
ggplot(agg_data, aes(x = sex)) +
  geom_bar(fill = "orange", alpha = 0.7) +
  labs(title = "Sex Distribution", x = "Sex", y = "Count")+
  facet_wrap(~ Drug_category)

ggsave("Plots/sex.png")


# Number of ADRs per case
ggplot(agg_data, aes(x = number_of_adrs)) +
  geom_histogram(binwidth = 1, fill = "red", alpha = 0.7) +
  labs(title = "Number of ADRs per Case", x = "ADRs", y = "Count")+
  facet_wrap(~ Drug_category)

ggsave("Plots/n_adrs.png")


################################
#
# OVERALL AGREEMENT
#
################################


##########################################
# Set the working directory and file path
##########################################

setwd("C:/Users/zmh600/Documents/Burocracy MSC KU/Despoina/Software/Data/")
file_path <- "C:/Users/zmh600/Documents/Burocracy MSC KU/Despoina/Software/Data/Data_DLP_12052025_at_1227.xlsx"

##########################################
# Load datasets
##########################################

##########################################
# AFRIDEVA COT NARANJO
##########################################

##########AGREEMENT###############

part1 <- read_excel(file_path, sheet = "Afrideva-Naranjo-CoT")
# Remove columns where all values are NA
part1 <- part1 %>% select(where(~ !all(is.na(.))))
part1 <- part1[1:150,c(1:48)]

df <- part1

a= data.frame(table(df$`Q1_agreement_human_Afrideva-COT`)/150*100)
a1= data.frame( table(df$`Q2_agreement_human_Afrideva-COT`)/150*100)
a2=  data.frame(table(df$`Q3_agreement_human_Afrideva-COT`)/150*100)
a3=  data.frame(table(df$`Q4_agreement_human_Afrideva-COT`)/150*100)
a4=  data.frame(table(df$`Q5_agreement_human_Afrideva-COT`)/150*100)
a5= data.frame( table(df$`Q6_agreement_human_Afrideva-COT`)/150*100)
a6= data.frame( table(df$`Q7_agreement_human_Afrideva-COT`)/150*100)
a7= data.frame( table(df$`Q8_agreement_human_Afrideva-COT`)/150*100)
a8= data.frame( table(df$`Q9_agreement_human_Afrideva-COT`)/150*100)
a9= data.frame( table(df$`Q10_agreement_human_Afrideva-COT`)/150*100)
a10= data.frame( table(df$`Total_adherent_Human-Afrideva-COT Outcome`)/150*100)


afin= rbind(a,a1,a2,a3,a4,a5,a6,a7,a8,a9,a10)
afin <- afin[which(afin$Var1=="YES"),]

afin[1,3] <- "Q1"
afin[2,3] <- "Q2"
afin[3,3] <- "Q3"
afin[4,3] <- "Q4"
afin[5,3] <- "Q5"
afin[6,3] <- "Q6"
afin[7,3] <- "Q7"
afin[8,3] <- "Q8"
afin[9,3] <- "Q9"
afin[10,3] <- "Q10"
afin[11,3] <- "Adherence"


afin <- afin[,c(2,3)]
median(afin$Freq[1:11])


# Define the desired order
custom_order <- c(paste0("Q", 1:10), "Adherence")

# Convert V3 into a factor with the custom order
afin$V3 <- factor(afin$V3, levels = custom_order)

# Create the bar plot
mm1 <- ggplot(afin, aes(x = V3, y = Freq)) +
  geom_bar(stat = "identity") +
  geom_text(aes(label = paste0(round(Freq, 1), "%")), vjust = -0.5) +
  labs(title = "", x = "Adherence & Agreement - Human rater vs Afrideva-COT", y = "Percentage") +
  theme_bw() +
  ylim(0, 120)

# Print the plot
mm1

# Create bubble size, handling NA properly
df$bubble_size <- ifelse(!is.na(df$FINAL_Afrideva) & 
                           !is.na(df$FINAL_Human) & 
                           df$FINAL_Afrideva == df$FINAL_Human, 
                         5, 2)

# Count agreements, again safely ignoring NAs
agreement_count <- sum(!is.na(df$FINAL_Afrideva) & 
                         !is.na(df$FINAL_Human) & 
                         df$FINAL_Afrideva == df$FINAL_Human)

# Basic bubble plot
score_plot <- ggplot(df, aes(x = FINAL_Afrideva, y = FINAL_Human)) +
  geom_point(aes(size = bubble_size), shape = 21, fill = "lightblue", color = "black") +
  scale_size_continuous(range = c(1, 15)) +  # Adjust bubble size range
  labs(
    title = "Bubble Plot: Agreement between Human and LLM Scores",
    x = "LLM Score",
    y = "Human Score"
  ) +
  theme_minimal() +
  annotate(
    "text",
    x = max(df$FINAL_Afrideva, na.rm = TRUE) - 0.2 * diff(range(df$FINAL_Afrideva, na.rm = TRUE)),
    y = max(df$FINAL_Human, na.rm = TRUE) - 0.05 * diff(range(df$FINAL_Human, na.rm = TRUE)),
    label = paste("Agreements:", agreement_count),
    size = 5,
    color = "darkgreen",
    fontface = "bold"
  )+ guides(size = "none")

# Ensure Outcome_Human and Outcome_Afrideva are factors with the same levels
df$Outcome_Human <- factor(df$Outcome_Human, levels = c("Doubtful", "Possible", "Probable", "Definite"))
df$Outcome_Afrideva <- factor(df$Outcome_Afrideva, levels = c("Doubtful", "Possible", "Probable", "Definite"))

# Create a 4x4 confusion matrix
conf_matrix <- table(df$Outcome_Human, df$Outcome_Afrideva)

# Convert to a data frame for ggplot
conf_df <- as.data.frame.table(conf_matrix)
colnames(conf_df) <- c("Outcome_Human", "Outcome_Afrideva", "Freq")

# Plot confusion matrix as a heatmap
confusion_plot <- ggplot(conf_df, aes(x = Outcome_Afrideva, y = Outcome_Human, fill = Freq)) +
  geom_tile(color = "white") +
  geom_text(aes(label = Freq), color = "black", size = 5) +
  scale_fill_gradient(low = "white", high = "blue") +
  labs(title = "Confusion Matrix: Human vs Afrideva", x = "Afrideva Outcome", y = "Human Outcome") +
  theme_minimal() +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    panel.grid = element_blank(),
    axis.title.x = element_text(size = 12, face = "bold"),
    axis.title.y = element_text(size = 12, face = "bold")
  )

# Convert confusion matrix to caret confusion matrix format
conf_matrix_caret <- confusionMatrix(conf_matrix)

# Extract overall performance metrics
overall_metrics <- data.frame(
  Metric = c("Accuracy", "Sensitivity", "Specificity", "Precision", "Recall", "F1 Score"),
  Value = c(
    conf_matrix_caret$overall["Accuracy"],
    mean(conf_matrix_caret$byClass[, "Sensitivity"], na.rm = TRUE),
    mean(conf_matrix_caret$byClass[, "Specificity"], na.rm = TRUE),
    mean(conf_matrix_caret$byClass[, "Pos Pred Value"], na.rm = TRUE),
    mean(conf_matrix_caret$byClass[, "Sensitivity"], na.rm = TRUE),  # Recall = Sensitivity
    mean(conf_matrix_caret$byClass[, "F1"], na.rm = TRUE)
  )
)

# Plot performance metrics as a bar chart
metrics_plot <- ggplot(overall_metrics, aes(x = Metric, y = Value, fill = Metric)) +
  geom_bar(stat = "identity", position = "dodge") + ylim(0,1.2)+
  geom_text(aes(label = round(Value, 3)), vjust = -0.5, size = 5) +
  labs(title = "Overall Performance Metrics", x = "Metric", y = "Value") +
  theme_minimal() +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    panel.grid = element_blank(),
    axis.title.x = element_text(size = 12, face = "bold"),
    axis.title.y = element_text(size = 12, face = "bold")
  ) +
  scale_fill_brewer(palette = "Set2")


##########REASONING###############

part1 <- read_excel(file_path, sheet = "Afrideva-Naranjo-CoT")
# Remove columns where all values are NA
part1 <- part1 %>% select(where(~ !all(is.na(.))))
df <- part1

a11= data.frame(table(df$`Q1 Reasoning_agreement_human_Afrideva-COT`)/150*100)
a12= data.frame( table(df$`Q2 Reasoning_agreement_human_Afrideva-COT`)/150*100)
a13=  data.frame(table(df$`Q3 Reasoning_agreement_human_Afrideva-COT`)/150*100)
a14=  data.frame(table(df$`Q4 Reasoning_agreement_human_Afrideva-COT`)/150*100)
a15=  data.frame(table(df$`Q5Reasoning_agreement_human_Afrideva-COT`)/150*100)
a16= data.frame( table(df$`Q6 Reasoning_agreement_human_Afrideva-COT`)/150*100)
a17= data.frame( table(df$`Q7 Reasoning_agreement_human_Afrideva-COT`)/150*100)
a18= data.frame( table(df$`Q8 Reasoning_agreement_human_Afrideva-COT`)/150*100)
a19= data.frame( table(df$`Q9 Reasoning_agreement_human_Afrideva-COT`)/150*100)
a20= data.frame( table(df$`Q10 Reasoning_agreement_human_Afrideva-COT`)/150*100)



afin= rbind(a11,a12,a13,a14,a15,a16,a17,a18,a19,a20)
afin <- afin[which(afin$Var1=="YES"),]

afin[1,3] <- "Q1"
afin[2,3] <- "Q2"
afin[3,3] <- "Q3"
afin[4,3] <- "Q4"
afin[5,3] <- "Q5"
afin[6,3] <- "Q6"
afin[7,3] <- "Q7"
afin[8,3] <- "Q8"
afin[9,3] <- "Q9"
afin[10,3] <- "Q10"


afin <- afin[,c(2,3)]
median(afin$Freq[1:10])



# Define the desired order
custom_order <- c(paste0("Q", 1:10), "Adherence")

# Convert V3 into a factor with the custom order
afin$V3 <- factor(afin$V3, levels = custom_order)

# Create the bar plot
mm2 <- ggplot(afin, aes(x = V3, y = Freq)) +
  geom_bar(stat = "identity") +
  geom_text(aes(label = paste0(round(Freq, 1), "%")), vjust = -0.5) +
  labs(title = "", x = "Reasoning Agreement - Human rater vs Afrideva-COT", y = "Percentage") +
  theme_bw() +
  ylim(0, 120)

# Print the plot
mm2

# Ensure Outcome_Human and Outcome_Afrideva are factors with the same levels
df$Outcome_Human <- factor(df$Outcome_Human, levels = c("Doubtful", "Possible", "Probable", "Definite"))
df$Outcome_Afrideva <- factor(df$Outcome_Afrideva, levels = c("Doubtful", "Possible", "Probable", "Definite"))

# Create a 4x4 confusion matrix
conf_matrix <- table(df$Outcome_Human, df$Outcome_Afrideva)

# Convert to a data frame for ggplot
conf_df <- as.data.frame.table(conf_matrix)
colnames(conf_df) <- c("Outcome_Human", "Outcome_Afrideva", "Freq")

# Plot confusion matrix as a heatmap
confusion_plot <- ggplot(conf_df, aes(x = Outcome_Afrideva, y = Outcome_Human, fill = Freq)) +
  geom_tile(color = "white") +
  geom_text(aes(label = Freq), color = "black", size = 5) +
  scale_fill_gradient(low = "white", high = "blue") +
  labs(title = "Confusion Matrix: Human vs Afrideva", x = "Afrideva Outcome", y = "Human Outcome") +
  theme_minimal() +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    panel.grid = element_blank(),
    axis.title.x = element_text(size = 12, face = "bold"),
    axis.title.y = element_text(size = 12, face = "bold")
  )

# Convert confusion matrix to caret confusion matrix format
conf_matrix_caret <- confusionMatrix(conf_matrix)

# Extract overall performance metrics
overall_metrics <- data.frame(
  Metric = c("Accuracy", "Sensitivity", "Specificity", "Precision", "Recall", "F1 Score"),
  Value = c(
    conf_matrix_caret$overall["Accuracy"],
    mean(conf_matrix_caret$byClass[, "Sensitivity"], na.rm = TRUE),
    mean(conf_matrix_caret$byClass[, "Specificity"], na.rm = TRUE),
    mean(conf_matrix_caret$byClass[, "Pos Pred Value"], na.rm = TRUE),
    mean(conf_matrix_caret$byClass[, "Sensitivity"], na.rm = TRUE),  # Recall = Sensitivity
    mean(conf_matrix_caret$byClass[, "F1"], na.rm = TRUE)
  )
)

# Plot performance metrics as a bar chart
metrics_plot <- ggplot(overall_metrics, aes(x = Metric, y = Value, fill = Metric)) +
  geom_bar(stat = "identity", position = "dodge") + ylim(0,1.2)+
  geom_text(aes(label = round(Value, 3)), vjust = -0.5, size = 5) +
  labs(title = "Overall Performance Metrics", x = "Metric", y = "Value") +
  theme_minimal() +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    panel.grid = element_blank(),
    axis.title.x = element_text(size = 12, face = "bold"),
    axis.title.y = element_text(size = 12, face = "bold")
  ) +
  scale_fill_brewer(palette = "Set2")


# Combine confusion matrix and performance metrics plot
combined_plot <- grid.arrange(mm1,mm2,confusion_plot, metrics_plot, score_plot, ncol = 2, top="Afrideva - COT")
ggsave("C:/Users/zmh600/Documents/Burocracy MSC KU/Despoina/Software/Plots/Afrideva_COT.png", combined_plot,
       width = 16, height = 10)


##########################################
# Afrideva-Naranjo-Decop
##########################################

##########AGREEMENT###############

part1 <- read_excel(file_path, sheet = "Afrideva-Naranjo-Decop")
# Remove columns where all values are NA
part1 <- part1 %>% select(where(~ !all(is.na(.))))
part1 <- part1[1:150,c(1:48)]

df <- part1

a= data.frame(table(df$`Q1_agreement_human_Afrideva-Decop`)/150*100)
a1= data.frame( table(df$`Q2_agreement_human_Afrideva-Decop`)/150*100)
a2=  data.frame(table(df$`Q3_agreement_human_Afrideva-Decop`)/150*100)
a3=  data.frame(table(df$`Q4_agreement_human_Afrideva-Decop`)/150*100)
a4=  data.frame(table(df$`Q5_agreement_human_Afrideva-Decop`)/150*100)
a5= data.frame( table(df$`Q6_agreement_human_Afrideva-Decop`)/150*100)
a6= data.frame( table(df$`Q7_agreement_human_Afrideva-Decop`)/150*100)
a7= data.frame( table(df$`Q8_agreement_human_Afrideva-Decop`)/150*100)
a8= data.frame( table(df$`Q9_agreement_human_Afrideva-Decop`)/150*100)
a9= data.frame( table(df$`Q10_agreement_human_Afrideva-Decop`)/150*100)
a10= data.frame( table(df$`Total_adherent_Human-Afrideva-Decop Outcome`)/150*100)


afin= rbind(a,a1,a2,a3,a4,a5,a6,a7,a8,a9,a10)
afin <- afin[which(afin$Var1=="YES"),]

afin[1,3] <- "Q1"
afin[2,3] <- "Q2"
afin[3,3] <- "Q3"
afin[4,3] <- "Q4"
afin[5,3] <- "Q5"
afin[6,3] <- "Q6"
afin[7,3] <- "Q7"
afin[8,3] <- "Q8"
afin[9,3] <- "Q9"
afin[10,3] <- "Q10"
afin[11,3] <- "Adherence"


afin <- afin[,c(2,3)]
median(afin$Freq[1:11])


# Define the desired order
custom_order <- c(paste0("Q", 1:10), "Adherence")

# Convert V3 into a factor with the custom order
afin$V3 <- factor(afin$V3, levels = custom_order)

# Create the bar plot
mm1 <- ggplot(afin, aes(x = V3, y = Freq)) +
  geom_bar(stat = "identity") +
  geom_text(aes(label = paste0(round(Freq, 1), "%")), vjust = -0.5) +
  labs(title = "", x = "Adherence & Agreement - Human rater vs Afrideva-Decop", y = "Percentage") +
  theme_bw() +
  ylim(0, 120)

# Print the plot
mm1

# Create bubble size, handling NA properly
df$bubble_size <- ifelse(!is.na(df$FINAL_Afrideva) & 
                           !is.na(df$FINAL_Human) & 
                           df$FINAL_Afrideva == df$FINAL_Human, 
                         5, 2)

# Count agreements, again safely ignoring NAs
agreement_count <- sum(!is.na(df$FINAL_Afrideva) & 
                         !is.na(df$FINAL_Human) & 
                         df$FINAL_Afrideva == df$FINAL_Human)

# Basic bubble plot
score_plot <- ggplot(df, aes(x = FINAL_Afrideva, y = FINAL_Human)) +
  geom_point(aes(size = bubble_size), shape = 21, fill = "lightblue", color = "black") +
  scale_size_continuous(range = c(1, 15)) +  # Adjust bubble size range
  labs(
    title = "Bubble Plot: Agreement between Human and LLM Scores",
    x = "LLM Score",
    y = "Human Score"
  ) +
  theme_minimal() +
  annotate(
    "text",
    x = max(df$FINAL_Afrideva, na.rm = TRUE) - 0.2 * diff(range(df$FINAL_Afrideva, na.rm = TRUE)),
    y = max(df$FINAL_Human, na.rm = TRUE) - 0.05 * diff(range(df$FINAL_Human, na.rm = TRUE)),
    label = paste("Agreements:", agreement_count),
    size = 5,
    color = "darkgreen",
    fontface = "bold"
  )+ guides(size = "none")

# Ensure Outcome_Human and Outcome_Afrideva are factors with the same levels
df$Outcome_Human <- factor(df$Outcome_Human, levels = c("Doubtful", "Possible", "Probable", "Definite"))
df$Outcome_Afrideva <- factor(df$Outcome_Afrideva, levels = c("Doubtful", "Possible", "Probable", "Definite"))

# Create a 4x4 confusion matrix
conf_matrix <- table(df$Outcome_Human, df$Outcome_Afrideva)

# Convert to a data frame for ggplot
conf_df <- as.data.frame.table(conf_matrix)
colnames(conf_df) <- c("Outcome_Human", "Outcome_Afrideva", "Freq")

# Plot confusion matrix as a heatmap
confusion_plot <- ggplot(conf_df, aes(x = Outcome_Afrideva, y = Outcome_Human, fill = Freq)) +
  geom_tile(color = "white") +
  geom_text(aes(label = Freq), color = "black", size = 5) +
  scale_fill_gradient(low = "white", high = "blue") +
  labs(title = "Confusion Matrix: Human vs Afrideva", x = "Afrideva Outcome", y = "Human Outcome") +
  theme_minimal() +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    panel.grid = element_blank(),
    axis.title.x = element_text(size = 12, face = "bold"),
    axis.title.y = element_text(size = 12, face = "bold")
  )

# Convert confusion matrix to caret confusion matrix format
conf_matrix_caret <- confusionMatrix(conf_matrix)

# Extract overall performance metrics
overall_metrics <- data.frame(
  Metric = c("Accuracy", "Sensitivity", "Specificity", "Precision", "Recall", "F1 Score"),
  Value = c(
    conf_matrix_caret$overall["Accuracy"],
    mean(conf_matrix_caret$byClass[, "Sensitivity"], na.rm = TRUE),
    mean(conf_matrix_caret$byClass[, "Specificity"], na.rm = TRUE),
    mean(conf_matrix_caret$byClass[, "Pos Pred Value"], na.rm = TRUE),
    mean(conf_matrix_caret$byClass[, "Sensitivity"], na.rm = TRUE),  # Recall = Sensitivity
    mean(conf_matrix_caret$byClass[, "F1"], na.rm = TRUE)
  )
)

# Plot performance metrics as a bar chart
metrics_plot <- ggplot(overall_metrics, aes(x = Metric, y = Value, fill = Metric)) +
  geom_bar(stat = "identity", position = "dodge") + ylim(0,1.2)+
  geom_text(aes(label = round(Value, 3)), vjust = -0.5, size = 5) +
  labs(title = "Overall Performance Metrics", x = "Metric", y = "Value") +
  theme_minimal() +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    panel.grid = element_blank(),
    axis.title.x = element_text(size = 12, face = "bold"),
    axis.title.y = element_text(size = 12, face = "bold")
  ) +
  scale_fill_brewer(palette = "Set2")


##########REASONING###############

part1 <- read_excel(file_path, sheet = "Afrideva-Naranjo-Decop")
# Remove columns where all values are NA
part1 <- part1 %>% select(where(~ !all(is.na(.))))
df <- part1

a11= data.frame(table(df$`Q1 Reasoning_agreement_human_Afrideva-Decop`)/150*100)
a12= data.frame( table(df$`Q2 Reasoning_agreement_human_Afrideva-Decop`)/150*100)
a13=  data.frame(table(df$`Q3 Reasoning_agreement_human_Afrideva-Decop`)/150*100)
a14=  data.frame(table(df$`Q4 Reasoning_agreement_human_Afrideva-Decop`)/150*100)
a15=  data.frame(table(df$`Q5Reasoning_agreement_human_Afrideva-Decop`)/150*100)
a16= data.frame( table(df$`Q6 Reasoning_agreement_human_Afrideva-Decop`)/150*100)
a17= data.frame( table(df$`Q7 Reasoning_agreement_human_Afrideva-Decop`)/150*100)
a18= data.frame( table(df$`Q8 Reasoning_agreement_human_Afrideva-Decop`)/150*100)
a19= data.frame( table(df$`Q9 Reasoning_agreement_human_Afrideva-Decop`)/150*100)
a20= data.frame( table(df$`Q10 Reasoning_agreement_human_Afrideva-Decop`)/150*100)



afin= rbind(a11,a12,a13,a14,a15,a16,a17,a18,a19,a20)
afin <- afin[which(afin$Var1=="YES"),]

afin[1,3] <- "Q1"
afin[2,3] <- "Q2"
afin[3,3] <- "Q3"
afin[4,3] <- "Q4"
afin[5,3] <- "Q5"
afin[6,3] <- "Q6"
afin[7,3] <- "Q7"
afin[8,3] <- "Q8"
afin[9,3] <- "Q9"
afin[10,3] <- "Q10"


afin <- afin[,c(2,3)]
median(afin$Freq[1:10])



# Define the desired order
custom_order <- c(paste0("Q", 1:10), "Adherence")

# Convert V3 into a factor with the custom order
afin$V3 <- factor(afin$V3, levels = custom_order)

# Create the bar plot
mm2 <- ggplot(afin, aes(x = V3, y = Freq)) +
  geom_bar(stat = "identity") +
  geom_text(aes(label = paste0(round(Freq, 1), "%")), vjust = -0.5) +
  labs(title = "", x = "Reasoning Agreement - Human rater vs Afrideva-Decop", y = "Percentage") +
  theme_bw() +
  ylim(0, 120)

# Print the plot
mm2

# Ensure Outcome_Human and Outcome_Afrideva are factors with the same levels
df$Outcome_Human <- factor(df$Outcome_Human, levels = c("Doubtful", "Possible", "Probable", "Definite"))
df$Outcome_Afrideva <- factor(df$Outcome_Afrideva, levels = c("Doubtful", "Possible", "Probable", "Definite"))

# Create a 4x4 confusion matrix
conf_matrix <- table(df$Outcome_Human, df$Outcome_Afrideva)

# Convert to a data frame for ggplot
conf_df <- as.data.frame.table(conf_matrix)
colnames(conf_df) <- c("Outcome_Human", "Outcome_Afrideva", "Freq")

# Plot confusion matrix as a heatmap
confusion_plot <- ggplot(conf_df, aes(x = Outcome_Afrideva, y = Outcome_Human, fill = Freq)) +
  geom_tile(color = "white") +
  geom_text(aes(label = Freq), color = "black", size = 5) +
  scale_fill_gradient(low = "white", high = "blue") +
  labs(title = "Confusion Matrix: Human vs Afrideva", x = "Afrideva Outcome", y = "Human Outcome") +
  theme_minimal() +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    panel.grid = element_blank(),
    axis.title.x = element_text(size = 12, face = "bold"),
    axis.title.y = element_text(size = 12, face = "bold")
  )

# Convert confusion matrix to caret confusion matrix format
conf_matrix_caret <- confusionMatrix(conf_matrix)

# Extract overall performance metrics
overall_metrics <- data.frame(
  Metric = c("Accuracy", "Sensitivity", "Specificity", "Precision", "Recall", "F1 Score"),
  Value = c(
    conf_matrix_caret$overall["Accuracy"],
    mean(conf_matrix_caret$byClass[, "Sensitivity"], na.rm = TRUE),
    mean(conf_matrix_caret$byClass[, "Specificity"], na.rm = TRUE),
    mean(conf_matrix_caret$byClass[, "Pos Pred Value"], na.rm = TRUE),
    mean(conf_matrix_caret$byClass[, "Sensitivity"], na.rm = TRUE),  # Recall = Sensitivity
    mean(conf_matrix_caret$byClass[, "F1"], na.rm = TRUE)
  )
)

# Plot performance metrics as a bar chart
metrics_plot <- ggplot(overall_metrics, aes(x = Metric, y = Value, fill = Metric)) +
  geom_bar(stat = "identity", position = "dodge") + ylim(0,1.2)+
  geom_text(aes(label = round(Value, 3)), vjust = -0.5, size = 5) +
  labs(title = "Overall Performance Metrics", x = "Metric", y = "Value") +
  theme_minimal() +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    panel.grid = element_blank(),
    axis.title.x = element_text(size = 12, face = "bold"),
    axis.title.y = element_text(size = 12, face = "bold")
  ) +
  scale_fill_brewer(palette = "Set2")


# Combine confusion matrix and performance metrics plot
combined_plot <- grid.arrange(mm1,mm2,confusion_plot, metrics_plot, score_plot, ncol = 2, top="Afrideva - Decomposition")
ggsave("C:/Users/zmh600/Documents/Burocracy MSC KU/Despoina/Software/Plots/Afrideva_Decomposition.png", combined_plot,
       width = 16, height = 10)

##########################################
# Quantofactory-Naranjo-COT
##########################################

part1 <- read_excel(file_path, sheet = "QuantoFactory-Naranjo-CoT")
# Remove columns where all values are NA
part1 <- part1 %>% select(where(~ !all(is.na(.))))
part1 <- part1[1:150,c(1:48)]

df <- part1

a= data.frame(table(df$`Q1_agreement_human_QuantFactory8B-CoT`)/150*100)
a1= data.frame( table(df$`Q2_agreement_human_QuantFactory8B-CoT`)/150*100)
a2=  data.frame(table(df$`Q3_agreement_human_QuantFactory8B-CoT`)/150*100)
a3=  data.frame(table(df$`Q4_agreement_human_QuantFactory8B-CoT`)/150*100)
a4=  data.frame(table(df$`Q5_agreement_human_QuantFactory8B-CoT`)/150*100)
a5= data.frame( table(df$`Q6_agreement_human_QuantFactory8B-CoT`)/150*100)
a6= data.frame( table(df$`Q7_agreement_human_QuantFactory8B-CoT`)/150*100)
a7= data.frame( table(df$`Q8_agreement_human_QuantFactory8B-CoT`)/150*100)
a8= data.frame( table(df$`Q9_agreement_human_QuantFactory8B-CoT`)/150*100)
a9= data.frame( table(df$`Q10_agreement_human_QuantFactory8B-CoT`)/150*100)
a10= data.frame( table(df$`Total_adherent_Human-QuantFactory8b-COT Outcome`)/150*100)



afin= rbind(a,a1,a2,a3,a4,a5,a6,a7,a8,a9,a10)
afin <- afin[which(afin$Var1=="YES"),]


afin[1,3] <- "Q1"
afin[2,3] <- "Q2"
afin[3,3] <- "Q3"
afin[4,3] <- "Q4"
afin[5,3] <- "Q5"
afin[6,3] <- "Q6"
afin[7,3] <- "Q7"
afin[8,3] <- "Q8"
afin[9,3] <- "Q9"
afin[10,3] <- "Q10"
afin[11,3] <- "Adherence"


afin <- afin[,c(2,3)]
median(afin$Freq[1:11])


# Define the desired order
custom_order <- c(paste0("Q", 1:10), "Adherence")

# Convert V3 into a factor with the custom order
afin$V3 <- factor(afin$V3, levels = custom_order)

# Create the bar plot
mm1 <- ggplot(afin, aes(x = V3, y = Freq)) +
  geom_bar(stat = "identity") +
  geom_text(aes(label = paste0(round(Freq, 1), "%")), vjust = -0.5) +
  labs(title = "", x = "Adherence & Agreement - Human rater vs QuantFactory8B-CoT", y = "Percentage") +
  theme_bw() +
  ylim(0, 120)

# Print the plot
mm1

# Create bubble size, handling NA properly
df$bubble_size <- ifelse(!is.na(df$FINAL_QuantFactory8b) & 
                           !is.na(df$FINAL_Human) & 
                           df$FINAL_QuantFactory8b == df$FINAL_Human, 
                         5, 2)

# Count agreements, again safely ignoring NAs
agreement_count <- sum(!is.na(df$FINAL_QuantFactory8b) & 
                         !is.na(df$FINAL_Human) & 
                         df$FINAL_QuantFactory8b == df$FINAL_Human)

# Basic bubble plot
score_plot <- ggplot(df, aes(x = FINAL_QuantFactory8b, y = FINAL_Human)) +
  geom_point(aes(size = bubble_size), shape = 21, fill = "lightblue", color = "black") +
  scale_size_continuous(range = c(1, 15)) +  # Adjust bubble size range
  labs(
    title = "Bubble Plot: Agreement between Human and LLM Scores",
    x = "LLM Score",
    y = "Human Score"
  ) +
  theme_minimal() +
  annotate(
    "text",
    x = max(df$FINAL_QuantFactory8b, na.rm = TRUE) - 0.2 * diff(range(df$FINAL_QuantFactory8b, na.rm = TRUE)),
    y = max(df$FINAL_Human, na.rm = TRUE) - 0.05 * diff(range(df$FINAL_Human, na.rm = TRUE)),
    label = paste("Agreements:", agreement_count),
    size = 5,
    color = "darkgreen",
    fontface = "bold"
  )+ guides(size = "none")


# Ensure Outcome_Human and Outcome_QuantFactory8B-CoT are factors with the same levels
df$Outcome_Human <- factor(df$Outcome_Human, levels = c("Doubtful", "Possible", "Probable", "Definite"))
df$Outcome_QuantFactory8B <- factor(df$Outcome_QuantFactory8b, levels = c("Doubtful", "Possible", "Probable", "Definite"))

# Create a 4x4 confusion matrix
conf_matrix <- table(df$Outcome_Human, df$Outcome_QuantFactory8B)

# Convert to a data frame for ggplot
conf_df <- as.data.frame.table(conf_matrix)
colnames(conf_df) <- c("Outcome_Human", "Outcome_QuantFactory8B", "Freq")

# Plot confusion matrix as a heatmap
confusion_plot <- ggplot(conf_df, aes(x = Outcome_QuantFactory8B, y = Outcome_Human, fill = Freq)) +
  geom_tile(color = "white") +
  geom_text(aes(label = Freq), color = "black", size = 5) +
  scale_fill_gradient(low = "white", high = "blue") +
  labs(title = "Confusion Matrix: Human vs QuantFactory8B", x = "Afrideva QuantFactory8B", y = "Human Outcome") +
  theme_minimal() +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    panel.grid = element_blank(),
    axis.title.x = element_text(size = 12, face = "bold"),
    axis.title.y = element_text(size = 12, face = "bold")
  )

# Convert confusion matrix to caret confusion matrix format
conf_matrix_caret <- confusionMatrix(conf_matrix)

# Extract overall performance metrics
overall_metrics <- data.frame(
  Metric = c("Accuracy", "Sensitivity", "Specificity", "Precision", "Recall", "F1 Score"),
  Value = c(
    conf_matrix_caret$overall["Accuracy"],
    mean(conf_matrix_caret$byClass[, "Sensitivity"], na.rm = TRUE),
    mean(conf_matrix_caret$byClass[, "Specificity"], na.rm = TRUE),
    mean(conf_matrix_caret$byClass[, "Pos Pred Value"], na.rm = TRUE),
    mean(conf_matrix_caret$byClass[, "Sensitivity"], na.rm = TRUE),  # Recall = Sensitivity
    mean(conf_matrix_caret$byClass[, "F1"], na.rm = TRUE)
  )
)

# Plot performance metrics as a bar chart
metrics_plot <- ggplot(overall_metrics, aes(x = Metric, y = Value, fill = Metric)) +
  geom_bar(stat = "identity", position = "dodge") + ylim(0,1.2)+
  geom_text(aes(label = round(Value, 3)), vjust = -0.5, size = 5) +
  labs(title = "Overall Performance Metrics", x = "Metric", y = "Value") +
  theme_minimal() +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    panel.grid = element_blank(),
    axis.title.x = element_text(size = 12, face = "bold"),
    axis.title.y = element_text(size = 12, face = "bold")
  ) +
  scale_fill_brewer(palette = "Set2")





##########REASONING###############

part1 <- read_excel(file_path, sheet = "QuantoFactory-Naranjo-CoT")
# Remove columns where all values are NA
part1 <- part1 %>% select(where(~ !all(is.na(.))))
df <- part1

a11= data.frame(table(df$`Q1 Reasoning_agreement_human_QuantFactory8B-CoT`)/150*100)
a12= data.frame( table(df$`Q2 Reasoning_agreement_human_QuantFactory8B-CoT`)/150*100)
a13=  data.frame(table(df$`Q3 Reasoning_agreement_human_QuantFactory8B-CoT`)/150*100)
a14=  data.frame(table(df$`Q4 Reasoning_agreement_human_QuantFactory8B-CoT`)/150*100)
a15=  data.frame(table(df$`Q5Reasoning_agreement_human_QuantFactory8B-CoT`)/150*100)
a16= data.frame( table(df$`Q6 Reasoning_agreement_human_QuantFactory8B-CoT`)/150*100)
a17= data.frame( table(df$`Q7 Reasoning_agreement_human_QuantFactory8B-CoT`)/150*100)
a18= data.frame( table(df$`Q8 Reasoning_agreement_human_QuantFactory8B-CoT`)/150*100)
a19= data.frame( table(df$`Q9 Reasoning_agreement_human_QuantFactory8B-CoT`)/150*100)
a20= data.frame( table(df$`Q10 Reasoning_agreement_human_QuantFactory8B-CoT`)/150*100)



afin= rbind(a11,a12,a13,a14,a15,a16,a17,a18,a19,a20)
afin <- afin[which(afin$Var1=="YES"),]

afin[1,3] <- "Q1"
afin[2,3] <- "Q2"
afin[3,3] <- "Q3"
afin[4,3] <- "Q4"
afin[5,3] <- "Q5"
afin[6,3] <- "Q6"
afin[7,3] <- "Q7"
afin[8,3] <- "Q8"
afin[9,3] <- "Q9"
afin[10,3] <- "Q10"


afin <- afin[,c(2,3)]
median(afin$Freq[1:10])



# Define the desired order
custom_order <- c(paste0("Q", 1:10), "Adherence")

# Convert V3 into a factor with the custom order
afin$V3 <- factor(afin$V3, levels = custom_order)

# Create the bar plot
mm2 <- ggplot(afin, aes(x = V3, y = Freq)) +
  geom_bar(stat = "identity") +
  geom_text(aes(label = paste0(round(Freq, 1), "%")), vjust = -0.5) +
  labs(title = "", x = "Reasoning Agreement - Human rater vs QuantFactory8B", y = "Percentage") +
  theme_bw() +
  ylim(0, 120)

# Print the plot
mm2

# Ensure Outcome_Human and Outcome_QuantFactory8B-CoT-Naranjo are factors with the same levels
df$Outcome_Human <- factor(df$Outcome_Human, levels = c("Doubtful", "Possible", "Probable", "Definite"))
df$Outcome_QuantFactory8b <- factor(df$Outcome_QuantFactory8b, levels = c("Doubtful", "Possible", "Probable", "Definite"))

# Create a 4x4 confusion matrix
conf_matrix <- table(df$Outcome_Human, df$Outcome_QuantFactory8b)

# Convert to a data frame for ggplot
conf_df <- as.data.frame.table(conf_matrix)
colnames(conf_df) <- c("Outcome_Human", "Outcome_QuantFactory8b", "Freq")

# Plot confusion matrix as a heatmap
confusion_plot <- ggplot(conf_df, aes(x = Outcome_QuantFactory8b, y = Outcome_Human, fill = Freq)) +
  geom_tile(color = "white") +
  geom_text(aes(label = Freq), color = "black", size = 5) +
  scale_fill_gradient(low = "white", high = "blue") +
  labs(title = "Confusion Matrix: Human vs QuantFactory8b", x = "QuantFactory8b Outcome", y = "Human Outcome") +
  theme_minimal() +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    panel.grid = element_blank(),
    axis.title.x = element_text(size = 12, face = "bold"),
    axis.title.y = element_text(size = 12, face = "bold")
  )

# Convert confusion matrix to caret confusion matrix format
conf_matrix_caret <- confusionMatrix(conf_matrix)

# Extract overall performance metrics
overall_metrics <- data.frame(
  Metric = c("Accuracy", "Sensitivity", "Specificity", "Precision", "Recall", "F1 Score"),
  Value = c(
    conf_matrix_caret$overall["Accuracy"],
    mean(conf_matrix_caret$byClass[, "Sensitivity"], na.rm = TRUE),
    mean(conf_matrix_caret$byClass[, "Specificity"], na.rm = TRUE),
    mean(conf_matrix_caret$byClass[, "Pos Pred Value"], na.rm = TRUE),
    mean(conf_matrix_caret$byClass[, "Sensitivity"], na.rm = TRUE),  # Recall = Sensitivity
    mean(conf_matrix_caret$byClass[, "F1"], na.rm = TRUE)
  )
)

# Plot performance metrics as a bar chart
metrics_plot <- ggplot(overall_metrics, aes(x = Metric, y = Value, fill = Metric)) +
  geom_bar(stat = "identity", position = "dodge") + ylim(0,1.2)+
  geom_text(aes(label = round(Value, 3)), vjust = -0.5, size = 5) +
  labs(title = "Overall Performance Metrics", x = "Metric", y = "Value") +
  theme_minimal() +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    panel.grid = element_blank(),
    axis.title.x = element_text(size = 12, face = "bold"),
    axis.title.y = element_text(size = 12, face = "bold")
  ) +
  scale_fill_brewer(palette = "Set2")


# Combine confusion matrix and performance metrics plot
combined_plot <- grid.arrange(mm1,mm2,confusion_plot, metrics_plot, score_plot, ncol = 2, top="QuantFactory8B_COT")
ggsave("C:/Users/zmh600/Documents/Burocracy MSC KU/Despoina/Software/Plots/QuantFactory8B_COT.png", combined_plot,
       width = 16, height = 10)

##########################################
# QuantoFactory8b- WHO-CoT
##########################################

##########AGREEMENT###############

part1 <- read_excel(file_path, sheet = "QuantoFactory8b- WHO-CoT")
# Remove columns where all values are NA
part1 <- part1 %>% select(where(~ !all(is.na(.))))
part1 <- part1[1:150,c(1:71)]

df <- part1

a= data.frame(table(df$`Q1_agreement_human_QuantFactory8B-CoT`)/150*100)
a1= data.frame( table(df$`Q2_agreement_human_QuantFactory8B-CoT`)/150*100)
a2=  data.frame(table(df$`Q3_agreement_human_QuantFactory8B-CoT`)/150*100)
a3=  data.frame(table(df$`Q4_agreement_human_QuantFactory8B-CoT`)/150*100)
a4=  data.frame(table(df$`Q5_agreement_human_QuantFactory8B-CoT`)/150*100)
a5= data.frame( table(df$`Total_adherent_Human-QuantFactory8B Outcome`)/150*100)

afin= rbind(a,a1,a2,a3,a4,a5)
afin <- afin[which(afin$Var1=="YES"),]

afin[1,3] <- "Q1"
afin[2,3] <- "Q2"
afin[3,3] <- "Q3"
afin[4,3] <- "Q4"
afin[5,3] <- "Q5"
afin[6,3] <- "Adherence"


afin <- afin[,c(2,3)]
median(afin$Freq[1:5])


# Define the desired order
custom_order <- c(paste0("Q", 1:6), "Adherence")

# Convert V3 into a factor with the custom order
afin$V3 <- factor(afin$V3, levels = custom_order)

# Create the bar plot
mm1 <- ggplot(afin, aes(x = V3, y = Freq)) +
  geom_bar(stat = "identity") +
  geom_text(aes(label = paste0(round(Freq, 1), "%")), vjust = -0.5) +
  labs(title = "", x = "Adherence & Agreement - Human rater vs QuantFactory8B", y = "Percentage") +
  theme_bw() +
  ylim(0, 120)

# Print the plot
mm1


# Ensure Outcome_Human and Outcome_QuantFactory8B-CoT are factors with the same levels
df$Outcome_Human <- factor(df$Outcome_Human, levels = c("Certain", "Probable", "Possible", "Unlikely", "Conditional", "Unclassifiable"))
df$Outcome_QuantFactory8B <- factor(df$Outcome_QuantFactory8B, levels = c("Certain", "Probable", "Possible", "Unlikely", "Conditional", "Unclassifiable"))

# Create a 4x4 confusion matrix
conf_matrix <- table(df$Outcome_Human, df$Outcome_QuantFactory8B)

# Convert to a data frame for ggplot
conf_df <- as.data.frame.table(conf_matrix)
colnames(conf_df) <- c("Outcome_Human", "Outcome_QuantFactory8B", "Freq")

# Plot confusion matrix as a heatmap
confusion_plot <- ggplot(conf_df, aes(x = Outcome_QuantFactory8B, y = Outcome_Human, fill = Freq)) +
  geom_tile(color = "white") +
  geom_text(aes(label = Freq), color = "black", size = 5) +
  scale_fill_gradient(low = "white", high = "blue") +
  labs(title = "Confusion Matrix: Human vs Afrideva", x = "QuantFactory8B Outcome", y = "Human Outcome") +
  theme_minimal() +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    panel.grid = element_blank(),
    axis.title.x = element_text(size = 12, face = "bold"),
    axis.title.y = element_text(size = 12, face = "bold")
  )


# Convert confusion matrix to caret confusion matrix format
conf_matrix <- table(df$Outcome_QuantFactory8B, df$Outcome_Human)

print(confusion_plot)



# Extract overall performance metrics
overall_metrics <- data.frame(
  Metric = c("Accuracy", "Sensitivity", "Specificity", "Precision", "Recall", "F1 Score"),
  Value = c(
    conf_matrix_caret$overall["Accuracy"],
    mean(conf_matrix_caret$byClass[, "Sensitivity"], na.rm = TRUE),
    mean(conf_matrix_caret$byClass[, "Specificity"], na.rm = TRUE),
    mean(conf_matrix_caret$byClass[, "Pos Pred Value"], na.rm = TRUE),
    mean(conf_matrix_caret$byClass[, "Sensitivity"], na.rm = TRUE),  # Recall = Sensitivity
    mean(conf_matrix_caret$byClass[, "F1"], na.rm = TRUE)
  )
)

# Plot performance metrics as a bar chart
metrics_plot <- ggplot(overall_metrics, aes(x = Metric, y = Value, fill = Metric)) +
  geom_bar(stat = "identity", position = "dodge") + ylim(0,1.2)+
  geom_text(aes(label = round(Value, 3)), vjust = -0.5, size = 5) +
  labs(title = "Overall Performance Metrics", x = "Metric", y = "Value") +
  theme_minimal() +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    panel.grid = element_blank(),
    axis.title.x = element_text(size = 12, face = "bold"),
    axis.title.y = element_text(size = 12, face = "bold")
  ) +
  scale_fill_brewer(palette = "Set2")


#######Reasoning#######

part1 <- read_excel(file_path, sheet = "QuantoFactory8b- WHO-CoT")
# Remove columns where all values are NA
part1 <- part1 %>% select(where(~ !all(is.na(.))))
df <- part1

a11= data.frame(table(df$`Q1 Reasoning_agreement_human_QuantFactory8B-CoT`)/150*100)
a12= data.frame( table(df$`Q2 Reasoning_agreement_human_QuantFactory8B-CoT`)/150*100)
a13=  data.frame(table(df$`Q3 Reasoning_agreement_human_QuantFactory8B-CoT`)/150*100)
a14=  data.frame(table(df$`Q4 Reasoning_agreement_human_QuantFactory8B-CoT`)/150*100)
a15=  data.frame(table(df$`Q5Reasoning_agreement_human_QuantFactory8B-CoT`)/150*100)

afin= rbind(a11,a12,a13,a14,a15)
afin <- afin[which(afin$Var1=="YES"),]

afin[1,3] <- "Q1"
afin[2,3] <- "Q2"
afin[3,3] <- "Q3"
afin[4,3] <- "Q4"
afin[5,3] <- "Q5"



afin <- afin[,c(2,3)]
median(afin$Freq[1:5])



# Define the desired order
custom_order <- c(paste0("Q", 1:5), "Adherence")

# Convert V3 into a factor with the custom order
afin$V3 <- factor(afin$V3, levels = custom_order)

# Create the bar plot
mm2 <- ggplot(afin, aes(x = V3, y = Freq)) +
  geom_bar(stat = "identity") +
  geom_text(aes(label = paste0(round(Freq, 1), "%")), vjust = -0.5) +
  labs(title = "", x = "Reasoning Agreement - Human rater vs QuantFactory8B", y = "Percentage") +
  theme_bw() +
  ylim(0, 120)

# Print the plot
mm2

# Ensure Outcome_Human and Outcome_QuantFactory8B-CoT-WHO are factors with the same levels
df$Outcome_Human <- factor(df$Outcome_Human, levels = c("Certain", "Probable", "Possible", "Unlikely", "Conditional", "Unclassifiable"))
df$Outcome_QuantFactory8B <- factor(df$Outcome_QuantFactory8B, levels = c("Certain", "Probable", "Possible", "Unlikely", "Conditional", "Unclassifiable"))

# Create a 4x4 confusion matrix
conf_matrix <- table(df$Outcome_Human, df$Outcome_QuantFactory8B)

# Convert to a data frame for ggplot
conf_df <- as.data.frame.table(conf_matrix)
colnames(conf_df) <- c("Outcome_Human", "Outcome_QuantFactory8B", "Freq")

# Plot confusion matrix as a heatmap
confusion_plot <- ggplot(conf_df, aes(x = Outcome_QuantFactory8B, y = Outcome_Human, fill = Freq)) +
  geom_tile(color = "white") +
  geom_text(aes(label = Freq), color = "black", size = 5) +
  scale_fill_gradient(low = "white", high = "blue") +
  labs(title = "Confusion Matrix: Human vs QuantFactory8B", x = "QuantFactory8B Outcome", y = "Human Outcome") +
  theme_minimal() +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    panel.grid = element_blank(),
    axis.title.x = element_text(size = 12, face = "bold"),
    axis.title.y = element_text(size = 12, face = "bold")
  )

# Convert confusion matrix to caret confusion matrix format
conf_matrix_caret <- confusionMatrix(conf_matrix)

# Extract overall performance metrics
overall_metrics <- data.frame(
  Metric = c("Accuracy", "Sensitivity", "Specificity", "Precision", "Recall", "F1 Score"),
  Value = c(
    conf_matrix_caret$overall["Accuracy"],
    mean(conf_matrix_caret$byClass[, "Sensitivity"], na.rm = TRUE),
    mean(conf_matrix_caret$byClass[, "Specificity"], na.rm = TRUE),
    mean(conf_matrix_caret$byClass[, "Pos Pred Value"], na.rm = TRUE),
    mean(conf_matrix_caret$byClass[, "Sensitivity"], na.rm = TRUE),  # Recall = Sensitivity
    mean(conf_matrix_caret$byClass[, "F1"], na.rm = TRUE)
  )
)

# Plot performance metrics as a bar chart
metrics_plot <- ggplot(overall_metrics, aes(x = Metric, y = Value, fill = Metric)) +
  geom_bar(stat = "identity", position = "dodge") + ylim(0,1.2)+
  geom_text(aes(label = round(Value, 3)), vjust = -0.5, size = 5) +
  labs(title = "Overall Performance Metrics", x = "Metric", y = "Value") +
  theme_minimal() +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    panel.grid = element_blank(),
    axis.title.x = element_text(size = 12, face = "bold"),
    axis.title.y = element_text(size = 12, face = "bold")
  ) +
  scale_fill_brewer(palette = "Set2")


# Combine confusion matrix and performance metrics plot
combined_plot <- grid.arrange(mm1,mm2,confusion_plot, metrics_plot, ncol = 2, top="QuantFactory8B_COT_WHO")
ggsave("C:/Users/zmh600/Documents/Burocracy MSC KU/Despoina/Software/Plots/QuantFactory8B_COT_WHO.png", combined_plot,
       width = 16, height = 10)




##########################################
# Medllama-WHO-Decop
##########################################

##########AGREEMENT###############

part1 <- read_excel(file_path, sheet = "Medllama-WHO-Decop")
# Remove columns where all values are NA
part1 <- part1 %>% select(where(~ !all(is.na(.))))
part1 <- part1[1:150,c(1:71)]

df <- part1

a= data.frame(table(df$`Q1_agreement_human_Medllama-Decop`)/150*100)
a1= data.frame(table(df$`Q2_agreement_human_Medllama-Decop`)/150*100)
a2=  data.frame(table(df$`Q3_agreement_human_Medllama-Decop`)/150*100)
a3=  data.frame(table(df$`Q4_agreement_human_Medllama-Decop`)/150*100)
a4=  data.frame(table(df$`Q5_agreement_human_Medllama-Decop`)/150*100)
a5= data.frame(table(df$`Total_adherent_Human-Medllama Outcome`)/150*100)

afin= rbind(a,a1,a2,a3,a4,a5)
afin <- afin[which(afin$Var1=="YES"),]

afin[1,3] <- "Q1"
afin[2,3] <- "Q2"
afin[3,3] <- "Q3"
afin[4,3] <- "Q4"
afin[5,3] <- "Q5"
afin[6,3] <- "Adherence"


afin <- afin[,c(2,3)]
median(afin$Freq[1:5])


# Define the desired order
custom_order <- c(paste0("Q", 1:6), "Adherence")

# Convert V3 into a factor with the custom order
afin$V3 <- factor(afin$V3, levels = custom_order)

# Create the bar plot
mm1 <- ggplot(afin, aes(x = V3, y = Freq)) +
  geom_bar(stat = "identity") +
  geom_text(aes(label = paste0(round(Freq, 1), "%")), vjust = -0.5) +
  labs(title = "", x = "Adherence & Agreement - Human rater vs Medllama-Decop", y = "Percentage") +
  theme_bw() +
  ylim(0, 120)

# Print the plot
mm1

# Ensure Outcome_Human and Outcome_Medllama-Decop are factors with the same levels
df$Outcome_Human <- factor(df$Outcome_Human, levels = c("Certain", "Probable", "Possible", "Unlikely", "Conditional", "Unclassifiable"))
df$Outcome_Medllama <- factor(df$Outcome_Medllama, levels = c("Certain", "Probable", "Possible", "Unlikely", "Conditional", "Unclassifiable"))

# Create a 4x4 confusion matrix
conf_matrix <- table(df$Outcome_Human, df$Outcome_Medllama)

# Convert to a data frame for ggplot
conf_df <- as.data.frame.table(conf_matrix)
colnames(conf_df) <- c("Outcome_Human", "Outcome_Medllama", "Freq")

# Plot confusion matrix as a heatmap
confusion_plot <- ggplot(conf_df, aes(x = Outcome_Medllama, y = Outcome_Human, fill = Freq)) +
  geom_tile(color = "white") +
  geom_text(aes(label = Freq), color = "black", size = 5) +
  scale_fill_gradient(low = "white", high = "blue") +
  labs(title = "Confusion Matrix: Human vs Afrideva", x = "Medllama Outcome", y = "Human Outcome") +
  theme_minimal() +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    panel.grid = element_blank(),
    axis.title.x = element_text(size = 12, face = "bold"),
    axis.title.y = element_text(size = 12, face = "bold")
  )

# Convert confusion matrix to caret confusion matrix format
conf_matrix_caret <- confusionMatrix(conf_matrix)

print(confusion_plot)

# Extract overall performance metrics
overall_metrics <- data.frame(
  Metric = c("Accuracy", "Sensitivity", "Specificity", "Precision", "Recall", "F1 Score"),
  Value = c(
    conf_matrix_caret$overall["Accuracy"],
    mean(conf_matrix_caret$byClass[, "Sensitivity"], na.rm = TRUE),
    mean(conf_matrix_caret$byClass[, "Specificity"], na.rm = TRUE),
    mean(conf_matrix_caret$byClass[, "Pos Pred Value"], na.rm = TRUE),
    mean(conf_matrix_caret$byClass[, "Sensitivity"], na.rm = TRUE),  # Recall = Sensitivity
    mean(conf_matrix_caret$byClass[, "F1"], na.rm = TRUE)
  )
)

# Plot performance metrics as a bar chart
metrics_plot <- ggplot(overall_metrics, aes(x = Metric, y = Value, fill = Metric)) +
  geom_bar(stat = "identity", position = "dodge") + ylim(0,1.2)+
  geom_text(aes(label = round(Value, 3)), vjust = -0.5, size = 5) +
  labs(title = "Overall Performance Metrics", x = "Metric", y = "Value") +
  theme_minimal() +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    panel.grid = element_blank(),
    axis.title.x = element_text(size = 12, face = "bold"),
    axis.title.y = element_text(size = 12, face = "bold")
  ) +
  scale_fill_brewer(palette = "Set2")


#######Reasoning#######

part1 <- read_excel(file_path, sheet = "Medllama-WHO-Decop")
# Remove columns where all values are NA
part1 <- part1 %>% select(where(~ !all(is.na(.))))
df <- part1

a11= data.frame(table(df$`Q1 Reasoning_agreement_human_Medllama-Decop`)/150*100)
a12= data.frame( table(df$`Q2 Reasoning_agreement_human_Medllama-Decop`)/150*100)
a13=  data.frame(table(df$`Q3 Reasoning_agreement_human_Medllama-Decop`)/150*100)
a14=  data.frame(table(df$`Q4 Reasoning_agreement_human_Medllama-Decop`)/150*100)
a15=  data.frame(table(df$`Q5Reasoning_agreement_human_Medllama-Decop`)/150*100)

afin= rbind(a11,a12,a13,a14,a15)
afin <- afin[which(afin$Var1=="YES"),]

afin[1,3] <- "Q1"
afin[2,3] <- "Q2"
afin[3,3] <- "Q3"
afin[4,3] <- "Q4"
afin[5,3] <- "Q5"



afin <- afin[,c(2,3)]
median(afin$Freq[1:5])



# Define the desired order
custom_order <- c(paste0("Q", 1:5), "Adherence")

# Convert V3 into a factor with the custom order
afin$V3 <- factor(afin$V3, levels = custom_order)

# Create the bar plot
mm2 <- ggplot(afin, aes(x = V3, y = Freq)) +
  geom_bar(stat = "identity") +
  geom_text(aes(label = paste0(round(Freq, 1), "%")), vjust = -0.5) +
  labs(title = "", x = "Reasoning Agreement - Human rater vs Medllama", y = "Percentage") +
  theme_bw() +
  ylim(0, 120)

# Print the plot
mm2

# Ensure Outcome_Human and Outcome_Medllama-Decop are factors with the same levels
df$Outcome_Human <- factor(df$Outcome_Human, levels = c("Certain", "Probable", "Possible", "Unlikely", "Conditional", "Unclassifiable"))
df$Outcome_Medllama <- factor(df$Outcome_Medllama, levels = c("Certain", "Probable", "Possible", "Unlikely", "Conditional", "Unclassifiable"))

# Create a 4x4 confusion matrix
conf_matrix <- table(df$Outcome_Human, df$Outcome_Medllama)

# Convert to a data frame for ggplot
conf_df <- as.data.frame.table(conf_matrix)
colnames(conf_df) <- c("Outcome_Human", "Outcome_Medllama", "Freq")

# Plot confusion matrix as a heatmap
confusion_plot <- ggplot(conf_df, aes(x = Outcome_Medllama, y = Outcome_Human, fill = Freq)) +
  geom_tile(color = "white") +
  geom_text(aes(label = Freq), color = "black", size = 5) +
  scale_fill_gradient(low = "white", high = "blue") +
  labs(title = "Confusion Matrix: Human vs Medllama", x = "Medllama Outcome", y = "Human Outcome") +
  theme_minimal() +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    panel.grid = element_blank(),
    axis.title.x = element_text(size = 12, face = "bold"),
    axis.title.y = element_text(size = 12, face = "bold")
  )

# Convert confusion matrix to caret confusion matrix format
conf_matrix_caret <- confusionMatrix(conf_matrix)

# Extract overall performance metrics
overall_metrics <- data.frame(
  Metric = c("Accuracy", "Sensitivity", "Specificity", "Precision", "Recall", "F1 Score"),
  Value = c(
    conf_matrix_caret$overall["Accuracy"],
    mean(conf_matrix_caret$byClass[, "Sensitivity"], na.rm = TRUE),
    mean(conf_matrix_caret$byClass[, "Specificity"], na.rm = TRUE),
    mean(conf_matrix_caret$byClass[, "Pos Pred Value"], na.rm = TRUE),
    mean(conf_matrix_caret$byClass[, "Sensitivity"], na.rm = TRUE),  # Recall = Sensitivity
    mean(conf_matrix_caret$byClass[, "F1"], na.rm = TRUE)
  )
)

# Plot performance metrics as a bar chart
metrics_plot <- ggplot(overall_metrics, aes(x = Metric, y = Value, fill = Metric)) +
  geom_bar(stat = "identity", position = "dodge") + ylim(0,1.2)+
  geom_text(aes(label = round(Value, 3)), vjust = -0.5, size = 5) +
  labs(title = "Overall Performance Metrics", x = "Metric", y = "Value") +
  theme_minimal() +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    panel.grid = element_blank(),
    axis.title.x = element_text(size = 12, face = "bold"),
    axis.title.y = element_text(size = 12, face = "bold")
  ) +
  scale_fill_brewer(palette = "Set2")


# Combine confusion matrix and performance metrics plot
combined_plot <- grid.arrange(mm1,mm2,confusion_plot, metrics_plot, ncol = 2, top="Medllama_Decomposition_WHO")
ggsave("C:/Users/zmh600/Documents/Burocracy MSC KU/Despoina/Software/Plots/Medllama_Decomposition_WHO.png", combined_plot,
       width = 16, height = 10)


##########################################
# COMPARISONS PROMPT
##########################################

##############
#Afrideva-Naranjo-CoT vs Afrideva-Naranjo-Decop vs QuantFcatory 8b
#############

###########AGREEMENT#################

part1 <- read_excel(file_path, sheet = "Afrideva-Naranjo-CoT")
part1 <- part1 %>% select(where(~ !all(is.na(.))))
part1 <- part1[1:150,c(1:71)]
part2 <- read_excel(file_path, sheet = "Afrideva-Naranjo-Decop")
part2 <- part2 %>% select(where(~ !all(is.na(.))))
part2 <- part2[1:150,c(1:71)]
part3 <- read_excel(file_path, sheet = "QuantoFactory-Naranjo-CoT")
part3 <- part3 %>% select(where(~ !all(is.na(.))))
part3 <- part3[1:150,c(1:71)]

df <- part1

a= data.frame(table(df$`Q1_agreement_human_Afrideva-COT`)/150*100)
a1= data.frame( table(df$`Q2_agreement_human_Afrideva-COT`)/150*100)
a2=  data.frame(table(df$`Q3_agreement_human_Afrideva-COT`)/150*100)
a3=  data.frame(table(df$`Q4_agreement_human_Afrideva-COT`)/150*100)
a4=  data.frame(table(df$`Q5_agreement_human_Afrideva-COT`)/150*100)
a5= data.frame( table(df$`Q6_agreement_human_Afrideva-COT`)/150*100)
a6= data.frame( table(df$`Q7_agreement_human_Afrideva-COT`)/150*100)
a7= data.frame( table(df$`Q8_agreement_human_Afrideva-COT`)/150*100)
a8= data.frame( table(df$`Q9_agreement_human_Afrideva-COT`)/150*100)
a9= data.frame( table(df$`Q10_agreement_human_Afrideva-COT`)/150*100)
a10= data.frame( table(df$`Total_adherent_Human-Afrideva-COT Outcome`)/150*100)


afin= rbind(a,a1,a2,a3,a4,a5,a6,a7,a8,a9,a10)
afin <- afin[which(afin$Var1=="YES"),]

afin[1,3] <- "Q1"
afin[2,3] <- "Q2"
afin[3,3] <- "Q3"
afin[4,3] <- "Q4"
afin[5,3] <- "Q5"
afin[6,3] <- "Q6"
afin[7,3] <- "Q7"
afin[8,3] <- "Q8"
afin[9,3] <- "Q9"
afin[10,3] <- "Q10"
afin[11,3] <- "Adherence"


afin <- afin[,c(2,3)]

df <- part2

a= data.frame(table(df$`Q1_agreement_human_Afrideva-Decop`)/150*100)
a1= data.frame( table(df$`Q2_agreement_human_Afrideva-Decop`)/150*100)
a2=  data.frame(table(df$`Q3_agreement_human_Afrideva-Decop`)/150*100)
a3=  data.frame(table(df$`Q4_agreement_human_Afrideva-Decop`)/150*100)
a4=  data.frame(table(df$`Q5_agreement_human_Afrideva-Decop`)/150*100)
a5= data.frame( table(df$`Q6_agreement_human_Afrideva-Decop`)/150*100)
a6= data.frame( table(df$`Q7_agreement_human_Afrideva-Decop`)/150*100)
a7= data.frame( table(df$`Q8_agreement_human_Afrideva-Decop`)/150*100)
a8= data.frame( table(df$`Q9_agreement_human_Afrideva-Decop`)/150*100)
a9= data.frame( table(df$`Q10_agreement_human_Afrideva-Decop`)/150*100)
a10= data.frame( table(df$`Total_adherent_Human-Afrideva-Decop Outcome`)/150*100)


afin2= rbind(a,a1,a2,a3,a4,a5,a6,a7,a8,a9,a10)
afin2 <- afin2[which(afin2$Var1=="YES"),]

afin2[1,3] <- "Q1"
afin2[2,3] <- "Q2"
afin2[3,3] <- "Q3"
afin2[4,3] <- "Q4"
afin2[5,3] <- "Q5"
afin2[6,3] <- "Q6"
afin2[7,3] <- "Q7"
afin2[8,3] <- "Q8"
afin2[9,3] <- "Q9"
afin2[10,3] <- "Q10"
afin2[11,3] <- "Adherence"


afin2 <- afin2[,c(2,3)]

df <- part3


a= data.frame(table(df$`Q1_agreement_human_QuantFactory8B-CoT`)/150*100)
a1= data.frame( table(df$`Q2_agreement_human_QuantFactory8B-CoT`)/150*100)
a2=  data.frame(table(df$`Q3_agreement_human_QuantFactory8B-CoT`)/150*100)
a3=  data.frame(table(df$`Q4_agreement_human_QuantFactory8B-CoT`)/150*100)
a4=  data.frame(table(df$`Q5_agreement_human_QuantFactory8B-CoT`)/150*100)
a5= data.frame( table(df$`Q6_agreement_human_QuantFactory8B-CoT`)/150*100)
a6= data.frame( table(df$`Q7_agreement_human_QuantFactory8B-CoT`)/150*100)
a7= data.frame( table(df$`Q8_agreement_human_QuantFactory8B-CoT`)/150*100)
a8= data.frame( table(df$`Q9_agreement_human_QuantFactory8B-CoT`)/150*100)
a9= data.frame( table(df$`Q10_agreement_human_QuantFactory8B-CoT`)/150*100)
a10= data.frame( table(df$`Total_adherent_Human-QuantFactory8b-COT Outcome`)/150*100)

afin3= rbind(a,a1,a2,a3,a4,a5,a6,a7,a8,a9,a10)
afin3 <- afin3[which(afin3$Var1=="YES"),]

afin3[1,3] <- "Q1"
afin3[2,3] <- "Q2"
afin3[3,3] <- "Q3"
afin3[4,3] <- "Q4"
afin3[5,3] <- "Q5"
afin3[6,3] <- "Q6"
afin3[7,3] <- "Q7"
afin3[8,3] <- "Q8"
afin3[9,3] <- "Q9"
afin3[10,3] <- "Q10"
afin3[11,3] <- "Adherence"


afin3 <- afin3[,c(2,3)]

# Ensure afin2 and afin are in the correct format
afin$Dataset <- "Afrideva-Naranjo-CoT"
afin2$Dataset <- "Afrideva-Naranjo-Decop"
afin3$Dataset <- "QuantoFactory-Naranjo-CoT"

# Merge the two datasets for comparison
comparison_df <- merge(afin, afin2, by = c("V3"), suffixes = c("_Af_CoT", "_Af_Decop"))
comparison_df <- merge(comparison_df, afin3, by = c("V3"))

# Rename columns for clarity
colnames(comparison_df) <- c("Question", "Freq_Af_CoT", "Dataset_Af_CoT", "Freq_Af_Decop", "Dataset_Af_Decop", "Freq_QF_CoT", "Dataset_QF_CoT")

# Define the desired order
custom_order <- c(paste0("Q", 1:10), "Adherence")

# Convert V3 into a factor with the custom order
comparison_df$Question <- factor(comparison_df$Question, levels = custom_order)

# Reshape the comparison data frame into long format
comparison_df_long <- comparison_df %>%
  pivot_longer(cols = c(Freq_Af_CoT, Freq_Af_Decop, Freq_QF_CoT), 
               names_to = "Strategy", 
               values_to = "Freq") %>%
  mutate(Strategy = factor(Strategy, levels = c("Freq_Af_CoT", "Freq_Af_Decop","Freq_QF_CoT"), 
                           labels = c("Afrideva-Naranjo-CoT", "Afrideva-Naranjo-Decop","QuantoFactory-Naranjo-CoT")))

# Create the horizontal bar plot
comparison_plot2 <- ggplot(comparison_df_long, aes(x = Question, y = Freq, fill = Strategy)) +
  geom_bar(stat = "identity", position = position_dodge(width = 0.8)) +
  geom_text(aes(label = paste0(round(Freq, 1), "%")), 
            hjust = -0.1, position = position_dodge(width = 0.8), size = 2.5, family = "Arial") +
  labs(title = "Head-to-Head Comparisons",
       x = NULL, y = "Percentage") +
  scale_fill_manual(values = c("Afrideva-Naranjo-CoT" = "pink", 
                               "Afrideva-Naranjo-Decop" = "lightgreen",
                               "QuantoFactory-Naranjo-CoT" = "lightblue")) +
  coord_flip() +
  theme_bw(base_family = "Arial") +
  theme(
    axis.text.y = element_text(size = 6),
    axis.text.x = element_text(size = 6),
    legend.title = element_text(size = 6),
    legend.text = element_text(size = 5),
    plot.title = element_text(size = 8, face = "bold"),
    legend.position = "bottom",
    plot.margin = margin(5, 5, 5, 5)
  )

# Print the plot
print(comparison_plot2)

ggsave("C:/Users/zmh600/Documents/Burocracy MSC KU/Despoina/Software/Plots/Comparison.png", comparison_plot2,
       width = 5, height = 5)

###########REASONING#################

df <- part1

a11= data.frame(table(df$`Q1 Reasoning_agreement_human_Afrideva-COT`)/150*100)
a12= data.frame( table(df$`Q2 Reasoning_agreement_human_Afrideva-COT`)/150*100)
a13=  data.frame(table(df$`Q3 Reasoning_agreement_human_Afrideva-COT`)/150*100)
a14=  data.frame(table(df$`Q4 Reasoning_agreement_human_Afrideva-COT`)/150*100)
a15=  data.frame(table(df$`Q5Reasoning_agreement_human_Afrideva-COT`)/150*100)
a16= data.frame( table(df$`Q6 Reasoning_agreement_human_Afrideva-COT`)/150*100)
a17= data.frame( table(df$`Q7 Reasoning_agreement_human_Afrideva-COT`)/150*100)
a18= data.frame( table(df$`Q8 Reasoning_agreement_human_Afrideva-COT`)/150*100)
a19= data.frame( table(df$`Q9 Reasoning_agreement_human_Afrideva-COT`)/150*100)
a20= data.frame( table(df$`Q10 Reasoning_agreement_human_Afrideva-COT`)/150*100)



afin= rbind(a11,a12,a13,a14,a15,a16,a17,a18,a19,a20)
afin <- afin[which(afin$Var1=="YES"),]


afin[1,3] <- "Q1"
afin[2,3] <- "Q2"
afin[3,3] <- "Q3"
afin[4,3] <- "Q4"
afin[5,3] <- "Q5"
afin[6,3] <- "Q6"
afin[7,3] <- "Q7"
afin[8,3] <- "Q8"
afin[9,3] <- "Q9"
afin[10,3] <- "Q10"


afin <- afin[,c(2,3)]

df <- part2

a11= data.frame(table(df$`Q1 Reasoning_agreement_human_Afrideva-Decop`)/150*100)
a12= data.frame( table(df$`Q2 Reasoning_agreement_human_Afrideva-Decop`)/150*100)
a13=  data.frame(table(df$`Q3 Reasoning_agreement_human_Afrideva-Decop`)/150*100)
a14=  data.frame(table(df$`Q4 Reasoning_agreement_human_Afrideva-Decop`)/150*100)
a15=  data.frame(table(df$`Q5Reasoning_agreement_human_Afrideva-Decop`)/150*100)
a16= data.frame( table(df$`Q6 Reasoning_agreement_human_Afrideva-Decop`)/150*100)
a17= data.frame( table(df$`Q7 Reasoning_agreement_human_Afrideva-Decop`)/150*100)
a18= data.frame( table(df$`Q8 Reasoning_agreement_human_Afrideva-Decop`)/150*100)
a19= data.frame( table(df$`Q9 Reasoning_agreement_human_Afrideva-Decop`)/150*100)
a20= data.frame( table(df$`Q10 Reasoning_agreement_human_Afrideva-Decop`)/150*100)



afin2= rbind(a11,a12,a13,a14,a15,a16,a17,a18,a19,a20)
afin2 <- afin2[which(afin2$Var1=="YES"),]


afin2[1,3] <- "Q1"
afin2[2,3] <- "Q2"
afin2[3,3] <- "Q3"
afin2[4,3] <- "Q4"
afin2[5,3] <- "Q5"
afin2[6,3] <- "Q6"
afin2[7,3] <- "Q7"
afin2[8,3] <- "Q8"
afin2[9,3] <- "Q9"
afin2[10,3] <- "Q10"


afin2 <- afin2[,c(2,3)]

df <- part3


a11= data.frame(table(df$`Q1 Reasoning_agreement_human_QuantFactory8B-CoT`)/150*100)
a12= data.frame(table(df$`Q2 Reasoning_agreement_human_QuantFactory8B-CoT`)/150*100)
a13=  data.frame(table(df$`Q3 Reasoning_agreement_human_QuantFactory8B-CoT`)/150*100)
a14=  data.frame(table(df$`Q4 Reasoning_agreement_human_QuantFactory8B-CoT`)/150*100)
a15=  data.frame(table(df$`Q5Reasoning_agreement_human_QuantFactory8B-CoT`)/150*100)
a16= data.frame( table(df$`Q6 Reasoning_agreement_human_QuantFactory8B-CoT`)/150*100)
a17= data.frame( table(df$`Q7 Reasoning_agreement_human_QuantFactory8B-CoT`)/150*100)
a18= data.frame( table(df$`Q8 Reasoning_agreement_human_QuantFactory8B-CoT`)/150*100)
a19= data.frame( table(df$`Q9 Reasoning_agreement_human_QuantFactory8B-CoT`)/150*100)
a20= data.frame( table(df$`Q10 Reasoning_agreement_human_QuantFactory8B-CoT`)/150*100)


afin3= rbind(a11,a12,a13,a14,a15,a16,a17,a18,a19,a20)
afin3 <- afin3[which(afin3$Var1=="YES"),]

afin3[1,3] <- "Q1"
afin3[2,3] <- "Q2"
afin3[3,3] <- "Q3"
afin3[4,3] <- "Q4"
afin3[5,3] <- "Q5"
afin3[6,3] <- "Q6"
afin3[7,3] <- "Q7"
afin3[8,3] <- "Q8"
afin3[9,3] <- "Q9"
afin3[10,3] <- "Q10"
afin3[11,3] <- "Adherence"


afin3 <- afin3[,c(2,3)]

# Ensure afin2 and afin are in the correct format
afin$Dataset <- "Afrideva-Naranjo-CoT"
afin2$Dataset <- "Afrideva-Naranjo-Decop"
afin3$Dataset <- "QuantoFactory-Naranjo-CoT"

#Merge the two datasets for comparison
comparison_df <- merge(afin, afin2, by = c("V3"), suffixes = c("_Af_CoT", "_Af_Decop"))
comparison_df <- merge(comparison_df, afin3, by = c("V3"))

# Rename columns for clarity
colnames(comparison_df) <- c("Question", "Freq_Af_CoT", "Dataset_Af_CoT", "Freq_Af_Decop", "Dataset_Af_Decop", "Freq_QF_CoT", "Dataset_QF_CoT")

# Define the desired order
custom_order <- c(paste0("Q", 1:10), "Adherence")

# Convert V3 into a factor with the custom order
comparison_df$Question <- factor(comparison_df$Question, levels = custom_order)


# Reshape the comparison data frame into long format
comparison_df_long <- comparison_df %>%
  pivot_longer(cols = c(Freq_Af_CoT, Freq_Af_Decop, Freq_QF_CoT), 
               names_to = "Strategy", 
               values_to = "Freq") %>%
  mutate(Strategy = factor(Strategy, levels = c("Freq_Af_CoT", "Freq_Af_Decop","Freq_QF_CoT"), 
                           labels = c("Afrideva-Naranjo-CoT", "Afrideva-Naranjo-Decop","QuantoFactory-Naranjo-CoT")))

# Create the horizontal bar plot
comparison_plot3 <- ggplot(comparison_df_long, aes(x = Question, y = Freq, fill = Strategy)) +
  geom_bar(stat = "identity", position = position_dodge(width = 0.8)) +
  geom_text(aes(label = paste0(round(Freq, 1), "%")), 
            hjust = -0.1, position = position_dodge(width = 0.8), size = 2.5, family = "Arial") +
  labs(title = "Head-to-Head Comparisons - Reasoning",
       x = NULL, y = "Percentage") +
  scale_fill_manual(values = c("Afrideva-Naranjo-CoT" = "pink", 
                               "Afrideva-Naranjo-Decop" = "lightgreen",
                               "QuantoFactory-Naranjo-CoT" = "lightblue")) +
  coord_flip() +
  theme_bw(base_family = "Arial") +
  theme(
    axis.text.y = element_text(size = 6),
    axis.text.x = element_text(size = 6),
    legend.title = element_text(size = 6),
    legend.text = element_text(size = 5),
    plot.title = element_text(size = 8, face = "bold"),
    legend.position = "bottom",
    plot.margin = margin(5, 5, 5, 5)
  )

# Print the plot
print(comparison_plot3)

combined_plots <- list(comparison_plot2, comparison_plot3)
pp = grid.arrange(grobs = combined_plots, ncol = 2, top="")  # Adjust ncol as needed for layout

ggsave("C:/Users/zmh600/Documents/Burocracy MSC KU/Despoina/Software/Plots/Comparison_plot.png", pp,
       width = 10, height = 5)



#########
#Comparison between WHOQuantfactory and WHOMedllama
#########


part1 <- read_excel(file_path, sheet = "QuantoFactory8b- WHO-CoT")
part1 <- part1 %>% select(where(~ !all(is.na(.))))
part1 <- part1[1:150,c(1:25)]
part2 <- read_excel(file_path, sheet = "Medllama-WHO-Decop")
part2 <- part2 %>% select(where(~ !all(is.na(.))))
part2 <- part2[1:150,c(1:25)]

df <- part1

a= data.frame(table(df$`Q1_agreement_human_QuantFactory8B-CoT`)/150*100)
a1= data.frame( table(df$`Q2_agreement_human_QuantFactory8B-CoT`)/150*100)
a2=  data.frame(table(df$`Q3_agreement_human_QuantFactory8B-CoT`)/150*100)
a3=  data.frame(table(df$`Q4_agreement_human_QuantFactory8B-CoT`)/150*100)
a4=  data.frame(table(df$`Q5_agreement_human_QuantFactory8B-CoT`)/150*100)
a5= data.frame( table(df$`Total_adherent_Human-QuantFactory8b-COT`)/150*100)
a6= data.frame( table(df$`Total_adherent_Human-QuantFactory8B Outcome`)/150*100)

afin= rbind(a,a1,a2,a3,a4,a5,a6)
afin <- afin[which(afin$Var1=="YES"),]

afin[1,3] <- "Q1"
afin[2,3] <- "Q2"
afin[3,3] <- "Q3"
afin[4,3] <- "Q4"
afin[5,3] <- "Q5"
afin[6,3] <- "Final Score Adherence"
afin[7,3] <- "Final Classification"

afin <- afin[,c(2,3)]

df <- part2

a= data.frame(table(df$`Q1_agreement_human_Medllama-Decop`)/150*100)
a1= data.frame( table(df$`Q2_agreement_human_Medllama-Decop`)/150*100)
a2=  data.frame(table(df$`Q3_agreement_human_Medllama-Decop`)/150*100)
a3=  data.frame(table(df$`Q4_agreement_human_Medllama-Decop`)/150*100)
a4=  data.frame(table(df$`Q5_agreement_human_Medllama-Decop`)/150*100)
a5= data.frame( table(df$`Total_adherent_Human-Medllama-COT SCORE`)/150*100)
a6= data.frame( table(df$`Total_adherent_Human-Medllama Outcome`)/150*100)


afin2= rbind(a,a1,a2,a3,a4,a5,a6)
afin2 <- afin2[which(afin2$Var1=="YES"),]


afin2[1,3] <- "Q1"
afin2[2,3] <- "Q2"
afin2[3,3] <- "Q3"
afin2[4,3] <- "Q4"
afin2[5,3] <- "Q5"
afin2[6,3] <- "Final Score Adherence"
afin2[7,3] <- "Final Classification"


afin2 <- afin2[,c(2,3)]

# Ensure afin2 and afin are in the correct format
afin$Dataset <- "QuantoFactory8b- WHO-CoT"
afin2$Dataset <- "Medllama-WHO-Decop"


#Merge the two datasets for comparison
comparison_df <- merge(afin, afin2, by = c("V3"), suffixes = c("_QuantFact_CoT", "_Medllama_Decop"))


# Rename columns for clarity
colnames(comparison_df) <- c("Question", "Freq_QuantFact_CoT", "Dataset_QuantFact_CoT", "Freq_Medllama_Decop", "Dataset_Medllama_Decop")

# Define the desired order
custom_order <- c(paste0("Q", 1:7), "Final Classification", "Final Score Adherence")

# Convert V3 into a factor with the custom order
comparison_df$Question <- factor(comparison_df$Question, levels = custom_order)

# Reshape the comparison data frame into long format
comparison_df_long <- comparison_df %>%
  pivot_longer(cols = c(Freq_QuantFact_CoT, Freq_Medllama_Decop), 
               names_to = "Strategy", 
               values_to = "Freq") %>%
  mutate(Strategy = factor(Strategy, levels = c("Freq_QuantFact_CoT", "Freq_Medllama_Decop"),
                           labels = c("QuantoFactory8b- WHO-CoT", "Medllama-WHO-Decop")))

# Create the side-by-side bar plot
comparison_plot2 <- ggplot(comparison_df_long, aes(x = Question, y = Freq, fill = Strategy)) +
  geom_bar(stat = "identity", position = position_dodge(width = 0.8)) +
  geom_text(aes(label = paste0(round(Freq, 1), "%")), 
            hjust = -0.1, position = position_dodge(width = 0.8), size = 2.5, family = "Arial") +
  labs(title = "Head-to-Head Comparisons",
       x = NULL, y = "Percentage") +
  scale_fill_manual(values = c("QuantoFactory8b- WHO-CoT" = "khaki", 
                               "Medllama-WHO-Decop" = "tomato1")) +
  coord_flip() +
  theme_bw(base_family = "Arial") +
  theme(
    axis.text.y = element_text(size = 6),
    axis.text.x = element_text(size = 6),
    legend.title = element_text(size = 6),
    legend.text = element_text(size = 5),
    plot.title = element_text(size = 8, face = "bold"),
    legend.position = "bottom",
    plot.margin = margin(5, 5, 5, 5)
  )

# Print the plot
print(comparison_plot2)

#######################
#Reasoning 
########################

part1 <- read_excel(file_path, sheet = "QuantoFactory8b- WHO-CoT")
part1 <- part1 %>% select(where(~ !all(is.na(.))))
part1 <- part1[1:150,c(1:41)]
part2 <- read_excel(file_path, sheet = "Medllama-WHO-Decop")
part2 <- part2 %>% select(where(~ !all(is.na(.))))
part2 <- part2[1:150,c(1:41)]

df <- part1

a7= data.frame(table(df$`Q1 Reasoning_agreement_human_QuantFactory8B-CoT`)/150*100)
a8= data.frame( table(df$`Q2 Reasoning_agreement_human_QuantFactory8B-CoT`)/150*100)
a9=  data.frame(table(df$`Q3 Reasoning_agreement_human_QuantFactory8B-CoT`)/150*100)
a10=  data.frame(table(df$`Q4 Reasoning_agreement_human_QuantFactory8B-CoT`)/150*100)
a11=  data.frame(table(df$`Q5Reasoning_agreement_human_QuantFactory8B-CoT`)/150*100)
a12= data.frame( table(df$`Reasoning aggremnt Final Answer`)/150*100)


afin= rbind(a7,a8,a9,a10,a11,a12)
afin <- afin[which(afin$Var1=="YES"),]

afin[1,3] <- "Q1"
afin[2,3] <- "Q2"
afin[3,3] <- "Q3"
afin[4,3] <- "Q4"
afin[5,3] <- "Q5"
afin[6,3] <- "Final Answer"


afin <- afin[,c(2,3)]

df <- part2

a7= data.frame(table(df$`Q1 Reasoning_agreement_human_Medllama-Decop`)/150*100)
a8= data.frame( table(df$`Q2 Reasoning_agreement_human_Medllama-Decop`)/150*100)
a9=  data.frame(table(df$`Q3 Reasoning_agreement_human_Medllama-Decop`)/150*100)
a10=  data.frame(table(df$`Q4 Reasoning_agreement_human_Medllama-Decop`)/150*100)
a11=  data.frame(table(df$`Q5Reasoning_agreement_human_Medllama-Decop`)/150*100)
a12= data.frame( table(df$`Reasoning aggrement Final Answer`)/150*100)


afin2= rbind(a7,a8,a9,a10,a11,a12)
afin2 <- afin2[which(afin2$Var1=="YES"),]


afin2[1,3] <- "Q1"
afin2[2,3] <- "Q2"
afin2[3,3] <- "Q3"
afin2[4,3] <- "Q4"
afin2[5,3] <- "Q5"
afin2[6,3] <- "Final Answer"


afin2 <- afin2[,c(2,3)]

# Ensure afin2 and afin are in the correct format
afin$Dataset <- "QuantoFactory8b- WHO-CoT"
afin2$Dataset <- "Medllama-WHO-Decop"

#Merge the two datasets for comparison
comparison_df <- merge(afin, afin2, by = c("V3"), suffixes = c("_QuantFact_CoT", "_Medllama_Decop"))

# Rename columns for clarity
colnames(comparison_df) <- c("Question", "Freq_QuantFact_CoT", "Dataset_QuantFact_CoT", "Freq_Medllama_Decop", "Dataset_Medllama_Decop")

# Define the desired order
custom_order <- c(paste0("Q", 1:6), "Final Answer")

# Convert V3 into a factor with the custom order
comparison_df$Question <- factor(comparison_df$Question, levels = custom_order)

# Reshape the comparison data frame into long format
comparison_df_long <- comparison_df %>%
  pivot_longer(cols = c(Freq_QuantFact_CoT, Freq_Medllama_Decop), 
               names_to = "Strategy", 
               values_to = "Freq") %>%
  mutate(Strategy = factor(Strategy, levels = c("Freq_QuantFact_CoT", "Freq_Medllama_Decop"),
                           labels = c("QuantoFactory8b- WHO-CoT", "Medllama-WHO-Decop")))

# Create the side-by-side bar plot
omparison_plot3 <- ggplot(comparison_df_long, aes(x = Question, y = Freq, fill = Strategy)) +
  geom_bar(stat = "identity", position = position_dodge(width = 0.8)) +
  geom_text(aes(label = paste0(round(Freq, 1), "%")), 
            hjust = -0.1, position = position_dodge(width = 0.8), size = 2.5, family = "Arial") +
  labs(title = "Head-to-Head Comparisons - Reasoning",
       x = NULL, y = "Percentage") +
  scale_fill_manual(values = c("QuantoFactory8b- WHO-CoT" = "khaki", 
                               "Medllama-WHO-Decop" = "tomato1")) +
  coord_flip() +
  theme_bw(base_family = "Arial") +
  theme(
    axis.text.y = element_text(size = 6),
    axis.text.x = element_text(size = 6),
    legend.title = element_text(size = 6),
    legend.text = element_text(size = 5),
    plot.title = element_text(size = 8, face = "bold"),
    legend.position = "bottom",
    plot.margin = margin(5, 5, 5, 5)
  )

# Print the plot
print(comparison_plot3)


combined_plots <- list(comparison_plot2, comparison_plot3)
pp = grid.arrange(grobs = combined_plots, ncol = 2, top="")  # Adjust ncol as needed for layout

ggsave("C:/Users/zmh600/Documents/Burocracy MSC KU/Despoina/Software/Plots/Comparison_plot_WHO.png", pp,
       width = 10, height = 5)


############################
# INCONSISTENCIES
############################

# Path to the uploaded file
file_path <- "C:/Users/zmh600/Documents/Burocracy MSC KU/Despoina/Thesis/Deliveries/LLM Error File 100cases.xlsx"

# Get sheet names
sheets <- excel_sheets(file_path)

# Identify WHO sheets and exclude them from general processing
who_sheets <- sheets[grep("WHO", sheets)]
non_who_sheets <- setdiff(sheets, who_sheets)
# Function to calculate percentage of 'C' in columns C to M for non-WHO sheets
evaluate_sheet <- function(sheet_name) {
  df <- read_excel(file_path, sheet = sheet_name)
  
  # Select columns C to M (assuming they exist)
  df_subset <- df[, 3:13]
  
  # Compute percentage of 'C' per column
  percentages <- sapply(df_subset, function(col) {
    mean(col == "C", na.rm = TRUE) * 100
  })
  
  # Convert to data frame
  results <- data.frame(Column = names(df_subset), Percentage_C = percentages)
  results$Sheet <- sheet_name
  
  # Create plot with custom order for non-WHO sheets (Q1 to Q10 and Final Score)
  plot <- ggplot(results, aes(x = factor(Column, levels = c(paste0("Q", 1:10), "Final Score")), y = Percentage_C)) +
    geom_bar(stat = "identity", fill = "steelblue") +
    geom_text(aes(label = round(Percentage_C)), vjust = -0.5) +  # Rounded to whole numbers
    theme_minimal() + ylim(0, 120) +
    labs(title = paste("", sheet_name),
         x = "Question/Final Score", y = "Percentage (%)")
  
  return(plot)
}

# Apply function only to non-WHO sheets
plots_list <- lapply(non_who_sheets, evaluate_sheet)

# Special handling for sheets containing 'WHO'
who_columns <- c("Q1", "Q2", "Q3", "Q4", "Q5", "Final Score")

evaluate_who_sheet <- function(sheet_name) {
  df <- read_excel(file_path, sheet = sheet_name)
  
  # Select columns and reorder for WHO sheets
  df_subset <- df %>% select(any_of(who_columns)) %>%
    select(Q1, Q2, Q3, Q4, Q5, `Final Score`)
  
  percentages <- sapply(df_subset, function(col) {
    mean(col == "C", na.rm = TRUE) * 100
  })
  
  results <- data.frame(Column = names(df_subset), Percentage_C = percentages)
  results$Sheet <- sheet_name
  
  # Create plot with custom order for WHO sheets (Q1 to Q5 and Final Score)
  plot <- ggplot(results, aes(x = factor(Column, levels = c("Q1", "Q2", "Q3", "Q4", "Q5", "Final Score")), y = Percentage_C)) +
    geom_bar(stat = "identity", fill = "darkred") +
    geom_text(aes(label = round(Percentage_C)), vjust = -0.5) +  # Rounded to whole numbers
    theme_minimal() + ylim(0, 120) +
    labs(title = paste("", sheet_name),
         x = "Question/Final Score", y = "Percentage (%)")
  
  return(plot)
}

who_plots_list <- lapply(who_sheets, evaluate_who_sheet)

# Combine all plots using gridExtra
combined_plots <- c(plots_list, who_plots_list)
grid.arrange(grobs = combined_plots, ncol = 2, top="Percentage of cases with no procedural error")  # Adjust ncol as needed for layout




#######################################
# ERROR 
#######################################
library(viridis)
# Ensure questions are in the correct order


Error_data_Naranjo <- read_excel("Burocracy MSC KU/Despoina/Software/Data/Error_data_28052025_at_1447.xlsx", 
                                          sheet = "Naranjo data")
Error_data_WHO <- read_excel("Burocracy MSC KU/Despoina/Software/Data/Error_data_28052025_at_1447.xlsx", 
                                 sheet = "WHO data")

Error_data_Naranjo$Questions <- paste0("Q_",Error_data_Naranjo$Question)
Error_data_Naranjo$Questions <- factor(Error_data_Naranjo$Questions, 
                                       levels = paste0("Q_", 1:10))

Error_data_WHO$Questions <- paste0("Q_",Error_data_WHO$Question)


# Add deviation from mean
data_deviation <- Error_data_Naranjo %>%
  group_by(Error_type,Question) %>%
  mutate(mean_freq = median(Frequency),
         deviation = Frequency - mean_freq)


# Create label with Frequency, Median, and Deviation (all rounded)
data_deviation <- data_deviation %>%
  mutate(label_text = paste0("Freq: ", round(Frequency),
                             "\nMed: ", round(mean_freq),
                             "\nDev: ", round(deviation)))
# Plot
error1 = ggplot(data_deviation, aes(x = Questions, y = Error_type, fill = deviation)) +
  geom_tile(color = "grey90") +
  geom_text(aes(label = label_text), color = "black", size = 3) +
  facet_wrap(~ Combination) +
  scale_fill_gradient2(low = "blue", mid = "white", high = "red", midpoint = 0, 
                       name = "Deviation") +
  labs(title = "Deviation from Median Frequency by Question and Error Type",
       subtitle = "Each tile shows: Median (top), Deviation from Median (bottom)",
       x = "Naranjo Question", y = "Error Type") +
  theme_minimal(base_size = 13) +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))
ggsave("C:/Users/zmh600/Documents/Burocracy MSC KU/Despoina/Software/Plots/Errors_naranjo.png", error1,
       width = 22, height = 10)


# Add deviation from mean
data_deviation <- Error_data_WHO %>%
  group_by(Error_type,Question) %>%
  mutate(mean_freq = median(Frequency),
         deviation = Frequency - mean_freq)

# Create label with Frequency, Median, and Deviation (all rounded)
data_deviation <- data_deviation %>%
  mutate(label_text = paste0("Freq: ", round(Frequency),
                             "\nMed: ", round(mean_freq),
                             "\nDev: ", round(deviation)))
# Plot
error2 <- ggplot(data_deviation, aes(x = Questions, y = Error_type, fill = deviation)) +
  geom_tile(color = "grey90") +
  geom_text(aes(label = label_text), color = "black", size = 3) +
  facet_wrap(~ Combination) +
  scale_fill_gradient2(low = "blue", mid = "white", high = "red", midpoint = 0, 
                       name = "Deviation") +
  labs(title = "Deviation from Median Frequency by Question and Error Type",
       subtitle = "Each tile shows: Median (top), Deviation from Median (bottom)",
       x = "WHO Question", y = "Error Type") +
  theme_minimal(base_size = 13) +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

ggsave("C:/Users/zmh600/Documents/Burocracy MSC KU/Despoina/Software/Plots/Errors_who.png", error2,
       width = 22, height = 10)
