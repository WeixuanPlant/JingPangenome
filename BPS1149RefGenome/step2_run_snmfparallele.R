library(LEA)
library(tidyverse)
library(hues)
library(parallel)

args <- commandArgs(trailingOnly = TRUE)
K <- as.numeric(args[1])
project_name <- paste0("/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/06_PCA_NJtree/07_n1141_4d_maf005/noLD/LEA/snmf_results/snmf_K", K)
setwd(project_name)

geno_file <- "./n1141.4d.nold.geno"
snmf_project=snmf(geno_file, K=K, entropy= TRUE, repetitions=10, project= "new", CPU = 20)

save(snmf_project, file = paste0("snmf_K",K."RData"))
