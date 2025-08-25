#!/bin/sh

set -e

touch ./circuits/recursive/Prover.toml

echo "" > ./circuits/recursive/Prover.toml

nargo compile --package inner
bb write_vk -b ./target/inner.json -o ./target/inner_vk \
  --output_format bytes_and_fields \
  --oracle_hash keccak \
  --recursive \
  --honk_recursion 1

inner_proof_vk_as_fields="$(cat ./target/inner_vk/vk_fields.json)"
echo "verification_key = $inner_proof_vk_as_fields" >> ./circuits/recursive/Prover.toml

nargo compile --package recursive
bb write_vk -b ./target/recursive.json -o ./target/recursive_vk \
  --output_format bytes_and_fields \
  --oracle_hash keccak
