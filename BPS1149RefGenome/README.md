## BPS1149 reference genome VCF sorting and population structure analysis

### 1. Input files

#### 1.1 Three VCF sets were received from Jing -- n1140, n12 and n9, in total n1161 samples.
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
#### 1.2 The reference genome BPS1149 and two annotation files for all predicted genes and High Confident (HC) genes were received from Jing
```
>md5sum *
b4d88854b3c48ee34bbf9692f39d6510  BPS1149.genome.fa
5953cfdd1f5cfa30640d6dfa2a1b8423  BPS1149-1_genome.gene.gff3
2ce608ae12aff7ab9da57ab507676601  BPS1149-1_genome.gene.HC.gff3
```
#
### 2. Selecting the 4D (4-fold netural) degenerated sites using [degenotate](https://github.com/harvardinformatics/degenotate)

#### 2.1 For BPS1149 all genes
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

#### 2.2 For HC gene sites:
```
[weixuan@nova19-speedy-7 degenotate-out_HC]$ wc -l degeneracy-all-sites-sort.bed
21924857 degeneracy-all-sites-sort.bed
```

There are intotal `50,943,404` 4-folded degenerated sites in BPS1149 reference genome for both HC and LC genes ('high confident' vs 'low confident'), and only HC counts for 21,924,857 sites. 
#
### 3. For all **n1161** samples
#### 3.1 Mergeing all n1161 VCFs from all three datasets 

```
bcftools merge \
/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/01_Joint_VCF//A$seq.vcf.gz \
/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/03_Additionaln9VCF/n9_A$seq.vcf.gz \
/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/04_12sample/n12_A$seq.vcf.gz \
-Oz -o n1161.A$seq.vcf.gz --threads 30

bcftools merge \
/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/01_Joint_VCF//D$seq.vcf.gz \
/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/03_Additionaln9VCF/n9_D$seq.vcf.gz \
/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/04_12sample/n12_D$seq.vcf.gz \
-Oz -o n1161.D$seq.vcf.gz --threads 30
```

#### 3.2 Filtering biallelic sites from n1161 samples for PCA and NJ reconstruction
```
vcftools --gzvcf n1161.A$seq.vcf.gz --remove-indels \
--max-missing-count 5 --min-alleles 2 --max-alleles 2 \
--min-meanDP 10 --max-meanDP 100 \
--maf 0.005 \
--mac 2 --recode --recode-INFO-all --out n1161.A$seq.miss.bi.maf

vcftools --gzvcf n1161.D$seq.vcf.gz --remove-indels \
--max-missing-count 5 --min-alleles 2 --max-alleles 2 \
--min-meanDP 10 --max-meanDP 100 \
--maf 0.005 \
--mac 2 --recode --recode-INFO-all --out n1161.D$seq.miss.bi.maf

parallel bgzip -f {} ::: n1161.*$seq.miss.bi.maf.recode.vcf
parallel tabix {} ::: n1161.*$seq.miss.bi.maf.recode.vcf.gz

rename=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/04_12sample/n1161newname.txt

bcftools reheader --threads 30 -s $rename n1161.A$seq.miss.bi.maf.recode.vcf.gz -o n1161.A$seq.miss.bi.maf.rename.vcf.gz
bcftools annotate --threads 30 --set-id +"%CHROM:%POS:%REF:%ALT" n1161.A$seq.miss.bi.maf.rename.vcf.gz  -Oz -o n1161.A$seq.miss.bi.maf.rename.id.vcf.gz

bcftools reheader --threads 30 -s $rename n1161.D$seq.miss.bi.maf.recode.vcf.gz -o n1161.D$seq.miss.bi.maf.rename.vcf.gz
bcftools annotate --threads 30 --set-id +"%CHROM:%POS:%REF:%ALT" n1161.D$seq.miss.bi.maf.rename.vcf.gz  -Oz -o n1161.D$seq.miss.bi.maf.rename.id.vcf.gz

rm n1161.A$seq.miss.bi.maf.recode.vcf.gz
rm n1161.D$seq.miss.bi.maf.recode.vcf.gz

rm n1161.A$seq.miss.bi.maf.rename.vcf.gz
rm n1161.D$seq.miss.bi.maf.rename.vcf.gz

parallel tabix {} ::: n1161.*$seq.miss.bi.maf.rename.id.vcf.gz
```

