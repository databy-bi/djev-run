# Databy EU benchmark build (fork of taeold/djev-run @ 35a6ff0).
# Base stays the upstream-pinned official vLLM image digest; nothing is pulled by tag.
FROM docker.io/vllm/vllm-openai@sha256:e0eee5c5506bea9bfe350f7d99b07dc49e37d42647a128c2a57ff184551fba10

# No telemetry from vLLM / HF libraries inside the container.
ENV VLLM_NO_USAGE_STATS=1 \
    DO_NOT_TRACK=1 \
    HF_HUB_OFFLINE=1 \
    HF_HUB_DISABLE_TELEMETRY=1

# Only the /v1/systemone middleware; the demo HTML games are not shipped.
COPY server.py /opt/dgemma/
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 8080
ENTRYPOINT ["/entrypoint.sh"]
