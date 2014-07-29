# piPipes: Degradome/RACE/CAGE-seq pipeline
This document explains how to run the Degradome/RACE/CAGE-seq pipeline from **piPipes** and how to interpret the output.

## Example 1. Run single Degradome-seq library
### Install the mouse mm9 genome, if you haven't done so
```bash
# require internet access
piPipes install -g mm9
```

### Download Degradome-seq and small RNA-seq (optional) data from SRA
```bash
# use fastq-dump from SRATools (http://www.ncbi.nlm.nih.gov/Traces/sra/?view=software)
# to download data and convert to fastq; require internet access
fastq-dump -F --gzip -A Pillai.CAGE.miwi_het.testis.adult SRR363963

# to analyze the cleavage signature between small RNA and degradome/RACE, we also need
# download the small RNA-seq data for the same/similar sample
fastq-dump -F -Z SRR363958 | \
  cutadapt -a TCGTATGCCG -O 6 -m 18 --discard-untrimmed - | \
  gzip > Pillai.SRA.wild_type.testis.adult.trimmed.fq.gz
```

### Run the Degradome-seq pipeline
#### Check usage message
```bash
piPipes deg
# or
piPipes deg -h
```

#### Using default parameters, without small RNA related analysis
```bash
# -i: input fastq or gzipped fastq for the degradome-seq (Single-End)
# -g: use mouse genome mm9
# -c: number of CPUs to use
# -o: output directory
piPipes deg \
  -i Pillai.CAGE.miwi_het.testis.adult.fastq.gz \
  -g mm9 \
  -c 8 \
  -o Pillai.CAGE.miwi_het.testis.adult.piPipes_out \
  1> Pillai.CAGE.miwi_het.testis.adult.piPipes.stdout \
  2> Pillai.CAGE.miwi_het.testis.adult.piPipes.stderr
```
#### Run the pipeline with small RNA analysis (recommended)
```bash
# run small RNA pipeline first
# -i: input small RNA sequencing data in fastq or gzipped fastq format
# -g: use mouse genome mm9
# -c: number of CPUs to use
# -o: output directory
piPipes small \
  -i Pillai.SRA.wild_type.testis.adult.trimmed.fq.gz \
  -g mm9 \
  -o Pillai.SRA.wild_type.testis.adult.piPipes_output \
  -c 8 \
  1> Pillai.SRA.wild_type.testis.adult.piPipes.stdout \
  2> Pillai.SRA.wild_type.testis.adult.piPipes.stderr

# run degradome pipeline with small RNA
# -i: input fastq or gzipped fastq for the degradome-seq (Single-End)
# -g: use mouse genome mm9
# -c: number of CPUs to use
# -o: output directory
# -s: directory with small RNA pipeline output
piPipes deg \
  -i Pillai.CAGE.miwi_het.testis.adult.fastq.gz \
  -g mm9 \
  -s Pillai.SRA.wild_type.testis.adult.piPipes_output \
  -c 8 \
  -o Pillai.CAGE.miwi_het.testis.adult.piPipes_out \
  1> Pillai.CAGE.miwi_het.testis.adult.piPipes.stdout \
  2> Pillai.CAGE.miwi_het.testis.adult.piPipes.stderr
```

### Interpretation of the output files
The output folder should contain following folders
```bash

```
##Flowchart and example figures from our manuscript
******
<img align="left" src="https://dl.dropboxusercontent.com/u/5238651/Figure%20S3.png" width="80%" height="80%" />
