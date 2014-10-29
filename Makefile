PROG = home.pdf installation.pdf smallRNA.pdf RNA-seq.pdf Degradome-seq.pdf ChIP-seq.pdf Genome-seq.pdf Benchmark.pdf piPipes.manual.pdf piPipes.manual.epub

OPT = -V geometry:margin=.6in --highlight-style=zenburn

all:  $(PROG)

piPipes.manual.pdf: home.pdf installation.pdf smallRNA.pdf RNA-seq.pdf Degradome-seq.pdf ChIP-seq.pdf Genome-seq.pdf Benchmark.pdf nomenclature.pdf
	PDFconcat -o $@ $^

home.pdf:	Home.md
	pandoc $^ -o $@

installation.pdf: installation.md
	pandoc $^ -o $@ $(OPT)

smallRNA.pdf: smallRNA-seq.md
	pandoc $^ -o $@ $(OPT)

RNA-seq.pdf: RNA-seq.md
	pandoc $^ -o $@ $(OPT)

Degradome-seq.pdf: Degradome-seq.md
	pandoc $^ -o $@ $(OPT)

ChIP-seq.pdf: ChIP-seq.md
	pandoc $^ -o $@ $(OPT)

Genome-seq.pdf: Genome-seq.md
	pandoc $^ -o $@ $(OPT)

Benchmark.pdf: Benchmark.md
	pandoc $^ -o $@ $(OPT)

nomenclature.pdf: nomenclature.md
	pandoc $^ -o $@ $(OPT)

piPipes.manual.epub: Home.md installation.md smallRNA-seq.md RNA-seq.md Degradome-seq.md ChIP-seq.md Genome-seq.md Benchmark.md nomenclature.md
	pandoc $^ -o $@ $(OPT) -S --epub-metadata=metadata.xml

clean:
	rm -rf $(PROG)
