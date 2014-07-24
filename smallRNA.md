## small RNA pipeline from piPipes
This document explains how to run the small RNA pipeline from *piPipes* and how to interpret the output.

The small RNA pipeline contains two modes: single-sample mode and dual-sample mode. Please see the examples below.

### Example 1. Run single small RNA library
#### Install the fly dm3 genome, if haven't done so
```bash
# require internet access
piPipes install -g dm3
```
You will be prompted to define the length of siRNA and piRNA. For fly, our lab uses 20-22 nt for siRNA and 23-29 for piRNA.

#### Download small RNA data from SRA
```bash
# use fastq-dump from SRATools (http://www.ncbi.nlm.nih.gov/Traces/sra/?view=software) to download data and convert to fastq; require internet access
# use cutadapt (https://code.google.com/p/cutadapt/) to remove adaptor
fastq-dump -F -Z SRR010951 | cutadapt -a TCGTATGCCG -O 6 -m 18 --discard-untrimmed - | gzip > Zamore.SRA.ago3_het.ox.ovary.trimmed.fq.gz
```

#### Run the small RNA pipeline
##### Check usage message
```bash
piPipes small
# or
piPipes small -h
```

##### Using default parameters
```bash
# -i: input file
# -g: use fly genome, need the genome dm3 to be installed first
# -o: output directory
piPipes small -i Zamore.SRA.ago3_het.ox.ovary.trimmed.fq.gz -g dm3 -o Zamore.SRA.ago3_het.ox.ovary.piPipes_out 1> Zamore.SRA.ago3_het.ox.ovary.piPipes.stdout 2> Zamore.SRA.ago3_het.ox.ovary.piPipes.stderr
```

##### Debug mode with more information printed to stderr
```bash
# -i: input file
# -g: use fly genome, need the genome dm3 to be installed first
# -o: output directory
piPipes_debug small -i Zamore.SRA.ago3_het.ox.ovary.trimmed.fq.gz -g dm3 -o Zamore.SRA.ago3_het.ox.ovary.piPipes_out 1> Zamore.SRA.ago3_het.ox.ovary.piPipes.stdout 2> Zamore.SRA.ago3_het.ox.ovary.piPipes.stderr
```

##### Run the pipeline with optional parameter
```bash
# -i: input file
# -g: use fly genome, need the genome dm3 to be installed first
# -o: output directory
# -N: Reads used to normalize library; for un-oxidized library, we recommend to use miRNA; for oxidized library, we recommend to use uniqueXmiRNA (unique genomic mappers excluding miRNA and rRNA) or siRNA (non-transposon derived siRNA, including cis-NATs and structural loci)
# -c: number of CPU to use
# -P: A list of Fasta files, delimited by comma, used to do pre-genomic mapping and analysis. After removing reads mappable to rRNA and miRNA hairpin, reads are mapped to miniWhite sequence first. Only the non-miniWhite-mappers are mapped to virus sequence. And only the non-miniWhite, non-virus mappers will be used in the genome mapping and further analysis.
# -O: A list of Fasta files, delimited by comma, used to do post-genomic mapping and analysis. After removing reads mappable rRNA, miRNA hairpin and genome, reads are mapped to gfp sequence first. Only the non-genome non-gfp mappers are mapped to luciferase sequence.
# If more than one sequences are stored in one Fasta file, they will be treated equally. 
# Please only use letters and numbers as filename and USE $HOME instead of ~ to indicate the home directory. Because ~ is not properlly extended unless present at the beginning of a string.
piPipes small -i Zamore.SRA.ago3_het.ox.ovary.trimmed.fq.gz -g dm3 -o Zamore.SRA.ago3_het.ox.ovary.piPipes_out -N uniqueXmiRNA -c 12 -P $HOME/extra_fasta/mini_white.fa,$HOME/extra_fasta/virus.fa -O $HOME/extra_fasta/gfp.fa,$HOME/extra_fasta/luciferase.fa \
	1> Zamore.SRA.ago3_het.ox.ovary.piPipes.stdout 2> Zamore.SRA.ago3_het.ox.ovary.piPipes.stderr
```

##### Interpretation of the output files
The output folder should contain following folders (using `Zamore.SRA.ago3_het.ox.ovary.trimmed.fq.gz` as input)
```shell
input_read_files/
rRNA_mapping/
hairpins_mapping/
bigWig_normalized_by_unique/
genome_mapping/
intersect_genomic_features/
pdfs/
post_genome_mapping/
pre_genome_mapping/
summaries/
transposon_piRNAcluster_mapping_normalized_by_unique/
Zamore.SRA.ago3_het.ox.ovary.trimmed.basic_stats
```
`input_read_files` contains input files for various mapping. All of them are in "insert format"
```bash
# insert format has two fields, sequence and number of time this sequence been read
$ head Zamore.SRA.ago3_het.ox.ovary.trimmed.insert
CCTCCGACTTTTAGCGCTATC	1
TTTGATACAGTGAGGATAGAT	1
TAAGGTTCACTGTAGAGAACCAAGT	1
# insert file directly converted from the Fastq 
Zamore.SRA.ago3_het.ox.ovary.trimmed.insert
# insert file with rRNA mappable reads removed
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.insert
# insert file with reads mappable to miRNA hairpin
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.hairpin.insert
# insert file with reads mappable to miRNA hairpin removed
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.insert
# insert file with reads mappable to genome
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0a.al.insert
# insert file with reads non-mappable to genome
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0a.un.insert
```
`rRNA_mapping` contains information on rRNA mapping. **piPipes** remove reads mappable to rRNA first since rRNA has been known to be the main source of contamination in small RNA, especially fly 2S that is 30 nt and easily cloned. 

