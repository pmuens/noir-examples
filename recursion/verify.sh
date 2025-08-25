#!/bin/sh

set -e

bb verify -p ./target/inner_proof/proof -i ./target/inner_proof/public_inputs -k ./target/inner_vk/vk \
  --oracle_hash keccak

bb verify -p ./target/recursive_proof/proof -i ./target/recursive_proof/public_inputs -k ./target/recursive_vk/vk \
  --oracle_hash keccak
