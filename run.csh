#!/bin/csh -f
# Check if directory or file path is provided
if ( "$#argv" == 0 ) then
  echo "Please provide the directory or file path containing Verilog/SystemVerilog code."
  exit 1
endif

# Source directory containing Verilog/SystemVerilog files
set SOURCE_DIR = $argv[1]

# Find all Verilog (.v) and SystemVerilog (.sv) files in the directory and subdirectories
set VERILOG_FILES = (`find $SOURCE_DIR -type f \( -iname "*.v" -or -iname "*.sv" \)`)

# Check if no Verilog/SystemVerilog files were found
if ( $#VERILOG_FILES == 0 ) then
  echo "No Verilog or SystemVerilog files found in the directory $SOURCE_DIR."
  exit 1
endif

# Output file name for the compiled code
set OUTPUT = "output.vvp"
set VCD_FILE = "output.vcd"

# Compile all Verilog and SystemVerilog files with Iverilog
echo "Compiling Verilog and SystemVerilog files..."
iverilog -o $OUTPUT $VERILOG_FILES

# Check if the compilation was successful
if ($status != 0) then
  echo "Compilation failed. Please check for errors in the compilation process."
  exit 1
endif

echo "Compilation successful. Running simulation..."

# Check if the VCD file was generated
if ( -e $VCD_FILE ) then
  echo "Simulation finished. Opening GTKWave to view the waveform..."

  # Open the VCD file in GTKWave to view the waveform
  gtkwave $VCD_FILE
else
  echo "VCD file not found. Please check your Verilog code to ensure you've included \$dumpfile and \$dumpvars."
  exit 1
endif

