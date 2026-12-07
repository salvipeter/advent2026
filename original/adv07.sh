#!/bin/bash
awk -f adv07.awk adv07.txt | tail -n 3 > /tmp/adv07.jl && \
  awk -f adv07.awk adv07.txt >> /tmp/adv07.jl && \
  julia /tmp/adv07.jl
