
library(ggplot2)
library(dplyr)
library(magrittr)
library(Seurat)
#library(scCustomize)
library(readr)
library(tibble)
library(stringr)


#hdf5r_1 <- Read10X_h5(filename = "16373Dx_21764Dx_cellranger_count_cellbender_output_file.h5", use.names = TRUE, unique.features = TRUE)


setwd("/home/clonevo-cgrasso/project/KMT2A/h5_files")

#use cutom wrapper to get file to load properly (https://samuel-marsh.github.io/scCustomize/articles/Read_and_Write_Functions.html)

h5_dir <- "/home/clonevo-cgrasso/project/KMT2A/h5_files"

# 1. Process for 16373Dx_21764Dx
matrix_h5_16373Dx_21764Dx <- Read_CellBender_h5_Mat(file_name = paste0(h5_dir, "/16373Dx_21764Dx_cellranger_count/16373Dx_21764Dx_cellranger_count_cellbender_output_file_filtered.h5"))

# 2. Process for 16373F1_21764F1
matrix_h5_16373F1_21764F1 <- Read_CellBender_h5_Mat(file_name = paste0(h5_dir, "/16373F1_21764F1_cellranger_count/16373F1_21764F1_cellranger_count_cellbender_output_file_filtered.h5"))

# 3. Process for 16373F2_21764F2
matrix_h5_16373F2_21764F2 <- Read_CellBender_h5_Mat(file_name = paste0(h5_dir, "/16373F2_21764F2_cellranger_count/16373F2_21764F2_cellranger_count_cellbender_output_file_filtered.h5"))

# 4. Process for 16373Re_21764Re
matrix_h5_16373Re_21764Re <- Read_CellBender_h5_Mat(file_name = paste0(h5_dir, "/16373Re_21764Re_cellranger_count/16373Re_21764Re_cellranger_count_cellbender_output_file_filtered.h5"))

# 5. Process for 16503D22_27343C2
matrix_h5_16503D22_27343C2 <- Read_CellBender_h5_Mat(file_name = paste0(h5_dir, "/16503D22_27343C2_cellranger_count/16503D22_27343C2_cellranger_count_cellbender_output_file_filtered.h5"))

# 6. Process for 16964F1_16503Dx
matrix_h5_16964F1_16503Dx <- Read_CellBender_h5_Mat(file_name = paste0(h5_dir, "/16964F1_16503Dx_cellranger_count/16964F1_16503Dx_cellranger_count_cellbender_output_file_filtered.h5"))

# 7. Process for 16964F2_28560Dx
matrix_h5_16964F2_28560Dx <- Read_CellBender_h5_Mat(file_name = paste0(h5_dir, "/16964F2_28560Dx_cellranger_count/16964F2_28560Dx_cellranger_count_cellbender_output_file_filtered.h5"))

# 8. Process for 21501Re_16964Dx
matrix_h5_21501Re_16964Dx <- Read_CellBender_h5_Mat(file_name = paste0(h5_dir, "/21501Re_16964Dx_cellranger_count/21501Re_16964Dx_cellranger_count_cellbender_output_file_filtered.h5"))

# 9. Process for 22876Dx_21501Dx
matrix_h5_22876Dx_21501Dx <- Read_CellBender_h5_Mat(file_name = paste0(h5_dir, "/22876Dx_21501Dx_cellranger_count/22876Dx_21501Dx_cellranger_count_cellbender_output_file_filtered.h5"))

# 10. Process for 22876F1_21501F1
matrix_h5_22876F1_21501F1 <- Read_CellBender_h5_Mat(file_name = paste0(h5_dir, "/22876F1_21501F1_cellranger_count/22876F1_21501F1_cellranger_count_cellbender_output_file_filtered.h5"))

# 11. Process for 22876F2_21501F2
matrix_h5_22876F2_21501F2 <- Read_CellBender_h5_Mat(file_name = paste0(h5_dir, "/22876F2_21501F2_cellranger_count/22876F2_21501F2_cellranger_count_cellbender_output_file_filtered.h5"))

# 12. Process for 23409Dx_17136Dx_PB
matrix_h5_23409Dx_17136Dx_PB <- Read_CellBender_h5_Mat(file_name = paste0(h5_dir, "/23409Dx_17136Dx_PB_cellranger_count/23409Dx_17136Dx_PB_cellranger_count_cellbender_output_file_filtered.h5"))

# 13. Process for 23409Dx_28560Re_CD34_sort
matrix_h5_23409Dx_28560Re_CD34_sort <- Read_CellBender_h5_Mat(file_name = paste0(h5_dir, "/23409Dx_28560Re_CD34_sort_cellranger_count/23409Dx_28560Re_CD34_sort_cellranger_count_cellbender_output_file_filtered.h5"))

# 14. Process for 23409Dx_28560Re_stromal_sort
matrix_h5_23409Dx_28560Re_stromal_sort <- Read_CellBender_h5_Mat(file_name = paste0(h5_dir, "/23409Dx_28560Re_stromal_sort_cellranger_count/23409Dx_28560Re_stromal_sort_cellranger_count_cellbender_output_file_filtered.h5"))

# 15. Process for 27343Dx_26842Re YOU NEED TO RUN CELL BENDER FOR THIS ONE
matrix_h5_27343Dx_26842Re <- Read_CellBender_h5_Mat(file_name = paste0(h5_dir, "/27343Dx_26842Re_cellranger_count/27343Dx_26842Re_cellranger_count_cellbender_output_file_filtered.h5"))

# 16. Process for 27343Dx_26842Re_stromal
matrix_h5_27343Dx_26842Re_stromal <- Read_CellBender_h5_Mat(file_name = paste0(h5_dir, "/27343Dx_26842Re_stromal_cellranger_count/27343Dx_26842Re_stromal_cellranger_count_cellbender_output_file_filtered.h5"))

# 17. Process for 27402C5_27343C5
matrix_h5_27402C5_27343C5 <- Read_CellBender_h5_Mat(file_name = paste0(h5_dir, "/27402C5_27343C5_cellranger_count/27402C5_27343C5_cellranger_count_cellbender_output_file_filtered.h5"))

# 18. Process for 27402Dx_27461Dx
matrix_h5_27402Dx_27461Dx <- Read_CellBender_h5_Mat(file_name = paste0(h5_dir, "/27402Dx_27461Dx_cellranger_count/27402Dx_27461Dx_cellranger_count_cellbender_output_file_filtered.h5"))

# 19. Process for 27402Dx_27461Dx_stromal
matrix_h5_27402Dx_27461Dx_stromal <- Read_CellBender_h5_Mat(file_name = paste0(h5_dir, "/27402Dx_27461Dx_stromal_cellranger_count/27402Dx_27461Dx_stromal_cellranger_count_cellbender_output_file_filtered.h5"))

# 20. Process for 27402F1_27461F2
matrix_h5_27402F1_27461F2 <- Read_CellBender_h5_Mat(file_name = paste0(h5_dir, "/27402F1_27461F2_cellranger_count/27402F1_27461F2_cellranger_count_cellbender_output_file_filtered.h5"))

# 21. Process for 27461C2_27860C2
matrix_h5_27461C2_27860C2 <- Read_CellBender_h5_Mat(file_name = paste0(h5_dir, "/27461C2_27860C2_cellranger_count/27461C2_27860C2_cellranger_count_cellbender_output_file_filtered.h5"))

