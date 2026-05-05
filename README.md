# argonuat_for_dummies
This is an adaptation of the [argonaut pipeline](https://github.com/emilytrybulec/argonaut) in a way that works on anthill. And maybe mesx? But untested. This works for pacbio hifi, not tested for ONT yet. 

## Input Files
You need 3 input files: 
1. `samplesheet.csv`
2. `params.yaml`
3. `my_config`

`params.yaml` and `my_config` are kind of redundant, but the pipeline only works with both. Don't ask me why. 

### Samplesheet
The `samplesheet.csv` is very simple. Looks like this: 
```{csv}
sample,fastq_1,fastq_2,single_end,read_type
my_sample_pb,path/to/my_sample_pb.fastq.gz,,TRUE,pb
```
This is an example if you have PacBio HIFI long reads. **NOTE:** you MUST have `pb` in the sample name and the `fastq.gz` filename or it won't work. Or `ont` if oxford. You get the point. See the argonaut documentation for more infor. 

### Params file
To run pacbio hifi long read with hifiasm, you won't need to change much. I've commented the lines you need to change. For some reason, the pipeline only runs with compleasm, not busco. So that's why I use it in this file. 

The 3 things you will need to research beforehand: 
1. Which busco lineage to use: You should set this to the lineage closest to your sample. See the list [here](https://busco.ezlab.org/list_of_lineages.html). If I want to run a radiated tortoise from Madagascar, for example, I would use "sauropsida_odb10". 
2. Manual genome size: set this to your best guess. For the radiated tortoise, for example, I would put "2300000000"
3. Kmer_num: I think `21` is a good start, but if your assembly is not looking the way you want you should change this. I'm not the best resource on the nuances here, so you may need to look that up yourself. 

### My_config
Pretty much the same thing as the `params.yaml` file. Go change the things I've commented (will be mostly the exact same things as `params.yaml`). 

## Output Files
All your output files (assembly + QC) will go to what ever directory you specified in your `params.yaml`. 

## How to Run
1. Clone the repo:
```{bash}
git clone https://github.com/raywray/argonuat_for_dummies.git
```
2. Download the cache archive from the GitHub Release:
* Go to the Releases page of this repository:
    https://github.com/raywray/argonuat_for_dummies/releases
* Download all files named:
```{bash}
nxf_cache.tar.gz.part.*
```
Alternatively, using the GitHub CLI:
```{bash}
gh release download v1.0-cache
```
3. Reconstruct and extract the cache directory (where the singularity images live): 
```{bash}
cat nxf_cache.tar.gz.part.* > nxf_cache.tar.gz
tar -xzf nxf_cache.tar.gz
```
This will recreate the nxf_apptainer_cache/ directory containing all required container images.

4. Create your input files (these can be put straight in the `argonaut-for-dummies` dir OR exist elsewhere)
5. Start a `tmux` session so that the pipeline won't stop if you close your machine (install if you don't have tmux)
    ```{bash}
    # create a new background terminal session
    tmux new -s [session_name]
    ```
6. From the new background `tmux` sessions, navigate to the `argonaut-for-dummies` folder
7. Run the pipeline: 
    ```{bash}
    bash run_pipeline.sh
    ```

### `tmux` Notes
- exit out of your tmux session: `ctrl` + `B`, then `D`
- go back into a session: `tmux a -t [session_name]`
- list `tmux` sesssions: `tmux list-sessions`

## Scaffolding
This also works with scaffolding! You'll just have to change the following in the `params.yaml` and `my_config`:
### Params.yaml
```{yaml}
hifiasm: false
ex_assembly: true
existing_assembly: path/to/hifiasm/output/02_assembly/long_read/hifiasm/hifiasm_your_species_T1.asm.p_ctg.fasta
ragtag_scaffold: true
ragtag_reference: path/to/reference.fasta
```
### My_config
```{yaml}
    hifiasm                    = false
    ex_assembly                = true
    ragtag_scaffold            = true
    existing_assembly = "path/to/hifiasm/output/02_assembly/long_read/hifiasm/hifiasm_your_species_T1.asm.p_ctg.fasta"
    ragtag_reference = "path/to/reference.fasta"
```
