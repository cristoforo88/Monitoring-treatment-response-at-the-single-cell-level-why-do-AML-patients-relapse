# Reproducing the computational environment

## KMT2A-rearranged pediatric AML single-cell study

This document describes how to recreate the computational environment used
for the KMT2A-rearranged pediatric AML single-cell analyses.

The environment was reconstructed from the original working environment and
subsequently validated using package-loading tests, native shared-library
checks, fresh RStudio sessions, and representative project workflows.

The computational environment consists of three layers:

1. Apptainer / RStudio Server container
2. micromamba native environment
3. renv R package environment

The most important reproducibility files are:

    micromamba-explicit.txt
    environment.yml
    renv.lock

The micromamba files describe R itself, compilers, and native libraries.

The renv lockfile describes the R package environment.

Both layers are required for the closest reconstruction of the validated
analysis environment.


---

# 1. Validated environment

The final validated environment used:

| Component | Version / value |
|---|---|
| Container operating system | Ubuntu 24.04.3 LTS (Noble) |
| Platform | linux-64 |
| Architecture | x86_64 |
| Original host architecture reported by micromamba | x86_64_v4 |
| R | 4.5.2 |
| R platform | x86_64-conda-linux-gnu |
| micromamba | 2.4.0 |
| libmamba | 2.4.0 |
| GCC / G++ | 14.3.0 |
| cmake | 3.31.0 |
| HDF5 | 1.14.6 |
| GSL | 2.7 |
| GDAL | 3.12.1 |
| PROJ | 9.7.1 |
| GEOS | 3.14.1 |
| protobuf | 6.31.1 |
| libuv | 1.52.1 |
| libGLU | 9.0.3 |
| libglvnd | 1.7.0 |
| libOpenGL | 1.7.0 |
| patch | 2.8 |

The exact package versions and build strings contained in the final
micromamba environment are recorded in:

    environment.yml
    micromamba-explicit.txt

For components not explicitly listed in the table above, these files should
be treated as the authoritative record.


---

# 2. Reproducibility architecture

The environment consists of three layers:

    Layer 1
    ──────────────────────────────────────
    Apptainer / RStudio Server
    Ubuntu 24.04 Noble
                  │
                  ▼
    Layer 2
    ──────────────────────────────────────
    micromamba native environment
    R 4.5.2
    GCC / G++
    HDF5
    GSL
    GDAL
    PROJ
    GEOS
    protobuf
    libuv
    OpenGL / GLU
    cmake
    patch
    other native libraries
                  │
                  ▼
    Layer 3
    ──────────────────────────────────────
    renv project environment
    Seurat
    SeuratObject
    miloR
    UCell
    ComplexHeatmap
    fgsea
    CATALYST
    FlowSOM
    monocle3
    and other R packages

Recreating only the R package environment is not sufficient.

Several R packages contain compiled code and depend on native libraries
provided by the micromamba environment.


---

# 3. Reproducibility files

The following files describe the reconstructed environment.

## 3.1 micromamba-explicit.txt

    micromamba-explicit.txt

This file contains the exact package builds used in the final validated
micromamba environment.

For a compatible Linux x86_64 system, this is the preferred method for
reconstructing the native environment as closely as possible.

It should be considered the highest-fidelity specification of the
micromamba environment.


## 3.2 environment.yml

    environment.yml

This file contains a human-readable micromamba/conda environment
specification.

It can be used when the explicit specification cannot be recreated directly.

Because this method allows micromamba to solve dependencies again, future
solutions may differ from the original environment.


## 3.3 renv.lock

    renv.lock

This file describes the R package environment.

It records package versions and, where applicable, package repositories and
GitHub commit information.

The lockfile should be preserved unchanged during reproduction.


## 3.4 Validation and provenance files

Additional files include:

    original_R_4.5.2_packages.csv
    package_load_validation.csv
    fresh_session_package_validation.csv
    sessionInfo_restore_test.txt
    sessionInfo_fresh_session.txt
    rstudio_runtime.txt

These files document the original environment and the validation of the
reconstructed environment.


---

# 4. Original micromamba installation

The final environment was reconstructed and validated using:

    micromamba version : 2.4.0
    libmamba version   : 2.4.0
    platform           : linux-64

