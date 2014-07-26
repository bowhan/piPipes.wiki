<img align="left" src="https://dl.dropboxusercontent.com/u/5238651/pipipe%20logo.jpg" width="90%" height="90%" />
#**piPipes**
A set of pipelines developed in the [Zamore Lab](http://www.umassmed.edu/zamore) and [ZLab](http://zlab.umassmed.edu/zlab) to analyze piRNA/transposon from different Next Generation Sequencing libraries (*small RNA-seq*, *RNA-seq*, *Genome-seq*, *ChIP-seq*, *CAGE/Degradome-Seq*).
This pipeline provides generic interface for different organisms/genomes with a particular emphasis/optimization on fruitfly ovary and mouse testis samples, which were the main focus in our labs as well as the piRNA field.

Please see the [main page](https://github.com/bowhan/piPipes) for a brief introduction on **piPipes** and below for detailed description for each tool.

[Installation](wiki/installation)

[Small RNA](wiki/smallRNA)

[RNA-seq](wiki/RNASeq)

[CAGE-seq or Degradome-seq](wiki/DegradomeSeq)

[ChIP-seq](wiki/ChIPSeq)

[Genome-seq](wiki/GenomeSeq)


This is the basic directory structure in **piPipes**

    |-- piPipes directory
    |   |-- piPipes # main bash script to run
    |   |-- piPipes_debug # main bash script to run, debug mode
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
    |       |-- bed2_to_bedGraph.cpp # piPipes source codes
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