#### 3.3 We first checked the genetic structure of all n1161 samples by PCA.
```
module load  picard/2.26.2-ufzi2of

picard GatherVcfs \
$(for vcf in n1161.*.miss.bi.maf.rename.id.vcf.gz; do echo -I "$vcf"; done) \
-O /lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/05_pcanjtree/n1161.AhDh.miss.bi.maf.rename.id.vcf.gz

cd /lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/05_pcanjtree/

vcf=n1161.AhDh.miss.bi.maf.rename.id.vcf.gz
output=n1161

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
```
NJ tree for n1161 to select back samples: [View PDF](./n1161_badsamplesSelection.pdf)
#
### 4. Preparing VCF for all n1161 samples and subset into three groups: n1149, n1141, n959

#### 4.1 From the above PCA and NJ tree, we first identified n12 samples being **BAD samples**, and remained n1149 samples; Moreover, we also excluded all bad and outgroups samples from n1161 and resulted n1141; Last, we only kept all AD1 related linages (n959) in the VCF and removed all AD2 and AD5 as well.

**note:** the reason why I added `--maf 0.005` is to further asure only the biallelic sites were retained after subsetiing, because vcftools only checked the `--min-alleles 2 --max-alleles 2` from the annotation field which would not being updated after subsetting from n1161.

```
1. n1149 (AD1, AD6, AD7, AD2, AD5, AD3, AD4) = total n1161 - bad n12 samples;  
2. n1141 (AD1, AD6, AD7, AD2, AD5) = toal n1161 - bad 12 samples - outgroup n8 (AD3, AD4);
3. n959 (AD1, AD6, AD7) = toal n1161 - bad 12 samples - outgroup n8 (AD3, AD4) - n182 (AD2, AD5). 
```

