#!/bin/bash
# mk.sh variant.inc out.c : head + slow paths + variant + tail
(cat head.inc; echo "static void main__mul_av_slow(void *, void *); static void main__mul_atv_slow(void *, void *);"; cat slow.inc; cat $1; cat tail.inc) > $2
