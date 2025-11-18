### BPS1149 reference genome VCF sorting and population structure analysis

#### Three VCF sets were received from Jing -- n1140, n12 and n9, in total n1161 samples.
```
/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/01_Joint_VCF:
A01.vcf.gz          A05.vcf.gz          A09.vcf.gz          A13.vcf.gz          D04.vcf.gz          D08.vcf.gz          D12.vcf.gz
A01.vcf.gz.md5.txt  A05.vcf.gz.md5.txt  A09.vcf.gz.md5.txt  A13.vcf.gz.md5.txt  D04.vcf.gz.md5.txt  D08.vcf.gz.md5.txt  D12.vcf.gz.md5.txt
A01.vcf.gz.tbi      A05.vcf.gz.tbi      A09.vcf.gz.tbi      A13.vcf.gz.tbi      D04.vcf.gz.tbi      D08.vcf.gz.tbi      D12.vcf.gz.tbi
A02.vcf.gz          A06.vcf.gz          A10.vcf.gz          D01.vcf.gz          D05.vcf.gz          D09.vcf.gz          D13.vcf.gz
A02.vcf.gz.md5.txt  A06.vcf.gz.md5.txt  A10.vcf.gz.md5.txt  D01.vcf.gz.md5.txt  D05.vcf.gz.md5.txt  D09.vcf.gz.md5.txt  D13.vcf.gz.md5.txt
A02.vcf.gz.tbi      A06.vcf.gz.tbi      A10.vcf.gz.tbi      D01.vcf.gz.tbi      D05.vcf.gz.tbi      D09.vcf.gz.tbi      D13.vcf.gz.tbi
A03.vcf.gz          A07.vcf.gz          A11.vcf.gz          D02.vcf.gz          D06.vcf.gz          D10.vcf.gz          job.refCGK.7477629.out
A03.vcf.gz.md5.txt  A07.vcf.gz.md5.txt  A11.vcf.gz.md5.txt  D02.vcf.gz.md5.txt  D06.vcf.gz.md5.txt  D10.vcf.gz.md5.txt  mergevcf2.sh
A03.vcf.gz.tbi      A07.vcf.gz.tbi      A11.vcf.gz.tbi      D02.vcf.gz.tbi      D06.vcf.gz.tbi      D10.vcf.gz.tbi      mergevcf.sh
A04.vcf.gz          A08.vcf.gz          A12.vcf.gz          D03.vcf.gz          D07.vcf.gz          D11.vcf.gz          out.imiss
A04.vcf.gz.md5.txt  A08.vcf.gz.md5.txt  A12.vcf.gz.md5.txt  D03.vcf.gz.md5.txt  D07.vcf.gz.md5.txt  D11.vcf.gz.md5.txt
A04.vcf.gz.tbi      A08.vcf.gz.tbi      A12.vcf.gz.tbi      D03.vcf.gz.tbi      D07.vcf.gz.tbi      D11.vcf.gz.tbi

/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/03_Additionaln9VCF:
final.joint.vcf.gz      n9_A03.vcf.gz      n9_A07.vcf.gz.tbi  n9_A12.vcf.gz      n9_D03.vcf.gz.tbi  n9_D08.vcf.gz      n9_D12.vcf.gz.tbi
final.joint.vcf.gz.tbi  n9_A03.vcf.gz.tbi  n9_A08.vcf.gz      n9_A12.vcf.gz.tbi  n9_D04.vcf.gz      n9_D08.vcf.gz.tbi  n9_D13.vcf.gz
final.joint.vcf.zip     n9_A04.vcf.gz      n9_A08.vcf.gz.tbi  n9_A13.vcf.gz      n9_D04.vcf.gz.tbi  n9_D09.vcf.gz      n9_D13.vcf.gz.tbi
MD5.txt                 n9_A04.vcf.gz.tbi  n9_A09.vcf.gz      n9_A13.vcf.gz.tbi  n9_D05.vcf.gz      n9_D09.vcf.gz.tbi  splitvcf2.sh
n1149                   n9_A05.vcf.gz      n9_A09.vcf.gz.tbi  n9_D01.vcf.gz      n9_D05.vcf.gz.tbi  n9_D10.vcf.gz      splitvcf.sh
n9_A01.vcf.gz           n9_A05.vcf.gz.tbi  n9_A10.vcf.gz      n9_D01.vcf.gz.tbi  n9_D06.vcf.gz      n9_D10.vcf.gz.tbi
n9_A01.vcf.gz.tbi       n9_A06.vcf.gz      n9_A10.vcf.gz.tbi  n9_D02.vcf.gz      n9_D06.vcf.gz.tbi  n9_D11.vcf.gz
n9_A02.vcf.gz           n9_A06.vcf.gz.tbi  n9_A11.vcf.gz      n9_D02.vcf.gz.tbi  n9_D07.vcf.gz      n9_D11.vcf.gz.tbi
n9_A02.vcf.gz.tbi       n9_A07.vcf.gz      n9_A11.vcf.gz.tbi  n9_D03.vcf.gz      n9_D07.vcf.gz.tbi  n9_D12.vcf.gz

/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/04_12sample:
final.joint.vcf.gz      job.n1161.7695828.out  n12_A02.vcf.gz.tbi  n12_A07.vcf.gz.tbi  n12_A12.vcf.gz.tbi  n12_D04.vcf.gz.tbi  n12_D09.vcf.gz.tbi
final.joint.vcf.gz.tbi  job.n1161.7695829.out  n12_A03.vcf.gz      n12_A08.vcf.gz      n12_A13.vcf.gz      n12_D05.vcf.gz      n12_D10.vcf.gz
job.n1161.7695814.out   job.n1161.7695830.out  n12_A03.vcf.gz.tbi  n12_A08.vcf.gz.tbi  n12_A13.vcf.gz.tbi  n12_D05.vcf.gz.tbi  n12_D10.vcf.gz.tbi
job.n1161.7695821.out   job.n1161.7695831.out  n12_A04.vcf.gz      n12_A09.vcf.gz      n12_D01.vcf.gz      n12_D06.vcf.gz      n12_D11.vcf.gz
job.n1161.7695822.out   job.n1161.7695832.out  n12_A04.vcf.gz.tbi  n12_A09.vcf.gz.tbi  n12_D01.vcf.gz.tbi  n12_D06.vcf.gz.tbi  n12_D11.vcf.gz.tbi
job.n1161.7695823.out   md5.txt                n12_A05.vcf.gz      n12_A10.vcf.gz      n12_D02.vcf.gz      n12_D07.vcf.gz      n12_D12.vcf.gz
job.n1161.7695824.out   n1161newname.txt       n12_A05.vcf.gz.tbi  n12_A10.vcf.gz.tbi  n12_D02.vcf.gz.tbi  n12_D07.vcf.gz.tbi  n12_D12.vcf.gz.tbi
job.n1161.7695825.out   n12_A01.vcf.gz         n12_A06.vcf.gz      n12_A11.vcf.gz      n12_D03.vcf.gz      n12_D08.vcf.gz      n12_D13.vcf.gz
job.n1161.7695826.out   n12_A01.vcf.gz.tbi     n12_A06.vcf.gz.tbi  n12_A11.vcf.gz.tbi  n12_D03.vcf.gz.tbi  n12_D08.vcf.gz.tbi  n12_D13.vcf.gz.tbi
job.n1161.7695827.out   n12_A02.vcf.gz         n12_A07.vcf.gz      n12_A12.vcf.gz      n12_D04.vcf.gz      n12_D09.vcf.gz      splitvcf.sh
```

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

