<div align="center"> 
  <h1>forge-pkgs</h1> 
<img width="3000" height="2000" alt="Forge-pkgs (flake nix)" src="https://github.com/user-attachments/assets/69ecde48-ab65-40b4-9f9c-2a209566d805" />

  <hr/>
</div>

forge-pkgs is a structured Nix flake repository designed to centralize and organize custom package builds across multiple projects.

Instead of embedding ad-hoc builds inside individual project directories, this repository acts as a long-term package forge — a curated collection of reusable Nix derivations organized by domain.

The goal is simple:
> Separate projects from package definitions — and scale cleanly over time.

----
# 🧱 Architecture Overview
The structure follows a layered model:
```
Projects  →  Flake  →  Domain Modules  →  Packages
```

- Projects consume the flake.
- The flake aggregates domain modules.
- Each domain module (default.nix) defines a set of related packages.
- Individual package files (.nix) implement concrete builds.

This keeps:
- flake.nix clean and focused
- Domains logically grouped (e.g., python/, go/, rust/)
- Individual packages isolated and maintainable
- Growth sustainable over years of projects
---
# 📂 Repository Structure
Example layout:
```
forge-pkgs/
│
├─ flake.nix
│
├─ python/
│  ├─ default.nix
│  ├─ python-bcb.nix
│  └─ other-python-pkg.nix
│
├─ go/
│  ├─ default.nix
│  └─ some-go-tool.nix
│
└─ ...
```
Responsibilities
- flake.nix
  - Aggregates domain modules
  - Exposes packages via flake outputs
- Domain directories (python/, go/, etc.)
  - Act as namespace boundaries
  - Provide a default.nix that defines and exports packages
- Individual *.nix files
  - Contain actual derivations
  - Encapsulate build logic
---
# 🎯 Why This Approach?
## 1️⃣ Avoid Polluting Projects
Instead of placing custom builds inside every project:
```
project/
└─ nix/
   └─ custom-pkg.nix
```
You centralize them in a long-lived forge.
Projects remain consumers — not build definition containers.

---
## 2️⃣ Keep flake.nix Maintainable
As the number of custom builds grows, placing everything directly in flake.nix becomes noisy and fragile.
Domain modules act as:
- Logical partitions
- Scalability boundaries
- Cognitive load reducers
---
## 3️⃣ Reusability Across Years
This repository becomes a personal (or organizational) package registry:
- Shared tooling
- Internal utilities
- Patched upstream packages
- Experimental builds
Without duplication across repositories.
----
# 🚀 Usage
Add forge-pkgs as a flake input:
```nix
inputs = {
  nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  flake-utils.url = "github:numtide/flake-utils";

  forge-pkgs.url = "github:Menezess42/forge-pkgs";
};
```
Then access packages inside `outputs`:
```nix
outputs = { self, nixpkgs, flake-utils, forge-pkgs }:
  flake-utils.lib.eachDefaultSystem (system:
    let
      pkgs = import nixpkgs { inherit system; };

      python-bcb =
        forge-pkgs.packages.${system}.python.python-bcb;

      pythonEnv = pkgs.python313.withPackages (ps: with ps; [
        python-bcb
      ]);
    in {
      devShells.default = pkgs.mkShell {
        packages = [ pythonEnv ];
      };
    }
  );
```
Packages follow this structure:
```nix
forge-pkgs.packages.<system>.<domain>.<package>
```
Example:
```nix
forge-pkgs.packages.${system}.python.python-bcb
```
----
# 🛠 Adding a New Package
1. Choose the appropriate domain directory
(or create a new one if needed).
2. Add a new *.nix file with the derivation.
3. Register it inside the domain's default.nix.
4. Ensure it is exported through flake.nix.
This preserves the architectural boundary:
```
Package → Domain → Flake → Consumer
```
-----
# 🧭 Design Philosophy
This repository is intentionally:
- Modular
- Explicit
- Layered
- Long-term oriented
It favors:
- Structure over convenience
- Separation over shortcuts
- Maintainability over immediacy
  
The flake acts as a facade.
Domains act as namespaces.
Packages remain atomic units.

----
# 📌 Scope
This repository does not aim to:
- Replace nixpkgs
- Mirror upstream packages unnecessarily
- Become a public package registry
It exists to support:
- Custom builds
- Internal tooling
- Experimental or missing packages
- Long-lived reusable components
----
# 📜 License
MIT License.
See the LICENSE file for details.
