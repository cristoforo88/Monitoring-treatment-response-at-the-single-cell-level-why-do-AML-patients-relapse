library(Seurat)
library(dplyr)
library(stringr)
library(ggplot2)
source("/home/clonevo-cgrasso/project/KMT2A/code/def_prep.r")

# Load data
seurat_all_Re <- readRDS("/home/clonevo-cgrasso/project/KMT2A/r_obj/gene_expression/seurat_all_relapsing.rds")
seurat_all_CCR <- readRDS("/home/clonevo-cgrasso/project/KMT2A/r_obj/gene_expression/seurat_all_CCR.rds")

colnames(seurat_all_Re@meta.data)
seurat_all_Re@meta.data <- seurat_all_Re@meta.data[,-c(14:87)]


colnames(seurat_all_CCR@meta.data)
seurat_all_CCR@meta.data <- seurat_all_CCR@meta.data[,-c(14:87)]

#add skion column function 
add_skion <- function(obj){
  # Extract numeric patient ID from donor_id_TP
  skion <- str_extract(obj$donor_id_TP, "^[0-9]+")
  # Replace NAs with "healthy"
  skion[is.na(skion)] <- "healthy"
  # Convert to factor
  obj$skion <- factor(skion)
  return(obj)
}

seurat_all_Re <- add_skion(seurat_all_Re)
seurat_all_CCR <- add_skion(seurat_all_CCR)

# A list of cell cycle markers, from Tirosh et al, 2015, is loaded with Seurat.  We can
# segregate this list into markers of G2/M phase and markers of S phase
s.genes <- cc.genes$s.genes
g2m.genes <- cc.genes$g2m.genes


seurat_all_Re  <- CellCycleScoring(seurat_all_Re , s.features = s.genes, g2m.features = g2m.genes, set.ident = TRUE)
seurat_all_CCR <- CellCycleScoring(seurat_all_CCR , s.features = s.genes, g2m.features = g2m.genes, set.ident = TRUE)



#load bone marrow reference belderbos group
belderbos <- readRDS("/home/clonevo-cgrasso/project/KMT2A/r_obj/20241115_Belderbos_Annotated_BM_map_JohnDick.RDS")


colnames(belderbos@meta.data)[143]




annotate_withHealthy_Reference <- function(reference, query, ref.reduction, celltype)
{
  anchors <- FindTransferAnchors(
    reference = reference, 
    query = query, 
    dims = 1:30, 
    reference.reduction = ref.reduction, 
    normalization.method = "LogNormalize", 
    reference.assay = "RNA"
  )
  
  # Extract vector (not data.frame)
  ref_vector <- reference@meta.data[[celltype]]
  
  predictions <- TransferData(
    anchorset = anchors, 
    refdata = ref_vector, 
    dims = 1:30
  )
  
  query <- AddMetaData(query, metadata = predictions)
  return(query)
}


seurat_all_Re <- annotate_withHealthy_Reference(
  belderbos,
  seurat_all_Re,
  "integrated.cca.sct.individual",
  "CellType")

colnames(seurat_all_Re@meta.data)[34] <- "johndick_belderbos_CellType"


seurat_all_Re <- annotate_withHealthy_Reference(belderbos, 
                                                seurat_all_Re, 
                                                "integrated.cca.sct.individual", 
                                                "celltype_condensated")

colnames(seurat_all_Re@meta.data)[90] <- "johndick_belderbos_celltype_condensated"


saveRDS(seurat_all_Re, "/home/clonevo-cgrasso/project/KMT2A/r_obj/gene_expression/seurat_all_relapsing_johndickBelderbos.rds")



seurat_all_CCR <- annotate_withHealthy_Reference(
  belderbos,
  seurat_all_CCR,
  "integrated.cca.sct.individual",
  "CellType")

colnames(seurat_all_CCR@meta.data)[35] <- "johndick_belderbos_CellType"


seurat_all_CCR <- annotate_withHealthy_Reference(belderbos, 
                                                seurat_all_CCR, 
                                                "integrated.cca.sct.individual", 
                                                "celltype_condensated")

colnames(seurat_all_CCR@meta.data)[91] <- "johndick_belderbos_celltype_condensated"

saveRDS(seurat_all_CCR, "/home/clonevo-cgrasso/project/KMT2A/r_obj/gene_expression/seurat_all_CCR_johndickBelderbos.rds")





DimPlot(object = seurat_all_Re, reduction = "umap", group.by = "johndick_belderbos_celltype_condensated", 
        raster = FALSE,  label.size = 10, 
        repel = TRUE, shuffle = T)  + NoAxes()









