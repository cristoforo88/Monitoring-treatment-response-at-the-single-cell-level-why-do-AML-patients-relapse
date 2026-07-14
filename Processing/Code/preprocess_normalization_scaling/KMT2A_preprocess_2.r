library(dplyr)
library(Seurat)
library(patchwork)
library(ggplot2)

options(future.globals.maxSize = 2000 * 1024^2)  # Set to 2 GB

seurat <- readRDS("/project/clonevo/Data/cgrasso/project/KMT2A/r_obj/gene_expression/seurat_filtered_demoInfo.rds")



#remove sorted cells
Idents(seurat) <-  "sorted"
seurat <- subset(seurat, idents = "yes", invert= TRUE)


plot1 <- FeatureScatter(seurat, feature1 = "nCount_RNA", feature2 = "percent.mt")
plot2 <- FeatureScatter(seurat, feature1 = "nCount_RNA", feature2 = "nFeature_RNA")
plot1 
plot2


VlnPlot(seurat, features = "percent.mt", pt.size = 0.1) +
  ggtitle("Mitochondrial Percentage per Cell")

seurat
#An object of class Seurat 
#36601 features across 401030 samples within 1 assay 
#Active assay: RNA (36601 features, 0 variable features)
#1 layer present: counts



seurat <- subset(seurat, subset = nFeature_RNA > 200 & percent.mt < 35)


#seurat <- subset(seurat, percent.mt < 25)

seurat <- NormalizeData(seurat)

seurat <- FindVariableFeatures(seurat, selection.method = "vst", nfeatures = 2000)

# Identify the 10 most highly variable genes
top10 <- head(VariableFeatures(seurat), 10)

# plot variable features with and without labels
plot1 <- VariableFeaturePlot(seurat)
plot2 <- LabelPoints(plot = plot1, points = top10, repel = TRUE)
plot1 + plot2


all.genes <- rownames(seurat)
seurat <- ScaleData(seurat, features = all.genes)


seurat <- RunPCA(seurat, features = VariableFeatures(object = seurat))
seurat <- FindNeighbors(seurat, dims = 1:30)
seurat <- FindClusters(seurat, resolution = 0.5)
seurat <- FindClusters(seurat, resolution = 0.8)
seurat <- RunUMAP(seurat, dims = 1:30)


saveRDS(seurat, "/home/clonevo-cgrasso/project/KMT2A/r_obj/gene_expression/seurat_filtered_norm_scaled.rds")







