PROG = installation.pdf smallRNA.pdf RNA-seq.pdf Degradome-seq.pdf ChIP-seq.pdf Genome-seq.pdf Benchmark.pdf piPipes.wiki.pdf

all:  $(PROG)
	
piPipes.wiki.pdf: installation.pdf smallRNA.pdf RNA-seq.pdf Degradome-seq.pdf ChIP-seq.pdf Genome-seq.pdf Benchmark.pdf
	PDFconcat -o $@ $^
	
installation.pdf: installation.md
	pandoc $^ -o $@ -V geometry:margin=.6in --highlight-style=zenburn

smallRNA.pdf: smallRNA-seq.md
	pandoc $^ -o $@ -V geometry:margin=.6in --highlight-style=zenburn

RNA-seq.pdf: RNA-seq.md
	pandoc $^ -o $@ -V geometry:margin=.6in --highlight-style=zenburn
	
Degradome-seq.pdf: Degradome-seq.md
	pandoc $^ -o $@ -V geometry:margin=.6in --highlight-style=zenburn

ChIP-seq.pdf: ChIP-seq.md
	pandoc $^ -o $@ -V geometry:margin=.6in --highlight-style=zenburn

Genome-seq.pdf: Genome-seq.md
	pandoc $^ -o $@ -V geometry:margin=.6in --highlight-style=zenburn
	
Benchmark.pdf: Benchmark.md
	pandoc $^ -o $@ -V geometry:margin=.6in --highlight-style=zenburn
	
clean:
	rm -rf $(PROG)
