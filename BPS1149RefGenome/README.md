### BPS1149 Reference Genome VCF sorting and population structure analysis

#### rename the VCF using "all.wild.cotton.txt"
```
>md5sum *
5953cfdd1f5cfa30640d6dfa2a1b8423  BPS1149-1_genome.gene.gff3
b4d88854b3c48ee34bbf9692f39d6510  BPS1149.genome.fa

0041a3deba45e7478d878e4ed1b33735  final.joint.vcf.gz
1bd8304def803c377443068a6cb9e5a3  final.joint.vcf.gz.tbi

sort -k2,2 -u all.wild.cotton.txt  > all.wild.cotton.sortuniq.txt
```

#### 1. selecting the 4-fold degenerated netural sites using [degenotate](https://github.com/harvardinformatics/degenotate)
```
module load micromamba/1.4.2-7jjmfkf
eval "$(micromamba shell hook --shell=bash)"

#micromamba create --root-prefix /lustre/hdd/LAS/jfw-lab/weixuan/00_BioinformaticTools/ \
#  -n degenotate_env \
#  -c conda-forge -c bioconda \
#  python=3.10 degenotate pysam networkx scipy

micromamba activate /lustre/hdd/LAS/jfw-lab/weixuan/00_BioinformaticTools/envs/degenotate_env

degenotate.py -a BPS1149-1_genome.gene.gff3 -g BPS1149.genome.fa -x 4 -o degenotate-out/ --overwrite

awk '$5 == 4' degeneracy-all-sites.bed | sort -k1,1V -k2,2n > degeneracy-all-sites-sort.bed

>wc -l degeneracy-all-sites-sort.bed
50943405 degeneracy-all-sites-sort.bed
```

There are intotal `50,943,404` 4-folded degenerated sites in BPS1149 reference genome. #This is because BPS1149 annotation has unfiltered 'high confident' vs 'low confident' gene sets. 

##### 1.1 This bit is only for ISU.TEX2094.v2 output
First, convert the gtf format into gff format using [gtf2gff.pl](https://github.com/Gaius-Augustus/Augustus/blob/master/scripts/gtf2gff.pl)
```
perl gtf2gff.pl <AD1.TX2094.v2.gtf --out=AD1.TX2094.v2.gff3 --gff3 --includeStopInCDS
```

Counting degenotated sites:
```
degenotate.py -a AD1.TX2094.v2.gff3 -g AD1.TX2094.v2.fa -x 4 -o degenotate-out/ --overwrite
awk '$5 == 4' degeneracy-all-sites.bed | sort -k1,1V -k2,2n > degeneracy-all-sites-sort.bed

>wc -l degeneracy-all-sites-sort.bed
14848679 degeneracy-all-sites-sort.bed
```

There are intotal `14,848,679` 4-folded degenerated sites in TEX2094 reference genome. 
#


#### 2. Mergeing BPS1149 by chromosome and by sample
##### 2.1 First, `GatherVcfs` from 1140 samples
```
cd /lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/Joint_VCF

module load picard/2.26.2-ufzi2of

picard GatherVcfs \
$(for vcf in *.vcf.gz; do echo -I "$vcf"; done) \
-O n1140.AhDh.vcf.gz

tabix n1140.AhDh.vcf.gz # single thread or
# bcftools index --threads 16 -t raw.vcf.gz   # TBI index

```

##### 2.2 Combine n1140 samples with last n9 samples to make it to n1149 samples
```
#!/bin/bash
#SBATCH --nodes=1
#SBATCH --cpus-per-task=30
#SBATCH --mem=150G
#SBATCH --time=2-00:00:00
#SBATCH --mail-user=weixuan@iastate.edu
#SBATCH --mail-type=ALL
#SBATCH --output="job.n1149.%J.out"
#SBATCH --job-name="pan_n1149"
#SBATCH --array=2-13

seq=$(printf %02d ${SLURM_ARRAY_TASK_ID})
echo "$seq"

n9vcf=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/Additionaln9VCF/final.joint.vcf.gz
output=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/Additionaln9VCF/

ml vcftools bcftools

cd $output

bcftools view --threads 30 --regions A"$seq" $n9vcf -Oz -o n9_A$seq.vcf.gz
bcftools view --threads 30 --regions D"$seq" $n9vcf -Oz -o n9_D$seq.vcf.gz

module load parallel/20220522-sxcww47

parallel tabix {} ::: n9_*$seq.vcf.gz

cd $output/n1149/

bcftools merge \
/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/Joint_VCF/A$seq.vcf.gz \
/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/Additionaln9VCF/n9_A$seq.vcf.gz \
-Oz -o n1149.A$seq.vcf.gz --threads 30

bcftools merge \
/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/Joint_VCF/D$seq.vcf.gz \
/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/Additionaln9VCF/n9_D$seq.vcf.gz \
-Oz -o n1149.D$seq.vcf.gz --threads 30

vcftools --gzvcf n1149.A$seq.vcf.gz --remove-indels \
--max-missing-count 5 --min-alleles 2 --max-alleles 2 \
--min-meanDP 10 --max-meanDP 100 \
--mac 2 --recode --recode-INFO-all --out n1149.A$seq.miss.bi

vcftools --gzvcf n1149.D$seq.vcf.gz --remove-indels \
--max-missing-count 5 --min-alleles 2 --max-alleles 2 \
--min-meanDP 10 --max-meanDP 100 \
--mac 2 --recode --recode-INFO-all --out n1149.D$seq.miss.bi

parallel bgzip {} ::: n1149.*$seq.miss.bi.recode.vcf
parallel tabix {} ::: n1149.*$seq.miss.bi.recode.vcf.gz
```


