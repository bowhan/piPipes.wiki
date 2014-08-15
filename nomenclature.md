# piPipes nomenclature and format
This document explains the nomenclature and data formats used in piPipes.

## unique mappers
Reads that can be mapped only once in the genome under certain mapping criteria (mismatches, distance between two pairs, et al.).

## multi-mappers 
Reads that can be mapped more than once in the genome under certain mapping criteria (mismatches, distance between two pairs, et al.).

## insert format
This format dumps the quality string of a single-end FastQ file and combine the same sequences together.
* Field 1: sequence
* Field 2: number of time this sequences been read in the library

Note that *piPipes* only dump the quality string for small RNA pipeline. Thus it is recommended to filter the reads by the quality first.
**Discard** the reads that fail to pass certain threshold, instead of trimming them!

## BED format
see http://genome.ucsc.edu/FAQ/FAQformat.html

## BED2 format
A format used in **piPipes** to efficiently retrieve information on small RNA mapping. 
Each unique sequence occupies a line.

* Field 4: number of times this sequence been read in the library
* Field 5: number of times this sequence are mapped in the genome/index
* Field 7: the sequence itself.

Note that is mismatch is allowed, two sequences might be have the same field 1-6 but distinct field 7.
```bash
# to retrieve unique mappers
awk '$5==1' $BED2

# to retrieve multi-mappers
awk '$5>1' $BED2

# to count unique-mappers reads
awk '{if ($5==1) c+=$4 }END{print c}' $BED2

# to count unique + multi-mappers reads, with multi-mappers been partitioned to the number of times
# it can be mapped
awk '{c+=$4/$5}END{print c}' $BED2

# to count unique + multi-mappers species
awk '{if ($5==1) c[$7]=1 }END{print length(c)}' $BED2
# or slower, O(n) v.s O(nlog(n)), but more intuitive
cut -f7 $BED2 | sort -u | wc -l
```