The micromamba executable on the original SURF system was:

    /home/clonevo-cgrasso/.local/bin/micromamba

This path is specific to the original infrastructure.

A third-party user does not need to install micromamba at this location.

The original `micromamba info` reported:

    libmamba version : 2.4.0
    micromamba version : 2.4.0

    curl version :
      libcurl/8.17.0
      OpenSSL/3.5.4
      zlib/1.3.1
      zstd/1.5.7
      libssh2/1.11.1
      nghttp2/1.67.0
      mit-krb5/1.21.3

    libarchive version :
      libarchive 3.8.2
      zlib/1.3.1
      bz2lib/1.0.8
      libzstd/1.5.7

The original micromamba root environment was:

    /home/clonevo-cgrasso/.local/share/mamba

The original package caches were:

    /home/clonevo-cgrasso/.local/share/mamba/pkgs
    /home/clonevo-cgrasso/.mamba/pkgs

These paths are included for provenance only.


---

# 5. micromamba configuration

The original user configuration used:

    ~/.condarc

with:

    channels:
      - conda-forge

No:

    ~/.mambarc

file was present.

During final validation, `micromamba info` reported:

    https://conda.anaconda.org/conda-forge/linux-64
    https://conda.anaconda.org/conda-forge/noarch

The environment should therefore be reconstructed using `conda-forge`.

A third-party user does not need to reproduce the original `.condarc` file
itself. Only the relevant channel configuration is required.


---

# 6. Original platform information

The final environment reported:

    platform   : linux-64
    __linux    : 5.14.0
    __glibc    : 2.39
    __archspec : x86_64_v4

These values describe the original system and are included for provenance.

A third-party system does not necessarily need to reproduce the exact Linux
kernel version.

However, differences in architecture, glibc, operating system, or native
libraries may affect binary compatibility.

The closest reproduction is therefore expected on a modern Linux x86_64
system.


---

# 7. Install micromamba

Install micromamba before recreating the environment.

The version used during final reconstruction and validation was:

    micromamba 2.4.0

After installation, verify:

    micromamba --version

The original environment reported:

    2.4.0

Using micromamba 2.4.0 is recommended for the closest reconstruction.

A newer version may also work, particularly when using the explicit
specification, but it has not been validated as part of this reconstruction.


---

# 8. Clone the repository

Clone the study repository:

    git clone https://github.com/cristoforo88/Monitoring-treatment-response-at-the-single-cell-level-why-do-AML-patients-relapse.git

Enter the repository:

    cd Monitoring-treatment-response-at-the-single-cell-level-why-do-AML-patients-relapse

Then enter the directory containing the reproducibility files.

For example:

    cd Reproducibility

The directory should contain at least:

    micromamba-explicit.txt
    environment.yml
    renv.lock


---

# 9. Preferred method: recreate the exact micromamba environment

For a compatible Linux x86_64 system, the preferred reconstruction uses:

    micromamba-explicit.txt

Choose a location for the environment.

For example:

    export R_ENV="$HOME/virtual_envs/r_env_4.5.2"

Create the environment:

    micromamba create \
        -p "$R_ENV" \
        -f micromamba-explicit.txt

Activate the environment:

    micromamba activate "$R_ENV"

If shell activation has not been configured, commands can instead be
executed directly using their complete paths.


---

# 10. Alternative method: environment.yml

If the explicit specification cannot be used on the target system, use:

    environment.yml

For example:

    export R_ENV="$HOME/virtual_envs/r_env_4.5.2"

    micromamba create \
        -p "$R_ENV" \
        -f environment.yml

Then activate:

    micromamba activate "$R_ENV"

This method invokes dependency solving.

Consequently, package builds obtained in the future may differ from the
validated environment.

For the closest reproduction on compatible Linux systems:

    micromamba-explicit.txt

should be preferred.


---

# 11. Verify R before continuing

Do not begin restoring R packages until the R installation has been
verified.

Run:

    "$R_ENV/bin/R" --version

The expected version is:

    R version 4.5.2

The validated R platform was:

    x86_64-conda-linux-gnu

R 4.5.2 should remain fixed throughout reconstruction.

Do not accept a dependency transaction that replaces R 4.5.2 with another
version.


---

# 12. Important native components

