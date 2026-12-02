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

lab4b_srcs = \
  ProcScycleDpath.v \
  ProcScycleCtrl.v \
  ProcScycle.v \
  MemoryBusAddrDecoder_RTL.v \
  MemoryBusReadDataMux_RTL.v \
  MemoryBus_RTL.v \

lab4_srcs = \
  $(lab4a_srcs) \
  $(lab4b_srcs) \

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

lab4b_tests = \
  ProcFL-addi-test.v \
  ProcFL-add-test.v \
  ProcFL-mul-test.v \
  ProcFL-lw-test.v \
  ProcFL-sw-test.v \
  ProcFL-jal-test.v \
  ProcFL-jr-test.v \
  ProcFL-bne-test.v \
  ProcFL-mix-test.v \
  ProcFL-mmio-test.v \
  ProcScycle-addi-test.v \
  ProcScycle-add-test.v \
  ProcScycle-mul-test.v \
  ProcScycle-lw-test.v \
  ProcScycle-sw-test.v \
  ProcScycle-jal-test.v \
  ProcScycle-jr-test.v \
  ProcScycle-bne-test.v \
  ProcScycle-mix-test.v \
  ProcScycle-wait-test.v \
  MemoryBusAddrDecoder_RTL-test.v \
  MemoryBusReadDataMux_RTL-test.v \
  MemoryBus_RTL-test.v \
  ProcScycle-bus-test.v \
  ProcScycle-bus-mmio-test.v \
  ProcScycle-bus-spi-test.v \

lab4c_srcs = \
  AccumXcelDpath_RTL.v \
  AccumXcelCtrl_RTL.v \
  AccumXcel_RTL.v \

lab4c_tests = \
  AccumXcel_RTL-test.v \

lab4_tests = \
  $(lab4c_tests) \

lab4_tests = \
  $(lab4a_tests) \
  $(lab4b_tests) \
  $(lab4c_tests) \

lab4_sims = \
  proc-isa-sim.v \
  proc-scycle-sim.v \
  accum-xcel-sim.v \

lab4_asms = \
  test1.asm \
  test2.asm \
  test3.asm \
  test4.asm \
  test5.asm \
  test6.asm \
  calculator-step1.asm \
  calculator-step2.asm \
  calculator-step3.asm \
  accumulate.asm \
  door-monitor-step1.asm \
  door-monitor-step2.asm \
  door-monitor-step3.asm \
  door-monitor-step4.asm \
  door-monitor-step4-nodelay.asm \

lab4f_ios = \
  calculator-step1-test.io \
  calculator-step2-test.io \
  calculator-step3-test.io \
  accumulate-test.io \
  door-monitor-step1-test.io \
  door-monitor-step2-test.io \
  door-monitor-step3-test.io \
  door-monitor-step4-nodelay-test.io \

lab4_ios = \
  $(lab4f_ios) \

$(eval $(call check_part,lab4a))
$(eval $(call check_part,lab4b))
$(eval $(call check_part,lab4c))
$(eval $(call check_part,lab4f))
$(eval $(call check_part,lab4))

door-monitor-step4-nodelay.asm : door-monitor-step4.asm
	sed -E 's/^( *)\.word +[^ ]+ *$$/\1.word 100/' $< > $@
