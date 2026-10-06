#=========================================================================
# lab3
#=========================================================================

lab3a_srcs = \
  DLatch_GL.v \
  DFF_GL.v \
  DFF_RTL.v \
  DFFR_GL.v \
  DFFR_RTL.v \
  DFFRE_GL.v \
  DFFRE_RTL.v \
  Register_16b_GL.v \
  Register_16b_RTL.v \
  EqComparator_16b_GL.v \
  EqComparator_16b_RTL.v \
  Mux2_16b_RTL.v \
  Mux8_1b_RTL.v \
  Counter_16b_GL.v \
  Counter_16b_struct_RTL.v \
  Counter_16b_flat_RTL.v \

lab3c_srcs = \
  NotePlayerCtrl_GL.v \
  NotePlayerCtrl_RTL.v \
  NotePlayer_GL.v \
  NotePlayer_RTL.v \
  MultiNotePlayer_RTL.v \
  MusicPlayer_RTL.v \
  MusicPlayerCtrl_RTL.v \
  MusicPlayerDpath_RTL.v \
  ClockDiv_RTL.v \

lab3_srcs = \
  $(lab3a_srcs) \
  $(lab3c_srcs) \

lab3a_tests = \
  DLatch_GL-test.v \
  DFF_GL-test.v \
  DFF_RTL-test.v \
  DFFR_GL-test.v \
  DFFR_RTL-test.v \
  DFFRE_GL-test.v \
  DFFRE_RTL-test.v \
  Register_16b_GL-test.v \
  Register_16b_RTL-test.v \
  EqComparator_16b_GL-test.v \
  EqComparator_16b_RTL-test.v \
  Mux2_16b_RTL-test.v \
  Mux8_1b_RTL-test.v \
  Counter_16b_GL-test.v \
  Counter_16b_struct_RTL-test.v \
  Counter_16b_flat_RTL-test.v \

lab3c_tests = \
  NotePlayerCtrl_GL-test.v \
  NotePlayerCtrl_RTL-test.v \
  NotePlayer_GL-test.v \
  NotePlayer_RTL-test.v \
  MultiNotePlayer_RTL-test.v \
  MusicPlayer_RTL-test.v \
  ClockDiv_RTL-test.v \

lab3_tests = \
  $(lab3a_tests) \
  $(lab3c_tests) \

lab3_sims = \
  counter-sim.v \
  note-player-sim.v \
  multi-note-player-sim.v \
  music-player-sim.v \

$(eval $(call check_part,lab3a))
$(eval $(call check_part,lab3c))
$(eval $(call check_part,lab3))

