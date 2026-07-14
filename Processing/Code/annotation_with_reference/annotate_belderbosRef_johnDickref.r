


library(Seurat)
library(dplyr)

#load bone marrow reference belderbos group
belderbos <- readRDS("/home/clonevo-cgrasso/project/KMT2A/r_obj/20241115_Belderbos_Annotated_BM_map.RDS")

#load bone marrow reference JohnDick https://aacrjournals.org/bloodcancerdiscov/article/6/4/307/763153/Single-cell-Transcriptional-Atlas-of-Human
ReferenceSeuratObj <- readRDS("/home/clonevo-cgrasso/project/KMT2A/JohnDickReference/0_Reference_atlas_setup/BoneMarrowMap_Annotated_Dataset.rds")

colnames(ReferenceSeuratObj@meta.data)

ReferenceSeuratObj@meta.data <- ReferenceSeuratObj@meta.data %>%
  mutate(
    celltype_condensated = case_when(
      # 🔹 Myeloid lineage
      CellType %in% c("CD14 Mono", "CD16 Mono") ~ "Monocyte",
      CellType %in% c("Early ProMono", "Late ProMono") ~ "ProMonocyte",
      CellType %in% c("GMP-Neut", "Early GMP", "GMP-Cycle", "GMP-Mono", "Cycling Progenitor") ~ "GMP",
      CellType %in% c("HSC") ~ "HSPC",
      CellType %in% c("LMPP") ~ "LMPP",
      CellType %in% c("MLP", "MLP-II") ~ "MLP",
      CellType %in% c("MPP-MyLy", "MPP-MkEry") ~ "MPP",
      CellType %in% c("cDC1", "cDC2") ~ "Conventional DC",
      CellType %in% c("pDC") ~ "Plasmacytoid DC",
      CellType %in% c("Pre-cDC", "Pre-pDC", "Pre-pDC Cycling") ~ "Progenitor DC",
      CellType %in% c("ASDC") ~ "ASDC",
      
      # 🔹 Erythroid / Megakaryocytic lineage
      CellType %in% c(
        "BFU-E", "CFU-E", "Pro-Erythroblast", "Basophilic Erythroblast",
        "Polychromatic Erythroblast", "Orthochromatic Erythroblast"
      ) ~ "Erythroid",
      CellType %in% c("Megakaryocyte", "Megakaryocyte Precursor", "MEP") ~ "Megakaryocyte",
      
      # 🔹 B cell lineage
      CellType %in% c("Pre-ProB", "Pro-B VDJ", "Pro-B Cycling") ~ "Pro-B",
      CellType %in% c("Immature B", "Small Pre-B", "Large Pre-B") ~ "Pre-B",
      CellType %in% c("Mature B") ~ "Mature B",
      CellType %in% c("Plasma Cell") ~ "Plasma Cell",
      
      # 🔹 T cell lineage
      CellType %in% c(
        "CD4 Naive", "CD4 Central Memory", "CD4 Effector Memory", "CD4 Regulatory"
      ) ~ "CD4 T",
      CellType %in% c(
        "CD8 Naive", "CD8 Central Memory", "CD8 Effector Memory 1",
        "CD8 Effector Memory 2", "CD8 Tissue Resident Memory"
      ) ~ "CD8 T",
      CellType %in% c("T Proliferating") ~ "T Proliferating",
      
      # 🔹 NK lineage
      CellType %in% c("NK", "NK CD56high", "NK Proliferating") ~ "NK",
      
      # 🔹 Other progenitors
      CellType %in% c("CLP") ~ "Lymphoid Progenitor",
      CellType %in% c("EoBasoMast Precursor") ~ "Eosinophil/Basophil/Mast Progenitor",
      
      # 🔹 Stromal / other
      CellType %in% c("Stromal") ~ "Stromal",
      
      TRUE ~ "Other"
    )
  )



DimPlot(ReferenceSeuratObj, reduction = 'umap', group.by = "celltype_condensated", 
        raster=FALSE, label=TRUE, label.size = 4) + NoAxes()


#annotate with JohnDickReference
#https://aacrjournals.org/bloodcancerdiscov/article/6/4/307/763153/Single-cell-Transcriptional-Atlas-of-Human
anchors <- FindTransferAnchors(reference = ReferenceSeuratObj, query= belderbos, dims = 1:30, reference.reduction = "pca", normalization.method = "LogNormalize", reference.assay = "RNA")
predictions <- TransferData(anchorset = anchors, refdata = ReferenceSeuratObj$"CellType", dims = 1:30)
belderbos <- AddMetaData(belderbos, metadata = predictions)



colnames(belderbos@meta.data)

"predicted.id"

colnames(belderbos@meta.data)[117] <- "celltype_condensated"

