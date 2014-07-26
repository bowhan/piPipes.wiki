PROG = installation.pdf smallRNA.pdf RNA-seq.pdf Degradome-seq.pdf ChIP-seq.pdf Genome-seq.pdf

all:  $(PROG)

installation.pdf: installation.md
	pandoc $^ -o $@ -V geometry:margin=.6in

smallRNA.pdf: smallRNA.md
	pandoc $^ -o $@ -V geometry:margin=.6in

RNA-seq.pdf: RNASeq.md
	pandoc $^ -o $@ -V geometry:margin=.6in
	
Degradome-seq.pdf: DegradomeSeq.md
	pandoc $^ -o $@ -V geometry:margin=.6in

ChIP-seq.pdf: ChIPSeq.md
	pandoc $^ -o $@ -V geometry:margin=.6in

Genome-seq.pdf: GenomeSeq.md
	pandoc $^ -o $@ -V geometry:margin=.6in

clean:
	rm -rf $(PROG)
