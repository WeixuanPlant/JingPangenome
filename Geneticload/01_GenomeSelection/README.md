1. select the reference genome using site PubPlant (https://www.plabipd.de/pubplant_main.html), based on phylogeny (https://www.plabipd.de/pubplant_cladogram1.html) and published date.
2. Send the selected taxa into TimeTree (https://timetree.org/) to build a newick phylogeny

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
| 9 | Solanaceae | Solanum tuberosum | SolTub_3.0 | [NCBI GCA_000226075.1](https://www.ncbi.nlm.nih.gov/datasets/genome/GCF_000226075.1/)  |
| 10 | Theaceae | Camellia pitardii | ASM5162307v1  | [NCBI GCA_051623075.1](https://www.ncbi.nlm.nih.gov/datasets/genome/GCA_051623075.1/)  |
| 11 | Vitaceae | Vitis davidii | V112.hap2_v1.0 | [NCBI GCA_044588485.1](https://www.ncbi.nlm.nih.gov/datasets/genome/GCA_044588485.1/)  |
| 12 | Salicaceae | Salix dunnii | FNU-M-1-Hap-a | [NCBI GCA_040801865.1](https://www.ncbi.nlm.nih.gov/datasets/genome/GCA_040801865.1/)  |
| 13 | Rutaceae | Citrus sinensis | DVS_A1.0  | [NCBI GCA_022201045.1](https://www.ncbi.nlm.nih.gov/datasets/genome/GCF_022201045.2/)  |
| 14 | Malvaceae | Hibiscus yunnanensis | ASM4900470v1  | [NCBI GCA_049004705.1](https://www.ncbi.nlm.nih.gov/datasets/genome/GCA_049004705.1/) |
| 15 | Malvaceae | Gossypium raimondii | ASM2569854v1  | [NCBI GCA_025698545.1](https://www.ncbi.nlm.nih.gov/datasets/genome/GCF_025698545.1/) |

![alt text](https://github.com/WeixuanPlant/JingPangenome/blob/main/Geneticload/01_GenomeSelection/prunetree.jpg)

```
((((Solanum_tuberosum:111.15883000,(Daucus_carota:98.78475000,Helianthus_annuus:98.78475000)'14':12.37408000)'13':2.81599000,Camellia_pitardii:113.97482000)'25':11.14478000,(Vitis_davidii:122.85790000,(((Arabidopsis_thaliana:101.24668000,((Gossypium hisutum, Gossypium_raimondii:101.24668000), Hibiscus yunnanensis))'37':5.77763000,Citrus_sinensis:107.02431000)'36':14.33933000,(Salix_dunnii:117.06486000,Medicago_truncatula:117.06486000)'35':4.29878000)'34':1.49426000)'43':2.26170000)'33':34.49316000,(Ananas_comosus:110.07878000,(Oryza_sativa_Japonica_Group:59.13017000,Zea_mays:59.13017000)'51':50.94861000)'50':49.53398000);
```

##### Mask the repeat regions in TEX2094 reference genome
```
module load repeatmasker/4.1.5-py310-openmpi4-53vxscg
module load cactus/1.0
module load



```
