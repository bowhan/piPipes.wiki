<img align="right" src="https://dl.dropboxusercontent.com/u/5238651/pipipe%20logo.jpg" width="80%" height="80%" />
#**piPipes**
A set of pipelines developed in the [Zamore Lab](http://www.umassmed.edu/zamore) and [ZLab](http://zlab.umassmed.edu/zlab) to analyze piRNA/transposon from different Next Generation Sequencing libraries (*small RNA-seq*, *RNA-seq*, *Genome-seq*, *ChIP-seq*, *CAGE/Degradome-Seq*).			
This pipeline provides generic interface for different organisms/genomes with a particular emphasis/optimization on fruitfly ovary and mouse testis samples, which were the main focus in our labs as well as the piRNA field. 

please see the [main page](https://github.com/bowhan/piper) for a brief introduction on **piper** and below for detailed description for each tool.

[installation](wiki/installation)

[small RNA](wiki/smallRNA)

[RNA-seq](wiki/RNASeq)

[CAGE-seq or Degradome-seq](wiki/DegradomeSeq)

[Genome-seq](wiki/GenomeSeq)

[ChIP-seq](wiki/ChIPSeq)

This is the basic directory structure in **pipie**

    |-- piper directory
    |   |-- piper # main bash script to run
    |   |-- bin # binrary executables
    |       |-- smallRNA Seq pipeline
    |       |-- Degradome Seq pipeline
    |       |-- RNA Seq pipeline
    |       |-- CAGE Seq pipeline
    |       |-- Genomic Seq pipeline
    |       |-- ChIP Seq pipeline
    |       |-- binaries like bowtie
    |       |-- ...
    |   |-- src # source codes
    |       |-- bed2_to_bedGraph.cpp # piper source codes
    |       |-- third_party codes  # source codes of other tools
    |       |-- ...
    |   |-- common # where annotations and sequences been stored
    |       |-- mm9
    |       |-- dm3
    |           |-- dm3.fa
    |           |-- BowtieIndex
    |           |-- ...
    |       |-- genome_supported.txt # storing the names of genome that has been installed
    |       |-- ...