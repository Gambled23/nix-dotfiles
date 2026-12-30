# Encrypted secrets

The age identity is stored outside this repository at
`~/.config/sops/age/keys.txt`. Keep that private file backed up securely and
never commit or share it. `.sops.yaml` contains only its public age recipient.

Add secrets to the encrypted default file from the repository root with:

```sh
sops secrets/secrets.yaml
```

SOPS encrypts the file on save. Declare each value in NixOS or Home Manager
with `sops.secrets.<name> = { };` and consume its runtime file path. Do not load
secret contents with `builtins.readFile` or interpolate them into Nix
expressions, since that can expose them in the Nix store.

## SSH keys

`modules/features/network/ssh.nix` decrypts SSH private keys into `~/.ssh/`:

- `secrets/ssh.yaml`: keys shared by every host (`ssh.<filename>`).
- `secrets/hosts/<hostname>.yaml`: keys owned by one host (`ssh.id_ed25519`).
  Optional; a host without this file just gets the shared keys.

Add a host key without writing it to disk in plain text:

```sh
jq -n --rawfile id ~/.ssh/id_ed25519 '{ssh: {id_ed25519: $id}}' \
  | sops -e --input-type json --output-type yaml \
      --filename-override secrets/hosts/$(hostname).yaml /dev/stdin \
  > secrets/hosts/$(hostname).yaml
git add secrets/hosts/$(hostname).yaml
```

For Stitch, add `stitch_api_key: "..."` to `secrets/secrets.yaml` using the
`sops` editor. Home Manager renders the MCP config with that key at activation
time and stores the resulting file with mode `0600`, outside the Nix store.
