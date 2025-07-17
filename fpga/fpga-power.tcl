set top [lindex $argv 0]
set datawidth [lindex $argv 1]
set vcwidth [lindex $argv 2]
set xwidth [lindex $argv 3]
set ywidth [lindex $argv 4]

open_project par/par.xpr
open_run impl_1 -name impl_1
read_saif ${top}_D_W${datawidth}_VC_W${vcwidth}_X_W${xwidth}_Y_W${ywidth}.saif -strip_path "TOP/top/dut"
report_power -file fpga-post-par-power.$top.$datawidth.$vcwidth.$xwidth.$ywidth.txt
exit