colnames(belderbos@meta.data)[143] <- "CellType"


DimPlot(belderbos, reduction = "wnn.umap", group.by = "celltype_condensated", 
        raster=FALSE, label=TRUE, label.size = 4) + NoAxes()



DimPlot(object = belderbos, reduction = "wnn.umap",raster = FALSE,  
        label.size = 10, repel = TRUE,   pt.size = 1, label=T) 



belderbos@meta.data <- belderbos@meta.data %>%
  mutate(
    johndick_belderbos_celltype_condensated = case_when(
      # 🔹 Myeloid lineage
      CellType %in% c("CD14 Mono", "CD16 Mono") ~ "Monocyte",
      CellType %in% c("GMP-Neut", "GMP-Cycle", "GMP-Mono", "Cycling Progenitor") ~ "GMP",
      CellType %in% c("Early ProMono", "Late ProMono") ~ "ProMono",
      CellType %in% c("Early GMP") ~ "Early GMP",
      CellType %in% c("HSC") ~ "HSPC",
      CellType %in% c("LMPP") ~ "LMPP",
      CellType %in% c("MLP", "MLP-II") ~ "MLP",
      CellType %in% c("MPP-MyLy", "MPP-MkEry") ~ "MPP",
      CellType %in% c("cDC1", "cDC2") ~ "Conventional DC",
      CellType %in% c("pDC") ~ "Plasmacytoid DC",
      CellType %in% c("Pre-cDC", "Pre-pDC", "Pre-pDC Cycling") ~ "Progenitor DC",
      CellType %in% c("ASDC") ~ "ASDC",
      
      # 🔹 Erythroid / Megakaryocytic lineage
      CellType %in% c(
        "BFU-E", "CFU-E", "Pro-Erythroblast", "Basophilic Erythroblast",
        "Polychromatic Erythroblast", "Orthochromatic Erythroblast"
      ) ~ "Erythroid",
      CellType %in% c("Megakaryocyte", "Megakaryocyte Precursor", "MEP") ~ "Megakaryocyte",
      
      # 🔹 B cell lineage
      CellType %in% c("Pre-ProB", "Pro-B VDJ", "Pro-B Cycling", "Immature B", "Small Pre-B", "Large Pre-B") ~ "Pro-B",
      CellType %in% c("Mature B") ~ "Mature B",
      CellType %in% c("Plasma Cell") ~ "Plasma Cell",
      
      # 🔹 T cell lineage
      CellType %in% c(
        "CD4 Naive", "CD4 Central Memory", "CD4 Effector Memory", "CD4 Regulatory"
      ) ~ "CD4 T",
      CellType %in% c(
        "CD8 Naive", "CD8 Central Memory", "CD8 Effector Memory 1",
        "CD8 Effector Memory 2", "CD8 Tissue Resident Memory"
      ) ~ "CD8 T",
      CellType %in% c("T Proliferating") ~ "T Proliferating",
      
      # 🔹 NK lineage
      CellType %in% c("NK", "NK CD56high", "NK Proliferating") ~ "NK",
      
      # 🔹 Other progenitors
      CellType %in% c("CLP") ~ "Lymphoid Progenitor",
      CellType %in% c("EoBasoMast Precursor") ~ "Eosinophil/Basophil/Mast Progenitor",
      
      # 🔹 Stromal / other
      CellType %in% c("Stromal") ~ "Stromal",
      
      TRUE ~ "Other"
    )
  )



belderbos@meta.data$johndick_belderbos_celltype_condensated <- factor(
  belderbos@meta.data$johndick_belderbos_celltype_condensated,
  levels = c(
    # Stem / progenitors
    "HSPC", "MPP", "LMPP", "MLP", "Lymphoid Progenitor",
    
    # Myeloid
    "Early GMP", "GMP", "ProMono", "Monocyte",
    
    # DCs
    "ASDC", "Progenitor DC", "Conventional DC", "Plasmacytoid DC",
    
    # Erythro / Mega
    "Erythroid", "Megakaryocyte",
    
    # B lineage
    "Pro-B", "Mature B", "Plasma Cell",
    
    # T / NK
    "CD4 T", "CD8 T", "T Proliferating", "NK",
    
    # Other
    "Eosinophil/Basophil/Mast Progenitor",
    "Stromal",
    "Other"
  )
)


#load bone marrow reference belderbos group
saveRDS(belderbos, "/home/clonevo-cgrasso/project/KMT2A/r_obj/20241115_Belderbos_Annotated_BM_map_JohnDick.RDS")


#load bone marrow reference belderbos group
belderbos <- readRDS("/home/clonevo-cgrasso/project/KMT2A/r_obj/20241115_Belderbos_Annotated_BM_map_JohnDick.RDS")