# 22. Process for 27598C5_27696C5
matrix_h5_27598C5_27696C5 <- Read_CellBender_h5_Mat(file_name = paste0(h5_dir, "/27598C5_27696C5_cellranger_count/27598C5_27696C5_cellranger_count_cellbender_output_file_filtered.h5"))

# 23. Process for 27598Dx_27696Dx
matrix_h5_27598Dx_27696Dx <- Read_CellBender_h5_Mat(file_name = paste0(h5_dir, "/27598Dx_27696Dx_cellranger_count/27598Dx_27696Dx_cellranger_count_cellbender_output_file_filtered.h5"))

# 24. Process for 27598Dx_27696Dx_stromal
matrix_h5_27598Dx_27696Dx_stromal <- Read_CellBender_h5_Mat(file_name = paste0(h5_dir, "/27598Dx_27696Dx_stromal_cellranger_count/27598Dx_27696Dx_stromal_cellranger_count_cellbender_output_file_filtered.h5"))

# 25. Process for 27598F1_26842F1
matrix_h5_27598F1_26842F1 <- Read_CellBender_h5_Mat(file_name = paste0(h5_dir, "/27598F1_26842F1_cellranger_count/27598F1_26842F1_cellranger_count_cellbender_output_file_filtered.h5"))

# 26. Process for 27792F1_26842F2
matrix_h5_27792F1_26842F2 <- Read_CellBender_h5_Mat(file_name = paste0(h5_dir, "/27792F1_26842F2_cellranger_count/27792F1_26842F2_cellranger_count_cellbender_output_file_filtered.h5"))

# 27. Process for 27860Dx_27598Re
matrix_h5_27860Dx_27598Re <- Read_CellBender_h5_Mat(file_name = paste0(h5_dir, "/27860Dx_27598Re_cellranger_count/27860Dx_27598Re_cellranger_count_cellbender_output_file_filtered.h5"))

# 28. Process for 27860Dx_27598Re_stromal
matrix_h5_27860Dx_27598Re_stromal <- Read_CellBender_h5_Mat(file_name = paste0(h5_dir, "/27860Dx_27598Re_stromal_cellranger_count/27860Dx_27598Re_stromal_cellranger_count_cellbender_output_file_filtered.h5"))

# 29. Process for 28481Dx_27792Re_CD34_sort
matrix_h5_28481Dx_27792Re_CD34_sort <- Read_CellBender_h5_Mat(file_name = paste0(h5_dir, "/28481Dx_27792Re_CD34_sort_cellranger_count/28481Dx_27792Re_CD34_sort_cellranger_count_cellbender_output_file_filtered.h5"))

# 30. Process for 28481Dx_27792Re
matrix_h5_28481Dx_27792Re <- Read_CellBender_h5_Mat(file_name = paste0(h5_dir, "/28481Dx_27792Re_cellranger_count/28481Dx_27792Re_cellranger_count_cellbender_output_file_filtered.h5"))

# 31. Process for 28481Dx_27792Re_stromal_sort
matrix_h5_28481Dx_27792Re_stromal_sort <- Read_CellBender_h5_Mat(file_name = paste0(h5_dir, "/28481Dx_27792Re_stromal_sort_cellranger_count/28481Dx_27792Re_stromal_sort_cellranger_count_cellbender_output_file_filtered.h5"))

# 32. Process for 28560C5_27696C2
matrix_h5_28560C5_27696C2 <- Read_CellBender_h5_Mat(file_name = paste0(h5_dir, "/28560C5_27696C2_cellranger_count/28560C5_27696C2_cellranger_count_cellbender_output_file_filtered.h5"))


# 33. Process for 28560Re_22041Re
matrix_h5_28560Re_22041Re <- Read_CellBender_h5_Mat(file_name = paste0(h5_dir, "/28560Re_22041Re_cellranger_count/28560Re_22041Re_stromal_cellranger_count_cellbender_output_file_filtered.h5"))


dir_cellranger_count <- "/home/clonevo-cgrasso/project/KMT2A/count_matrix"
list.files(dir_cellranger_count)


setwd("/home/clonevo-cgrasso/project/KMT2A/count_matrix/")
# Define the directories
# Define the directories
dirs <- list(
  "16373Dx_21764Dx" = "16373Dx_21764Dx",
  "16373F1_21764F1" = "16373F1_21764F1",
  "16373Re_21764F2" = "16373Re_21764F2",
  "16964F1_16503Dx" = "16964F1_16503Dx",
  "16964F2_28560Dx" = "16964F2_28560Dx",
  "21501Re_16964Dx" = "21501Re_16964Dx",
  "22041C5_28560C2" = "22041C5_28560C2",
  "22041Dx_17136C2" = "22041Dx_17136C2",
  "22876Dx_21501Dx" = "22876Dx_21501Dx",
  "22876F1_21501F1" = "22876F1_21501F1",
  "22876F2_21501F2" = "22876F2_21501F2",
  "27402F1_27461F2" = "27402F1_27461F2",
  "27598F1_26842F1" = "27598F1_26842F1",
  "27792F1_26842F2" = "27792F1_26842F2",
  "28560Re_22041Re" = "28560Re_22041Re",
  "16503D22_27343C2" = "16503D22_27343C2",
  "27402C5_27343C5" = "27402C5_27343C5",
  "27461C2_27860C2" = "27461C2_27860C2",
  "27598C5_27696C5" = "27598C5_27696C5",
  "28481Dx_27792Re" = "28481Dx_27792Re",
  "28560C5_27696C2" = "28560C5_27696C2",
  "23409Dx_17136Dx_PB" = "23409Dx_17136Dx_PB",
  "23409Dx_28560Re_CD34_sort" = "23409Dx_28560Re_CD34_sort",
  "26842C5_27860C4" = "26842C5_27860C4",
  "23409Dx_28560Re_stromal_sort" = "23409Dx_28560Re_stromal_sort",
  "27343Dx_26842Re" = "27343Dx_26842Re",
  "27343Dx_26842Re_stromal" = "27343Dx_26842Re_stromal",
  "27402Dx_27461Dx" = "27402Dx_27461Dx",
  "27402Dx_27461Dx_stromal" = "27402Dx_27461Dx_stromal",
  "27598Dx_27696Dx" = "27598Dx_27696Dx",
  "27598Dx_27696Dx_stromal" = "27598Dx_27696Dx_stromal",
  "27860Dx_27598Re" = "27860Dx_27598Re",
  "27860Dx_27598Re_stromal" = "27860Dx_27598Re_stromal",
  "28481Dx_27792Re_CD34_sort" = "28481Dx_27792Re_CD34_sort",
  "28481Dx_27792Re_stromal_sort" = "28481Dx_27792Re_stromal_sort",
  "28481C2_27792Dx" = "28481C2_27792Dx",
  
  # New libraries
  "28481Re_23409Re" = "28481Re_23409Re",
  "28481Re_23409Re_stromal" = "28481Re_23409Re_stromal",
  "22041D22_27792C4" = "22041D22_27792C4",
  "22041Dx_17136C2_stromal" = "22041Dx_17136C2_stromal",
  "22041C5_28560C2_stromal" = "22041C5_28560C2_stromal",
  "27792C4_22876C4_26842C4_27860C4_CD34" = "27792C4_22876C4_26842C4_27860C4_CD34_sort",
  "27792C4_22876C4_26842C4_27860C4_stromal" = "27792C4_22876C4_26842C4_27860C4_stromal"
)



