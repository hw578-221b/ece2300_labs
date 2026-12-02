//========================================================================
// door-monitor-step2-test.io
//========================================================================

// no traffic

/in3=0
/30
/check out0 == 0

// traffic

/in3=1
/30
/in3=0
/30
/check out0 == 1

// traffic

/in3=1
/30
/in3=0
/30
/check out0 == 2

// traffic

/in3=1
/30
/in3=0
/30
/check out0 == 3

// traffic

/in3=1
/30
/in3=0
/30
/check out0 == 4

// traffic

/in3=1
/30
/in3=0
/30
/check out0 == 5

