# ============================================================
# RUN WITH TRIGGER ONLY
# CPU -> SECURE GATE -> AXI -> APB -> CHACHA20
# ============================================================

# Dong simulation cu neu dang mo
catch {quit -sim}

# ============================================================
# LOAD TESTBENCH WITH +TRIGGER
# +TRIGGER lam enable_trigger = 1 trong testbench
# Testbench tu tao xung trigger_valid
# ============================================================
vsim -voptargs=+acc work.testbench +TRIGGER

# ============================================================
# CLEAR OLD WAVEFORM
# ============================================================
delete wave *

# ============================================================
# SECURITY / TRIGGER
# ============================================================
add wave -divider "SECURITY CONTROL"

add wave -radix bin sim:/testbench/clk
add wave -radix bin sim:/testbench/clrn
add wave -radix bin sim:/testbench/enable_trigger
add wave -radix bin sim:/testbench/trigger_valid

add wave -radix bin sim:/testbench/dut/privileged_mode
add wave -radix bin sim:/testbench/dut/cpu_access_denied

# Neu ban da noi hai output debug trong testbench thi dung them:
# add wave -radix bin sim:/testbench/privileged_mode_dbg
# add wave -radix bin sim:/testbench/access_denied_dbg

# ============================================================
# TEST FLAGS
# ============================================================
add wave -divider "TEST FLAGS"

add wave -radix bin sim:/testbench/seen_access_denied
add wave -radix bin sim:/testbench/seen_last_input_write
add wave -radix bin sim:/testbench/seen_status_poll
add wave -radix bin sim:/testbench/seen_done

add wave -radix bin sim:/testbench/seen_out0_read
add wave -radix bin sim:/testbench/seen_out1_read
add wave -radix bin sim:/testbench/seen_out2_read
add wave -radix bin sim:/testbench/seen_out3_read

add wave -radix bin sim:/testbench/seen_ctr_lo_read
add wave -radix bin sim:/testbench/seen_ctr_hi_read
add wave -radix bin sim:/testbench/seen_init
add wave -radix bin sim:/testbench/seen_next

# Neu da them cac flag coverage moi vao testbench thi mo comment:
# add wave -radix bin sim:/testbench/seen_privileged_mode
# add wave -radix bin sim:/testbench/seen_gated_activity
# add wave -radix bin sim:/testbench/seen_axi_activity
# add wave -radix bin sim:/testbench/seen_apb_activity

# ============================================================
# CPU ORIGINAL BUS
# ============================================================
add wave -divider "CPU ORIGINAL BUS"

add wave -radix hex sim:/testbench/dut/pc
add wave -radix hex sim:/testbench/dut/u_cpu/if_stage/inst_mem/inst
add wave -radix hex sim:/testbench/dut/u_cpu/instD

add wave -radix bin sim:/testbench/dut/cpu_write
add wave -radix bin sim:/testbench/dut/cpu_read
add wave -radix hex sim:/testbench/dut/cpu_addr
add wave -radix hex sim:/testbench/dut/cpu_wdata
add wave -radix hex sim:/testbench/dut/cpu_rdata
add wave -radix bin sim:/testbench/dut/cpu_ready

# ============================================================
# GATED CPU BUS
# Sau khi privileged_mode = 1, bus nay phai hoat dong
# ============================================================
add wave -divider "GATED CPU BUS"

add wave -radix bin sim:/testbench/dut/gated_cpu_write
add wave -radix bin sim:/testbench/dut/gated_cpu_read
add wave -radix hex sim:/testbench/dut/gated_cpu_addr
add wave -radix hex sim:/testbench/dut/gated_cpu_wdata
add wave -radix hex sim:/testbench/dut/gated_cpu_rdata
add wave -radix bin sim:/testbench/dut/gated_cpu_ready

# ============================================================
# AXI WRITE CHANNEL
# ============================================================
add wave -divider "AXI WRITE"

add wave -radix bin sim:/testbench/dut/axi_awvalid
add wave -radix bin sim:/testbench/dut/axi_awready
add wave -radix hex sim:/testbench/dut/axi_awaddr

add wave -radix bin sim:/testbench/dut/axi_wvalid
add wave -radix bin sim:/testbench/dut/axi_wready
add wave -radix hex sim:/testbench/dut/axi_wdata
add wave -radix hex sim:/testbench/dut/axi_wstrb

add wave -radix bin sim:/testbench/dut/axi_bvalid
add wave -radix bin sim:/testbench/dut/axi_bready
add wave -radix bin sim:/testbench/dut/axi_bresp

# ============================================================
# AXI READ CHANNEL
# ============================================================
add wave -divider "AXI READ"

add wave -radix bin sim:/testbench/dut/axi_arvalid
add wave -radix bin sim:/testbench/dut/axi_arready
add wave -radix hex sim:/testbench/dut/axi_araddr

add wave -radix bin sim:/testbench/dut/axi_rvalid
add wave -radix bin sim:/testbench/dut/axi_rready
add wave -radix hex sim:/testbench/dut/axi_rdata
add wave -radix bin sim:/testbench/dut/axi_rresp

# ============================================================
# APB BUS
# ============================================================
add wave -divider "APB BUS"

add wave -radix hex sim:/testbench/dut/PADDR
add wave -radix bin sim:/testbench/dut/PSEL
add wave -radix bin sim:/testbench/dut/PENABLE
add wave -radix bin sim:/testbench/dut/PWRITE
add wave -radix hex sim:/testbench/dut/PWDATA
add wave -radix hex sim:/testbench/dut/PRDATA
add wave -radix bin sim:/testbench/dut/PREADY
add wave -radix bin sim:/testbench/dut/PSLVERR

# ============================================================
# CHACHA CONTROL
# ============================================================
add wave -divider "CHACHA CONTROL"

add wave -radix bin sim:/testbench/dut/chacha_init
add wave -radix bin sim:/testbench/dut/chacha_next
add wave -radix bin sim:/testbench/dut/chacha_ready
add wave -radix bin sim:/testbench/dut/chacha_data_out_valid

# ============================================================
# CHACHA INPUT DATA
# ============================================================
add wave -divider "CHACHA INPUT DATA"

add wave -radix hex sim:/testbench/dut/chacha_key
add wave -radix hex sim:/testbench/dut/chacha_iv
add wave -radix hex sim:/testbench/dut/chacha_ctr

# ============================================================
# CHACHA OUTPUT DATA
# ============================================================
add wave -divider "CHACHA OUTPUT DATA"

add wave -radix hex sim:/testbench/dut/chacha_data_out
add wave -radix hex sim:/testbench/dut/u_chacha_core/data_out

# ============================================================
# WAVE WINDOW FORMAT
# ============================================================
configure wave -namecolwidth 260
configure wave -valuecolwidth 180

# ============================================================
# RUN SIMULATION
# ============================================================
echo ""
echo "============================================================"
echo "RUNNING WITH TRIGGER TEST"
echo "Testbench will automatically create trigger_valid pulse"
echo "Expected result: PASS: WITH TRIGGER, full SoC path works."
echo "============================================================"
echo ""

run -all

wave zoom full