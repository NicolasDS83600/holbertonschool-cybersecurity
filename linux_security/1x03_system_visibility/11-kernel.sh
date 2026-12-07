#!/bin/bash
[ -f $1 ] && grep -i "segfault" $1
