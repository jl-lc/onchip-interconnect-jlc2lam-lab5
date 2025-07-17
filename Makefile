#Test can either be torus, torus_bp, or torus_credit
TEST ?= torus
D_W ?= 32
VC_W ?= 3
X_W ?= 2
Y_W ?= 2
#DATA_FILE ?= sporadic_delays.hex
#DATA_DIR ?= data
#DATA_PATH ?= $(DATA_DIR)/$(DATA_FILE)
FOLDED ?= 1
SIGMA ?= 5
RATE ?= 16
RUN_CYCLES ?= 4096
YOSYS_STR = "read_verilog -defer -sv prep/client_for_synth.sv; chparam -set D_W $(D_W) client; chparam -set VC_W $(VC_W); chparam -set X_W $(X_W); chparam -set Y_W $(Y_W); hierarchy -top client; proc; opt; write_verilog -noattr clientSynth.sv"
ASIC_TORUS_STR = "set asictop $(TEST); set datawidth $(D_W); set vcwidth $(VC_W); set xwidth $(X_W); set ywidth $(Y_W)"

SUFFIX_STR=D_W$(D_W)_VC_W$(VC_W)_X_W$(X_W)_Y_W$(Y_W)

ifeq ($(FOLDED), 1)
  FOLDED_FLAG = --folded
else
  FOLDED_FLAG =
endif

PYTHON = python3

SIM_DIR = sim/
VCD ?= 0
VCD_FILE_STR ?= $(TEST).vcd
TOP = top

SRC = rtl/fifo32.sv rtl/torus_xbar_1b.sv rtl/common_pkg.sv rtl/low_swing_rx.sv rtl/low_swing_tx.sv rtl/shadow_reg_combi.sv rtl/client.sv rtl/token_bucket.sv

ifeq ($(patsubst %credit,,$(TEST)),)
SRC += rtl/torus_switch_credit.sv rtl/dor_credit.sv rtl/credit_bp_rx.sv rtl/credit_bp_tx.sv rtl/noc_if.sv rtl/torus_credit.sv rtl/matrix_arbiter.sv
else ifeq ($(patsubst %bp,,$(TEST)),)
SRC += rtl/torus_switch_bp.sv rtl/dor_bp.sv rtl/torus_bp.sv
else
SRC += rtl/torus_switch.sv rtl/dor.sv rtl/torus.sv
endif

VFLAGS = -DTRACE_FILE=\"output.hex\" -DMAX_TEST_DEPTH=4096 -DPACKET_TRACE_PATH=\"../data/basic.hex\" -GSIGMA=$(SIGMA) -GRATE=$(RATE) -GD_W=$(D_W) -GVC_W=$(VC_W) -GX_W=$(X_W) -GY_W=$(Y_W)

ifeq ($(VCD), 1)
VFLAGS += --trace
_CFLAGS += -DVCD -CFLAGS -DVCD_FILE=\\\"$(VCD_FILE_STR)\\\"
endif

compile: $(SRC) tb/test_base.cpp
	mkdir -p $(SIM_DIR)
	verilator $(VFLAGS) -sv \
		-CFLAGS $(_CFLAGS) \
		-Itb \
		--clk clk \
		--cc $(SRC) \
		tb/test_$(TEST).sv \
		--exe tb/test_base.cpp \
		-top-module top \
		--Mdir $(SIM_DIR)
	make -C $(SIM_DIR) -f V$(TOP).mk V$(TOP)