The final environment included the following important native components:

| Component | Validated version |
|---|---:|
| R | 4.5.2 |
| GCC / G++ | 14.3.0 |
| cmake | 3.31.0 |
| HDF5 | 1.14.6 |
| GSL | 2.7 |
| GDAL | 3.12.1 |
| PROJ | 9.7.1 |
| GEOS | 3.14.1 |
| protobuf | 6.31.1 |
| libuv | 1.52.1 |
| libGLU | 9.0.3 |
| libglvnd | 1.7.0 |
| libOpenGL | 1.7.0 |
| patch | 2.8 |

Important validated package/build combinations included:

    r-base=4.5.2=h835929b_2
    cmake=3.31.0=hf9cb763_0
    libuv=1.52.1=h280c20c_1
    patch=2.8=h280c20c_1003
    libglu=9.0.3=h5888daf_1
    libglvnd=1.7.0=ha4b6fd6_5
    libopengl=1.7.0=ha4b6fd6_5

The complete authoritative package/build list is contained in:

    micromamba-explicit.txt

The environment also contains native components such as:

    OpenSSL
    libcurl
    zlib
    zstd
    bzip2
    xz/liblzma
    libdeflate
    libpng
    libjpeg
    libtiff
    libwebp
    Cairo
    FreeType
    HarfBuzz
    X11-related libraries

Their exact versions and builds should be read from:

    micromamba-explicit.txt

rather than inferred from this document.


---

# 13. Verify the compiler and build tools

After creating the environment, verify the compiler:

    "$R_ENV/bin/x86_64-conda-linux-gnu-cc" --version

and:

    "$R_ENV/bin/x86_64-conda-linux-gnu-c++" --version

Also verify:

    "$R_ENV/bin/cmake" --version

and:

    "$R_ENV/bin/patch" --version

The validated compiler toolchain used:

    GCC 14.3.0

Inside R, the tools can also be checked with:

    Sys.which(
        c(
            "x86_64-conda-linux-gnu-cc",
            "x86_64-conda-linux-gnu-c++",
            "cmake",
            "patch"
        )
    )

All commands should resolve to executables in the recreated micromamba
environment.


---

# 14. PATH configuration

When the environment is activated normally, micromamba should configure
`PATH`.

If manual configuration is required:

    export PATH="$R_ENV/bin:$PATH"

Verify:

    which R
    which x86_64-conda-linux-gnu-cc
    which x86_64-conda-linux-gnu-c++
    which cmake
    which patch

These should resolve to the recreated environment.


---

# 15. Native library path

Compiled R packages may require native libraries from the micromamba
environment.

When required by the execution environment:

    export LD_LIBRARY_PATH="$R_ENV/lib:$R_ENV/lib/R/lib:${LD_LIBRARY_PATH:-}"

The original RStudio Server configuration explicitly provided the micromamba
library directory to R sessions.

During final validation, the reconstructed environment successfully loaded
the critical compiled packages after restarting RStudio.


---

# 16. Temporary directory

The original Apptainer environment used:

    TMPDIR=/home/clonevo-cgrasso/images/tmp

This path is specific to the original SURF infrastructure.

A third-party user can use another writable temporary directory.

For example:

    mkdir -p "$HOME/tmp"

    export TMPDIR="$HOME/tmp"

A temporary directory with sufficient free space is recommended when
compiling large R packages.


---

# 17. Original RStudio Server configuration

The original:

    /etc/rstudio/rserver.conf

contained:

    rsession-which-r=/home/clonevo-cgrasso/virtual_envs/r_env_4.5.2/bin/R
    rsession-ld-library-path=/home/clonevo-cgrasso/virtual_envs/r_env_4.5.2/lib

On another system, these paths must be replaced by the location of the newly
created micromamba environment.

For example:

    rsession-which-r=/path/to/r_env_4.5.2/bin/R
    rsession-ld-library-path=/path/to/r_env_4.5.2/lib

RStudio Server is not required for the analysis.

The environment can also be used directly from a terminal or another
compatible R interface.


---

# 18. Original Apptainer environment

The validated RStudio environment ran inside an Apptainer container.

The original container was:

    /project/clonevo/Data/cgrasso/images/rocker_rstudio_sandbox_4.5.2