However, it has been reported that small RNAs can be produced from tRNA and snoRNA. Thus tRNAs and snoRNAs are not included here.
```bash
cat Zamore.SRA.ago3_het.ox.ovary.trimmed.rRNA.log 
# reads processed: 755156
# reads with at least one reported alignment: 31350 (4.15%)
# reads that failed to align: 723806 (95.85%)
Reported 31350 alignments to 1 output stream(s)
# so 4.15% of the SPECIES are mappable to rRNA 
```

`hairpins_mapping` contains data on microRNA hairpin mapping.
```bash
# BED2 format is a derivative of BED format. Field 1,2,3,6 have same meaning as BED. It uses field 7 to record the original sequence, field  4 to record the number of reads this sequence appears in the original Fastq, field 5 to record the number of times this sequence can be assigned to the sequence
# the filename v0m1 indicate the bowtie mapping parameter -v 0 -m 1, no mismatch allowed and only report unique mappers
$ head Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.hairpin.v0m1.bed2
dme-mir-284	9	28	1	1	+	CCTGGAATTAAGTTGACTG
dme-mir-283	56	82	1	1	+	TATGAAACACTCGGAATTTCAGTTGG
dme-mir-989	140	160	1	1	+	TGATGTGACGTAGTGGAACA
# relative BED2 modified the second and third fields of the BED2 format to report the relative distance of the 5' and 3' ends to the miRBase annotated miRNA
# field 4 still records the number of reads this sequence appeared
# field 5 indicates whether this sequence is defined as 5' arm (1), loop (2) or 3' arm (3) or undefined (0). If more than half of the read overlap with the annotated 5' arm miRNA, it's been annotated as 5' arm. If more than half of the read overlap with the annotated 3' arm miRNA, it's been annotated as 3' arm.
$ head Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.hairpin.v0m1.bed2.relative
dme-mir-989	2	1	1	3	+	TGATGTGACGTAGTGGAACA
dme-mir-989	4	1	1	3	+	ATGTGACGTAGTGGAACA
dme-mir-989	0	-2	126	3	+	TGTGATGTGACGTAGTGGA
dme-mir-989	0	0	10	3	+	TGTGATGTGACGTAGTGGAAC
dme-mir-989	0	-1	10	3	+	TGTGATGTGACGTAGTGGAA
# the following file store the length distribution of reads that can uniquely be assigned to a miRNA. Note that some miRNAs cannot be uniquely mapped to the hairpin index.
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.hairpin.v0m1.lendis
# sum file store the summary information: miRNA name, 5' arm miRNA number of reads, 5' arm miRNA 5' heterogeneity, 5' arm miRNA 3' heterogeneity, 3' arm miRNA number of reads, 3' arm miRNA 5' heterogeneity, 3' arm miRNA 3' heterogeneity.
# heterogeneity is calculated based on The 3'-to-5' exoribonuclease Nibbler shapes the 3' ends of microRNAs bound to Drosophila Argonaute1. Curr Biol. 2011 Nov 22;21(22):1878-87. 
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.hairpin.v0m1.sum
```

### Example 2. Run dual sample mode to compare small RNA libraries from two samples
##### Run single sample mode for each library
```bash
fastq-dump -F -Z SRR010951 | cutadapt -a TCGTATGCCG -O 6 -m 18 --discard-untrimmed - | gzip > Zamore.SRA.ago3_het.ox.ovary.trimmed.fq.gz
piPipes small -i Zamore.SRA.ago3_het.ox.ovary.trimmed.fq.gz -g dm3 -o Zamore.SRA.ago3_het.ox.ovary.piPipes_out 1> Zamore.SRA.ago3_het.ox.ovary.piPipes.stdout 2> Zamore.SRA.ago3_het.ox.ovary.piPipes.stderr
fastq-dump -F -Z SRR010952 | cutadapt -a TCGTATGCCG -O 6 -m 18 --discard-untrimmed - | gzip > Zamore.SRA.ago3_mut.ox.ovary.trimmed.fq.gz
piPipes small -i Zamore.SRA.ago3_mut.ox.ovary.trimmed.fq.gz -g dm3 -o Zamore.SRA.ago3_mut.ox.ovary.piPipes_out 1> Zamore.SRA.ago3_mut.ox.ovary.piPipes.stdout 2> Zamore.SRA.ago3_mut.ox.ovary.piPipes.stderr
```
##### Run dual sample mode
```bash
piPipes small2 -a Zamore.SRA.ago3_het.ox.ovary.piPipes_out -b Zamore.SRA.ago3_mut.ox.ovary.piPipes_out -g dm3 -o Zamore.SRA.S2.ago3_het_vs_ago3_mut.piPipes_out -A ago3Het -B ago3Mut -N siRNA
```
##### Interpretation of the output files



###Flowchart and example figures from our manuscript
******
<img align="left" src="https://dl.dropboxusercontent.com/u/5238651/Figure%20S1-1.png" width="80%" height="80%" />
<img align="left" src="https://dl.dropboxusercontent.com/u/5238651/Figure%20S1-2.png" width="80%" height="80%" />
