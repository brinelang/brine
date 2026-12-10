#!/bin/bash
(cat mm_head.inc; cat $1; cat mm_tail.inc) > $2
