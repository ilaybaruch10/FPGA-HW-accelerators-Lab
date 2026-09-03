# ====================================================================
# run_top_app_tb.do
# Runs Top_app_tb (file-based integration TB for SW-QA exercises).
#
# BEFORE running:
#   Copy the two bin files from the desired exercise into this SIM folder:
#     SW-QA/ExN/bin/ITCMinit.txt  -> SIM/ITCMinit.txt
#     SW-QA/ExN/bin/DTCMinit.txt  -> SIM/DTCMinit.txt
#
# After running, compare the generated DTCMcontent.txt against:
#     SW-QA/ExN/output/DTCMcontent.txt
# ====================================================================

# ---- 1. Clean rebuild ---------------------------------------------------
catch {quit -sim}
catch {vdel -all -lib work}
vlib work
vmap work work

set DUT "../DUT"
set TB  "../TB"

vcom -2002 -explicit "$DUT/aux_package.vhd"
vcom -2002 -explicit "$DUT/RF.vhd"
vcom -2002 -explicit "$DUT/dataMem.vhd"
vcom -2002 -explicit "$DUT/progMem.vhd"
vcom -2002 -explicit "$DUT/BidirPin.vhd"
vcom -2002 -explicit "$DUT/Datapath.vhd"
vcom -2002 -explicit "$DUT/Control.vhd"
vcom -2002 -explicit "$DUT/Top.vhd"
vcom -2002 -explicit "$TB/Top_app_tb.vhd"

# ---- 2. Load & run -------------------------------------------------------
vsim -t ns work.top_app_tb
add wave -r /*
run -all

echo "----------------------------------------------------------"
echo " Done."
echo " Output written to: SIM/DTCMcontent.txt"
echo " Compare against:   SW-QA/ExN/output/DTCMcontent.txt"
echo "----------------------------------------------------------"