# Load the data
data_list <- lapply(dirs, Read10X)

saveRDS(data_list, "/home/clonevo-cgrasso/project/KMT2A/r_obj/data_list_seurat_objects_KMT2A.rds")

data_list <- readRDS("/project/clonevo/Data/cgrasso/project/KMT2A/r_obj/data_list_seurat_objects_KMT2A.rds")

names(data_list)

# Assign to individual variables if needed
data_16373Dx_21764Dx <- data_list[["16373Dx_21764Dx"]]
data_16373F1_21764F1 <- data_list[["16373F1_21764F1"]]
data_16373Re_21764F2 <- data_list[["16373Re_21764F2"]]
data_16503D22_27343C2 <- data_list[["16503D22_27343C2"]]
data_16964F1_16503Dx <- data_list[["16964F1_16503Dx"]]
data_16964F2_28560Dx <- data_list[["16964F2_28560Dx"]]
data_21501Re_16964Dx <- data_list[["21501Re_16964Dx"]]
data_22041C5_28560C2 <- data_list[["22041C5_28560C2"]]
data_22876Dx_21501Dx <- data_list[["22876Dx_21501Dx"]]
data_22876F1_21501F1 <- data_list[["22876F1_21501F1"]]
data_22876F2_21501F2 <- data_list[["22876F2_21501F2"]]
data_23409Dx_17136Dx_PB <- data_list[["23409Dx_17136Dx_PB"]]
data_23409Dx_28560Re_CD34_sort <- data_list[["23409Dx_28560Re_CD34_sort"]]
data_23409Dx_28560Re_stromal_sort <- data_list[["23409Dx_28560Re_stromal_sort"]]
data_27343Dx_26842Re <- data_list[["27343Dx_26842Re"]]
data_27343Dx_26842Re_stromal <- data_list[["27343Dx_26842Re_stromal"]]
data_27402C5_27343C5 <- data_list[["27402C5_27343C5"]]
data_27402Dx_27461Dx <- data_list[["27402Dx_27461Dx"]]
data_27402Dx_27461Dx_stromal <- data_list[["27402Dx_27461Dx_stromal"]]
data_27402F1_27461F2 <- data_list[["27402F1_27461F2"]]
data_27461C2_27860C2 <- data_list[["27461C2_27860C2"]]
data_27598C5_27696C5 <- data_list[["27598C5_27696C5"]]
data_27598Dx_27696Dx <- data_list[["27598Dx_27696Dx"]]
data_27598Dx_27696Dx_stromal <- data_list[["27598Dx_27696Dx_stromal"]]
data_27598F1_26842F1 <- data_list[["27598F1_26842F1"]]
data_27792F1_26842F2 <- data_list[["27792F1_26842F2"]]
data_27860Dx_27598Re <- data_list[["27860Dx_27598Re"]]
data_27860Dx_27598Re_stromal <- data_list[["27860Dx_27598Re_stromal"]]
data_28481Dx_27792Re_CD34_sort <- data_list[["28481Dx_27792Re_CD34_sort"]]
data_28481Dx_27792Re <- data_list[["28481Dx_27792Re"]]
data_28481Dx_27792Re_stromal_sort <- data_list[["28481Dx_27792Re_stromal_sort"]]
data_28560C5_27696C2 <- data_list[["28560C5_27696C2"]]
data_28560Re_22041Re <- data_list[["28560Re_22041Re"]]
data_22041Dx_17136C2 <- data_list[["22041Dx_17136C2"]]
data_26842C5_27860C4 <- data_list[["26842C5_27860C4"]]
data_28481C2_27792Dx <- data_list[["28481C2_27792Dx"]]

# New libraries
data_28481Re_23409Re <- data_list[["28481Re_23409Re"]]
data_28481Re_23409Re_stromal <- data_list[["28481Re_23409Re_stromal"]]
data_22041D22_27792C4 <- data_list[["22041D22_27792C4"]]
data_22041Dx_17136C2_stromal <- data_list[["22041Dx_17136C2_stromal"]]
data_22041C5_28560C2_stromal <- data_list[["22041C5_28560C2_stromal"]]
data_27792C4_22876C4_26842C4_27860C4_CD34 <- data_list[["27792C4_22876C4_26842C4_27860C4_CD34"]]
data_27792C4_22876C4_26842C4_27860C4_stromal <- data_list[["27792C4_22876C4_26842C4_27860C4_stromal"]]

tsv_from_vireo <- "/project/clonevo/Data/cgrasso/project/KMT2A/vireo/tsv_from_vireo"

