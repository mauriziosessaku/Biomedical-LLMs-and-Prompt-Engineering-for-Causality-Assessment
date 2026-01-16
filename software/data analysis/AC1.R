#Afrideva-Nar-CoT
# Install 'irrCAC' if not already installed
if (!requireNamespace("irrCAC", quietly = TRUE)) {
  install.packages("irrCAC")
}

# Load the package
library(irrCAC)

# Create the rating matrix
# Each row represents a subject, and each column a rater
ratings <- matrix(c(
  rep("A,A", 15),
  rep("A,B", 23),
  rep("B,A", 35),
  rep("B,B", 70),
  rep("B,C", 5)
), ncol = 1)

# Split ratings into two columns
ratings_split <- do.call(rbind, strsplit(ratings, ","))
ratings_df <- as.data.frame(ratings_split)
colnames(ratings_df) <- c("Rater1", "Rater2")

# Compute Gwet's AC1
result <- gwet.ac1.raw(ratings_df)
print(result)

#Afrideva-Nar-Decop
# Install 'irrCAC' if not already installed
if (!requireNamespace("irrCAC", quietly = TRUE)) {
  install.packages("irrCAC")
}

# Load the package
library(irrCAC)

# Create the rating matrix
# Each row represents a subject, and each column a rater
ratings <- matrix(c(
  rep("A,A", 23),
  rep("A,B", 11),
  rep("A,C", 2),
  rep("B,A", 51),
  rep("B,B", 58),
  rep("B,C", 3)
), ncol = 1)

# Split ratings into two columns
ratings_split <- do.call(rbind, strsplit(ratings, ","))
ratings_df <- as.data.frame(ratings_split)
colnames(ratings_df) <- c("Rater1", "Rater2")

# Compute Gwet's AC1
result <- gwet.ac1.raw(ratings_df)
print(result)

#Quant-Nar-CoT
# Install 'irrCAC' if not already installed
if (!requireNamespace("irrCAC", quietly = TRUE)) {
  install.packages("irrCAC")
}

# Load the package
library(irrCAC)

# Create the rating matrix
# Each row represents a subject, and each column a rater
ratings <- matrix(c(
  rep("A,A", 5),
  rep("A,B", 33),
  rep("A,C", 3),
  rep("B,A", 3),
  rep("B,B", 91),
  rep("B,C", 13),
  rep("B,D", 1)
), ncol = 1)

# Split ratings into two columns
ratings_split <- do.call(rbind, strsplit(ratings, ","))
ratings_df <- as.data.frame(ratings_split)
colnames(ratings_df) <- c("Rater1", "Rater2")

# Compute Gwet's AC1
result <- gwet.ac1.raw(ratings_df)
print(result)

#Quant-WHO-CoT
# Install 'irrCAC' if not already installed
if (!requireNamespace("irrCAC", quietly = TRUE)) {
  install.packages("irrCAC")
}

# Load the package
library(irrCAC)

# Create the rating matrix
# Each row represents a subject, and each column a rater
ratings <- matrix(c(
  rep("B,A", 4),
  rep("B,B", 2),
  rep("B,C", 4),
  rep("B,F", 2),
  rep("C,A", 14),
  rep("C,B", 11),
  rep("C,C", 29),
  rep("C,D", 4),
  rep("C,F", 8),
  rep("D,A", 2),
  rep("D,B", 2),
  rep("D,C", 12),
  rep("D,D", 1),
  rep("D,F", 3),
  rep("E,A", 1),
  rep("E,B", 1),
  rep("E,C", 1),
  rep("E,D", 1),
  rep("F,A", 3),
  rep("F,B", 2),
  rep("F,C", 3),
  rep("F,F", 1)
), ncol = 1)

# Split ratings into two columns
ratings_split <- do.call(rbind, strsplit(ratings, ","))
ratings_df <- as.data.frame(ratings_split)
colnames(ratings_df) <- c("Rater1", "Rater2")

# Compute Gwet's AC1
result <- gwet.ac1.raw(ratings_df)
print(result)

#Medllama-WHO-decop
# Install 'irrCAC' if not already installed
if (!requireNamespace("irrCAC", quietly = TRUE)) {
  install.packages("irrCAC")
}

# Load the package
library(irrCAC)

# Create the rating matrix
# Each row represents a subject, and each column a rater
ratings <- matrix(c(
  rep("B,A", 6),
  rep("B,C", 3),
  rep("C,A", 31),
  rep("C,B", 5),
  rep("C,C", 37),
  rep("D,A", 7),
  rep("D,B", 2),
  rep("D,C", 9),
  rep("E,A", 3),
  rep("E,B", 1),
  rep("E,C", 2),
  rep("F,A", 5),
  rep("F,C", 2)
), ncol = 1)

# Split ratings into two columns
ratings_split <- do.call(rbind, strsplit(ratings, ","))
ratings_df <- as.data.frame(ratings_split)
colnames(ratings_df) <- c("Rater1", "Rater2")

# Compute Gwet's AC1
result <- gwet.ac1.raw(ratings_df)
print(result)