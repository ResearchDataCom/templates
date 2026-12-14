## v2.2.1 (2026-12-14)

### Bug Fixes

- **docker-template**: amend the original command instead of completely resetting it
- run publish jobs only when cz-bump's released output is literally 'true'

### Refactoring

- **docker-template**: simplify control flow by eliding the duplicate command exec

## v2.2.0 (2026-12-08)

### Bug Fixes

- limit commitizen and pinact pre-commit hooks to specific stages
- **basic-template**: remove references to non-existent Sphinx documentation components

### New Features

- **docker-template**: define a Docker Official Images-style container image

## v2.1.0 (2026-10-05)

### Bug Fixes

- **python-template**: load sphinx-js only upon detection of a Node.js project definition
- update Python to v3.13

### New Features

- guide developers toward including SVG diagrams instead of bitmaps in documentation
- **python-template**: generate JavaScript/TypeScript API documentation automatically
- **javascript-template**: define a Node.js project with documentation and related placeholders

### Refactoring

- keep the template list sorted alphabetically to preserve readability
- harmonize top-level contribution guidelines

## v2.0.1 (2026-09-17)

### Bug Fixes

- add missing license headers
- replace in-line contribution guidance with proper admonitions
- update pycqa/isort to v9.0.1
- update commitizen-tools/commitizen to v4.18.1
- update ResearchDataCom/actions to v4.0.0
- work around sphinx-book-theme#986
- standardize on plain-style bibliographies
- set the redirect page's language

## v2.0.0 (2026-07-26)

### Bug Fixes

- apply the same heading levels throughout the contribution guidance
- update pycqa/isort to v9.0.0b1
- update commitizen-tools/commitizen to v4.16.5
- update ResearchDataCom/actions to v3.0.0

### New Features

- dedicate this work to the public domain

### Refactoring

- combine lists of Homebrew formulas and casks

## v1.4.1 (2026-07-09)

### Bug Fixes

- **opentofu-template**: remove redundant rules regarding intentionally untracked files
- remove redundant documentation stubs
- ignore missing Python dependency pins
- update ResearchDataCom/actions to v2.3.0
- update tofuutils/pre-commit-opentofu to v2.4.2 and pin by commit hash
- update psf/black to v26.5.1 and pin by commit hash
- update pycqa/isort to v9.0.0a3 and pin by commit hash
- pin pycqa/flake8 v7.3.0 by commit hash
- pin rhysd/actionlint v1.7.12 by commit hash
- pin koalaman/shellcheck-precommit v0.11.0 by commit hash
- update commitizen-tools/commitizen to v4.16.4 and pin by commit hash
- pin pre-commit/pre-commit-hooks v6.0.0 by commit hash

## v1.4.0 (2026-06-02)

### Bug Fixes

- update ResearchDataCom/actions to v2.2.0

### New Features

- publish versioned documentation at release time

## v1.3.6 (2026-05-21)

### Bug Fixes

- **python-template**: retitle the home page to remove a confusing naming conflict
- **opentofu-template**: tailor commit message writing guidance for infrastructure-as-code projects

## v1.3.5 (2026-05-01)

### Bug Fixes

- **opentofu-template**: trim build dependencies while making customization easier

## v1.3.4 (2026-04-30)

### Bug Fixes

- limit the autodoc2 package index to Python modules

## v1.3.3 (2026-04-30)

### Bug Fixes

- **opentofu-template**: restyle gitignore headings to match other sections/templates

## v1.3.2 (2026-04-29)

### Bug Fixes

- update tofuutils/pre-commit-opentofu to v2.3.0
- update rhysd/actionlint to v1.7.12
- update commitizen-tools/commitizen to v4.13.10
- update ResearchDataCom/actions to v2.1.2

## v1.3.1 (2026-04-28)

### Bug Fixes

- **opentofu-template**: synchronize commit message guidance with the top-level summary
- **opentofu-template**: remove autodoc2 references to non-existent directories

## v1.3.0 (2026-04-28)

### New Features

- **opentofu-template**: define an OpenTofu module with documentation and related placeholders

## v1.2.0 (2026-04-25)

### New Features

- **sphinx-template**: create versioned documentation generated using Sphinx

## v1.1.0 (2026-04-24)

### New Features

- **basic-template**: create minimalist collection of versioned files

## v1.0.0 (2026-04-24)

### New Features

- move project templates to a dedicated repository
