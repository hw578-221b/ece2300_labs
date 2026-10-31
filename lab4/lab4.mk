#=========================================================================
# lab4
#=========================================================================

lab4a_srcs = \
  Mux2_32b_RTL.v \
  Mux4_32b_RTL.v \
  Adder_32b_GL.v \
  EqComparator_32b_RTL.v \
  ALU_32b.v \
  Multiplier_32x32b_RTL.v \
  ImmGen_RTL.v \
  Register_32b_RTL.v \
  RegfileZ2r1w_32x32b_RTL.v \
  EdgeDetector_RTL.v \
  Synchronizer_RTL.v \
  ShiftRegister_8b_RTL.v \
  ShiftRegister_48b_RTL.v \
  SPI_RTL.v \

lab4_srcs = \
  $(lab4a_srcs) \

lab4a_tests = \
  Mux2_32b_RTL-test.v \
  Mux4_32b_RTL-test.v \
  Adder_32b_GL-test.v \
  EqComparator_32b_RTL-test.v \
  ALU_32b-test.v \
  Multiplier_32x32b_RTL-test.v \
  ImmGen_RTL-test.v \
  Register_32b_RTL-test.v \
  RegfileZ2r1w_32x32b_RTL-test.v \
  EdgeDetector_RTL-test.v \
  Synchronizer_RTL-test.v \
  ShiftRegister_8b_RTL-test.v \
  ShiftRegister_48b_RTL-test.v \
  SPI_RTL-test.v \

lab4_tests = \
  $(lab4a_tests) \

lab4_sims = \

$(eval $(call check_part,lab4a))
$(eval $(call check_part,lab4))

# lab4_instructor_srcs = \
#   Memory.v \
#   MemoryBusAddrDecoder_RTL.v \
#   MemoryBusDataMux_RTL.v \
#   MemoryBus_RTL.v \
#   tinyrv1.v \
#  
# lab4_srcs = \
#   ProcScycleDpath.v \
#   ProcScycleCtrl.v \
#   ProcScycle.v \
#   ProcMcycleDpath.v \
#   ProcMcycleCtrl.v \
#   ProcMcycle.v \
#   MemoryBusAddrDecoder_RTL.v \
#   MemoryBusDataMux_RTL.v \
#   MemoryBusDpath_RTL.v \
#   MemoryBusCtrl_RTL.v \
#   MemoryBus_RTL.v \
#   AccumXcelDpath.v \
#   AccumXcelCtrl.v \
#   AccumXcelCtrl_ternary.v \
#   AccumXcel.v \
#   AccumXcel_ternary.v \
#  
# lab4_partB_tests = \
#   ProcFL-addi-test.v \
#   ProcFL-add-test.v \
#   ProcFL-mul-test.v \
#   ProcFL-lw-test.v \
#   ProcFL-sw-test.v \
#   ProcFL-jal-test.v \
#   ProcFL-jr-test.v \
#   ProcFL-bne-test.v \
#   ProcFL-wait-test.v \
#   ProcFL-mix-test.v \
#   ProcScycle-addi-test.v \
#   ProcScycle-add-test.v \
#   ProcScycle-mul-test.v \
#   ProcScycle-lw-test.v \
#   ProcScycle-sw-test.v \
#   ProcScycle-jal-test.v \
#   ProcScycle-jr-test.v \
#   ProcScycle-bne-test.v \
#   ProcScycle-wait-test.v \
#   ProcScycle-mix-test.v \
#   ProcScycle-bus-test.v \
#   ProcScycle-bus-spi-test.v \
#   ProcScycle-mmio-test.v \
#   MemoryBusAddrDecoder_RTL-test.v \
#   MemoryBusDataMux_RTL-test.v \
#   MemoryBus_RTL-test.v \
#  
# lab4_partC_tests = \
#   AccumXcel-test.v \
#   AccumXcel_ternary-test.v \
#  
# lab4_partD_tests = \
#   ProcMcycle-addi-test.v \
#   ProcMcycle-add-test.v \
#   ProcMcycle-mul-test.v \
#   ProcMcycle-lw-test.v \
#   ProcMcycle-sw-test.v \
#   ProcMcycle-jal-test.v \
#   ProcMcycle-jr-test.v \
#   ProcMcycle-bne-test.v \
#   ProcMcycle-wait-test.v \
#   ProcMcycle-mix-test.v \
#  
# lab4_tests = \
#   $(lab4_partA_tests) \
#   $(lab4_partB_tests) \
#   $(lab4_partC_tests) \
#   $(lab4_partD_tests) \
#  
# lab4_sims = \
#   proc-isa-sim.v \
#   proc-scycle-sim.v \
#   accum-xcel-sim.v \
#  
# $(eval $(call check_part,lab4_partA))
# $(eval $(call check_part,lab4_partB))
# $(eval $(call check_part,lab4_partC))
# $(eval $(call check_part,lab4_partD))
# $(eval $(call check_part,lab4))

#-------------------------------------------------------------------------
# assembly
#-------------------------------------------------------------------------

# lab4_asms = \
#   test1.asm \
#   test2.asm \
#   test3.asm \
#   calculator-step1.asm \
#   calculator-step2.asm \
#   calculator-step3.asm \
#  	accumulate.asm \
#   door-monitor-step1.asm \
#   door-monitor-step2.asm \
#   door-monitor-step3.asm \
#   door-monitor-step4.asm \

