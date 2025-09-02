## Detelerious mutation scanning through genome using [gerp++](https://github.com/tvkent/GERPplusplus) 
##### reference to: https://github.com/HuffordLab/NAM-genomes/tree/master/gerp 

### 1. Prepare the input alignment file for `grepcol`

#### 1.1 select the reference genome using site PubPlant (https://www.plabipd.de/pubplant_main.html), based on phylogeny (https://www.plabipd.de/pubplant_cladogram1.html) and published date.
 
| No. | Family | Species | Accession | Link |
|:------- |:------- |:------- | :------- | :------- |
| 1 | Malvaceae | Gossypium hisutum | TEX2094 v.2 ISU  | ubpublished  |
| 2 | Fabaceae | Medicago truncatula | MtrunA17r5.0-ANR  | [NCBI GCF_003473485.1 ](https://www.ncbi.nlm.nih.gov/datasets/genome/GCF_003473485.1/)  |
| 3 | Brassicaceae | Arabidopsis thaliana | TAIR10.1  | [NCBI GCF_000001735.4](https://www.ncbi.nlm.nih.gov/datasets/genome/GCF_000001735.4/)  |
| 4 | Asteraceae | Helianthus annuus | HanXRQr2.0-SUNRISE  | [NCBI GCF_002127325.2](https://www.ncbi.nlm.nih.gov/datasets/genome/GCF_002127325.2/)   |
| 5 | Poaceae | Oryza sativa Japonica Group | AGIS1.0  | [NCBI GCA_034140825.1](https://www.ncbi.nlm.nih.gov/datasets/genome/GCF_034140825.1/)  |
| 6 | Bromeliaceae | Ananas comosus | ASM154086v1  | [NCBI GCF_001540865.1](https://www.ncbi.nlm.nih.gov/datasets/genome/GCF_001540865.1/)   |
| 7 | Apiaceae | Daucus carota | DH1 v3.0  | [NCBI GCF_001625215.2](https://www.ncbi.nlm.nih.gov/datasets/genome/GCF_001625215.2/)  |
| 8 | Poaceae | Zea mays | Zm-B73-REFERENCE-NAM-5.0  | [NCBI GCA_902167145.1](https://www.ncbi.nlm.nih.gov/datasets/genome/GCF_902167145.1/) |
| 9 | Solanaceae | Solanum lycopersicum | SLM_r2.1 | [NCBI GCF_036512215.1](https://www.ncbi.nlm.nih.gov/datasets/genome/GCF_036512215.1/)  |
| 10 | Theaceae | Camellia pitardii | ASM5162307v1  | [NCBI GCA_051623075.1](https://www.ncbi.nlm.nih.gov/datasets/genome/GCA_051623075.1/)  |
| 11 | Vitaceae | Vitis davidii | V112.hap2_v1.0 | [NCBI GCA_044588485.1](https://www.ncbi.nlm.nih.gov/datasets/genome/GCA_044588485.1/)  |
| 12 | Salicaceae | Salix dunnii | FNU-M-1-Hap-a | [NCBI GCA_040801865.1](https://www.ncbi.nlm.nih.gov/datasets/genome/GCA_040801865.1/)  |
| 13 | Rutaceae | Citrus sinensis | DVS_A1.0  | [NCBI GCA_022201045.1](https://www.ncbi.nlm.nih.gov/datasets/genome/GCF_022201045.2/)  |
| 14 | Malvaceae | Hibiscus yunnanensis | ASM4900470v1  | [NCBI GCA_049004705.1](https://www.ncbi.nlm.nih.gov/datasets/genome/GCA_049004705.1/) |
| 15 | Malvaceae | Gossypium raimondii | ASM2569854v1  | [NCBI GCA_025698545.1](https://www.ncbi.nlm.nih.gov/datasets/genome/GCF_025698545.1/) |

```
https://www.ncbi.nlm.nih.gov/datasets/docs/v2/command-line-tools/download-and-install/

curl -o datasets 'https://ftp.ncbi.nlm.nih.gov/pub/datasets/command-line/v2/linux-amd64/datasets'
curl -o dataformat 'https://ftp.ncbi.nlm.nih.gov/pub/datasets/command-line/v2/linux-amd64/dataformat'
chmod +x datasets dataformat

[weixuan@nova23-16 ncbidatasets]$ nl genome_accessions.txt
     1  GCF_003473485.1
     2  GCF_000001735.4
     3  GCF_002127325.2
     4  GCA_034140825.1
     5  GCF_001540865.1
     6  GCF_001625215.2
     7  GCF_902167145.1
     8  GCF_000226075.1
     9  GCA_051623075.1
    10  GCA_044588485.1
    11  GCA_040801865.1
    12  GCF_022201045.2
    13  GCA_049004705.1
    14  GCF_025698545.1

[weixuan@nova23-16 ncbidatasets]$ ./datasets download genome accession --inputfile genome_accessions.txt --filename genomes.zip --include genome
```

#### 1.2 Send the selected taxa into TimeTree (https://timetree.org/) to build a newick phylogeny with manual adding Malvaceae interspecific relationships
![alt text](https://github.com/WeixuanPlant/JingPangenome/blob/main/Geneticload/01_GenomeSelection/trailtree2.nwk.jpg)
```
(((((((('Gossypium hisutum':1.0,'Gossypium raimondii':1.0):1.0,'Hibiscus yunnanensis':2.0):1.0,'Arabidopsis thaliana':3.0):1.0,'Citrus sinensis':4.0):1.0,('Salix dunnii':1.0,'Medicago truncatula':1.0):4.0):1.0,'Vitis davidii':6.0):1.0,((('Daucus carota':1.0,'Helianthus annuus':1.0):1.0,'Solanum tuberosum':2.0):1.0,'Camellia pitardii':3.0):4.0):1.0,(('Oryza sativa Japonica Group':1.0,'Zea mays':1.0):1.0,'Ananas comosus':2.0):6.0);(((((((('Gossypium hisutum':1.0,'Gossypium raimondii':1.0):1.0,'Hibiscus yunnanensis':2.0):1.0,'Arabidopsis thaliana':3.0):1.0,'Citrus sinensis':4.0):1.0,('Salix dunnii':1.0,'Medicago truncatula':1.0):4.0):1.0,'Vitis davidii':6.0):1.0,((('Daucus carota':1.0,'Helianthus annuus':1.0):1.0,'Solanum tuberosum':2.0):1.0,'Camellia pitardii':3.0):4.0):1.0,(('Oryza sativa Japonica Group':1.0,'Zea mays':1.0):1.0,'Ananas comosus':2.0):6.0);
```

#### 1.3 Mask the repeat regions in TEX2094 reference genome
```
# Install repeatmasker via micromamba

cd /lustre/hdd/LAS/jfw-lab/weixuan/00_BioinformaticTools/envs

module load micromamba/1.4.2-7jjmfkf
eval "$(micromamba shell hook --shell=bash)"
micromamba create \
  --root-prefix /lustre/hdd/LAS/jfw-lab/weixuan/00_BioinformaticTools/ \
  -n repeatmasker_env \
  -c conda-forge -c bioconda \
  python=3.10 repeatmasker=4.2.0 perl rmblast=2.14 trf=4.09 wget

micromamba activate /lustre/hdd/LAS/jfw-lab/weixuan/00_BioinformaticTools/envs/repeatmasker_env

# Soft-mask (Not to NNNNN but to lowercase) of repeat regions of TEX2094 reference genome

cd /lustre/hdd/LAS/jfw-lab/weixuan/08_YUCFL_popgene/03_gerpRefGenomes/TEX2094rm_out
ref=/lustre/hdd/LAS/jfw-lab/weixuan/00_RefTX0294/AD1.TX2094.v2.fa
refTE=/lustre/hdd/LAS/jfw-lab/weixuan/00_RefTX0294/AD1.TX2094.v2.fa.mod.EDTA.TElib.fa
output=/lustre/hdd/LAS/jfw-lab/weixuan/08_YUCFL_popgene/03_gerpRefGenomes
thr=8

RepeatMasker -lib $refTE -pa $thr -xsmall -gff -dir $output/rm_out $ref


module load cactus/1.0
module load



```