file_paths <- list(
  "16373Dx_21764Dx" = file.path(tsv_from_vireo, "16373Dx_21764Dx_donor_ids.tsv"),
  "16373F1_21764F1" = file.path(tsv_from_vireo, "16373F1_21764F1_donor_ids.tsv"),
  "16373Re_21764F2" = file.path(tsv_from_vireo, "16373Re_21764F2_donor_ids.tsv"),
  "16503D22_27343C2" = file.path(tsv_from_vireo, "16503D22_27343C2_donor_ids.tsv"),
  "16964F1_16503Dx" = file.path(tsv_from_vireo, "16964F1_16503Dx_donor_ids.tsv"),
  "16964F2_28560Dx" = file.path(tsv_from_vireo, "16964F2_28560Dx_donor_ids.tsv"),
  "21501Re_16964Dx" = file.path(tsv_from_vireo, "21501Re_16964Dx_donor_ids.tsv"),
  "22041C5_28560C2" = file.path(tsv_from_vireo, "22041C5_28560C2_donor_ids.tsv"),
  "22876Dx_21501Dx" = file.path(tsv_from_vireo, "22876Dx_21501Dx_donor_ids.tsv"),
  "22876F1_21501F1" = file.path(tsv_from_vireo, "22876F1_21501F1_donor_ids.tsv"),
  "22876F2_21501F2" = file.path(tsv_from_vireo, "22876F2_21501F2_donor_ids.tsv"),
  "23409Dx_17136Dx_PB" = file.path(tsv_from_vireo, "23409Dx_17136Dx_PB_donor_ids.tsv"),
  "23409Dx_28560Re_CD34_sort" = file.path(tsv_from_vireo, "23409Dx_28560Re_CD34_sort_donor_ids.tsv"),
  "23409Dx_28560Re_stromal_sort" = file.path(tsv_from_vireo, "23409Dx_28560Re_stromal_sort_donor_ids.tsv"),
  "27343Dx_26842Re" = file.path(tsv_from_vireo, "27343Dx_26842Re_donor_ids.tsv"),
  "27343Dx_26842Re_stromal" = file.path(tsv_from_vireo, "27343Dx_26842Re_stromal_donor_ids.tsv"),
  "27402C5_27343C5" = file.path(tsv_from_vireo, "27402C5_27343C5_donor_ids.tsv"),
  "27402Dx_27461Dx" = file.path(tsv_from_vireo, "27402Dx_27461Dx_donor_ids.tsv"),
  "27402Dx_27461Dx_stromal" = file.path(tsv_from_vireo, "27402Dx_27461Dx_stromal_donor_ids.tsv"),
  "27402F1_27461F2" = file.path(tsv_from_vireo, "27402F1_27461F2_donor_ids.tsv"),
  "27461C2_27860C2" = file.path(tsv_from_vireo, "27461C2_27860C2_donor_ids.tsv"),
  "27598C5_27696C5" = file.path(tsv_from_vireo, "27598C5_27696C5_donor_ids.tsv"),
  "27598Dx_27696Dx" = file.path(tsv_from_vireo, "27598Dx_27696Dx_donor_ids.tsv"),
  "27598Dx_27696Dx_stromal" = file.path(tsv_from_vireo, "27598Dx_27696Dx_stromal_donor_ids.tsv"),
  "27598F1_26842F1" = file.path(tsv_from_vireo, "27598F1_26842F1_donor_ids.tsv"),
  "27792F1_26842F2" = file.path(tsv_from_vireo, "27792F1_26842F2_donor_ids.tsv"),
  "27860Dx_27598Re" = file.path(tsv_from_vireo, "27860Dx_27598Re_donor_ids.tsv"),
  "27860Dx_27598Re_stromal" = file.path(tsv_from_vireo, "27860Dx_27598Re_stromal_donor_ids.tsv"),
  "28481Dx_27792Re_CD34_sort" = file.path(tsv_from_vireo, "28481Dx_27792Re_CD34_sort_donor_ids.tsv"),
  "28481Dx_27792Re" = file.path(tsv_from_vireo, "28481Dx_27792Re_donor_ids.tsv"),
  "28481Dx_27792Re_stromal_sort" = file.path(tsv_from_vireo, "28481Dx_27792Re_stromal_sort_donor_ids.tsv"),
  "28560C5_27696C2" = file.path(tsv_from_vireo, "28560C5_27696C2_donor_ids.tsv"),
  "28560Re_22041Re" = file.path(tsv_from_vireo, "28560Re_22041Re_donor_ids.tsv"),
  "22041Dx_17136C2" = file.path(tsv_from_vireo, "22041Dx_17136C2_donor_ids.tsv"),
  "26842C5_27860C4" = file.path(tsv_from_vireo, "26842C5_27860C4_donor_ids.tsv"),
  "28481C2_27792Dx" = file.path(tsv_from_vireo, "28481C2_27792Dx_donor_ids.tsv"),
  "28481Re_23409Re" = file.path(tsv_from_vireo, "28481Re_23409Re_donor_ids.tsv"),
  "28481Re_23409Re_stromal" = file.path(tsv_from_vireo, "28481Re_23409Re_stromal_donor_ids.tsv"),
  "22041D22_27792C4" = file.path(tsv_from_vireo, "22041D22_27792C4_donor_ids.tsv"),
  "22041Dx_17136C2_stromal" = file.path(tsv_from_vireo, "22041Dx_17136C2_stromal_donor_ids.tsv"),
  "22041C5_28560C2_stromal" = file.path(tsv_from_vireo, "22041C5_28560C2_stromal_donor_ids.tsv"),
  "27792C4_22876C4_26842C4_27860C4_CD34" = file.path(tsv_from_vireo, "27792C4_22876C4_26842C4_27860C4_CD34_donor_ids.tsv"),
  "27792C4_22876C4_26842C4_27860C4_stromal" = file.path(tsv_from_vireo, "27792C4_22876C4_26842C4_27860C4_stromal_donor_ids.tsv")
)
# Create a list to store donor IDs
donor_ids <- list()

# Loop through the file paths to read the donor IDs
for (name in names(file_paths)) {
  donor_ids[[name]] <- readr::read_tsv(file_paths[[name]])
}


names(donor_ids)


# Assign to individual variables if needed
donor_ids_16373Dx_21764Dx <- donor_ids[["16373Dx_21764Dx"]]
donor_ids_16373F1_21764F1 <- donor_ids[["16373F1_21764F1"]]
donor_ids_16373Re_21764F2 <- donor_ids[["16373Re_21764F2"]]
donor_ids_16503D22_27343C2 <- donor_ids[["16503D22_27343C2"]]
donor_ids_16964F1_16503Dx <- donor_ids[["16964F1_16503Dx"]]
donor_ids_16964F2_28560Dx <- donor_ids[["16964F2_28560Dx"]]
donor_ids_21501Re_16964Dx <- donor_ids[["21501Re_16964Dx"]]
donor_ids_22041C5_28560C2 <- donor_ids[["22041C5_28560C2"]]
donor_ids_22876Dx_21501Dx <- donor_ids[["22876Dx_21501Dx"]]
donor_ids_22876F1_21501F1 <- donor_ids[["22876F1_21501F1"]]
donor_ids_22876F2_21501F2 <- donor_ids[["22876F2_21501F2"]]
donor_ids_23409Dx_17136Dx_PB <- donor_ids[["23409Dx_17136Dx_PB"]]
donor_ids_23409Dx_28560Re_CD34_sort <- donor_ids[["23409Dx_28560Re_CD34_sort"]]
donor_ids_23409Dx_28560Re_stromal_sort <- donor_ids[["23409Dx_28560Re_stromal_sort"]]
donor_ids_27343Dx_26842Re <- donor_ids[["27343Dx_26842Re"]]
donor_ids_27343Dx_26842Re_stromal <- donor_ids[["27343Dx_26842Re_stromal"]]
donor_ids_27402C5_27343C5 <- donor_ids[["27402C5_27343C5"]]
donor_ids_27402Dx_27461Dx <- donor_ids[["27402Dx_27461Dx"]]
donor_ids_27402Dx_27461Dx_stromal <- donor_ids[["27402Dx_27461Dx_stromal"]]
donor_ids_27402F1_27461F2 <- donor_ids[["27402F1_27461F2"]]
donor_ids_27461C2_27860C2 <- donor_ids[["27461C2_27860C2"]]
donor_ids_27598C5_27696C5 <- donor_ids[["27598C5_27696C5"]]
donor_ids_27598Dx_27696Dx <- donor_ids[["27598Dx_27696Dx"]]
donor_ids_27598Dx_27696Dx_stromal <- donor_ids[["27598Dx_27696Dx_stromal"]]
donor_ids_27598F1_26842F1 <- donor_ids[["27598F1_26842F1"]]
donor_ids_27792F1_26842F2 <- donor_ids[["27792F1_26842F2"]]
donor_ids_27860Dx_27598Re <- donor_ids[["27860Dx_27598Re"]]
donor_ids_27860Dx_27598Re_stromal <- donor_ids[["27860Dx_27598Re_stromal"]]
donor_ids_28481Dx_27792Re_CD34_sort <- donor_ids[["28481Dx_27792Re_CD34_sort"]]
donor_ids_28481Dx_27792Re <- donor_ids[["28481Dx_27792Re"]]
donor_ids_28481Dx_27792Re_stromal_sort <- donor_ids[["28481Dx_27792Re_stromal_sort"]]
donor_ids_28560C5_27696C2 <- donor_ids[["28560C5_27696C2"]]
donor_ids_28560Re_22041Re <- donor_ids[["28560Re_22041Re"]]
donor_ids_22041Dx_17136C2 <- donor_ids[["22041Dx_17136C2"]]
donor_ids_26842C5_27860C4 <- donor_ids[["26842C5_27860C4"]]
donor_ids_28481C2_27792Dx <- donor_ids[["28481C2_27792Dx"]]
donor_ids_28481Re_23409Re <- donor_ids[["28481Re_23409Re"]]
donor_ids_28481Re_23409Re_stromal <- donor_ids[["28481Re_23409Re_stromal"]]
donor_ids_22041D22_27792C4 <- donor_ids[["22041D22_27792C4"]]
donor_ids_22041Dx_17136C2_stromal <- donor_ids[["22041Dx_17136C2_stromal"]]
donor_ids_22041C5_28560C2_stromal <- donor_ids[["22041C5_28560C2_stromal"]]
donor_ids_27792C4_22876C4_26842C4_27860C4_CD34 <- donor_ids[["27792C4_22876C4_26842C4_27860C4_CD34"]]
donor_ids_27792C4_22876C4_26842C4_27860C4_stromal <- donor_ids[["27792C4_22876C4_26842C4_27860C4_stromal"]]