```
seq=$(printf %02d ${SLURM_ARRAY_TASK_ID})
echo "$seq"

outputdir=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/05_n1161
set1=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/05_n1161/set1removelist_n12_new.txt
set2=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/05_n1161/set2removelist_n20_new.txt
set3=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/05_n1161/set3removelist_n202_new.txt

#grep -E 'Gb_|Gd' n1161newname.txt | cut -f1 > tmp
#cat tmp set2removelist.txt | sort | uniq > set3removelist.txt

ml vcftools bcftools
module load parallel/20220522-sxcww47

cd $outputdir

outputset1=n1149

vcftools --gzvcf n1161.A$seq.vcf.gz --remove-indels \
--remove $set1 \
--max-missing-count 5 --min-alleles 2 --max-alleles 2 \
--min-meanDP 10 --max-meanDP 100 \
--maf 0.005 \
--mac 2 --recode --recode-INFO-all --out $outputset1.A$seq.miss.bi.maf0005

vcftools --gzvcf n1161.D$seq.vcf.gz --remove-indels \
--remove $set1 \
--max-missing-count 5 --min-alleles 2 --max-alleles 2 \
--min-meanDP 10 --max-meanDP 100 \
--maf 0.005 \
--mac 2 --recode --recode-INFO-all --out $outputset1.D$seq.miss.bi.maf0005


outputset2=n1141

vcftools --gzvcf n1161.A$seq.vcf.gz --remove-indels \
--remove $set2 \
--max-missing-count 5 --min-alleles 2 --max-alleles 2 \
--min-meanDP 10 --max-meanDP 100 \
--maf 0.005 \
--mac 2 --recode --recode-INFO-all --out $outputset2.A$seq.miss.bi.maf0005

vcftools --gzvcf n1161.D$seq.vcf.gz --remove-indels \
--remove $set2 \
--max-missing-count 5 --min-alleles 2 --max-alleles 2 \
--min-meanDP 10 --max-meanDP 100 \
--maf 0.005 \
--mac 2 --recode --recode-INFO-all --out $outputset2.D$seq.miss.bi.maf0005


outputset3=n959

vcftools --gzvcf n1161.A$seq.vcf.gz --remove-indels \
--remove $set3 \
--max-missing-count 5 --min-alleles 2 --max-alleles 2 \
--min-meanDP 10 --max-meanDP 100 \
--maf 0.005 \
--mac 2 --recode --recode-INFO-all --out $outputset3.A$seq.miss.bi.maf0005

vcftools --gzvcf n1161.D$seq.vcf.gz --remove-indels \
--remove $set3 \
--max-missing-count 5 --min-alleles 2 --max-alleles 2 \
--min-meanDP 10 --max-meanDP 100 \
--maf 0.005 \
--mac 2 --recode --recode-INFO-all --out $outputset3.D$seq.miss.bi.maf0005

parallel bgzip -f {} ::: *.*$seq.miss.bi.maf0005.recode.vcf
parallel tabix {} ::: *.*$seq.miss.bi.maf0005.recode.vcf.gz


rename=$outputdir/n1161newname.txt

bcftools reheader --threads 10 -s $rename $outputset1.A$seq.miss.bi.maf0005.recode.vcf.gz -o $outputset1.A$seq.miss.bi.maf0005.rename.vcf.gz
bcftools annotate --threads 10 --set-id +"%CHROM:%POS:%REF:%ALT" $outputset1.A$seq.miss.bi.maf0005.rename.vcf.gz  -Oz -o $outputset1.A$seq.miss.bi.maf0005.rename.id.vcf.gz

bcftools reheader --threads 10 -s $rename $outputset1.D$seq.miss.bi.maf0005.recode.vcf.gz -o $outputset1.D$seq.miss.bi.maf0005.rename.vcf.gz
bcftools annotate --threads 10 --set-id +"%CHROM:%POS:%REF:%ALT" $outputset1.D$seq.miss.bi.maf0005.rename.vcf.gz  -Oz -o $outputset1.D$seq.miss.bi.maf0005.rename.id.vcf.gz

bcftools reheader --threads 10 -s $rename $outputset2.A$seq.miss.bi.maf0005.recode.vcf.gz -o $outputset2.A$seq.miss.bi.maf0005.rename.vcf.gz
bcftools annotate --threads 10 --set-id +"%CHROM:%POS:%REF:%ALT" $outputset2.A$seq.miss.bi.maf0005.rename.vcf.gz  -Oz -o $outputset2.A$seq.miss.bi.maf0005.rename.id.vcf.gz

bcftools reheader --threads 10 -s $rename $outputset2.D$seq.miss.bi.maf0005.recode.vcf.gz -o $outputset2.D$seq.miss.bi.maf0005.rename.vcf.gz
bcftools annotate --threads 10 --set-id +"%CHROM:%POS:%REF:%ALT" $outputset2.D$seq.miss.bi.maf0005.rename.vcf.gz  -Oz -o $outputset2.D$seq.miss.bi.maf0005.rename.id.vcf.gz

bcftools reheader --threads 10 -s $rename $outputset3.A$seq.miss.bi.maf0005.recode.vcf.gz -o $outputset3.A$seq.miss.bi.maf0005.rename.vcf.gz
bcftools annotate --threads 10 --set-id +"%CHROM:%POS:%REF:%ALT" $outputset3.A$seq.miss.bi.maf0005.rename.vcf.gz  -Oz -o $outputset3.A$seq.miss.bi.maf0005.rename.id.vcf.gz

bcftools reheader --threads 10 -s $rename $outputset3.D$seq.miss.bi.maf0005.recode.vcf.gz -o $outputset3.D$seq.miss.bi.maf0005.rename.vcf.gz
bcftools annotate --threads 10 --set-id +"%CHROM:%POS:%REF:%ALT" $outputset3.D$seq.miss.bi.maf0005.rename.vcf.gz  -Oz -o $outputset3.D$seq.miss.bi.maf0005.rename.id.vcf.gz

rm *.A$seq.miss.bi.maf0005.recode.vcf.gz*
rm *.D$seq.miss.bi.maf0005.recode.vcf.gz*

rm *.A$seq.miss.bi.maf0005.rename.vcf.gz*
rm *.D$seq.miss.bi.maf0005.rename.vcf.gz*

parallel tabix {} ::: *.*$seq.miss.bi.maf0005.rename.id.vcf.gz
```

