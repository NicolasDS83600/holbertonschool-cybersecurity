#!/bin/bash
printf "%08d.%08d.%08d.%08d\n" $(bc <<< "obase=2;${1//./;}")