# rename "donor1" with the other patient name
donor_ids_16373Dx_21764Dx <- donor_ids_16373Dx_21764Dx %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "16373Dx", donor_id))

donor_ids_16373F1_21764F1 <- donor_ids_16373F1_21764F1 %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "16373F1", donor_id))

donor_ids_16373Re_21764F2 <- donor_ids_16373Re_21764F2 %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "16373Re", donor_id))

donor_ids_16503D22_27343C2 <- donor_ids_16503D22_27343C2 %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "27343C2", donor_id))

donor_ids_16964F1_16503Dx <- donor_ids_16964F1_16503Dx %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "16964F1", donor_id))

donor_ids_16964F2_28560Dx <- donor_ids_16964F2_28560Dx %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "16964F2", donor_id))

#21501Re is not relapse, it is a C5
donor_ids_21501Re_16964Dx <- donor_ids_21501Re_16964Dx %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "21501C5", donor_id))

#check this one 

levels(as.factor(donor_ids_22041C5_28560C2$donor_id))

donor_ids_22041C5_28560C2 <- donor_ids_22041C5_28560C2 %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "28560C2", donor_id))

donor_ids_22876Dx_21501Dx <- donor_ids_22876Dx_21501Dx %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "21501Dx", donor_id))

donor_ids_22876F1_21501F1 <- donor_ids_22876F1_21501F1 %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "21501F1", donor_id))

donor_ids_22876F2_21501F2 <- donor_ids_22876F2_21501F2 %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "21501F2", donor_id))

donor_ids_23409Dx_17136Dx_PB <- donor_ids_23409Dx_17136Dx_PB %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "17136Dx", donor_id))

donor_ids_27343Dx_26842Re <- donor_ids_27343Dx_26842Re %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "26842Re", donor_id))

donor_ids_27402C5_27343C5 <- donor_ids_27402C5_27343C5 %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "27343C5", donor_id))

donor_ids_27402Dx_27461Dx <- donor_ids_27402Dx_27461Dx %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "27461Dx", donor_id))

donor_ids_27402F1_27461F2 <- donor_ids_27402F1_27461F2 %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "27461F2", donor_id))

donor_ids_27461C2_27860C2 <- donor_ids_27461C2_27860C2 %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "27461C2", donor_id))

donor_ids_27598C5_27696C5 <- donor_ids_27598C5_27696C5 %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "27598C5", donor_id))

donor_ids_27598Dx_27696Dx <- donor_ids_27598Dx_27696Dx %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "27696Dx", donor_id))

donor_ids_27598F1_26842F1 <- donor_ids_27598F1_26842F1 %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "26842F1", donor_id))

donor_ids_27792F1_26842F2 <- donor_ids_27792F1_26842F2 %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "26842F2", donor_id))

donor_ids_27860Dx_27598Re <- donor_ids_27860Dx_27598Re %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "27598Re", donor_id))

donor_ids_28481Dx_27792Re <- donor_ids_28481Dx_27792Re  %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "27792Re", donor_id))

donor_ids_28560C5_27696C2 <- donor_ids_28560C5_27696C2 %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "27696C2", donor_id))

donor_ids_28560Re_22041Re <- donor_ids_28560Re_22041Re %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "28560Re", donor_id))

donor_ids_23409Dx_28560Re_CD34_sort <- donor_ids_23409Dx_28560Re_CD34_sort %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "28560Re", donor_id))

donor_ids_23409Dx_28560Re_stromal_sort <- donor_ids_23409Dx_28560Re_stromal_sort %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "28560Re", donor_id))

donor_ids_27343Dx_26842Re_stromal <- donor_ids_27343Dx_26842Re_stromal %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "26842Re", donor_id))

donor_ids_27402Dx_27461Dx_stromal <- donor_ids_27402Dx_27461Dx_stromal %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "27461Dx", donor_id))

donor_ids_27598Dx_27696Dx_stromal <- donor_ids_27598Dx_27696Dx_stromal %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "27696Dx", donor_id))

donor_ids_27860Dx_27598Re_stromal <- donor_ids_27860Dx_27598Re_stromal %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "27598Re", donor_id))

donor_ids_28481Dx_27792Re_CD34_sort <- donor_ids_28481Dx_27792Re_CD34_sort %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "27792Re", donor_id))

donor_ids_28481Dx_27792Re_stromal_sort <- donor_ids_28481Dx_27792Re_stromal_sort %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "27792Re", donor_id))

donor_ids_22041Dx_17136C2 <- donor_ids_22041Dx_17136C2 %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "17136C2", donor_id))

donor_ids_26842C5_27860C4 <- donor_ids_26842C5_27860C4 %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "26842C5", donor_id))

donor_ids_28481C2_27792Dx <- donor_ids_28481C2_27792Dx %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "27792Dx", donor_id))

#new libraries

donor_ids_28481Re_23409Re <- donor_ids_28481Re_23409Re %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "28481Re", donor_id))

donor_ids_28481Re_23409Re_stromal <- donor_ids_28481Re_23409Re_stromal %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "28481Re", donor_id))

donor_ids_22041D22_27792C4 <- donor_ids_22041D22_27792C4 %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "27792C4", donor_id))

donor_ids_22041Dx_17136C2_stromal <- donor_ids_22041Dx_17136C2_stromal %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "17136C2", donor_id))

donor_ids_22041C5_28560C2_stromal <- donor_ids_22041C5_28560C2_stromal %>%
  mutate(donor_id = ifelse(donor_id == "donor1", "28560C2", donor_id))

donor_ids_27792C4_22876C4_26842C4_27860C4_CD34 <- donor_ids_27792C4_22876C4_26842C4_27860C4_CD34 %>%
  mutate(donor_id = ifelse(donor_id == "donor3", "26842C4", donor_id))

donor_ids_27792C4_22876C4_26842C4_27860C4_stromal <- donor_ids_27792C4_22876C4_26842C4_27860C4_stromal %>%
  mutate(donor_id = ifelse(donor_id == "donor3", "26842C4", donor_id))



# Initialize an empty list
donor_ids_list <- list()

