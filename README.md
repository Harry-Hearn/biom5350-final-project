# biom5350-final-project
BIOM5350 Final Project

## Mouse Frontal Cortex Gene Expression Following Sleep Deprivation (SD)

**Overview:** Examining changes in gene expression in mouse frontal cortex after acute SD compared to controls

**Dataset:** Data from NCBI Gene Expression Omnibus (GEO) GSE211088. The analysis uses bulk RNA seq data from 5 contol and 5 SD mice.

**Methods:** Differential gene expression in R with DESeq2. Genes with p-values below 0.05 significant. Heatmap was generated using VST to visualize expression.

**Repo content:** 

- <u>README.md : </u>Project overview

- <u>ai_prompts_log.md:</u> overview of coding prompts to copilot link and annotations on use

- <u>coding_draft_notebook: </u>contains draft for pipeline

- <u>final_pipeline.r</u> : the resuable pipleine for analysis

- <u>analysis_process.md</u>: written analysis methods

**References:** 

- **Geo Database:** https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE211088 

- **Publication that created data:** https://www.cell.com/iscience/fulltext/S2589-0042(24)019771_returnURL=https%3A%2F%2Flinkinghub.elsevier.com%2Fretrieve%2Fpii%2FS2589004224019771%3Fshowall%3Dtrue

