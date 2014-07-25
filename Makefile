PROG = smallRNA.pdf installation.pdf

all:  installation.pdf smallRNA.pdf

smallRNA.pdf:
	pandoc smallRNA.md -o $@ -V geometry:margin=.6in

installation.pdf:
	pandoc installation.md -o $@ -V geometry:margin=.6in

clean:
	rm -rf $(PROG)