# List of datasets to include
donor_datasets <- list(
  donor_ids_16373Dx_21764Dx,
  donor_ids_16373F1_21764F1,
  donor_ids_16373Re_21764F2,
  donor_ids_16503D22_27343C2,
  donor_ids_16964F1_16503Dx,
  donor_ids_16964F2_28560Dx,
  donor_ids_21501Re_16964Dx,
  donor_ids_22041C5_28560C2,
  donor_ids_22876Dx_21501Dx,
  donor_ids_22876F1_21501F1,
  donor_ids_22876F2_21501F2,
  donor_ids_23409Dx_17136Dx_PB,
  donor_ids_23409Dx_28560Re_CD34_sort,
  donor_ids_23409Dx_28560Re_stromal_sort,
  donor_ids_27343Dx_26842Re,
  donor_ids_27343Dx_26842Re_stromal,
  donor_ids_27402C5_27343C5,
  donor_ids_27402Dx_27461Dx,
  donor_ids_27402Dx_27461Dx_stromal,
  donor_ids_27402F1_27461F2,
  donor_ids_27461C2_27860C2,
  donor_ids_27598C5_27696C5,
  donor_ids_27598Dx_27696Dx,
  donor_ids_27598Dx_27696Dx_stromal,
  donor_ids_27598F1_26842F1,
  donor_ids_27792F1_26842F2,
  donor_ids_27860Dx_27598Re,
  donor_ids_27860Dx_27598Re_stromal,
  donor_ids_28481Dx_27792Re_CD34_sort,
  donor_ids_28481Dx_27792Re,
  donor_ids_28481Dx_27792Re_stromal_sort,
  donor_ids_28560C5_27696C2,
  donor_ids_28560Re_22041Re,
  donor_ids_22041Dx_17136C2,
  donor_ids_26842C5_27860C4,
  donor_ids_28481C2_27792Dx,
  
  # New additions
  donor_ids_28481Re_23409Re,
  donor_ids_28481Re_23409Re_stromal,
  donor_ids_22041D22_27792C4,
  donor_ids_22041Dx_17136C2_stromal,
  donor_ids_22041C5_28560C2_stromal,
  donor_ids_27792C4_22876C4_26842C4_27860C4_CD34,
  donor_ids_27792C4_22876C4_26842C4_27860C4_stromal
)

# Append each dataset to the list
for (i in seq_along(donor_datasets)) {
  donor_ids_list[[i]] <- donor_datasets[[i]]
}


# Name the list elements for clarity
names(donor_ids_list) <- c(
  "donor_ids_16373Dx_21764Dx",
  "donor_ids_16373F1_21764F1",
  "donor_ids_16373Re_21764F2",
  "donor_ids_16503D22_27343C2",
  "donor_ids_16964F1_16503Dx",
  "donor_ids_16964F2_28560Dx",
  "donor_ids_21501Re_16964Dx",
  "donor_ids_22041C5_28560C2",
  "donor_ids_22876Dx_21501Dx",
  "donor_ids_22876F1_21501F1",
  "donor_ids_22876F2_21501F2",
  "donor_ids_23409Dx_17136Dx_PB",
  "donor_ids_23409Dx_28560Re_CD34_sort",
  "donor_ids_23409Dx_28560Re_stromal_sort",
  "donor_ids_27343Dx_26842Re",
  "donor_ids_27343Dx_26842Re_stromal",
  "donor_ids_27402C5_27343C5",
  "donor_ids_27402Dx_27461Dx",
  "donor_ids_27402Dx_27461Dx_stromal",
  "donor_ids_27402F1_27461F2",
  "donor_ids_27461C2_27860C2",
  "donor_ids_27598C5_27696C5",
  "donor_ids_27598Dx_27696Dx",
  "donor_ids_27598Dx_27696Dx_stromal",
  "donor_ids_27598F1_26842F1",
  "donor_ids_27792F1_26842F2",
  "donor_ids_27860Dx_27598Re",
  "donor_ids_27860Dx_27598Re_stromal",
  "donor_ids_28481Dx_27792Re_CD34_sort",
  "donor_ids_28481Dx_27792Re",
  "donor_ids_28481Dx_27792Re_stromal_sort",
  "donor_ids_28560C5_27696C2",
  "donor_ids_28560Re_22041Re",
  "donor_ids_22041Dx_17136C2",
  "donor_ids_26842C5_27860C4",
  "donor_ids_28481C2_27792Dx",
  
  # New additions
  "donor_ids_28481Re_23409Re",
  "donor_ids_28481Re_23409Re_stromal",
  "donor_ids_22041D22_27792C4",
  "donor_ids_22041Dx_17136C2_stromal",
  "donor_ids_22041C5_28560C2_stromal",
  "donor_ids_27792C4_22876C4_26842C4_27860C4_CD34",
  "donor_ids_27792C4_22876C4_26842C4_27860C4_stromal"
)

# Save the full list
saveRDS(donor_ids_list, "/home/clonevo-cgrasso/project/KMT2A/r_obj/donor_ids_list_KMT2A.rds")


process_data <- function(data_name, donor_ids_name, sample_id) {
  data <- get(data_name)
  donor_ids <- get(donor_ids_name)
  
  # Prefix cell barcodes to match merged cell names
  donor_ids$cell <- paste0(sample_id, "_", donor_ids$cell)
  donor_ids <- column_to_rownames(donor_ids, "cell")
  
  seurat_obj <- CreateSeuratObject(
    counts = data,
    min.cells = 0,
    min.features = 0
  )
  
  # Prefix cell names in Seurat object
  seurat_obj <- RenameCells(seurat_obj, new.names = paste0(sample_id, "_", colnames(seurat_obj)))
  
  # Assign donor_id
  donor_ids_filtered <- donor_ids[rownames(seurat_obj@meta.data), , drop = FALSE]
  seurat_obj@meta.data$donor_id <- donor_ids_filtered$donor_id
  
  return(seurat_obj)
}


dual_seurat_16373Dx_21764Dx <- process_data("data_16373Dx_21764Dx", "donor_ids_16373Dx_21764Dx", "16373Dx_21764Dx")
saveRDS(dual_seurat_16373Dx_21764Dx, "/project/clonevo/Data/cgrasso/project/KMT2A/r_obj/dual_seurat_16373Dx_21764Dx.rds")

dual_seurat_16373F1_21764F1 <- process_data("data_16373F1_21764F1", "donor_ids_16373F1_21764F1", "16373F1_21764F1")

dual_seurat_16373Re_21764F2 <- process_data("data_16373Re_21764F2", "donor_ids_16373Re_21764F2", "16373Re_21764F2")
saveRDS(dual_seurat_16373Re_21764F2, "/project/clonevo/Data/cgrasso/project/KMT2A/r_obj/dual_seurat_16373Re_21764F2.rds")


dual_seurat_16503D22_27343C2 <- process_data("data_16503D22_27343C2", "donor_ids_16503D22_27343C2", "16503D22_27343C2")
dual_seurat_16964F1_16503Dx <- process_data("data_16964F1_16503Dx", "donor_ids_16964F1_16503Dx", "16964F1_16503Dx")
dual_seurat_16964F2_28560Dx <- process_data("data_16964F2_28560Dx", "donor_ids_16964F2_28560Dx", "16964F2_28560Dx")
dual_seurat_21501Re_16964Dx <- process_data("data_21501Re_16964Dx", "donor_ids_21501Re_16964Dx", "21501Re_16964Dx")
dual_seurat_22041C5_28560C2 <- process_data("data_22041C5_28560C2", "donor_ids_22041C5_28560C2", "22041C5_28560C2")
dual_seurat_22876Dx_21501Dx <- process_data("data_22876Dx_21501Dx", "donor_ids_22876Dx_21501Dx", "22876Dx_21501Dx")
dual_seurat_22876F1_21501F1 <- process_data("data_22876F1_21501F1", "donor_ids_22876F1_21501F1", "22876F1_21501F1")
dual_seurat_22876F2_21501F2 <- process_data("data_22876F2_21501F2", "donor_ids_22876F2_21501F2", "22876F2_21501F2")

