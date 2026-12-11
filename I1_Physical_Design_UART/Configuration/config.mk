export DESIGN_NAME = uart
export PLATFORM = sky130hd

export VERILOG_FILES = \
    $(DESIGN_HOME)/src/uart_physical/uart.v \
    $(DESIGN_HOME)/src/uart_physical/uart_tx.v \
    $(DESIGN_HOME)/src/uart_physical/uart_rx.v

export SDC_FILE = $(DESIGN_HOME)/$(PLATFORM)/uart_physical/constraint.sdc

export CORE_UTILIZATION = 40
export TNS_END_PERCENT = 100

# Compatibility settings for the installed OpenROAD version
export SETUP_REPAIR_PHASES = LEGACY
export SWAP_ARITH_OPERATORS = 0