#### 4.2 Megring all filtered VCFs for each **set** and prepare for downstream analysis
```
module load  picard/2.26.2-ufzi2of

picard GatherVcfs \
$(for vcf in n1149.*.miss.bi.maf0005.rename.id.vcf.gz; do echo -I "$vcf"; done) \
-O $outputdir/$output.AhDh.miss.bi.maf0005.rename.id.vcf.gz

picard GatherVcfs \
$(for vcf in n1141.*.miss.bi.maf0005.rename.id.vcf.gz; do echo -I "$vcf"; done) \
-O $outputdir/$output.AhDh.miss.bi.maf0005.rename.id.vcf.gz

picard GatherVcfs \
$(for vcf in n959.*.miss.bi.maf0005.rename.id.vcf.gz; do echo -I "$vcf"; done) \
-O $outputdir/$output.AhDh.miss.bi.maf0005.rename.id.vcf.gz
```

#### 4.3 After checking the outputs carefully, we decideced not to include the LD prune-in filter in VCF filter, due to high proportions of Cultivars/early-domesticated (Landrace1/2) in our datasets.

##### 4.3.1 For n1149 no LD but with 4D sites, kept sites with `MAF > 5%` 
```
bedfile=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/00_BPS1149/degenotate-out_HC/degeneracy-all-sites-sort.bed

vcftools --gzvcf /lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/06_PCA_NJtree/00_n1149_maf0005/n1149.AhDh.miss.bi.maf0005.rename.id.vcf.gz \
--bed $bedfile --maf 0.05 --recode --recode-INFO-all --out $output.AhDh.miss.bi.maf005.rename.id.4d

vcf=n1149.AhDh.miss.bi.maf005.rename.id.4d.recode.vcf

/lustre/hdd/LAS/jfw-lab/weixuan/00_BioinformaticTools/plink --threads 10 --vcf $vcf --allow-extra-chr --const-fid --recode \
--make-bed --genome --pca 20 var-wts --distance square 1-ibs --out $output

paste -d '\t'  $output.mdist.id $output.mdist >  $output.distmatrix

module load r
Rscript PCA_plot.R
```

##### Additional `caster` tree running using 4D VCF
```
vcf=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/06_PCA_NJtree/06_n1149_4d_maf005/n1149.AhDh.miss.bi.maf005.rename.id.4d.recode.vcf
python /lustre/hdd/LAS/jfw-lab/weixuan/00_BioinformaticTools/ASTER/bin/vcf2phylip.py -i $vcf -f
/lustre/hdd/LAS/jfw-lab/weixuan/00_BioinformaticTools/ASTER/bin/caster-site -t 30 --ambiguity 1 -i n1149.AhDh.miss.bi.maf005.rename.id.4d.recode.min4.fasta -o n1149.4d.maf005.caster.tre 2>LOG_FILE
```

##### 4.3.2 For n1149 no LD and no 4D sites, kept sites with `MAF > 5%` 
```
output=n1149.no4d.nold
module load vcftools

vcftools --gzvcf /lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/06_PCA_NJtree/00_n1149_maf0005/n1149.AhDh.miss.bi.maf0005.rename.id.vcf.gz \
--maf 0.05 --recode --recode-INFO-all --out $output.AhDh.miss.bi.maf005.rename

vcf=$output.AhDh.miss.bi.maf005.rename.recode.vcf

/lustre/hdd/LAS/jfw-lab/weixuan/00_BioinformaticTools/plink --threads 30 --vcf $vcf \
--allow-extra-chr --const-fid --recode \
--make-bed --genome --pca 20 var-wts --distance square 1-ibs --out $output

paste -d '\t'  $output.mdist.id $output.mdist >  $output.distmatrix

module load r
Rscript PCA_plot.R
```

##### 4.3.3 For n1141 no LD but with 4D sites, kept sites with `MAF > 5%` 
```
bedfile=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/00_BPS1149/degenotate-out_HC/degeneracy-all-sites-sort.bed
outputdir=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/06_PCA_NJtree/07_n1141_4d_maf005
output=n1141

module load vcftools

vcftools --gzvcf /lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/06_PCA_NJtree/01_n1141_maf0005/n1141.AhDh.miss.bi.maf0005.rename.id.vcf.gz \
--bed $bedfile --maf 0.05 --recode --recode-INFO-all --out $output.AhDh.miss.bi.maf005.rename.id.4d

vcf=../n1141.AhDh.miss.bi.maf005.rename.id.4d.recode.vcf

/lustre/hdd/LAS/jfw-lab/weixuan/00_BioinformaticTools/plink --threads 10 --vcf $vcf --allow-extra-chr --const-fid --recode \
--make-bed --genome --pca 20 var-wts --distance square 1-ibs --out $output

paste -d '\t'  $output.mdist.id $output.mdist >  $output.distmatrix

module load r
Rscript ../PCA_plot.R
```