dual_seurat_23409Dx_17136Dx_PB <- process_data("data_23409Dx_17136Dx_PB", "donor_ids_23409Dx_17136Dx_PB", "23409Dx_17136Dx_PB")
saveRDS(dual_seurat_23409Dx_17136Dx_PB, "/project/clonevo/Data/cgrasso/project/KMT2A/r_obj/dual_seurat_23409Dx_17136Dx_PB.rds")


dual_seurat_23409Dx_28560Re_CD34_sort <- process_data("data_23409Dx_28560Re_CD34_sort", "donor_ids_23409Dx_28560Re_CD34_sort", "23409Dx_28560Re_CD34_sort")
dual_seurat_23409Dx_28560Re_stromal_sort <- process_data("data_23409Dx_28560Re_stromal_sort", "donor_ids_23409Dx_28560Re_stromal_sort", "23409Dx_28560Re_stromal_sort")
dual_seurat_27343Dx_26842Re <- process_data("data_27343Dx_26842Re", "donor_ids_27343Dx_26842Re", "27343Dx_26842Re")
dual_seurat_27343Dx_26842Re_stromal <- process_data("data_27343Dx_26842Re_stromal", "donor_ids_27343Dx_26842Re_stromal", "27343Dx_26842Re_stromal")
dual_seurat_27402C5_27343C5 <- process_data("data_27402C5_27343C5", "donor_ids_27402C5_27343C5", "27402C5_27343C5")
dual_seurat_27402Dx_27461Dx <- process_data("data_27402Dx_27461Dx", "donor_ids_27402Dx_27461Dx", "27402Dx_27461Dx")
dual_seurat_27402Dx_27461Dx_stromal <- process_data("data_27402Dx_27461Dx_stromal", "donor_ids_27402Dx_27461Dx_stromal", "27402Dx_27461Dx_stromal")
dual_seurat_27402F1_27461F2 <- process_data("data_27402F1_27461F2", "donor_ids_27402F1_27461F2", "27402F1_27461F2")
dual_seurat_27461C2_27860C2 <- process_data("data_27461C2_27860C2", "donor_ids_27461C2_27860C2", "27461C2_27860C2")
dual_seurat_27598C5_27696C5 <- process_data("data_27598C5_27696C5", "donor_ids_27598C5_27696C5", "27598C5_27696C5")
dual_seurat_27598Dx_27696Dx <- process_data("data_27598Dx_27696Dx", "donor_ids_27598Dx_27696Dx", "27598Dx_27696Dx")
dual_seurat_27598Dx_27696Dx_stromal <- process_data("data_27598Dx_27696Dx_stromal", "donor_ids_27598Dx_27696Dx_stromal", "27598Dx_27696Dx_stromal")
dual_seurat_27598F1_26842F1 <- process_data("data_27598F1_26842F1", "donor_ids_27598F1_26842F1", "27598F1_26842F1")
dual_seurat_27792F1_26842F2 <- process_data("data_27792F1_26842F2", "donor_ids_27792F1_26842F2", "27792F1_26842F2")
dual_seurat_27860Dx_27598Re <- process_data("data_27860Dx_27598Re", "donor_ids_27860Dx_27598Re", "27860Dx_27598Re")
dual_seurat_27860Dx_27598Re_stromal <- process_data("data_27860Dx_27598Re_stromal", "donor_ids_27860Dx_27598Re_stromal", "27860Dx_27598Re_stromal")
dual_seurat_28481Dx_27792Re <- process_data("data_28481Dx_27792Re", "donor_ids_28481Dx_27792Re", "28481Dx_27792Re")
dual_seurat_28481Dx_27792Re_CD34_sort <- process_data("data_28481Dx_27792Re_CD34_sort", "donor_ids_28481Dx_27792Re_CD34_sort", "28481Dx_27792Re_CD34_sort")
dual_seurat_28481Dx_27792Re_stromal_sort <- process_data("data_28481Dx_27792Re_stromal_sort", "donor_ids_28481Dx_27792Re_stromal_sort", "28481Dx_27792Re_stromal_sort")
dual_seurat_28560C5_27696C2 <- process_data("data_28560C5_27696C2", "donor_ids_28560C5_27696C2", "28560C5_27696C2")
dual_seurat_28560Re_22041Re <- process_data("data_28560Re_22041Re", "donor_ids_28560Re_22041Re", "28560Re_22041Re")
dual_seurat_22041Dx_17136C2 <- process_data("data_22041Dx_17136C2", "donor_ids_22041Dx_17136C2", "22041Dx_17136C2")

saveRDS(dual_seurat_22041Dx_17136C2, "/project/clonevo/Data/cgrasso/project/KMT2A/r_obj/dual_seurat_22041Dx_17136C2.rds")


dual_seurat_26842C5_27860C4 <- process_data("data_26842C5_27860C4", "donor_ids_26842C5_27860C4", "26842C5_27860C4")
dual_seurat_28481C2_27792Dx <- process_data("data_28481C2_27792Dx", "donor_ids_28481C2_27792Dx", "28481C2_27792Dx")

dual_seurat_28481Re_23409Re <- process_data("data_28481Re_23409Re", "donor_ids_28481Re_23409Re", "28481Re_23409Re")
dual_seurat_28481Re_23409Re_stromal <- process_data("data_28481Re_23409Re_stromal", "donor_ids_28481Re_23409Re_stromal", "28481Re_23409Re_stromal")
dual_seurat_22041D22_27792C4 <- process_data("data_22041D22_27792C4", "donor_ids_22041D22_27792C4", "22041D22_27792C4")
dual_seurat_22041Dx_17136C2_stromal <- process_data("data_22041Dx_17136C2_stromal", "donor_ids_22041Dx_17136C2_stromal", "22041Dx_17136C2_stromal")
dual_seurat_22041C5_28560C2_stromal <- process_data("data_22041C5_28560C2_stromal", "donor_ids_22041C5_28560C2_stromal", "22041C5_28560C2_stromal")
dual_seurat_27792C4_22876C4_26842C4_27860C4_CD34 <- process_data("data_27792C4_22876C4_26842C4_27860C4_CD34", "donor_ids_27792C4_22876C4_26842C4_27860C4_CD34", "27792C4_22876C4_26842C4_27860C4_CD34")
dual_seurat_27792C4_22876C4_26842C4_27860C4_stromal <- process_data("data_27792C4_22876C4_26842C4_27860C4_stromal", "donor_ids_27792C4_22876C4_26842C4_27860C4_stromal", "27792C4_22876C4_26842C4_27860C4_stromal")


# Step 1: Merge the first two Seurat objects with cell ID labels

