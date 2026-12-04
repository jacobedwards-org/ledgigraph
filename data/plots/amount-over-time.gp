# usage: datadir symbols [daily]
# : Implement argument parsing

set term pdfcairo size 8in,5in font "Helvetica,10"

set datafile separator "\t"

if (ARG3 eq "daily") {
	set timefmt "%Y-%m-%d"
	set format x "%Y-%m-%d"
} else {
	set timefmt "%Y-%m"
	set format x "%Y-%m"
}

set key outside
set grid

set xlabel "Time"
set xdata time

set ylabel "Amount"
set yrange [0:*]

plot for [symbol in ARG2] \
	(ARG1 . "/" . symbol) using 1:3 smooth csplines \
	with lines linewidth 2 title symbol, \
