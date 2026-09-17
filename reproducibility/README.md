# Computational reproducibility

This directory contains the files required to reconstruct the computational
environment used for the KMT2A-rearranged pediatric AML single-cell analyses.

The validated environment uses:

    Linux x86_64
    Ubuntu 24.04 Noble
    micromamba 2.4.0
    R 4.5.2

The computational environment consists of two principal software layers:

    micromamba
        ↓
    R 4.5.2 + native libraries
        ↓
    renv
        ↓
    R packages


## Start here

For the complete reconstruction procedure, read:

    MICROMAMBA_AND_R_ENVIRONMENT.md

For packages requiring special installation or compatibility handling, read:

    SPECIAL_PACKAGES.md


## Core reproducibility files

### micromamba-explicit.txt

Contains the exact Linux-64 package builds used in the validated micromamba
environment.

For a compatible Linux x86_64 system, this is the preferred specification
for recreating the native environment.


### environment.yml

Human-readable micromamba environment specification.

Use this as a fallback when the explicit specification cannot be recreated
directly.


### renv.lock

Contains the R package versions and package sources used by the preserved
environment.

The installed `renv/library/` is intentionally not included in this
repository. Each user should create a new project-specific renv library.


## Quick reconstruction overview

Create the native environment:

    export R_ENV="$HOME/virtual_envs/r_env_4.5.2"

    micromamba create \
        -p "$R_ENV" \
        -f micromamba-explicit.txt

Activate it:

    micromamba activate "$R_ENV"

Verify R:

    R --version

Expected:

    R 4.5.2

Then start R from this reproducibility directory.

If renv initialization is required:

    renv::init(bare = TRUE)

Restore the R package environment:

    renv::restore()

Some historical packages require additional procedures. After the standard
restore, follow:

    SPECIAL_PACKAGES.md


## Important

Do not run:

    renv::snapshot()

during normal reconstruction.

The supplied `renv.lock` is the preserved environment specification.

Do not silently replace failing packages with newer versions. Several
historical packages depend on specific native ABIs and may need to be rebuilt
from source.


## Directory contents

    reproducibility/
    ├── README.md
    ├── MICROMAMBA_AND_R_ENVIRONMENT.md
    ├── SPECIAL_PACKAGES.md
    ├── environment.yml
    ├── micromamba-explicit.txt
    ├── renv.lock
    ├── renv/
    │   ├── activate.R
    │   └── settings.json
    ├── original_R_4.5.2_packages.csv
    ├── package_load_validation.csv
    ├── fresh_session_package_validation.csv
    ├── sessionInfo_restore_test.txt
    ├── sessionInfo_fresh_session.txt
    └── rstudio_runtime.txt


## Validation records

The following files contain validation and provenance information from the
reconstructed environment:

    original_R_4.5.2_packages.csv
    package_load_validation.csv
    fresh_session_package_validation.csv
    sessionInfo_restore_test.txt
    sessionInfo_fresh_session.txt
    rstudio_runtime.txt


## Recommended reconstruction order

    1. Read MICROMAMBA_AND_R_ENVIRONMENT.md.

    2. Recreate the micromamba environment.

    3. Confirm R 4.5.2.

    4. Initialize renv if necessary.

    5. Run renv::restore().

    6. Follow SPECIAL_PACKAGES.md for documented exceptions.

    7. Validate package versions and package loading.

    8. Check compiled libraries for unresolved native dependencies.

    9. Record sessionInfo() for the recreated environment.


## Platform note

The validated reconstruction was performed on Linux x86_64.

Paths beginning with:

    /home/clonevo-cgrasso/
    /project/clonevo/
    /scratch/

in the detailed documentation refer to the original SURF/HPC infrastructure.

They are retained for provenance and are not required paths for third-party
reconstruction.
