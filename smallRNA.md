# piPipes: small RNA pipeline
This document explains how to run the small RNA pipeline from **piPipes** and how to interpret the output.

The small RNA pipeline contains two modes: single-sample mode and dual-sample mode. Please see the examples below.

## Example 1. Run single small RNA library
### Install the fly dm3 genome, if you haven't done so
```bash
# require internet access
piPipes install -g dm3
```
You will be prompted to define the length of siRNA and piRNA. For fly, our lab uses 20-22 nt for siRNAs and 23-29 for piRNAs.

### Download small RNA data from SRA
```bash
# use fastq-dump from SRATools (http://www.ncbi.nlm.nih.gov/Traces/sra/?view=software)
# to download data and convert to fastq; require internet access
# use cutadapt (https://code.google.com/p/cutadapt/) to remove adaptor
fastq-dump -F -Z SRR010951 | \
	cutadapt -a TCGTATGCCG -O 6 -m 18 --discard-untrimmed - | \
	gzip > Zamore.SRA.ago3_het.ox.ovary.trimmed.fq.gz
```

### Run the small RNA pipeline
#### Check usage message
```bash
piPipes small
# or
piPipes small -h
```

#### Using default parameters
```bash
# -i: input file
# -g: use fly genome, need the genome dm3 to be installed first
# -o: output directory
piPipes small \
	-i Zamore.SRA.ago3_het.ox.ovary.trimmed.fq.gz \
	-g dm3 \
	-o Zamore.SRA.ago3_het.ox.ovary.piPipes_out \
	1> Zamore.SRA.ago3_het.ox.ovary.piPipes.stdout \
	2> Zamore.SRA.ago3_het.ox.ovary.piPipes.stderr
```

#### Debug mode with more information printed to stderr
```bash
# -i: input file
# -g: use fly genome, need the genome dm3 to be installed first
# -o: output directory
piPipes_debug small \
	-i Zamore.SRA.ago3_het.ox.ovary.trimmed.fq.gz \
	-g dm3 \
	-o Zamore.SRA.ago3_het.ox.ovary.piPipes_out \
	1> Zamore.SRA.ago3_het.ox.ovary.piPipes.stdout \
	2> Zamore.SRA.ago3_het.ox.ovary.piPipes.stderr
```

#### Run the pipeline with optional parameter
```bash
# -i: input file
# -g: use fly genome, need the genome dm3 to be installed first
# -o: output directory
# -N: Reads used to normalize library;
# 		for un-oxidized library, we recommend to use miRNA;
#		for oxidized library, we recommend to use uniqueXmiRNA (unique genomic mappers
#		excluding miRNA and rRNA) or siRNA (non-transposon derived siRNA,
#		including cis-NATs and structural loci)
# -c: number of CPU to use
# -P: A list of Fasta files, delimited by comma, used to do pre-genomic mapping and analysis.
#		After removing reads mappable to rRNA and miRNA hairpin, reads are mapped to
#		miniWhite sequence first. Only the non-miniWhite-mappers are mapped to virus sequence.
#		And only the non-miniWhite, non-virus mappers will be used in the genome mapping
#		and further analysis.
# -O: A list of Fasta files, delimited by comma, used to do post-genomic mapping and analysis.
#		After removing reads mappable rRNA, miRNA hairpin and genome, reads are mapped
#		to gfp sequence first. Only the non-genome non-gfp mappers are mapped to
#		luciferase sequence.
# If more than one sequences are stored in one Fasta file, they will be treated equally.
# Please only use letters and numbers as filename
# USE $HOME instead of ~ to indicate the home directory. Because ~ is not properlly
#	extended unless present at the beginning of a string.
piPipes small \
	-i Zamore.SRA.ago3_het.ox.ovary.trimmed.fq.gz \
	-g dm3 \
	-o Zamore.SRA.ago3_het.ox.ovary.piPipes_out \
	-N uniqueXmiRNA \
	-c 12 \
	-P $HOME/extra_fasta/mini_white.fa,$HOME/extra_fasta/virus.fa \
	-O $HOME/extra_fasta/gfp.fa,$HOME/extra_fasta/luciferase.fa \
	1> Zamore.SRA.ago3_het.ox.ovary.piPipes.stdout \
	2> Zamore.SRA.ago3_het.ox.ovary.piPipes.stderr
```

### Interpretation of the output files
The output folder should contain following folders
```bash
# using `Zamore.SRA.ago3_het.ox.ovary.trimmed.fq.gz` as input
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

`input_read_files/` contains input files for various mapping. All of them are in "insert format"
```bash
# insert format has two fields, sequence and number of time this sequence been read
$ head -3 Zamore.SRA.ago3_het.ox.ovary.trimmed.insert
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