run: data/data_$(SUFFIX_STR) compile
	echo "Verilator Running Test"
	cp data/data_$(SUFFIX_STR)/* data/
	cd $(SIM_DIR) && ./V$(TOP) $(RUN_CYCLES)

sim/$(TEST)_$(SUFFIX_STR).vcd:
	make run TEST=$(TEST) VCD=1 D_W=$(D_W) VC_W=$(VC_W) X_W=$(X_W) Y_W=$(Y_W)
	cp sim/$(TEST).vcd sim/$(TEST)_$(SUFFIX_STR).vcd

sim/$(TEST)_$(SUFFIX_STR).saif: sim/$(TEST)_$(SUFFIX_STR).vcd
	vcd2saif -input sim/$(TEST)_$(SUFFIX_STR).vcd -output sim/$(TEST)_$(SUFFIX_STR).saif

fpga-run: rtl/client_for_synth_$(SUFFIX_STR).sv sim/$(TEST)_$(SUFFIX_STR).saif rtl/*.sv fpga/*.tcl
	cp rtl/client_for_synth_$(SUFFIX_STR).sv rtl/client_for_synth.sv
	cp sim/$(TEST)_$(SUFFIX_STR).saif fpga
	rm -f scripts/fpga_layout.xdc
	rm -f fpga/floorplan.xdc
	cd scripts; $(PYTHON) create_floor_plan.py $(FOLDED_FLAG) --mode=$(TEST) -o fpga_layout.xdc --d_w=$(D_W); cp fpga_layout.xdc ../fpga/floorplan.xdc; cd ..
	cd fpga; vivado -mode batch -source fpga-par.tcl -tclargs $(TEST) $(D_W) $(VC_W) $(X_W) $(Y_W); vivado -mode batch -source fpga-power.tcl -tclargs $(TEST) $(D_W) $(VC_W) $(X_W) $(Y_W); cd ..

asic-run: rtl/client_for_synth_$(SUFFIX_STR).sv sim/$(TEST)_$(SUFFIX_STR).saif rtl/*.sv asic/*.tcl
	cp rtl/client_for_synth_$(SUFFIX_STR).sv rtl/client_for_synth.sv
	cp sim/*.saif asic/
	cp sim/$(TEST)_$(SUFFIX_STR).saif asic/$(TEST).saif
	rm -f asic/layout.tcl
	rm -f scripts/asic_layout.tcl
	cd scripts; $(PYTHON) create_floor_plan.py $(FOLDED_FLAG) --mode=$(TEST) --asic -o asic_layout.tcl --x_start=0 --y_start=0 --x_end=1499 --y_end=1499 --d_w=$(D_W); cp asic_layout.tcl ../asic/layout.tcl; cd ..
	cd asic; dc_shell-xg-t -f asic-synth.tcl -x $(ASIC_TORUS_STR); innovus -64 -batch -no_gui -execute $(ASIC_TORUS_STR) -files asic-par.tcl; pt_shell -f asic-power.tcl -x $(ASIC_TORUS_STR); cd ..

asic-customcell-run: rtl/client_for_synth_$(SUFFIX_STR).sv sim/$(TEST)_$(SUFFIX_STR).saif rtl/*.sv customcell/*.tcl
	cp rtl/client_for_synth_$(SUFFIX_STR).sv rtl/client_for_synth.sv
	cp sim/$(TEST)_$(SUFFIX_STR).saif customcell/
	rm -f customcell/layout.tcl
	rm -f scripts/asic_layout.tcl
	cd scripts; $(PYTHON) create_floor_plan.py $(FOLDED_FLAG) --mode=$(TEST) --asic -o asic_layout.tcl --x_start=0 --y_start=0 --x_end=1499 --y_end=1499 --d_w=$(D_W); cp asic_layout.tcl ../customcell/layout.tcl; cd ..
	cd customcell; dc_shell-xg-t -f asic-synth.tcl -x $(ASIC_TORUS_STR); innovus -64 -batch -no_gui -execute $(ASIC_TORUS_STR) -files asic-par.tcl;  pt_shell -f asic-power.tcl -x $(ASIC_TORUS_STR); cd ..

grade.csv: grade.sh rtl/* tb/* data/*
	./grade.sh > grade.csv

.PHONY: clean grade.csv asic-customcell-run asic-run fpga-run

clean:
	rm -rf $(SIM_DIR)

# copy over the custom cell export DB files
copydb:
	cp -Rf ../lab1/*.db ./asic
	cp -Rf ../lab2/*.db ./asic
