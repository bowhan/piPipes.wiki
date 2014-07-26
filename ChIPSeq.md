# piPipes: ChIP-seq pipeline
This document explains how to run the ChIP-seq pipeline from *piPipes* and how to interpret the output.

The ChIP-seq pipeline contains two modes: single-sample mode and dual-sample mode. Please see the examples below.

### Example 1. Run single ChIP-seq library
#### Install the mouse mm9 genome, if haven't done so
```bash
# require internet access
piPipes install -g mm9
```

#### Download ChIP-seq data from SRA
```bash
# use fastq-dump from SRATools (http://www.ncbi.nlm.nih.gov/Traces/sra/?view=software)
# to download data and convert to fastq; require internet access
# --split-3 split the left and right read from paired-end ChIP-seq data
fastq-dump -F --split-3 --gzip -A Hannon.ChIP.input.nos_piwi   SRR646594
fastq-dump -F --split-3 --gzip -A Hannon.ChIP.H3K9me3.nos_piwi SRR646595
```

#### Run the ChIP-seq pipeline
##### Check usage message
```bash
piPipes chip
# or
piPipes chip -h
```

##### Using default parameters
```bash
# -l: left read of  ChIP-seq IP
# -r: right read of ChIP-seq IP
# -L: left read of  ChIP-seq input
# -R: right read of ChIP-seq input
# -g: genome to use
# -o: output directory
# -B: broad peak; used for H3K9me3
piPipes chip \
  -l Hannon.ChIP.H3K9me3.nos_piwi_1.fastq.gz \
  -r Hannon.ChIP.H3K9me3.nos_piwi_2.fastq.gz \
  -L Hannon.ChIP.input.nos_piwi_1.fastq.gz \
  -R Hannon.ChIP.input.nos_piwi_2.fastq.gz \
  -g dm3 \
  -B \
  -o Hannon.ChIP.H3k9me3.nos_piwi.piPipes_out \
  1> Hannon.ChIP.H3k9me3.nos_piwi.piPipes.stdout \
  2> Hannon.ChIP.H3k9me3.nos_piwi.piPipes.stderr
```

##### Run the pipeline with optional parameter
```bash
# -l: left read of  ChIP-seq IP
# -r: right read of ChIP-seq IP
# -L: left read of  ChIP-seq input
# -R: right read of ChIP-seq input
# -g: genome to use
# -o: output directory
# -B: broad peak; used for H3K9me3
# -x: extend this many nucleotide on both sides of genomic features for meta analysis
# -M: Path to BED files for meta-plot analysis on user-defined regions.
piPipes chip \
  -l Hannon.ChIP.H3K9me3.nos_piwi_1.fastq.gz \
  -r Hannon.ChIP.H3K9me3.nos_piwi_2.fastq.gz \
  -L Hannon.ChIP.input.nos_piwi_1.fastq.gz \
  -R Hannon.ChIP.input.nos_piwi_2.fastq.gz \
  -g dm3 \
  -B \
  -x 100 \
  -M region_of_interest1.bed,region_of_interest2.bed \
  -o Hannon.ChIP.H3k9me3.nos_piwi.piPipes_out \
  1> Hannon.ChIP.H3k9me3.nos_piwi.piPipes.stdout \
  2> Hannon.ChIP.H3k9me3.nos_piwi.piPipes.stderr
```

##### Interpretation of the output files


### Example 2. Run dual sample mode to compare ChIP-seq libraries from two samples, each with two biological replicates
##### Run single sample mode for each library
```bash
# download all the data,
fastq-dump -F --split-3 --gzip -A Hannon.ChIP.input.nos_white    SRR646592
fastq-dump -F --split-3 --gzip -A Hannon.ChIP.H3K9me3.nos_white  SRR646593
fastq-dump -F --split-3 --gzip -A Hannon.ChIP.input.nos_piwi     SRR646594
fastq-dump -F --split-3 --gzip -A Hannon.ChIP.H3K9me3.nos_piwi   SRR646595
# run single sample pipeline for control sample
piPipes chip \
  -l Hannon.ChIP.H3K9me3.nos_white_1.fastq.gz \
  -r Hannon.ChIP.H3K9me3.nos_white_2.fastq.gz \
  -L Hannon.ChIP.input.nos_white_1.fastq.gz \
  -R Hannon.ChIP.input.nos_white_2.fastq.gz \
  -g dm3 \
  -c 24 \
  -B \
  -x 100 \
  -o Hannon.ChIP.H3K9me3.nos_white.piPipes_out \
  1> Hannon.ChIP.H3K9me3.nos_white.piPipes.stdout \
  2> Hannon.ChIP.H3K9me3.nos_white.piPipes.stderr
# run single sample pipeline for experimental sample
piPipes chip \
  -l Hannon.ChIP.H3K9me3.nos_piwi_1.fastq.gz \
  -r Hannon.ChIP.H3K9me3.nos_piwi_2.fastq.gz \
  -L Hannon.ChIP.input.nos_piwi_1.fastq.gz \
  -R Hannon.ChIP.input.nos_piwi_2.fastq.gz \
  -g dm3 \
  -c 24 \
  -B \
  -x 100 \
  -o Hannon.ChIP.H3K9me3.nos_piwi.piPipes_out \
  1> Hannon.ChIP.H3K9me3.nos_piwi.piPipes.stdout \
  2> Hannon.ChIP.H3K9me3.nos_piwi.piPipes.stderr
# run dual sample pipeline
piPipes chip2 \
  -a Hannon.ChIP.H3K9me3.nos_white.piPipes_out \
  -b Hannon.ChIP.H3K9me3.nos_piwi.piPipes_out \
  -g dm3 \
  -c 24 \
  -o Hannon.ChIP.H3K9me3.nos_white.vs.nos_piwi \
  -A nos_white \
  -B nos_piwi \
  1> Hannon.ChIP.H3K9me3.nos_white.vs.nos_piwi.stdout \
  2> Hannon.ChIP.H3K9me3.nos_white.vs.nos_piwi.stderr
```


##### Interpretation of the output files


##Flowchart and example figures from our manuscript
******
<img align="left" src="https://dl.dropboxusercontent.com/u/5238651/Figure%20S4.png" width="80%" height="80%" />
