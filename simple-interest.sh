#!/bin/bash
# Simple Interest Calculator

read -p "Enter Principal amount: " P
read -p "Enter Rate of Interest (%): " R
read -p "Enter Time (years): " T

# Validate numeric inputs (basic)
if ! [[ $P =~ ^[0-9]+(\.[0-9]+)?$ && $R =~ ^[0-9]+(\.[0-9]+)?$ && $T =~ ^[0-9]+(\.[0-9]+)?$ ]]; then
  echo "Please enter valid numeric values for P, R, and T."
  exit 1
fi

SI=$(echo "scale=2; $P * $R * $T / 100" | bc)
echo "Simple Interest = $SI"