##### Additional `caster` tree running using 4D VCF
```
vcf=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/06_PCA_NJtree/07_n1141_4d_maf005/n1141.AhDh.miss.bi.maf005.rename.id.4d.recode.vcf
python /lustre/hdd/LAS/jfw-lab/weixuan/00_BioinformaticTools/ASTER/bin/vcf2phylip.py -i $vcf -f
/lustre/hdd/LAS/jfw-lab/weixuan/00_BioinformaticTools/ASTER/bin/caster-site -t 30 --ambiguity 1 -i n1141.AhDh.miss.bi.maf005.rename.id.4d.recode.min4.fasta -o n1141.4d.maf005.caster.tre 2>LOG_FILE
```

##### 4.3.4 For n1141 no LD and no 4D sites, kept sites with `MAF > 5%` 
```
output=n1141.no4d.nold
module load vcftools

vcftools --gzvcf /lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/06_PCA_NJtree/01_n1141_maf0005/n1141.AhDh.miss.bi.maf0005.rename.id.vcf.gz \
--maf 0.05 --recode --recode-INFO-all --out $output.AhDh.miss.bi.maf005.rename

vcf=$output.AhDh.miss.bi.maf005.rename.recode.vcf

/lustre/hdd/LAS/jfw-lab/weixuan/00_BioinformaticTools/plink --threads 30 --vcf $vcf \
--allow-extra-chr --const-fid --recode \
--make-bed --genome --pca 20 var-wts --distance square 1-ibs --out $output

paste -d '\t'  $output.mdist.id $output.mdist >  $output.distmatrix

module load r
Rscript PCA_plot.R
```

##### 4.3.5 For n959 no LD but with 4D sites, kept sites with `MAF > 5%` 
```
bedfile=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/00_BPS1149/degenotate-out_HC/degeneracy-all-sites-sort.bed
outputdir=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/06_PCA_NJtree/08_n959_4d_maf005
output=n959

cd $outputdir

module load vcftools

vcftools --gzvcf /lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/06_PCA_NJtree/02_n959_maf0005/n959.AhDh.miss.bi.maf0005.rename.id.vcf.gz \
--bed $bedfile --maf 0.05 --recode --recode-INFO-all --out $output.AhDh.miss.bi.maf005.rename.id.4d

vcf=../n959.AhDh.miss.bi.maf005.rename.id.4d.recode.vcf

/lustre/hdd/LAS/jfw-lab/weixuan/00_BioinformaticTools/plink --threads 10 --vcf $vcf --allow-extra-chr --const-fid --recode \
--make-bed --genome --pca 20 var-wts --distance square 1-ibs --out $output

paste -d '\t'  $output.mdist.id $output.mdist >  $output.distmatrix

module load r
Rscript ../PCA_plot.R
```

##### Additional `caster` tree running using 4D VCF
```
vcf=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/06_PCA_NJtree/08_n959_4d_maf005/n959.AhDh.miss.bi.maf005.rename.id.4d.recode.vcf
python /lustre/hdd/LAS/jfw-lab/weixuan/00_BioinformaticTools/ASTER/bin/vcf2phylip.py -i $vcf -f
/lustre/hdd/LAS/jfw-lab/weixuan/00_BioinformaticTools/ASTER/bin/caster-site -t 30 --ambiguity 1 -i n959.AhDh.miss.bi.maf005.rename.id.4d.recode.min4.fasta -o n959.4d.maf005.caster.tre 2>LOG_FILE
```