The container name was:

    rocker_rstudio_sandbox_4.5.2

The operating system inside the container reported:

    Ubuntu 24.04.3 LTS (Noble)

The original bind mounts included:

    /project/clonevo
    /home/clonevo-cgrasso
    /scratch

The captured environment included:

    APPTAINER_BIND=/project/clonevo,/home/clonevo-cgrasso,/scratch

    APPTAINER_CONTAINER=/project/clonevo/Data/cgrasso/images/rocker_rstudio_sandbox_4.5.2

and:

    TMPDIR=/home/clonevo-cgrasso/images/tmp

These paths are specific to the original SURF infrastructure and are
included for provenance.

A third-party user does not need to reproduce these absolute paths.


---

# 19. Original RStudio Server runtime

The original RStudio Server process used:

    /usr/lib/rstudio-server/bin/rserver

with runtime arguments including:

    --auth-none=1
    --www-address=0.0.0.0
    --www-port=9091
    --server-user=clonevo-cgrasso
    --server-data-dir=/home/clonevo-cgrasso/images/rstudio-server
    --secure-cookie-key-file=/home/clonevo-cgrasso/images/rstudio-server/secure-cookie-key
    --database-config-file=/home/clonevo-cgrasso/images/rstudio-server/db-config.conf
    --rsession-memory-limit=0

This information is included for provenance.

These site-specific arguments should not be copied blindly to another
system.


---

# 20. Native ABI considerations

Several R packages contain compiled native code.

During reconstruction, native ABI incompatibilities were encountered for
packages including:

    hdf5r
    fs
    GPBayes
    sf
    RcppPlanc
    gert
    rgl
    RProtoBufLib

Where necessary, the exact R package versions were rebuilt from source
against the native libraries present in the recreated micromamba environment.

Compiled packages in the flow-cytometry stack were also rebuilt where
necessary, including:

    cytolib
    flowCore
    ncdfFlow
    flowWorkspace
    ggcyto
    FlowSOM
    CATALYST

These package-specific reconstruction procedures should be documented
separately in:

    SPECIAL_PACKAGES.md


---

# 21. Do not fake native ABI compatibility

Do not resolve native shared-library errors by creating symbolic links
between incompatible versions of libraries.

For example, a package requiring one HDF5, GSL, GDAL, protobuf, or libgit2
ABI should not be forced to use an incompatible ABI by renaming or
symlinking shared libraries.

Instead:

1. identify the missing or incompatible native dependency;
2. inspect the version provided by micromamba;
3. preserve the required R package version;
4. rebuild the R package from source when appropriate;
5. inspect the resulting shared object with `ldd`;
6. verify that the package loads successfully in R.


---

# 22. Native shared-library validation

Compiled R packages can be inspected with:

    ldd /path/to/package/libs/package.so

A quick unresolved-library check is:

    ldd /path/to/package/libs/package.so | grep "not found"

A healthy result should produce no output.

During final reconstruction, native shared objects from the repaired packages
were checked and all tested dynamic dependencies resolved successfully.

The validation included shared objects from:

    hdf5r
    fs
    GPBayes
    sf
    RcppPlanc
    gert
    rgl
    RProtoBufLib

For RProtoBufLib, bundled libraries were also checked, including:

    libGatingSet.pb.so
    libprotobuf.so
    libprotobuf-lite.so


---

# 23. Recreating the R package environment with renv

After recreating and validating the micromamba environment, recreate the R
package environment.

The repository provides:

    renv.lock

This lockfile is the preserved R package specification.

The existing installed `renv/library/` from the original reconstruction
should NOT be copied to another system and should NOT be committed to Git.

Each user should create a new local renv library from `renv.lock`.


## 23.1 Activate the micromamba environment

For example:

    export R_ENV="$HOME/virtual_envs/r_env_4.5.2"

    micromamba activate "$R_ENV"

Verify:

    R --version

Expected:

    R version 4.5.2


## 23.2 Enter the reproducibility project

Enter the directory containing:

    renv.lock

For example:

    cd /path/to/Monitoring-treatment-response-at-the-single-cell-level-why-do-AML-patients-relapse/Reproducibility

Confirm:

    ls -lh renv.lock


## 23.3 Start R

