#include "brine_rt.h"
#include "tm.h"
int main(int c, char **v){ tm_start(); brine_rt_init(c,v); tm_end(); tm_start(); brine_rt_shutdown(); tm_end(); return 0; }
