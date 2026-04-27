WORKING_DIR=/path/to/working/dir # CHANGE THIS if not running from arg for dummies dir
PREFIX=species_prefix # CHANGE THIS
PATH_TO_ARGONAUT=.nextflow/assets/emilytrybulec/argonaut # CHANGE THIS if not running from arg for dummies dir

cd $WORKING_DIR

chmod +x .nextflow/assets/emilytrybulec/argonaut/bin/check_samplesheet.py

export NXF_HOME=.nextflow
export NXF_WORK=nxf_work/${PREFIX}_pipeline
export NXF_SINGULARITY_CACHEDIR=nxf_apptainer_cache

rm -rf ${PREFIX}_dag.html
rm -rf ${PREFIX}_report.html
rm -rf ${PREFIX}_trace.txt
rm -rf ${PREFIX}_timeline.html

nextflow run $PATH_TO_ARGONAUT \
  -offline \
  -params-file params.yaml \
  -c configs/anthill_pbs.conf,configs/fix_heredoc.config,my_config \
  -profile singularity \
  -with-report ${PREFIX}_report.html \
  -with-trace ${PREFIX}_trace.txt \
  -with-timeline ${PREFIX}_timeline.html \
  -with-dag ${PREFIX}_dag.html \
  -resume