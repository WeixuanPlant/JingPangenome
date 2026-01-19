## Selection scan

### 1. Determining the major genetic groups in n959

#### 1.1 Three VCF sets were received from Jing -- n1140, n12 and n9, in total n1161 samples.
```
setwd("C:/Users/weixuan/Desktop/Pangenome/03_LEA")

library(LEA)
library(tidyr)
library(dplyr)

load("LEAstruture_n65.RData")

grouplist <- plot_list[[3]]$data %>%
  pivot_wider(
    names_from = pop,
    values_from = q  ) %>%
  filter(!accession %in% c("Ge_unknow", "Gs_unknow")) %>%
  mutate(
    across(c(P1, P2, P3), ~ round(.x, 2)),  # round to 2 decimals
    group = case_when(
    accession == "Ge_unknow" ~ "Ge_unknow",
    accession == "Gs_unknow" ~ "Gs_unknow",
      P3 >= 0.9 ~ "Gh_Cultivar",
      P1 >= 0.8 ~ "Gh_LR1",
      P2 >= 0.55 ~ "Gh_Wild",
      TRUE ~ "Gh_LR2") )


write.csv(grouplist[,c(1,7)], "n951_grouplist_Final.csv", row.names = FALSE, quote = F)
```

```
#!/bin/bash
#SBATCH --nodes=1
#SBATCH --cpus-per-task=5
#SBATCH --mem=100G
#SBATCH --time=1-20:00:00
#SBATCH --mail-user=weixuan@iastate.edu
#SBATCH --mail-type=ALL
#SBATCH --output="joboutput/job.xpclr.%J.out"
#SBATCH --job-name="xpclr"
#SBATCH --array=1-26


#VCF=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/06_PCA_NJtree/11_n959_no4d_maf005/n959.no4d.nold.AhDh.miss.bi.maf005.rename.recode.vcf.gz
#gunzip -c "$VCF" > n959.no4d.nold.AhDh.miss.bi.maf005.rename.recode.vcf


vcf=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/07_selectionsweep/n959.no4d.nold.AhDh.miss.bi.maf005.rename.recode.vcf
popfile=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/07_selectionsweep/n939_grouplist_FinalforSelection.csv

#awk -F',' 'NR>1 && $2=="Gh_Wild"{print $1}' $popfile > Gh_Wild.txt
#awk -F',' 'NR>1 && $2=="Gh_Cultivar"{print $1}' $popfile > Gh_Cultivar.txt
#awk -F',' 'NR>1 && $2=="Gh_LR1"{print $1}' $popfile > Gh_LR1.txt
#awk -F',' 'NR>1 && $2=="Gh_LR2"{print $1}' $popfile > Gh_LR2.txt
#awk -F',' 'NR>1 && ($2=="Gh_LR1" || $2=="Gh_LR2") {print $1}' "$popfile" > Gh_LR.txt


Cultivar=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/07_selectionsweep/Gh_Cultivar.txt
LR=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/07_selectionsweep/Gh_LR.txt
Wild=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/07_selectionsweep/Gh_Wild.txt
LR1=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/07_selectionsweep/Gh_LR1.txt
LR2=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/07_selectionsweep/Gh_LR2.txt


# Load modules / activate environment
module load py-numpy/1.24.4-py38-6fb52jw
module load micromamba/1.4.2-7jjmfkf
eval "$(micromamba shell hook --shell=bash)"
micromamba activate /lustre/hdd/LAS/jfw-lab/weixuan/00_BioinformaticTools/envs/xpclr_env

Dir=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/07_selectionsweep/07_LR2toCultivar
mkdir -p 01_xpclr_results

# Map SLURM array to chromosome
if [ ${SLURM_ARRAY_TASK_ID} -le 13 ]; then
    chr="A$(printf "%02d" ${SLURM_ARRAY_TASK_ID})"
else
    dh_id=$((SLURM_ARRAY_TASK_ID - 13))
    chr="D$(printf "%02d" $dh_id)"
fi

echo "Running chromosome $chr"

xpclr --format vcf --input $vcf \
--samplesA $LR2 --samplesB $Cultivar \
--ld 0.7 \
--minsnps 10 \
--size 100000 \
--step 20000 \
--chr $chr \
--verbose 10 \
--out ./01_xpclr_results/LR2_Cultivar_${chr}
```


```
#!/bin/bash
#SBATCH --nodes=1
#SBATCH --cpus-per-task=5
#SBATCH --mem=100G
#SBATCH --time=1-20:00:00
#SBATCH --mail-user=weixuan@iastate.edu
#SBATCH --mail-type=ALL
#SBATCH --output="joboutput/job.vcftools.%J.out"
#SBATCH --job-name="vcftools"
#SBATCH --array=1-26

vcf=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/07_selectionsweep/n959.no4d.nold.AhDh.miss.bi.maf005.rename.recode.vcf
popfile=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/07_selectionsweep/n939_grouplist_FinalforSelection.csv

#awk -F',' 'NR>1 && $2=="Gh_Wild"{print $1}' $popfile > Gh_Wild.txt
#awk -F',' 'NR>1 && $2=="Gh_Cultivar"{print $1}' $popfile > Gh_Cultivar.txt
#awk -F',' 'NR>1 && $2=="Gh_LR"{print $1}' $popfile > Gh_LR.txt
 

Cultivar=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/07_selectionsweep/Gh_Cultivar.txt
LR=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/07_selectionsweep/Gh_LR.txt
Wild=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/07_selectionsweep/Gh_Wild.txt
LR1=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/07_selectionsweep/Gh_LR1.txt
LR2=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/07_selectionsweep/Gh_LR2.txt


module load vcftools

mkdir -p 02_Fst_Pi_results

# Map SLURM array to chromosome
if [ ${SLURM_ARRAY_TASK_ID} -le 13 ]; then
    chr="A$(printf "%02d" ${SLURM_ARRAY_TASK_ID})"
else
    dh_id=$((SLURM_ARRAY_TASK_ID - 13))
    chr="D$(printf "%02d" $dh_id)"
fi

vcftools --vcf $vcf \
  --chr $chr \
  --weir-fst-pop $Cultivar \
  --weir-fst-pop $LR2 \
  --fst-window-size 100000 \
  --fst-window-step 20000 \
  --out 02_Fst_Pi_results/fst_Cultivar_LR2_$chr

# Pi per population
vcftools --vcf $vcf \
  --chr $chr \
  --window-pi 100000 \
  --window-pi-step 20000 \
  --keep $Cultivar \
  --out 02_Fst_Pi_results/pi_Cultivar_$chr

vcftools --vcf $vcf \
  --chr $chr \
  --window-pi 100000 \
  --window-pi-step 20000 \
  --keep $LR2 \
  --out 02_Fst_Pi_results/pi_LR2_$chr
```