##### 2.2 Combine n1140 samples with last n9 samples to make it to n1149 samples and filter chrm by chrm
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

rename=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/Additionaln9VCF/n1149/n1149newname.txt

bcftools reheader --threads 30 -s $rename n1149.A$seq.miss.bi.recode.vcf.gz -o n1149.A$seq.miss.bi.rename.vcf.gz
bcftools annotate --threads 30 --set-id +"%CHROM:%POS:%REF:%ALT" n1149.A$seq.miss.bi.rename.vcf.gz  -Oz -o n1149.A$seq.miss.bi.rename.id.vcf.gz

bcftools reheader --threads 30 -s $rename n1149.D$seq.miss.bi.recode.vcf.gz -o n1149.D$seq.miss.bi.rename.vcf.gz
bcftools annotate --threads 30 --set-id +"%CHROM:%POS:%REF:%ALT" n1149.D$seq.miss.bi.rename.vcf.gz  -Oz -o n1149.D$seq.miss.bi.rename.id.vcf.gz

parallel tabix {} ::: n1149.*$seq.miss.bi.rename.id.vcf.gz

vcftools --gzvcf n1149.A$seq.miss.bi.rename.id.vcf.gz --missing-indv --out outmiss.n1149.A$seq
vcftools --gzvcf n1149.D$seq.miss.bi.rename.id.vcf.gz --missing-indv --out outmiss.n1149.D$seq

vcftools --gzvcf n1149.A$seq.miss.bi.rename.id.vcf.gz --maf 0.005  --recode --recode-INFO-all --out n1149.A$seq.miss.bi.rename.id.maf
vcftools --gzvcf n1149.D$seq.miss.bi.rename.id.vcf.gz --maf 0.005  --recode --recode-INFO-all --out n1149.D$seq.miss.bi.rename.id.maf