`rRNA_mapping/` contains information on rRNA mapping. **piPipes** removes reads mappable to rRNA first since rRNA has been known to be the main source of contamination in small RNA, especially fly 2S that is 30 nt and easily cloned.

However, it has been reported that small RNAs can be produced from tRNA and snoRNA. Thus tRNAs and snoRNAs are not included here.
```bash
cat Zamore.SRA.ago3_het.ox.ovary.trimmed.rRNA.log
# reads processed: 755156
# reads with at least one reported alignment: 31350 (4.15%)
# reads that failed to align: 723806 (95.85%)
Reported 31350 alignments to 1 output stream(s)
# so 4.15% of the SPECIES are mappable to rRNA
```

`hairpins_mapping/` contains data on microRNA hairpin mapping.
```bash
# BED2 format is a derivative of BED format. Field 1,2,3,6 have same meaning as BED.
#	It uses field 7 to record the original sequence, field  4 to record the number of reads
#	this sequence appears in the original Fastq, field 5 to record the number of times
#	this sequence can be assigned to the sequence
# the filename v0m1 indicate the bowtie mapping parameter -v 0 -m 1,
#	no mismatch allowed and only report unique mappers
$ head -3 Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.hairpin.v0m1.bed2
dme-mir-284	9	28	1	1	+	CCTGGAATTAAGTTGACTG
dme-mir-283	56	82	1	1	+	TATGAAACACTCGGAATTTCAGTTGG
dme-mir-989	140	160	1	1	+	TGATGTGACGTAGTGGAACA
# relative BED2 modified the second and third fields of the BED2 format to report
#	the relative distance of the 5' and 3' ends to the miRBase annotated miRNA
# field 4 still records the number of reads this sequence appeared
# field 5 indicates whether this sequence is defined as 5' arm (1), loop (2) or 3' arm (3) or undefined (0).
#	If more than half of the read overlap with the annotated 5' arm miRNA, it's been annotated as 5' arm.
#	If more than half of the read overlap with the annotated 3' arm miRNA, it's been annotated as 3' arm.
$ head -5 Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.hairpin.v0m1.bed2.relative
dme-mir-989	2	1	1	3	+	TGATGTGACGTAGTGGAACA
dme-mir-989	4	1	1	3	+	ATGTGACGTAGTGGAACA
dme-mir-989	0	-2	126	3	+	TGTGATGTGACGTAGTGGA
dme-mir-989	0	0	10	3	+	TGTGATGTGACGTAGTGGAAC
dme-mir-989	0	-1	10	3	+	TGTGATGTGACGTAGTGGAA
# the following file store the length distribution of reads that can uniquely be assigned to a miRNA.
#	Note that some miRNAs cannot be uniquely mapped to the hairpin index.
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.hairpin.v0m1.lendis
# sum file store the summary information:
# miRNA name, 5' arm miRNA number of reads, 5' arm miRNA 5' heterogeneity, 5' arm miRNA 3' heterogeneity,
#	3' arm miRNA number of reads, 3' arm miRNA 5' heterogeneity, 3' arm miRNA 3' heterogeneity.
# heterogeneity is calculated based on :
# The 3'-to-5' exoribonuclease Nibbler shapes the 3' ends of microRNAs bound to Drosophila Argonaute1.
#	Curr Biol. 2011 Nov 22;21(22):1878-87.
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.hairpin.v0m1.sum
```
`pre_genome_mapping/` contains output of pre-genome mapping. It is empty since we didn't use `-P` option.

`genome_mapping/` contains output of genomic mapping
```bash
# although piPipes directly map reads to miRNA hairpin before genomic mapping,
# it is still useful to know where miRNA come from in the genome.
# thus the pipeline also provides the coordinate of miRNA hairpin derived reads
# in BED2 format; note that dm3v0a means no mismatch but report all mappers.
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.hairpin.dm3v0a.log
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.hairpin.dm3v0a.bed2
# all the multiple mappers can be retrieved using the fifth fields
$ awk '$5>1'  Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.hairpin.dm3v0a.bed2 | head -3
chr3LHet	1092010	1092029	1	3	-	TTAAATATCTGTGTGTGAA
chr2RHet	1322896	1322915	1	3	-	TTAAATATCTGTGTGTGAA
chr2RHet	549436	549455	1	3	-	TTAAATATCTGTGTGTGAA
# this sequence TTAAATATCTGTGTGTGAA was only read once but can be mapped to 3 loci

# the following 3 files store log and loci for genome mapping
# all: unique and multiple mappers; unique: unique mappers only
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0.all.log
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0.all.bed2
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0.unique.bed2
# this file has added hairpin mapper information
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0.unique.+hairpin.bed2

# the following two file separate siRNAs and piRNAs from the rest of the reads,
# based on the length defined by the user during the "install" step of this genome
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0.all.siRNA.bed2
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0.all.piRNA.bed2

# the following 3 files store the length distribution. The filenames are self-explanatory
# note that pdfs of length distribution has been generated and stored in the pdfs folder.
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0.unique.bed2.lendis
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0.all.bed2.+hairpin.lendis
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0.unique.bed2.+hairpin.lendis
```