Start R from the recreated micromamba environment:

    R

Inside R, verify:

    R.version.string

and:

    Sys.which("R")

The R executable should belong to the recreated micromamba environment.


## 23.4 Install renv if required

If `renv` is not available:

    install.packages("renv")

Then:

    library(renv)


## 23.5 Initialize the project

If the repository already contains the `renv/` infrastructure and project
activation files, initialization may happen automatically.

Check:

    renv::project()

If the project has not been initialized, run:

    renv::init(bare = TRUE)

Using:

    bare = TRUE

prevents renv from trying to infer a new dependency environment from the
project source files.

The supplied:

    renv.lock

should remain the authoritative package specification.


## 23.6 Restore the environment

Restore packages using:

    renv::restore()

For non-interactive execution:

    renv::restore(prompt = FALSE)

renv will create a project-specific library and install or link the package
versions recorded in:

    renv.lock


## 23.7 The new renv library

Do not manually create or copy an installed R package library.

renv should manage the project library.

Inspect its location with:

    .libPaths()

and:

    renv::paths$library()

The original reconstruction used a platform-specific path similar to:

    renv/library/linux-ubuntu-noble/R-4.5/x86_64-conda-linux-gnu/

The exact path may differ on another computer.

This is expected.


## 23.8 Verify library isolation

Run:

    .libPaths()

The project-specific renv library should appear first.

The reconstructed project should not depend on the author's original
installed R package library:

    /home/clonevo-cgrasso/virtual_envs/r_env_4.5.2/lib/R/library

except for the base/recommended packages belonging to the R installation
itself.


## 23.9 Check renv status

Run:

    renv::status()

This is useful for identifying differences between the project library,
project dependencies, and lockfile.

However, this environment contains several documented historical and
package-specific exceptions.

Therefore:

    renv::status()

should not be treated as the only criterion for successful reconstruction.


## 23.10 Do not snapshot during reconstruction

Do NOT run:

    renv::snapshot()

during normal reproduction.

The supplied:

    renv.lock

is the preserved package specification.

Creating a new snapshot could modify the lockfile based on the newly
reconstructed library and obscure the distinction between the preserved
environment specification and the recreated environment.


---

# 24. Packages requiring special handling

A standard:

    renv::restore()

restores most of the R package environment.

However, several packages required special handling during the validated
reconstruction because of native ABI dependencies or historical package
compatibility.

These included:

    hdf5r
    GPBayes
    sf
    RcppPlanc
    gert
    rgl
    RProtoBufLib
    cytolib
    flowCore
    ncdfFlow
    flowWorkspace
    ggcyto
    FlowSOM
    CATALYST
    SeuratWrappers
    Azimuth

The exact procedures should be documented in:

    SPECIAL_PACKAGES.md

When an exact package version fails to install, do not automatically replace
it with a newer version.

First determine whether the failure is caused by a native-library or ABI
difference.


---

# 25. velocyto.R and SeuratWrappers

`velocyto.R` was encountered during restoration because of optional dependency
relationships.

However, `velocyto.R` was NOT installed in the original R package library.

Therefore it is not required to reproduce the original installed package
state.

It should not be used as a reason to modify the native environment unless an
analysis explicitly requires it.

The validated environment contains:

    SeuratWrappers 0.4.0

from GitHub commit:

    a1eb0d8b039ad6d5ef0ff1332fd8eb1c0c223553

The exact package was installed without optional dependencies:

    remotes::install_github(
        "satijalab/seurat-wrappers@a1eb0d8b039ad6d5ef0ff1332fd8eb1c0c223553",
        dependencies = FALSE,
        upgrade = "never",
        lib = .libPaths()[1],
        force = TRUE
    )

This prevents an unnecessary attempt to install `velocyto.R`.


---

# 26. RProtoBufLib special case

The validated environment contains:

    RProtoBufLib 2.22.0

The original installed package bundles its own protobuf libraries.

During reconstruction, building this historical package directly against the
newer protobuf available in the micromamba environment was not compatible.

The validated reconstruction therefore used the exact healthy installed
RProtoBufLib 2.22.0 artifact from the original environment.

Its bundled libraries included:

    libprotobuf.so
    libprotobuf-lite.so
    libGatingSet.pb.so

