#!/bin/bash
PGMDIR=$(cd $(dirname $0);pwd)
WORKDIR=$PGMDIR/..
OUTDIR=$PGMDIR/output

QUESTION="第2回の説明では、LoRAは何を固定し何を学習しますか？ QLoRAは何を加えますか？"
RETRIEVE="LoRA QLoRA 違い"

mkdir -p $OUTDIR; rm -rf $OUTDIR; mkdir -p $OUTDIR

RUN() (
cd $WORKDIR
STEP=$1
shift
bash -xc "$@" 2>&1 | tee $OUTDIR/$STEP.out
)

RUN STEP1 'uv run python -m app.agent --full-context --trace '"'$QUESTION'"
RUN STEP2 'uv run python -m app.retrieval '"'$RETRIEVE'"
RUN STEP3 'uv run python -m app.agent                --trace '"'$QUESTION'"
RUN STEP4 'uv run python -m app.agent --tree         --trace '"'$QUESTION'"
RUN STEP5 'uv run python -m app.agent --graph        --trace '"'$QUESTION'"
