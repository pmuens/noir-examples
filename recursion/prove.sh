#!/bin/sh

set -e

touch ./circuits/inner/Prover.toml
touch ./circuits/recursive/Prover.toml

echo "x = 3\ny = 3" > ./circuits/inner/Prover.toml

nargo execute --package inner inner_witness
bb prove -b ./target/inner.json -w ./target/inner_witness -o ./target/inner_proof \
  --output_format bytes_and_fields \
  --oracle_hash keccak \
  --recursive \
  --honk_recursion 1

inner_proof_as_fields="$(cat ./target/inner_proof/proof_fields.json)"
inner_public_inputs_as_fields="$(cat ./target/inner_proof/public_inputs_fields.json)"
echo "proof = $inner_proof_as_fields" >> ./circuits/recursive/Prover.toml
echo "public_inputs = $inner_public_inputs_as_fields" >> ./circuits/recursive/Prover.toml

nargo execute --package recursive recursive_witness
bb prove -b ./target/recursive.json -w ./target/recursive_witness -o ./target/recursive_proof \
  --output_format bytes_and_fields \
  --oracle_hash keccak
