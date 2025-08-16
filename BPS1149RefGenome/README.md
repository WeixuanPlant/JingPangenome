### BPS1149 Reference Genome VCF sorting and population structure analysis

#### rename the VCF using "all.wild.cotton.txt"
```
[weixuan@nova19-speedy-7 BPS1149]$ md5sum *
5953cfdd1f5cfa30640d6dfa2a1b8423  BPS1149-1_genome.gene.gff3
b4d88854b3c48ee34bbf9692f39d6510  BPS1149.genome.fa

sort -k2,2 -u all.wild.cotton.txt  > all.wild.cotton.sortuniq.txt
```

#### selecting the 4-fold degenerated netural sites using [degenotate](https://github.com/harvardinformatics/degenotate)
```
module load micromamba/1.4.2-7jjmfkf
eval "$(micromamba shell hook --shell=bash)"

#micromamba create --root-prefix /lustre/hdd/LAS/jfw-lab/weixuan/00_BioinformaticTools/ \
#  -n degenotate_env \
#  -c conda-forge -c bioconda \
#  python=3.10 degenotate pysam networkx scipy

micromamba activate /lustre/hdd/LAS/jfw-lab/weixuan/00_BioinformaticTools/envs/degenotate_env

degenotate.py -a BPS1149-1_genome.gene.gff3 -g BPS1149.genome.fa -x 4 -o degenotate-out/ --overwrite

sort -k1,1 -k2,2n degeneracy-all-sites.bed > degeneracy-all-sites-sort.bed

wc -l degeneracy-all-sites-sort.bed
> 50943405 degeneracy-all-sites-sort.bed
```

There are intotal `50,943,404` 4-folded degenerated sites in BPS1149 reference genome. 
