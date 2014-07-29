# piPipes: Genome-seq pipeline
This document explains how to run the Genome-seq pipeline from **piPipes** and how to interpret the output.

## Example. Run Genome-seq library
### Install the mouse mm9 genome, if you haven't done so
```bash
# require internet access
piPipes install -g dm3
```

### Download Genome-seq data from SRA
```bash
# use fastq-dump from SRATools (http://www.ncbi.nlm.nih.gov/Traces/sra/?view=software)
# to download data and convert to fastq; require internet access
fastq-dump -F --split-3 --gzip -A Theurkauf.GSQ.w1xHar.21day.ovary SRR333512
```

### Run the Genome-seq pipeline
#### Check usage message
```bash
piPipes dna
# or
piPipes dna -h
```

#### Using default parameters
```bash
# -l: left read of  Genome-seq
# -r: right read of Genome-seq
# -g: genome to use
# -o: output directory
piPipes dna \
  -l Theurkauf.GSQ.w1xHar.21day.ovary_1.fastq.gz \
  -r Theurkauf.GSQ.w1xHar.21day.ovary_2.fastq.gz \
  -g dm3 \
  -o Theurkauf.GSQ.w1xHar.21day.ovary.piPipes_out \
  1> Theurkauf.GSQ.w1xHar.21day.ovary.piPipes.stdout \
  2> Theurkauf.GSQ.w1xHar.21day.ovary.piPipes.stderr
```

#### Run the pipeline with optional parameter
```bash
# -l: left read of  Genome-seq
# -r: right read of Genome-seq
# -g: genome to use
# -o: output directory
# -d: VCF filtering depth, passed to "vcfutils.pl varFilter -D" and "retroseq.pl -call -depth"
# -e: Transgene sequence in fasta format. piPipes calls TEMP to identify new transposon
#     insertion site
# -M: Use mrFast and VariationHunter. mrFast requires large amount of memory so
#     it's off by default.
piPipes dna \
  -l Theurkauf.GSQ.w1xHar.21day.ovary_1.fastq.gz \
  -r Theurkauf.GSQ.w1xHar.21day.ovary_2.fastq.gz \
  -g dm3 \
  -d 200 \
  -e P.fa \
  -M  \
  -o Theurkauf.GSQ.w1xHar.21day.ovary.piPipes_out \
  1> Theurkauf.GSQ.w1xHar.21day.ovary.piPipes.stdout \
  2> Theurkauf.GSQ.w1xHar.21day.ovary.piPipes.stderr
```

### Interpretation of the output files

##Flowchart and example figures from our manuscript
******
<img align="left" src="https://dl.dropboxusercontent.com/u/5238651/Figure%20S5.png" width="80%" height="80%" />
<img align="left" src="https://dl.dropboxusercontent.com/u/5238651/genomic_seq.sample.fig.png" width="80%" height="80%" />
