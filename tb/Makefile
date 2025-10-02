IVERILOG ?= iverilog
VVP      ?= vvp
SRC_DIR   = ../src
BUILD_DIR = build
TOP       = tb
VVP_FILE  = $(BUILD_DIR)/tb.vvp
TB        = tb.v
SRCS      = $(SRC_DIR)/chip.v $(SRC_DIR)/core.v $(SRC_DIR)/pll.v $(TB)

.PHONY: comp run all clean

comp: $(VVP_FILE)

$(VVP_FILE): $(SRCS) | $(BUILD_DIR)
	$(IVERILOG) -g2012 -o $@ -s $(TOP) -I$(SRC_DIR) $(SRCS)

$(BUILD_DIR):
	mkdir -p $@

run: comp
	$(VVP) $(VVP_FILE)

all: comp run

clean:
	rm -rf $(BUILD_DIR) *.vcd