parallel bgzip {} ::: n1149.*$seq.miss.bi.rename.id.maf.recode.vcf
parallel tabix {} ::: n1149.*$seq.miss.bi.rename.id.maf.recode.vcf.gz

cat outmiss* | awk '{count[$1]++; sum2[$1]+=$2; sum4[$1]+=$4}
     END {for (k in count) print k, count[k], sum2[k], sum4[k]}' file.txt | sort -k1,1

```



##### 2.3 Add back all n1149 samples and start to build PCA

```
#!/bin/bash
#SBATCH --nodes=1
#SBATCH --cpus-per-task=30
#SBATCH --mem=200G 
#SBATCH --time=2-00:00:00
#SBATCH --mail-user=weixuan@iastate.edu
#SBATCH --mail-type=ALL
#SBATCH --open-mode=append
#SBATCH --output="job.n1149.%J.out"
#SBATCH --job-name="n1149"


cd /lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/03_Additionaln9VCF/n1149

module load  picard/2.26.2-ufzi2of

picard GatherVcfs \
$(for vcf in *.miss.bi.rename.id.maf.recode.vcf.gz; do echo -I "$vcf"; done) \
-O /lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/04_pcanjtree/n1149.AhDh.miss.bi.rename.id.maf.vcf.gz

cd /lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/04_pcanjtree/

vcf=n1149.AhDh.miss.bi.rename.id.maf.vcf.gz
output=n1149

module load plink/1.90b6.21

#Filtering LD by Plink 
/lustre/hdd/LAS/jfw-lab/weixuan/00_BioinformaticTools/plink --threads 30 --vcf $vcf  \
--indep-pairwise 50 10 0.1 --allow-extra-chr --const-fid \
--out $output

/lustre/hdd/LAS/jfw-lab/weixuan/00_BioinformaticTools/plink --threads 30 --extract $output.prune.in  \
--make-bed --allow-extra-chr --const-fid --out $output \
--recode vcf-iid --vcf $vcf

/lustre/hdd/LAS/jfw-lab/weixuan/00_BioinformaticTools/plink --threads 30 --vcf $vcf --allow-extra-chr --const-fid \
--extract $output.prune.in --recode \
--make-bed --genome --pca 20 var-wts --distance square 1-ibs --out $output

paste -d '\t'  $output.mdist.id $output.mdist >  $output.distmatrix

module load r

Rscript PCA_plot.R

```
check the output [n1149_PCA_tree_wholegenomeSNP.pdf](https://github.com/WeixuanPlant/JingPangenome/blob/main/BPS1149RefGenome/n1149_PCA_tree_wholegenomeSNP.pdf)

##### 2.4 Adding back all n1149 samples and start to build PCA

```
cd /lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/04_pcanjtree/4dsites

module load vcftools

bedfile=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/00_BPS1149/degenotate-out/degeneracy-all-sites-sort.bed
output=n1149

vcftools --gzvcf /lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/04_pcanjtree/n1149.AhDh.miss.bi.rename.id.maf.vcf.gz \
--bed $bedfile --recode --recode-INFO-all --out n1149.AhDh.miss.bi.rename.id.maf.4d


module load plink/1.90b6.21

vcf=n1149.AhDh.miss.bi.rename.id.maf.4d.recode.vcf
output=n1149.4d

#Filtering LD by Plink 
/lustre/hdd/LAS/jfw-lab/weixuan/00_BioinformaticTools/plink --threads 30 --vcf $vcf  \
--indep-pairwise 50 10 0.1 --allow-extra-chr --const-fid \
--out $output

/lustre/hdd/LAS/jfw-lab/weixuan/00_BioinformaticTools/plink --threads 30 --extract $output.prune.in  \
--make-bed --allow-extra-chr --const-fid --out $output \
--recode vcf-iid --vcf $vcf

/lustre/hdd/LAS/jfw-lab/weixuan/00_BioinformaticTools/plink --threads 30 --vcf $vcf --allow-extra-chr --const-fid \
--extract $output.prune.in --recode \
--make-bed --genome --pca 20 var-wts --distance square 1-ibs --out $output

paste -d '\t'  $output.mdist.id $output.mdist >  $output.distmatrix

module load r

Rscript PCA_plot.R


echo "Original:" $(zgrep -cv "#" n1149.AhDh.miss.bi.rename.id.maf.vcf.gz)
echo "4d recode:" $(grep -cv "#" n1149.AhDh.miss.bi.rename.id.maf.4d.recode.vcf)
echo "4d vcf:" $(grep -cv "#" n1149.4d.vcf)

```