merged_seurat <- merge(
  dual_seurat_16373Dx_21764Dx, 
  y = list(
    dual_seurat_16373F1_21764F1,
    dual_seurat_16373Re_21764F2,
    dual_seurat_16503D22_27343C2,
    dual_seurat_16964F1_16503Dx,
    dual_seurat_16964F2_28560Dx,
    dual_seurat_21501Re_16964Dx,
    dual_seurat_22041C5_28560C2,
    dual_seurat_22876Dx_21501Dx,
    dual_seurat_22876F1_21501F1,
    dual_seurat_22876F2_21501F2,
    dual_seurat_23409Dx_17136Dx_PB,
    dual_seurat_23409Dx_28560Re_CD34_sort,
    dual_seurat_23409Dx_28560Re_stromal_sort,
    dual_seurat_27343Dx_26842Re,
    dual_seurat_27343Dx_26842Re_stromal,
    dual_seurat_27402C5_27343C5,
    dual_seurat_27402Dx_27461Dx,
    dual_seurat_27402Dx_27461Dx_stromal,
    dual_seurat_27402F1_27461F2,
    dual_seurat_27461C2_27860C2,
    dual_seurat_27598C5_27696C5,
    dual_seurat_27598Dx_27696Dx,
    dual_seurat_27598Dx_27696Dx_stromal,
    dual_seurat_27598F1_26842F1,
    dual_seurat_27792F1_26842F2,
    dual_seurat_27860Dx_27598Re,
    dual_seurat_27860Dx_27598Re_stromal,
    dual_seurat_28481Dx_27792Re_CD34_sort,
    dual_seurat_28481Dx_27792Re,
    dual_seurat_28481Dx_27792Re_stromal_sort,
    dual_seurat_28560C5_27696C2,
    dual_seurat_28560Re_22041Re,
    dual_seurat_22041Dx_17136C2,
    dual_seurat_26842C5_27860C4,
    dual_seurat_28481C2_27792Dx,
    dual_seurat_28481Re_23409Re,
    dual_seurat_28481Re_23409Re_stromal, 
    dual_seurat_22041D22_27792C4,
    dual_seurat_22041Dx_17136C2_stromal,
    dual_seurat_22041C5_28560C2_stromal,
    dual_seurat_27792C4_22876C4_26842C4_27860C4_CD34,
    dual_seurat_27792C4_22876C4_26842C4_27860C4_stromal
     ),
  add.cell.ids = c(
    "16373Dx_21764Dx",
    "16373F1_21764F1",
    "16373Re_21764F2",
    "16503D22_27343C2",
    "16964F1_16503Dx",
    "16964F2_28560Dx",
    "21501Re_16964Dx",
    "22041C5_28560C2",
    "22876Dx_21501Dx",
    "22876F1_21501F1",
    "22876F2_21501F2",
    "23409Dx_17136Dx_PB",
    "23409Dx_28560Re_CD34_sort",
    "23409Dx_28560Re_stromal_sort",
    "27343Dx_26842Re",
    "27343Dx_26842Re_stromal",
    "27402C5_27343C5",
    "27402Dx_27461Dx",
    "27402Dx_27461Dx_stromal",
    "27402F1_27461F2",
    "27461C2_27860C2",
    "27598C5_27696C5",
    "27598Dx_27696Dx",
    "27598Dx_27696Dx_stromal",
    "27598F1_26842F1",
    "27792F1_26842F2",
    "27860Dx_27598Re",
    "27860Dx_27598Re_stromal",
    "28481Dx_27792Re_CD34_sort",
    "28481Dx_27792Re",
    "28481Dx_27792Re_stromal_sort",
    "28560C5_27696C2",
    "28560Re_22041Re",
    "22041Dx_17136C2",
    "26842C5_27860C4",
    "28481C2_27792Dx",
    "28481Re_23409Re",
    "28481Re_23409Re_stromal",
    "22041D22_27792C4",
    "22041Dx_17136C2_stromal",
    "22041C5_28560C2_stromal",
    "27792C4_22876C4_26842C4_27860C4_CD34",
    "27792C4_22876C4_26842C4_27860C4_stromal"
  )
)



# Collapse all layers in the RNA assay into one
merged_seurat <- JoinLayers(merged_seurat, assay = "RNA")

# total UMIs per cell
merged_seurat$nCount_RNA <- Matrix::colSums(GetAssayData(merged_seurat, assay = "RNA", layer = "counts"))

# number of detected genes per cell
merged_seurat$nFeature_RNA <- Matrix::colSums(GetAssayData(merged_seurat, assay = "RNA", layer = "counts") > 0)

# percent mitochondrial
merged_seurat$percent.mt <- PercentageFeatureSet(merged_seurat, pattern = "^MT-", assay = "RNA")



saveRDS(merged_seurat, "/home/clonevo-cgrasso/project/KMT2A/r_obj/gene_expression/all_libs_merged_seurat.rds")

merged_seurat <- readRDS("/home/clonevo-cgrasso/project/KMT2A/r_obj/gene_expression/all_libs_merged_seurat.rds")


table(seurat_21764@meta.data$donor_id)

#add patients 22041DX and 23409Re from the 21 pairs while we process the samples
seurat_21_pairs <- readRDS("/home/clonevo-cgrasso/project/KMT2A/r_obj/seurat21pair.rds")

#seurat <- readRDS("/home/clonevo-cgrasso/project/KMT2A/r_obj/gene_expression/all_libs_merged_seurat_h5_count_21pairsample.rds")

seurat <- readRDS("/home/clonevo-cgrasso/project/KMT2A/r_obj/gene_expression/all_libs_merged_seurat.rds")


seurat@meta.data$cell_barcode <- rownames(seurat@meta.data)

seurat@meta.data$sorted <- ifelse(grepl('_sort|_CD34|_stromal', seurat@meta.data$cell_barcode), "yes", "no")

seurat@meta.data$CD34sort <- ifelse(grepl('_CD34', seurat@meta.data$cell_barcode), "yes", "no")


# Create donor_id_TP
seurat@meta.data <- seurat@meta.data %>%
  mutate(
    donor_id_TP = donor_id %>%
      # Extract patient ID (numbers)
      str_extract("^[0-9]+") %>%
      paste0(
        case_when(
          str_detect(donor_id, "Dx")  ~ "Dx",
          str_detect(donor_id, "Re")  ~ "Re",
          str_detect(donor_id, "F1|C2|C4|D22") ~ "F1",
          str_detect(donor_id, "F2|C5") ~ "F2",
          TRUE ~ NA_character_
        )
      )
  )


# Create time_point
seurat@meta.data <- seurat@meta.data %>%
  mutate(
    time_point = case_when(
      str_detect(donor_id, "Dx") ~ "Dx",
      str_detect(donor_id, "Re") ~ "Re",
      str_detect(donor_id, "F1|C2|C4|D22") ~ "F1",
      str_detect(donor_id, "F2|C5") ~ "F2",
      TRUE ~ NA_character_
    )
  )

seurat@meta.data$time_point <- factor(
  seurat@meta.data$time_point,
  levels = c("Dx", "F1", "F2", "Re")
)




seurat@meta.data$outcome <- NULL


# Define lookup table
outcome_map <- tibble(
  patient_id = c(
    "16503","22876","21501","16964","21764","17136","27343","27402","27461","27696","27860",
    "16373","28560","23409","22041","27598","27792","28481","26842"
  ),
  outcome = c(
    rep("ccr", 11),
    rep("relapse", 8)
  )
)

# Add outcome column
seurat@meta.data <- seurat@meta.data %>%
  mutate(patient_id = str_extract(donor_id, "^[0-9]+")) %>%
  left_join(outcome_map, by = "patient_id")




seurat <- readRDS("/project/clonevo/Data/cgrasso/project/KMT2A/r_obj/gene_expression/seurat_filtered_demoInfo.rds")

#check for columns with NAs




table(seurat@meta.data$outcome)

colnames(seurat@meta.data)

# Initialize an empty vector to store column names
columns_with_na <- c()

# Loop over the column names of the Seurat metadata
for (i in colnames(seurat@meta.data)) {
  # Check if there are any NA values in the current column
  if (any(is.na(seurat@meta.data[[i]]))) {
    # Append the column name to the vector if NA values are found
    columns_with_na <- append(columns_with_na, i)
  }
}

# columns_with_na will now contain the names of the columns that have NA values