These libraries were checked with `ldd` and resolved successfully.

This is an important historical-environment exception and should be described
in detail in:

    SPECIAL_PACKAGES.md

A portable redistribution/reconstruction strategy for this package should be
documented separately rather than assuming that a third party has access to
the author's original package library.


---

# 27. Azimuth compatibility exception

The preserved environment contains:

    Azimuth 0.5.0

from GitHub commit:

    243ee5db80fcbffa3452c944254a325a3da2ef9e

together with:

    Signac 1.17.1
    Seurat 5.5.1
    SeuratObject 5.4.0

The preserved Azimuth package has a known compatibility issue in this
historical environment because it expects:

    RunChromVAR

to be exported by Signac.

Signac 1.17.1 in this environment does not export this function.

The environment intentionally preserves the original package versions rather
than silently upgrading one of these packages.

This exception must therefore not be interpreted as evidence that the rest of
the environment reconstruction failed.

If Azimuth functionality is required for a new analysis, compatibility should
be addressed explicitly and any resulting environment change documented.


---

# 28. Verify important R packages

After restoration and completion of the documented special-package steps,
verify the important packages.

For example:

    packages <- c(
        "Seurat",
        "SeuratObject",
        "miloR",
        "UCell",
        "ComplexHeatmap",
        "fgsea",
        "BPCells",
        "hdf5r",
        "sf",
        "RcppPlanc",
        "gert",
        "RProtoBufLib",
        "cytolib",
        "flowCore",
        "ncdfFlow",
        "flowWorkspace",
        "ggcyto",
        "FlowSOM",
        "CATALYST",
        "PeacoQC",
        "diffcyt",
        "monocle3",
        "SeuratWrappers"
    )

    validation <- do.call(
        rbind,
        lapply(
            packages,
            function(pkg) {

                result <- tryCatch(
                    {
                        suppressPackageStartupMessages(
                            library(
                                pkg,
                                character.only = TRUE
                            )
                        )

                        "OK"
                    },
                    error = function(e) {
                        paste("ERROR:", conditionMessage(e))
                    }
                )

                data.frame(
                    package = pkg,
                    version = if (
                        requireNamespace(pkg, quietly = TRUE)
                    ) {
                        as.character(packageVersion(pkg))
                    } else {
                        NA_character_
                    },
                    status = result
                )
            }
        )
    )

    validation

The expected key versions include:

    Seurat           5.5.1
    SeuratObject     5.4.0
    miloR            2.6.0
    UCell            2.14.0
    ComplexHeatmap   2.26.1
    fgsea            1.36.2
    BPCells          0.3.1
    hdf5r            1.3.12
    RcppPlanc        2.0.16
    gert             2.4.1
    RProtoBufLib     2.22.0
    cytolib          2.22.0
    flowCore         2.22.1
    ncdfFlow         2.56.0
    flowWorkspace    4.22.1
    ggcyto           1.38.1
    FlowSOM          2.18.0
    CATALYST         1.34.1
    PeacoQC          1.20.0
    diffcyt          1.30.0
    monocle3         1.4.26
    SeuratWrappers   0.4.0

Save the validation results:

    write.csv(
        validation,
        "recreated_environment_package_validation.csv",
        row.names = FALSE
    )


---

# 29. Record the recreated R session

After completing the reconstruction, save the R session information:

    writeLines(
        capture.output(sessionInfo()),
        "sessionInfo_recreated_environment.txt"
    )

Also record:

    R.version.string
    R.version$platform
    .libPaths()
    renv::project()
    renv::paths$library()

For example:

    writeLines(
        capture.output({
            cat("R version:\n")
            print(R.version.string)

            cat("\nR platform:\n")
            print(R.version$platform)

            cat("\nLibrary paths:\n")
            print(.libPaths())

            cat("\nrenv project:\n")
            print(renv::project())

            cat("\nrenv library:\n")
            print(renv::paths$library())

            cat("\nSession information:\n")
            print(sessionInfo())
        }),
        "recreated_environment_provenance.txt"
    )


---

# 30. Recommended reconstruction order

