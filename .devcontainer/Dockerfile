FROM ubuntu:latest

SHELL ["/bin/bash", "-c"]

# Install packages.
RUN apt update && apt install -y curl bash git tar gzip libc++-dev unzip jq

# Install Nargo.
RUN curl -L https://raw.githubusercontent.com/noir-lang/noirup/main/install | bash
ENV PATH="/root/.nargo/bin:$PATH"
RUN noirup

# Install Barretenberg.
# Skip installation if architecture is arm64.
# See: https://github.com/AztecProtocol/aztec-packages/issues/1904
RUN echo "$(uname -m)" | grep -q "arm" \
  && echo "Skipping installation as architecture is arm64..." \
  || curl -L https://raw.githubusercontent.com/AztecProtocol/aztec-packages/refs/heads/master/barretenberg/bbup/install | bash
ENV PATH="/root/.bb:$PATH"
RUN bbup \
  || true
