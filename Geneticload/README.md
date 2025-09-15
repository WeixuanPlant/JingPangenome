This is for genetic load test for wild cotton pop-gene and pangenome 

Installation of Cactus from github
```
git clone https://github.com/ComparativeGenomicsToolkit/cactus.git --recursive
```

Install using python virtual environment
```
module load py-virtualenv/20.26.5-py311-kubxmor
cd cactus/

python3 -m virtualenv  cactus_env
echo "export PATH=$(pwd)/bin:\$PATH" >> cactus_env/bin/activate
echo "export PYTHONPATH=$(pwd)/lib:\$PYTHONPATH" >> cactus_env/bin/activate
echo "export LD_LIBRARY_PATH=$(pwd)/lib:$LD_LIBRARY_PATH" >> cactus_env/bin/activate
source cactus_env/bin/activate
python3 -m pip install -U setuptools pip wheel
python3 -m pip install -U .
python3 -m pip install -U -r ./toil-requirement.txt

source /lustre/hdd/LAS/jfw-lab/weixuan/00_BioinformaticTools/cactus/cactus_env/bin/activate
```

Running cactus 
```
ml singularity

# For that docker thingy, check this link belowe
# https://github.com/ComparativeGenomicsToolkit/cactus/releases?utm_source=chatgpt.com

singularity pull cactus_v2.9.9.sif docker://quay.io/comparative-genomics-toolkit/cactus:v2.9.9
singularity exec --home /lustre/hdd/LAS/jfw-lab/weixuan/00_BioinformaticTools/cactus/ /lustre/hdd/LAS/jfw-lab/weixuan/00_BioinformaticTools/cactus/cactus_v2.9.9.sif cactus --help
```
