# Preview image for Verify: minimal static-site host. Aviator adds git and checks out the branch at boot.
FROM node:20-bookworm-slim
RUN apt-get update \
    && apt-get install -y --no-install-recommends git python3 ca-certificates \
    && rm -rf /var/lib/apt/lists/*
