#=========================================================================
# lab1
#=========================================================================

lab1c_srcs = \
  BinaryToSevenSegUnopt_GL.v \
  BinaryToBinCodedDec_GL.v \
  DisplayUnopt_GL.v \
  BinaryToSevenSegOpt_GL.v \
  DisplayOpt_GL.v \

lab1_srcs = \
  $(lab1c_srcs)

lab1c_tests = \
  BinaryToSevenSegUnopt_GL-test.v \
  BinaryToBinCodedDec_GL-test.v \
  DisplayUnopt_GL-test.v \
  BinaryToSevenSegOpt_GL-test.v \
  DisplayOpt_GL-test.v \

lab1_tests = \
  $(lab1c_tests) \

lab1_sims = \
  display-sim.v \

$(eval $(call check_part,lab1c))
$(eval $(call check_part,lab1))
