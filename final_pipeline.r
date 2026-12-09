#Upload Data count matrix from GEO database 
# Load packages
library(DESeq2)
library(pheatmap)
library(tidyverse)

#Download and Import gene count matrix from GEO and Inspect

counts <- read.delim("GSE211088_RNAseq_gene (1).txt.gz", header = TRUE, row.names = 1, check.names = FALSE)

# making the counts whole numbers
counts <- round(counts)


#Confirm row names are gene IDs and columns are sample IDs

head(counts)
dim(counts)
colnames(counts)

#Create metadata table

# Sample names from count matrix columns
sample_names <- colnames(counts)

# Create metadata dataframe
coldata <- data.frame(
  sample = sample_names,
  condition = ifelse(grepl("HC", sample_names),
                     "Control",
                     "SleepDeprived")
)

# Set row names
rownames(coldata) <- coldata$sample

# Convert to factor and set reference level
coldata$condition <- factor(
  coldata$condition,
  levels = c("Control", "SleepDeprived")
)

coldata
# Creating the DESeq2 object

dds <- DESeqDataSetFromMatrix(
  countData = counts,
  colData = coldata,
  design = ~ condition
)

# Inspect new DESeq2 object
dds

# filter the lower expressed genes
keep <- rowSums(counts(dds) >= 10) >= 2

dds <- dds[keep, ]

# check

cat("Genes retained:", nrow(dds), "\n")

dds

# run DESeq2

dds <- DESeq(dds)

# Extract differential expression results

res <- results(dds)

# Sort by adjusted p- value

res_ordered <- res[order(res$padj), ]

# view the top genes

head(res_ordered)

#summary of results from DESeq2
summary(res)

#save results as a data frame

res_df <- as.data.frame(res_ordered)

# Check to see how many significantly altered genes are in the dataset
sig_genes <- subset(
    res_df,
    padj < 0.05 &
    abs(log2FoldChange) > 1
)

nrow(sig_genes)

# Check to see how many significantly altered genes are in the dataset
sig_genes <- subset(
    res_df,
    padj < 0.05 &
    abs(log2FoldChange) > 1
)

print(paste("Significant genes:" ,nrow(sig_genes)))

# Extract top 25 upregulated genes and top 25 downregulated genes and save as new variables: 

up_genes <- res_df[
    res_df$padj < 0.05 &
    res_df$log2FoldChange > 0,
]

up_genes <- up_genes[
    order(up_genes$log2FoldChange, decreasing = TRUE),
]

top25_up <- head(up_genes, 25)

top25_up

# top 25 downregulated

down_genes <- res_df[
    res_df$padj < 0.05 &
    res_df$log2FoldChange < 0,
]

down_genes <- down_genes[
    order(down_genes$log2FoldChange),
]

top25_down <- head(down_genes, 25)

top25_down


# get IDs

top25_up_ids <- rownames(top25_up)
top25_down_ids <- rownames(top25_down)

# Combine new variables into one for heatmap and check length

heatmap_genes <- c(
    top25_up_ids,
    top25_down_ids
)

length(heatmap_genes)

# Create a variance stabilized matrix: wasn't fully familiar with this step so made sure to read about it (see ai_prompts_log.md Annotations section)

vsd <- vst(dds, blind = FALSE)

vsd_mat <- assay(vsd)

heatmap_mat <- vsd_mat[heatmap_genes, ]

#scale expression by gene

heatmap_mat_scaled <- t(scale(t(heatmap_mat)))


# create sample annotations

annotation_col <- data.frame(
    Condition = coldata$condition
)

rownames(annotation_col) <- rownames(coldata)

# Creating the heatmap and printing


# defining the colors

annotation_colors <- list(
    Condition = c(
        Control = "steelblue",
        SleepDeprived = "firebrick"
    )
)

# Creating heatmap

# Create results directory if needed
output_dir <- "results"

if (!dir.exists(output_dir)) {
    dir.create(output_dir, recursive = TRUE)
}

# Define output file
heatmap_file <- file.path(
    output_dir,
    "SleepDeprivation_Top50_DEGs_Heatmap.png"
)

# Save heatmap
pheatmap(
    heatmap_mat_scaled,
    annotation_col = annotation_col,
    annotation_colors = annotation_colors,
    show_rownames = TRUE,
    show_colnames = TRUE,
    cluster_rows = TRUE,
    cluster_cols = TRUE,
    scale = "none",
    fontsize_row = 8,
    fontsize_col = 10,
    color = colorRampPalette(
        c("navy", "white", "firebrick3")
    )(100),
    filename = heatmap_file,
    width = 10,
    height = 12
)