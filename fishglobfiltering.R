# First we make sure github is connected and everything is working
install.packages("usethis")
library(usethis)
edit_git_config()
# After changing the username to the one in github and its email
use_git()
# To create a repository without leaving R and uploading what we already have
usethis::use_github()

#TRY 2
# 1. Load the FishGLOB data
# Note: This will load an object into your environment. 
# We will check its name in the next step.
load("C:/Users/mario/Desktop/MNCN/FISHGLOB/FishGlob_data-main/outputs/Compiled_data/FishGlob_public_std_clean.RData")

# 2. Identify the loaded object
# Usually, FishGLOB data loads as an object named 'data'.
# If the code below gives an error, run ls() to see the correct name.
fish_data <- data

# 3. Read your species list from the CSV, it is safer to don't convert the species category in factors 
# and keep them as characters, if i use stringsasfactors = TRUE and there is an species in the csv that
#is not in the dataset it may give me some NA values that I don't want, later for plotting i can transform
#the column of species to factors using subset_data$species <- as.factor(subset_data$species)
species_list <- read.csv("C:/Users/mario/Desktop/MNCN/FISHGLOB/cand_sp.csv", stringsAsFactors = FALSE)

# 4. Extract the target species names
# Based on your file, the column name is 'species'
target_species <- species_list$species

# 5. Filter the data
# We keep rows where 'accepted_name' matches a name in your 'target_species' list
subset_data <- fish_data[fish_data$accepted_name %in% target_species, ]

# 6. Verify the results
print(paste("Original rows:", nrow(fish_data)))
print(paste("Rows after filtering:", nrow(subset_data)))
head(subset_data)

# 7. Optional: Save your new subset as a CSV
write.csv(subset_data, "FishGLOB_filtered_results.csv", row.names = FALSE)
#If it doesn't let me summit it 
# in the terminal git config --global commit.gpgsign false

# 8. To save the filtered version of the data
study_species <- read.csv("C:/Users/mario/Desktop/MNCN/FISHGLOB/Fishglob1/FishGLOB_filtered_results.csv", stringsAsFactors = TRUE)

# NOW THAT OUR DATA IS CLEANED AND WE ONLY HAVE THE SPECIES WHOSE PHISIOLOGICAL DATA ARE AVAILABLE
# WE NEED TO SEE THE EXTENT OF THE OBSERVATIONS TO SEE HOW SHOULD WE PROCEED WITH THE COPERNICUS DATA

# 9. In order to see the extent of our database we represent on our map the presence 
# We install or load the necessary libraries
install.packages("tidyverse", "maps")
library(maps)
library(tidyverse)

#we need to read the previous data if it's not already uploaded