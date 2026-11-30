{
  # nilo-agent (agent.py) with the programs its tools start. The Nix module that runs it adds --config
  # and --state. Optional: without Nix, run `python3 -I agent.py` with these on PATH: ddgr, git, bash,
  # bubblewrap, wtype, playerctl, grim, wlrctl.
  description = "nilo-agent with the programs its tools start";

  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      mkPackage = pkgs:
        let tools = with pkgs; [ ddgr git bash bubblewrap wtype playerctl grim wlrctl ];
        in pkgs.writeShellScriptBin "nilo-agent" ''
          export PATH="$PATH:${pkgs.lib.makeBinPath tools}"
          exec ${pkgs.python3}/bin/python3 -I ${self}/agent.py "$@"
        '';
    in
    {
      lib.mkPackage = mkPackage;
      packages = nixpkgs.lib.genAttrs [ "x86_64-linux" "aarch64-linux" ]
        (system: { default = mkPackage nixpkgs.legacyPackages.${system}; });
    };
}
