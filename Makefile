PROG = installation.pdf smallRNA.pdf RNA-seq.pdf Degradome-seq.pdf ChIP-seq.pdf Genome-seq.pdf piPipes.wiki.pdf

all:  $(PROG)
	
piPipes.wiki.pdf: installation.pdf smallRNA.pdf RNA-seq.pdf Degradome-seq.pdf ChIP-seq.pdf Genome-seq.pdf
	PDFconcat -o $@ $^
	
installation.pdf: installation.md
	pandoc $^ -o $@ -V geometry:margin=.6in --highlight-style=zenburn

smallRNA.pdf: smallRNA.md
	pandoc $^ -o $@ -V geometry:margin=.6in --highlight-style=zenburn

RNA-seq.pdf: RNASeq.md
	pandoc $^ -o $@ -V geometry:margin=.6in --highlight-style=zenburn
	
Degradome-seq.pdf: DegradomeSeq.md
	pandoc $^ -o $@ -V geometry:margin=.6in --highlight-style=zenburn

ChIP-seq.pdf: ChIPSeq.md
	pandoc $^ -o $@ -V geometry:margin=.6in --highlight-style=zenburn

Genome-seq.pdf: GenomeSeq.md
	pandoc $^ -o $@ -V geometry:margin=.6in --highlight-style=zenburn

clean:
	rm -rf $(PROG)