A third-party researcher should reproduce the environment in the following
order:

    1. Use a compatible Linux x86_64 environment.

    2. Install micromamba.
       Prefer micromamba 2.4.0.

    3. Configure conda-forge if necessary.

    4. Recreate the native environment using:
           micromamba-explicit.txt

    5. If the explicit specification cannot be used, try:
           environment.yml

    6. Verify:
           R 4.5.2

    7. Verify:
           GCC / G++
           cmake
           patch
           required native libraries

    8. Enter the reproducibility project directory.

    9. Install renv if required.

   10. Initialize the renv infrastructure only if necessary:
           renv::init(bare = TRUE)

   11. Restore the package environment:
           renv::restore()

   12. Apply the procedures documented in:
           SPECIAL_PACKAGES.md

   13. Verify package versions and package loading.

   14. Verify compiled native libraries with `ldd`.

   15. Save session and environment provenance.

   16. Run a representative analysis workflow.


---

# 31. What should and should not be committed to Git

The reproducibility directory should contain the environment specifications,
documentation, and validation records.

Files that SHOULD be committed include:

    MICROMAMBA_ENVIRONMENT.md
    renv.lock
    environment.yml
    micromamba-explicit.txt
    original_R_4.5.2_packages.csv
    package_load_validation.csv
    fresh_session_package_validation.csv
    sessionInfo_restore_test.txt
    sessionInfo_fresh_session.txt
    rstudio_runtime.txt

The project should also contain the small renv project infrastructure files
required for activation, where appropriate.

The installed package library should NOT be committed:

    renv/library/

The renv cache should NOT be committed.

Large temporary build directories should NOT be committed.

The original micromamba environment directory should NOT be committed.

The Apptainer sandbox directory should NOT be committed directly to Git.


---

# 32. Reproducibility rules

When reconstructing this environment:

- Keep R fixed at version 4.5.2.
- Prefer micromamba 2.4.0 for the closest reconstruction.
- Prefer `micromamba-explicit.txt` on compatible Linux systems.
- Use `environment.yml` as the more flexible fallback.
- Use the supplied `renv.lock`.
- Do not run `renv::snapshot()` during normal reproduction.
- Do not silently upgrade R packages.
- Do not silently upgrade native libraries.
- Preserve exact GitHub commit SHAs where recorded.
- Investigate ABI errors before changing package versions.
- Do not create compatibility symlinks between incompatible native libraries.
- Rebuild exact R package versions from source when appropriate.
- Validate compiled packages with `ldd`.
- Validate important packages in a fresh R session.
- Record any unavoidable deviation from the documented environment.
- Do not assume that `renv.lock` alone reproduces native dependencies.


---

# 33. Portability notes

Some paths in this document describe the original SURF infrastructure.

Examples include:

    /home/clonevo-cgrasso/...
    /project/clonevo/...
    /scratch

These paths are retained only for provenance.

They do not need to exist on another system.

Portable reconstruction should rely primarily on:

    micromamba-explicit.txt
    environment.yml
    renv.lock

together with:

    MICROMAMBA_ENVIRONMENT.md
    SPECIAL_PACKAGES.md

and the supplied validation files.


---

# 34. Summary

The computational environment for this study is preserved at three levels.

## Native environment

R 4.5.2, the compiler toolchain, and native dependencies are described by:

    micromamba-explicit.txt
    environment.yml

The final reconstruction used:

    micromamba 2.4.0
    R 4.5.2
    Linux x86_64

## R package environment

The R package specification is preserved in:

    renv.lock

A third-party researcher should create a new project-specific renv library
using:

    renv::init(bare = TRUE)

only when initialization is required, followed by:

    renv::restore()

The installed `renv/library/` should not be copied or distributed.

## Package-specific exceptions

Historical ABI and compatibility exceptions are handled separately and should
be documented in:

    SPECIAL_PACKAGES.md

These include RProtoBufLib, SeuratWrappers, Azimuth, and several packages
that required exact source builds against the reconstructed native
environment.

## Validation

After reconstruction:

1. verify R 4.5.2;
2. verify the compiler and native tools;
3. verify important R package versions;
4. load critical packages in a fresh R session;
5. inspect compiled libraries with `ldd`;
6. save session information;
7. run a representative project workflow.

This combination of native environment specifications, an R package lockfile,
documented exceptions, and validation records provides the reproducibility
framework for the computational analyses in this study.
