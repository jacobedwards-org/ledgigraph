set style fill solid 1
set boxwidth 0.8
set style data boxes

set ylabel "Amount"
set yrange [0:*]
set grid

data = ARG1

stats data using 2 nooutput
if (STATS_records > 16) {
	# NOTE: Unable to figure out else in 5.4p8.
	if (STATS_records > 32) {
		set xtics rotate by -90
	} else  {
		set xtics rotate by -45
	}
} else {
	set xtics norotate
}
plot data using 2:xtic(1) with boxes lc "#59A14F" notitle