##### 4.3.5 For n959 no LD and no 4D sites, kept sites with `MAF > 5%` 
```
output=n959.no4d.nold
module load vcftools

vcftools --gzvcf /lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/06_PCA_NJtree/02_n959_maf0005/n959.AhDh.miss.bi.maf0005.rename.id.vcf.gz  \
--maf 0.05 --recode --recode-INFO-all --out $output.AhDh.miss.bi.maf005.rename

vcf=$output.AhDh.miss.bi.maf005.rename.recode.vcf

/lustre/hdd/LAS/jfw-lab/weixuan/00_BioinformaticTools/plink --threads 10 --vcf $vcf \
--allow-extra-chr --const-fid --recode \
--make-bed --genome --pca 20 var-wts --distance square 1-ibs --out $output

paste -d '\t'  $output.mdist.id $output.mdist >  $output.distmatrix

module load r
Rscript PCA_plot.R
```
**INSERT PDF Here**
#
### 5. Genetic structure analysis for n1141 and n959 via LEA
#### 5.1 Convert PLINK `ped` format into `geno` and `lfmm` format using script [step1PCA_LEA3.R](https://github.com/WeixuanPlant/JingPangenome/blob/main/BPS1149RefGenome/step1PCA_LEA3.R)
```
module load r

Rscript step1PCA_LEA3.R

cut -d ' ' -f 2 *.ped > samplename.txt
```

#### 5.2 Running LEA from K = 1 to K = 40 as array (40 array), and each K replicated for 10 times using script [step2_run_snmfparallele.R](https://github.com/WeixuanPlant/JingPangenome/blob/main/BPS1149RefGenome/step2_run_snmfparallele.R)
```
#SBATCH --array=1-40

module load r

K_values=${SLURM_ARRAY_TASK_ID}
echo "Running LEA with K=$K_values"
mkdir -p "snmf_results/snmf_K${K_values}"

cd snmf_results/snmf_K${K_values}

cp /lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/06_PCA_NJtree/07_n1141_4d_maf005/noLD/LEA/n1141.4d.nold.geno ./
Rscript /lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/06_PCA_NJtree/07_n1141_4d_maf005/noLD/LEA/step2_run_snmfparallele.R "$K_values"
```

#### 5.3 Combining the outputs of different Ks into one 
```
module load r

R
### below should be done in R
library(LEA)
library(tidyverse)
library(hues)
library(parallel)
library(ggplot2)

for (K in 2:40) { 
project_path <- file.path(paste0("snmf_K", K), "n1141.4d.nold.snmfProject") 
combinedProject <- combine.snmfProject("snmf_K1/n1141.4d.nold.snmfProject", project_path)}

cut -d ' ' -f 2 *.ped > samplename.txt
```

#### 5.4 make the final plot using [step3_LEA_plot.R](https://github.com/WeixuanPlant/JingPangenome/blob/main/BPS1149RefGenome/step3_LEA_plot.R)

```
module load r
Rscript step3_LEA_plot.R
```
#
### 6. VCF filtering for GWAS samples

#### 6.1 n419 sample biallelic SNP filtering without missing data, and MAF > 1%
```
#SBATCH --array=1-13

seq=$(printf %02d ${SLURM_ARRAY_TASK_ID})
echo "$seq"

#cat n419_subsample.txt n160_subsetlist.txt > n579_samplelist.txt
#grep -w -F -f n579_samplelist.txt n1161newname.txt > subsetn579.txt
#grep -w -F -f n579_samplelist.txt n1161newname.txt | grep 'Cultivar' | cut -f1 > subsetn419.txt

Dir=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/05_n1161
output=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/old_06_pcanjtree/n579

ml bcftools vcftools
mkdir -p n419vcf

vcftools \
    --gzvcf $Dir/n1161.A$seq.vcf.gz \
    --keep subsetn419.txt \
    --remove-indels \
    --min-alleles 2 \
    --max-alleles 2 \
    --max-missing 1 \
    --maf 0.01 \
    --recode --recode-INFO-all \
    --out $output/n419vcf/n419.A$seq.bi.maf001

vcftools \
    --gzvcf $Dir/n1161.D$seq.vcf.gz \
    --keep subsetn419.txt \
    --remove-indels \
    --min-alleles 2 \
    --max-alleles 2 \
    --max-missing 1 \
    --maf 0.01 \
    --recode --recode-INFO-all \
    --out $output/n419vcf/n419.D$seq.bi.maf001
	
cd $output/n419vcf

module load parallel/20220522-sxcww47
parallel bgzip -f {} ::: n419.*$seq.bi.maf001.recode.vcf
parallel tabix {} ::: n419.*$seq.bi.maf001.recode.vcf.gz
```
```
module load  picard/2.26.2-ufzi2of

picard GatherVcfs \
$(for vcf in n419*.vcf.gz; do echo -I "$vcf"; done) \
-O n419.bi.maf001.vcf.gz

tabix n419.bi.maf001.vcf.gz
```

