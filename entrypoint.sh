#!/usr/bin/env bash
set -euo pipefail

export VLLM_ENABLE_V1_MULTIPROCESSING=0
export VLLM_FLASHINFER_MOE_BACKEND=masked_gemm
export PYTHONPATH="/opt/dgemma:${PYTHONPATH:-}"
# Databy: no telemetry, longer context for ~12k-token benchmark windows.
export VLLM_NO_USAGE_STATS=1 DO_NOT_TRACK=1 HF_HUB_OFFLINE=1

cp -r "${MODEL:-/mnt/gcs/dgemma}" /dev/shm/dgemma

exec vllm serve /dev/shm/dgemma \
  --middleware server.SystemOneMiddleware \
  --port "${PORT:-8080}" \
  --served-model-name djev-dgemma \
  --trust-remote-code \
  --enforce-eager \
  --language-model-only \
  --attention-backend TRITON_ATTN \
  --kv-cache-memory "${KV_CACHE_MEMORY:-24G}" \
  --max-num-seqs 32 \
  --max-model-len "${MAX_MODEL_LEN:-16384}" \
  --diffusion-config '{"canvas_length":128}' \
  --override-generation-config '{"max_new_tokens":null}' \
  "$@"
