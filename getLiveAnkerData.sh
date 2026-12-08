#!/bin/bash
here="$( cd "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"

. ~/miniconda3/etc/profile.d/conda.sh
conda activate anker

cd AMQDIR
python app.py
