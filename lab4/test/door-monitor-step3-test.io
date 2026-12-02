//========================================================================
// door-monitor-step3-test.io
//========================================================================

// no traffic

/in3=0
/30
/check out0 == 0
/check out3 == 0

// traffic

/in3=1
/30
/in3=0
/30
/check out0 == 1
/check out3 != 0

// traffic

/in3=1
/30
/in3=0
/30
/check out0 == 2
/check out3 != 0

// traffic

/in3=1
/30
/in3=0
/30
/check out0 == 3
/check out3 != 0

// traffic

/in3=1
/30
/in3=0
/30
/check out0 == 4
/check out3 != 0

// traffic

/in3=1
/30
/in3=0
/30
/check out0 == 5
/check out3 != 0

