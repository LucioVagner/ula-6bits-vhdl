GHDL ?= ghdl
FLAGS = --std=08
SOURCES = src/components/full_adder.vhd src/components/arithmetic_unit.vhd src/components/comparators_unit.vhd src/components/logic_unit.vhd src/components/mux_16to1.vhd src/components/seg7_ab.vhd src/components/seg7_s.vhd src/components/shifter_unit.vhd src/rtl/ula_top.vhd
TB = sim/ula_top_tb.vhd

.PHONY: test clean
test:
	mkdir -p build
	$(GHDL) -a $(FLAGS) --workdir=build $(SOURCES) $(TB)
	$(GHDL) -e $(FLAGS) --workdir=build ula_top_tb
	$(GHDL) -r $(FLAGS) --workdir=build ula_top_tb --assert-level=error --wave=build/ula_top_tb.ghw

clean:
	rm -rf build ula_top_tb