`bigWig_normalized_by_unique/` store files useful for [UCSC genome browser](http://genome.ucsc.edu/)
```bash
# bigWig format  can be used by UCSC genome browser via URL (without uploading)
# Watson and Crick strands were separated.  The single has been normalized by the method
# the user chose. Note that the filename contains this information, so if the user decides to run
# a second time with different normalization method, they won't get overwritten.
# Also note that ONLY the 5' end of reads were used, since the SEED sequence was defined there
# 3' end of small RNAs usually have heterogeneity

# the following 2 file contains the information on all mappers. The weight of each reads has been
# partitioned by the number of loci it can be mapped.
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0.all.sorted.Watson.bigWig
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0.all.sorted.Crick.bigWig
# the following 2 file contains the information on unique mappers.
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0.all.sorted.uniq.Watson.bigWig
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0.all.sorted.uniq.Crick.bigWig

# the following 4 files contain only the piRNAs signal. They were simply separated by the length.
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0.all.piRNA.sorted.Watson.bigWig
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0.all.piRNA.sorted.Crick.bigWig
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0.all.piRNA.sorted.uniq.Crick.bigWig
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0.all.piRNA.sorted.uniq.Watson.bigWig

# Example of loading this to UCSC genome browser.
# 1. upload those bigWig files to a server
# 2. go to "Add Custom Tracks" in UCSC genome browser
# 3. pasting something like:
track name=Ago3het(+) maxHeightPixels=25 alwaysZero=on  autoScale=on  yLineMark=0 yLineOnOff=on type=bigWig \
color=255,0,0 visibility=full \
bigDataUrl=http://X/Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0.all.piRNA.sorted.uniq.Watson.bigWig
track name=Ago3het(-) maxHeightPixels=25 alwaysZero=on  autoScale=on  yLineMark=0 yLineOnOff=on type=bigWig \
color=0,0,255 visibility=full \
bigDataUrl=http://X/Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0.all.piRNA.sorted.uniq.Crick.bigWig
```

`intersect_genomic_features/` contains information on siRNAs/piRNAs that has been assigned to each genomic feature
```bash
# the genomic feature is defined in /piPipes/common/dm3/genomic_features.
# please see the installation document for more details
# the following are all files for one genomic feature "pirna cluster"

# including 3 length distribution for uniquely mapped reads with all length, siRNA and piRNA
# multiple mappers can be assigned to more than one genomic features; and many of the genomic features are
# not exclusive to each other; so we decide to only look at unique mappers
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0.all.x_rpmk_MASK.bed2.intersect_with_piRNA_Cluster.lendis
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0.all.x_rpmk_MASK.bed2.intersect_with_piRNA_Cluster.siRNA.lendis
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0.all.x_rpmk_MASK.bed2.intersect_with_piRNA_Cluster.piRNA.lendis
# the following 3 files are nucleotide composition 30 nt upstream and 30 nt downstream of the 5' end
# of the unique mappers that assigned to this genomic feature.
# To avoid few abundance reads dominates this analysis, we treat each sequence equally here
# as if they were all sequenced once
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0.all.x_rpmk_MASK.bed2.intersect_with_piRNA_Cluster.species.5end_60.percentage
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0.all.x_rpmk_MASK.bed2.intersect_with_piRNA_Cluster.siRNA.species.5end_60.percentage
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0.all.x_rpmk_MASK.bed2.intersect_with_piRNA_Cluster.piRNA.species.5end_60.percentage
# the following 3 files are cis-ping-pong values for unique mappers assigned to each feature
# ping-pong value of distance N = Sum (reads1 x reads2)
# read1 and read2 have their 5' end N nucleotide away from each other and they are on opposite strand.
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0.all.x_rpmk_MASK.bed2.intersect_with_piRNA_Cluster.pp
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0.all.x_rpmk_MASK.bed2.intersect_with_piRNA_Cluster.siRNA.pp
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0.all.x_rpmk_MASK.bed2.intersect_with_piRNA_Cluster.piRNA.pp

# all the data for each genomic feature will be drawn as one page of pdf. Please see our manuscript or the
# Github wiki page for example.
```

`post_genome_mapping/` contains output of post-genome mapping. It is empty since we didn't use `-O` option.

`transposon_piRNAcluster_mapping_normalized_by_unique/` contains output that direct mapped reads to piRNA clusters and transposons instead of the genome.

```bash
# direct mapping to transposon, the annotation from flyBase
# the target used here for direct mapping can be configured in /piPipes/common/dm3/genomic_features
# summary file is used to generate pdf for reads signal across each sequence:

# ../pdfs/Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0a.un.transposon.pdf
transposon.log
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0a.un.transposon.a2.insert.bed2
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0a.un.transposon.a2.summary

# direct mapping to repBase annotation
# ../pdfs/Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0a.un.repBase.pdf
repBase.log
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0a.un.repBase.a2.insert.bed2
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0a.un.repBase.a2.summary

# direct mapping to piRNA cluster
# ../pdfs/Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0a.un.piRNAcluster.pdf
piRNAcluster.log
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0a.un.piRNAcluster.a2.insert.bed2
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0a.un.piRNAcluster.a2.summary
```

`Zamore.SRA.ago3_het.ox.ovary.trimmed.basic_stats` has basic information on the library
```bash
$ cat Zamore.SRA.ago3_het.ox.ovary.trimmed.basic_stats
total reads as input of the pipeline	1884325
rRNA reads with 2 mismatches	311539
miRNA hairpin reads	125490
genome mapping reads (-rRNA; +miRNA_hairpin)	1246229
genome mapping reads (-rRNA; -miRNA_hairpin)	1120739
genome unique mapping reads (-rRNA; +miRNA_hairpin)	352468
genome unique mapping reads (-rRNA; -miRNA_hairpin)	226978
genome multiple mapping reads (-rRNA; -miRNA_hairpin)	893761
```

`pdfs/` contains all the pdf output
```bash
# length distributions; those figures can also be found in small_RNA_pipeline.1.0.0.pdf
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0.all.bed2.x_hairpin.lendis.pdf
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0.unique.bed2.x_hairpin.lendis.pdf
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0.all.bed2.+hairpin.lendis.pdf
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0.unique.bed2.+hairpin.lendis.pdf
# length distribution, nucleotide frequency and cis Ping-Pong for each genomic feature
# those figures can also be found in small_RNA_pipeline.1.0.0.pdf
Zamore.SRA.ago3_het.ox.ovary.trimmed.features.pdf
# Summary for genomic mapping  
Zamore.SRA.ago3_het.ox.ovary.trimmed.piPipes.small_RNA_pipeline.1.0.0.pdf

# mapping signal across different sequences by direct mapping
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0a.un.transposon.pdf
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0a.un.repBase.pdf
Zamore.SRA.ago3_het.ox.ovary.trimmed.x_rRNA.x_hairpin.dm3v0a.un.piRNAcluster.pdf
```

## Example 2. Run dual sample mode to compare small RNA libraries from two samples
### Run single sample mode for each library
```bash
fastq-dump -F -Z SRR010951 | \
	cutadapt -a TCGTATGCCG -O 6 -m 18 --discard-untrimmed - | \
	gzip > Zamore.SRA.ago3_het.ox.ovary.trimmed.fq.gz
piPipes small \
	-i Zamore.SRA.ago3_het.ox.ovary.trimmed.fq.gz \
	-g dm3 \
	-o Zamore.SRA.ago3_het.ox.ovary.piPipes_out \
	1> Zamore.SRA.ago3_het.ox.ovary.piPipes.stdout \
	2> Zamore.SRA.ago3_het.ox.ovary.piPipes.stderr
fastq-dump -F -Z SRR010952 | \
	cutadapt -a TCGTATGCCG -O 6 -m 18 --discard-untrimmed - | \
	gzip > Zamore.SRA.ago3_mut.ox.ovary.trimmed.fq.gz
piPipes small \
	-i Zamore.SRA.ago3_mut.ox.ovary.trimmed.fq.gz \
	-g dm3 \
	-o Zamore.SRA.ago3_mut.ox.ovary.piPipes_out \
	1> Zamore.SRA.ago3_mut.ox.ovary.piPipes.stdout \
	2> Zamore.SRA.ago3_mut.ox.ovary.piPipes.stderr
```

### Run dual sample mode
```bash
#	-a: directory with output from single sample mode
# -b: directory with output from single sample mode
# -g: dm3
# -o:	output directory
# -A:	Sample name for sample #1
# -B:	Sample name for sample #2
# -N:	Normalization method; \
#		We recommend miRNA for un-oxidized sample and siRNA for oxidized
piPipes small2 \
	-a Zamore.SRA.ago3_het.ox.ovary.piPipes_out \
	-b Zamore.SRA.ago3_mut.ox.ovary.piPipes_out \
	-g dm3 \
	-o Zamore.SRA.ago3_het_vs_ago3_mut.piPipes_out \
	-A ago3Het \
	-B ago3Mut \
	-N siRNA
```

### Interpretation of the output files
The output folder should contain following folders
```bash
# microRNA comparison
hairpin_compare
# transposon comparison
transposon_abundance
# piRNA cluster comparison
piRNA_cluster_abundance
# PDF output
pdfs
```

`hairpin_compare/`
```bash
# abundance of miRNA sequences with different 5' and 3' end
ago3.miRNA.relative.abundance.normalized_by_sirna
# field 1:	miRNA name
# field 2:	relative distance to the 5' end of miRBase annotated miRNA
# field 3:	relative distance to the 3' end of miRBase annotated miRNA
# field 4:	normalized reads for 5' arm miRNA in sample A
# field 5:	normalized reads for 5' arm miRNA in sample B
# field 6:	normalized reads for 3' arm miRNA in sample A
# field 7:	normalized reads for 3' arm miRNA in sample B
# this file is used to generate "balloonplot" that can be found in pdfs folder
# Example and further explanation can be found in our manuscript and the Github Wiki
```

`transposon_abundance/` contains reads information assigned to each transposon.

*piPipes* uses genomic coordinates in this function and reads are partitioned by the number of times they are mapped.
```bash
# ParaFly file, can ignore
2933316381.para
2933316381.para.completed
# Normalized reads for each transposon
ago3Het.transposon.abundance.normalized_by_sirna
ago3Mut.transposon.abundance.normalized_by_sirna

# mean length for each transposon
ago3Het.transposon.mean_len.normalized_by_sirna
ago3Mut.transposon.mean_len.normalized_by_sirna

# mean length for each transposon, with 0 removed
ago3Het.transposon.mean_len.normalized_by_sirna.no_zero
ago3Mut.transposon.mean_len.normalized_by_sirna.no_zero

$ head -3 ago3Het.transposon.abundance.normalized_by_sirna
FBgn0003122_pogo	0	60418.58	121559.96
FBgn0043969_diver	1	438188.83	1218590.01
suffix	0	19172.24	594398.33
# field 1:	name of the transposon
# field 2:	transposon family defined in Li, et al., Cell, 2009
# field 3:	Normalized piRNA reads assigned to this transposon in the SENSE direction
# field 4:	Normalized piRNA reads assigned to this transposon in the ANTISENSE direction

$ head -3 ago3Mut.transposon.mean_len.normalized_by_sirna
FBgn0003122_pogo	0	25.80	26.50
FBgn0043969_diver	1	25.36	25.21
suffix	0	26.05	25.04
# field 1:	name of the transposon
# field 2:	transposon family defined in Li, et al., Cell, 2009
# field 3:	Mean length of piRNA reads assigned to this transposon in the SENSE direction
# field 4:	Mean length of piRNA reads assigned to this transposon in the ANTISENSE direction

# those files are used to draw abundance and mean length scatter plots.
```

`piRNA_cluster_abundance/` contains reads information assigned to each piRNA cluster. It is very similar to transposon.

`pdfs/` contains figures generated
```bash
# microRNA balloon plot
ago3.miRNAballoon.normalized_by_sirna.pdf

# transposon abundance
ago3Het_vs_ago3Mut.transposon.abundance.normalized_by_sirna.csv
ago3Het_vs_ago3Mut.transposon.abundance.normalized_by_sirna.pdf
# transposon mean length
ago3Het_vs_ago3Mut.transposon.mean_len.normalized_by_sirna.csv
ago3Het_vs_ago3Mut.transposon.mean_len.normalized_by_sirna.pdf
# piRNA cluster abundance
ago3Het_vs_ago3Mut.piRNAcluster.abundance.normalized_by_sirna.csv
ago3Het_vs_ago3Mut.piRNAcluster.abundance.normalized_by_sirna.pdf
```

******
###Flowchart and example figures from our manuscript
<img align="left" src="https://dl.dropboxusercontent.com/u/5238651/Figure%20S1-1.png" width="80%" height="80%" />
<img align="left" src="https://dl.dropboxusercontent.com/u/5238651/Figure%20S1-2.png" width="80%" height="80%" />
