<img align="right" src="https://dl.dropboxusercontent.com/u/5238651/pipipe%20logo.jpg" width="80%" height="80%" />
# **pipipe**
This is an integrated pipeline developed in the [Zamore Lab](http://www.umassmed.edu/zamore) and [ZLab](http://zlab.umassmed.edu/zlab) to analyze piRNA/transposon from different Next Generation Sequencing (*small RNA-Seq, RNA-Seq, Genomic-Seq, ChIP-Seq, CAGE-Seq and Degradome-Seq*). This pipeline provides generic interface for different organisms/genomes with a particular emphasis/optimization on fruit-fly ovary and mouse testis samples, which were the main focus in our labs as well as the piRNA field. 

please see the [main page](https://github.com/bowhan/pipipe) for a brief introduction on **pipipe** and below for detailed description for each tool.

[installation](wiki/installation)

[smallRNA](wiki/smallRNA)

[RNASeq](wiki/RNASeq)

[CAGESeq or DegradomeSeq](wiki/DegradomeSeq)

[GenomeSeq](wiki/GenomeSeq)

[ChIPSeq](wiki/ChIPSeq)

This is the basic directory structure in **pipie**

    |-- pipipe directory
    |   |-- pipipe # main bash script to run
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
    |       |-- bed2_to_bedGraph.cpp # pipipe source codes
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