#### 6.2 n579 sample biallelic SNP filtering without missing data, and MAF > 1%
```
#SBATCH --array=1-13

seq=$(printf %02d ${SLURM_ARRAY_TASK_ID})
echo "$seq"

#cat n419_subsample.txt n160_subsetlist.txt > n579_samplelist.txt
#grep -w -F -f n579_samplelist.txt n1161newname.txt > subsetn579.txt
#grep -w -F -f n579_samplelist.txt n1161newname.txt | grep 'Cultivar' | cut -f1 > subsetn419.txt

Dir=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/05_n1161
output=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/old_06_pcanjtree/n579

ml bcftools vcftools
mkdir -p n579vcf

vcftools \
    --gzvcf $Dir/n1161.A$seq.vcf.gz \
    --keep subsetn579.txt \
    --remove-indels \
    --min-alleles 2 \
    --max-alleles 2 \
    --max-missing 1 \
    --maf 0.01 \
    --recode --recode-INFO-all \
    --out $output/n579vcf/n579.A$seq.bi.maf001

vcftools \
    --gzvcf $Dir/n1161.D$seq.vcf.gz \
    --keep subsetn579.txt \
    --remove-indels \
    --min-alleles 2 \
    --max-alleles 2 \
    --max-missing 1 \
    --maf 0.01 \
    --recode --recode-INFO-all \
    --out $output/n579vcf/n579.D$seq.bi.maf001
	
cd $output/n579vcf

module load parallel/20220522-sxcww47
parallel bgzip -f {} ::: n579.*$seq.bi.maf001.recode.vcf
parallel tabix {} ::: n579.*$seq.bi.maf001.recode.vcf.gz
```
```
module load  picard/2.26.2-ufzi2of

picard GatherVcfs \
$(for vcf in n579*.vcf.gz; do echo -I "$vcf"; done) \
-O n579.bi.maf001.vcf.gz

tabix n579.bi.maf001.vcf.gz
```

```
#!/bin/bash
#SBATCH --nodes=1
#SBATCH --cpus-per-task=30
#SBATCH --mem=150G
#SBATCH --time=1-00:00:00
#SBATCH --mail-user=weixuan@iastate.edu
#SBATCH --mail-type=ALL
#SBATCH --output="job.n1149.%J.out"
#SBATCH --job-name="pan_n1149"
#SBATCH --array=1-13

seq=$(printf %02d ${SLURM_ARRAY_TASK_ID})
echo "$seq"

#cat n419_subsample.txt n160_subsetlist.txt > n579_samplelist.txt
#grep -w -F -f n579_samplelist.txt n1161newname.txt > subsetn579.txt
#grep -w -F -f n579_samplelist.txt n1161newname.txt | grep 'Cultivar' | cut -f1 > subsetn419.txt

Dir=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/05_n1161
output=/lustre/hdd/LAS/jfw-lab/weixuan/11_JingPangenome/01_BPS1149ref/old_06_pcanjtree/n579

ml bcftools vcftools
mkdir -p n160vcf

vcftools \
    --gzvcf $Dir/n1161.A$seq.vcf.gz \
    --keep n160_subsetlist.txt \
    --remove-indels \
    --min-alleles 2 \
    --max-alleles 2 \
    --max-missing 1 \
    --maf 0.01 \
    --recode --recode-INFO-all \
    --out $output/n160vcf/n160.A$seq.bi.maf001

vcftools \
    --gzvcf $Dir/n1161.D$seq.vcf.gz \
    --keep n160_subsetlist.txt \
    --remove-indels \
    --min-alleles 2 \
    --max-alleles 2 \
    --max-missing 1 \
    --maf 0.01 \
    --recode --recode-INFO-all \
    --out $output/n160vcf/n160.D$seq.bi.maf001

cd $output/n160vcf

module load parallel/20220522-sxcww47
parallel bgzip -f {} ::: n160.*$seq.bi.maf001.recode.vcf
parallel tabix {} ::: n160.*$seq.bi.maf001.recode.vcf.gz

```
```
module load  picard/2.26.2-ufzi2of

picard GatherVcfs \
$(for vcf in n160*.vcf.gz; do echo -I "$vcf"; done) \
-O n160.bi.maf001.vcf.gz

tabix n160.bi.maf001.vcf.gz
```
