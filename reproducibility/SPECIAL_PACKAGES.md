# Special R package reconstruction procedures

This document describes R packages that required special handling during
reconstruction of the computational environment.

The standard reconstruction procedure is:

    renv::restore()

However, several packages in the historical environment contain compiled
native code or have dependency relationships that cannot be reproduced
reliably by a standard restore alone.

The objective throughout reconstruction was to preserve the exact R package
versions recorded in the original environment rather than replacing failing
packages with newer versions.

The native environment should therefore be recreated first using the
instructions in:

    MICROMAMBA_AND_R_ENVIRONMENT.md

Before following this document, verify that:

    R --version

reports:

    R 4.5.2


---

# 1. General reconstruction strategy

The preferred order is:

    1. Recreate the micromamba environment.
    2. Verify R 4.5.2.
    3. Initialize/activate renv.
    4. Run renv::restore().
    5. Identify packages that failed.
    6. Apply the package-specific procedures below.
    7. Validate package loading.
    8. Check compiled shared libraries with ldd.

Do not automatically install newer package versions when an exact historical
version fails.

Many failures encountered during reconstruction were caused by native ABI
differences rather than by the R package itself.


---

# 2. Native ABI compatibility

A compiled R package can depend on a particular ABI of a native library.

Examples encountered during reconstruction included:

    HDF5
    GSL
    GDAL
    PROJ
    GEOS
    libgit2
    libuv
    protobuf
    OpenGL / GLU

A binary R package built against an older native ABI may fail even when the
corresponding native library is installed.

Typical errors include:

    libhdf5_hl.so.X: cannot open shared object file

    libgsl.so.X: cannot open shared object file

    libgdal.so.X: cannot open shared object file

    libgit2.so.X: cannot open shared object file

Do NOT resolve such errors by creating symbolic links between incompatible
library versions.

Instead, rebuild the exact R package version from source against the native
libraries in the reconstructed micromamba environment whenever possible.


---

# 3. hdf5r 1.3.12

Required version:

    hdf5r 1.3.12

The historical binary package expected an older HDF5 ABI and failed because
its shared object required:

    libhdf5_serial_hl.so.100

The reconstructed micromamba environment contains:

    HDF5 1.14.6

Therefore the exact hdf5r version was rebuilt from source against the HDF5
installation in the micromamba environment.

Before installation, locate the HDF5 compiler wrapper:

    which h5cc

Inside R, the reconstruction used the full path to `h5cc`.

Conceptually:

    conda_prefix <- Sys.getenv("CONDA_PREFIX")

    h5cc <- file.path(
        conda_prefix,
        "bin",
        "h5cc"
    )

    install.packages(
        "/path/to/hdf5r_1.3.12.tar.gz",
        repos = NULL,
        type = "source",
        lib = .libPaths()[1],
        configure.args = paste0(
            "--with-hdf5=",
            h5cc
        )
    )

The source tarball must correspond to:

    hdf5r 1.3.12

After installation:

    library(hdf5r)
    packageVersion("hdf5r")

Expected:

    1.3.12

The resulting shared library should also be inspected with `ldd`.


---

# 4. fs 2.1.0

Required version:

    fs 2.1.0

The historical binary failed because:

    libuv.so.1

was unavailable.

The final micromamba environment contains:

    libuv 1.52.1

After providing libuv through micromamba, the package loaded successfully.

Verify:

    library(fs)
    packageVersion("fs")

Expected:

    2.1.0


---

# 5. GPBayes 0.1.0-6

Required version:

    GPBayes 0.1.0-6

The historical binary expected:

    libgsl.so.27

whereas the reconstructed native environment provides a different compatible
GSL installation for source compilation.

The exact GPBayes version was therefore rebuilt from source.

Conceptually:

    install.packages(
        "/path/to/GPBayes_0.1.0-6.tar.gz",
        repos = NULL,
        type = "source",
        lib = .libPaths()[1]
    )

Verify:

    library(GPBayes)
    packageVersion("GPBayes")

R may display the version as:

    0.1.0.6

This corresponds to the package release:

    0.1.0-6


---

# 6. sf 1.1-2

Required version:

    sf 1.1-2

The historical binary expected:

    libgdal.so.34

The reconstructed native environment contains newer native geospatial
libraries, including:

    GDAL 3.12.1
    PROJ 9.7.1
    GEOS 3.14.1

The exact sf version was rebuilt from source against these libraries.

Before building sf, the PROJ data directory was made available.

Inside R:

    conda_prefix <- Sys.getenv("CONDA_PREFIX")

    proj_dir <- file.path(
        conda_prefix,
        "share",
        "proj"
    )

    Sys.setenv(
        PATH = paste(
            file.path(conda_prefix, "bin"),
            Sys.getenv("PATH"),
            sep = ":"
        ),
        LD_LIBRARY_PATH = paste(
            file.path(conda_prefix, "lib"),
            Sys.getenv("LD_LIBRARY_PATH"),
            sep = ":"
        ),
        PROJ_DATA = proj_dir,
        PROJ_LIB = proj_dir
    )

The following dependencies were also restored as required:

    DBI 1.3.0
    proxy 0.4-29
    e1071 1.7-17
    classInt 0.4-11
    units

The exact:

    sf 1.1-2

source package was then installed.

Verify:

    library(sf)
    packageVersion("sf")

The version may be displayed by R as:

    1.1.2

The reconstructed package linked successfully against:

    GEOS 3.14.1
    GDAL 3.12.1
    PROJ 9.7.1


---

# 7. RcppPlanc 2.0.16

Required version:

    RcppPlanc 2.0.16

The historical binary expected an older HDF5 ABI.

The exact package was therefore rebuilt from source.

This build required:

    cmake 3.31.0
    patch 2.8

These dependencies are included in the final micromamba environment.

Verify:

    library(RcppPlanc)
    packageVersion("RcppPlanc")

Expected:

    2.0.16


---

# 8. gert 2.4.1

Required version:

    gert 2.4.1

The historical binary expected:

    libgit2.so.1.7

Installing another libgit2 version into the micromamba environment was
rejected during reconstruction because proposed dependency transactions
would have modified core components, including R 4.5.2.

Instead, the exact gert version was rebuilt from source.

Required R dependencies included:

    askpass 1.2.1
    sys 3.4.3
    credentials 2.0.3
    jsonlite 2.0.0
    openssl 2.4.2

The source build successfully used its bundled/static libgit2 mechanism.

Verify:

    library(gert)
    packageVersion("gert")

Expected:

    2.4.1

The reconstructed package reported a bundled/static libgit2 implementation
rather than depending on the incompatible historical shared library.


---

# 9. rgl 1.3.36

Required version:

    rgl 1.3.36

The historical package initially failed because:

    libGLU.so.1

was unavailable.

The following native libraries were added to the micromamba environment:

    libglu 9.0.3
    libglvnd 1.7.0
    libopengl 1.7.0

After these native dependencies were available, the exact rgl version loaded
successfully.

Verify:

    library(rgl)
    packageVersion("rgl")

Expected:

    1.3.36

On a headless HPC system, rgl may produce an X11/display warning.

Such a warning does not necessarily indicate a package installation failure.


---

# 10. RProtoBufLib 2.22.0

Required version:

    RProtoBufLib 2.22.0

This package requires special attention.

Attempting to rebuild the historical package against the protobuf version
present in the reconstructed micromamba environment failed because the
generated protobuf code was incompatible with the newer protobuf headers.

The original healthy installation of:

    RProtoBufLib 2.22.0

contained bundled protobuf libraries, including:

    libprotobuf.so
    libprotobuf-lite.so
    libGatingSet.pb.so

and bundled protobuf headers corresponding to the historical package.

For validation of the reconstructed environment, the exact healthy installed
RProtoBufLib package artifact from the original environment was copied into
the isolated renv library.

On the original system the source artifact was:

    /home/clonevo-cgrasso/virtual_envs/r_env_4.5.2/lib/R/library/RProtoBufLib

and the destination was the project-specific renv library.

This preserved:

    RProtoBufLib 2.22.0

and its bundled protobuf implementation.

IMPORTANT:

A third-party user will not have access to the author's original installed
package directory.

Therefore this step is a documented historical-environment exception rather
than a generally portable installation command.

A portable binary/package artifact or compatible build procedure should be
provided separately if exact third-party reconstruction of RProtoBufLib is
required.

Do not replace RProtoBufLib with a newer version silently.

After installation, verify:

    library(RProtoBufLib)
    packageVersion("RProtoBufLib")

Expected:

    2.22.0

The bundled shared libraries should also be checked with `ldd`.


---

# 11. Flow-cytometry package stack

After RProtoBufLib was available, the flow-cytometry package stack was
restored from source in dependency order.

The validated versions were:

    RProtoBufLib   2.22.0
    cytolib        2.22.0
    flowCore       2.22.1
    ncdfFlow       2.56.0
    flowWorkspace  4.22.1
    ggcyto         1.38.1
    FlowSOM        2.18.0
    CATALYST       1.34.1

Additional validated packages included:

    PeacoQC        1.20.0
    diffcyt        1.30.0

The recommended restoration order is:

    RProtoBufLib
        ↓
    cytolib
        ↓
    flowCore
        ↓
    ncdfFlow
        ↓
    flowWorkspace
        ↓
    ggcyto
        ↓
    FlowSOM
        ↓
    CATALYST

After restoration, verify:

    packages <- c(
        "RProtoBufLib",
        "cytolib",
        "flowCore",
        "ncdfFlow",
        "flowWorkspace",
        "ggcyto",
        "FlowSOM",
        "CATALYST",
        "PeacoQC",
        "diffcyt"
    )

    sapply(
        packages,
        packageVersion
    )


---

# 12. SeuratWrappers 0.4.0

Required version:

    SeuratWrappers 0.4.0

The lockfile records the GitHub repository:

    satijalab/seurat-wrappers

and commit:

    a1eb0d8b039ad6d5ef0ff1332fd8eb1c0c223553

A normal dependency installation attempted to bring in `velocyto.R`.

However:

    velocyto.R

was NOT installed in the original R package environment.

It appears through optional dependency relationships and should therefore not
be installed merely to reproduce the original package state.

The exact SeuratWrappers commit was installed with optional dependencies
disabled:

    remotes::install_github(
        "satijalab/seurat-wrappers@a1eb0d8b039ad6d5ef0ff1332fd8eb1c0c223553",
        dependencies = FALSE,
        upgrade = "never",
        lib = .libPaths()[1],
        force = TRUE
    )

Verify:

    library(SeuratWrappers)
    packageVersion("SeuratWrappers")

Expected:

    0.4.0


---

# 13. velocyto.R

The lock/dependency information references:

    velocyto.R 0.6

However, direct comparison with the original R package library demonstrated
that `velocyto.R` was NOT installed in the original environment.

An attempted source installation required additional Boost libraries.

Because the objective was to reproduce the original installed environment,
the native environment was not modified solely to force installation of an
optional package that was absent originally.

Therefore:

    velocyto.R

is intentionally not required for reproduction of the original installed
package state.

If a future analysis explicitly requires velocyto.R, it should be handled as
a separate environment extension and documented accordingly.


---

# 14. Azimuth 0.5.0

The historical environment contains:

    Azimuth 0.5.0

from GitHub commit:

    243ee5db80fcbffa3452c944254a325a3da2ef9e

together with:

    Signac 1.17.1
    Seurat 5.5.1
    SeuratObject 5.4.0

During reconstruction, installing/loading this historical Azimuth version
produced:

    object 'RunChromVAR' is not exported by 'namespace:Signac'

because the preserved Signac version does not export the function expected by
this Azimuth version.

The original environment contains the same historical incompatibility.

For preservation of the original package state, the exact healthy installed
Azimuth package artifact from the original library was copied into the
isolated renv library.

The package metadata matched:

    Azimuth 0.5.0

and GitHub commit:

    243ee5db80fcbffa3452c944254a325a3da2ef9e

IMPORTANT:

Azimuth is therefore a known loadability exception in this historical
environment.

Do not upgrade Azimuth, Signac, Seurat, or SeuratObject silently merely to
remove this historical incompatibility.

If Azimuth functionality is required in a new analysis, the compatibility
change should be performed intentionally and recorded as a deviation from the
preserved environment.


---

# 15. BPCells

The reconstructed environment successfully restored and loaded:

    BPCells 0.3.1

from its recorded GitHub/source information.

This package served as one of the source/GitHub compilation tests during
environment reconstruction.

Verify:

    library(BPCells)
    packageVersion("BPCells")

Expected:

    0.3.1


---

# 16. monocle3

The validated environment contains:

    monocle3 1.4.26

The package was restored using the GitHub source/commit information recorded
in the lockfile.

Verify:

    library(monocle3)
    packageVersion("monocle3")

Expected:

    1.4.26


---

# 17. Validate the special packages

After completing reconstruction, run:

    packages <- c(
        "hdf5r",
        "fs",
        "GPBayes",
        "sf",
        "RcppPlanc",
        "gert",
        "rgl",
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
        "BPCells",
        "monocle3",
        "SeuratWrappers"
    )

    results <- do.call(
        rbind,
        lapply(
            packages,
            function(pkg) {

                status <- tryCatch(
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
                        paste(
                            "ERROR:",
                            conditionMessage(e)
                        )
                    }
                )

                data.frame(
                    package = pkg,
                    version = if (
                        requireNamespace(
                            pkg,
                            quietly = TRUE
                        )
                    ) {
                        as.character(
                            packageVersion(pkg)
                        )
                    } else {
                        NA_character_
                    },
                    status = status
                )
            }
        )
    )

    results

Save the results:

    write.csv(
        results,
        "special_package_validation.csv",
        row.names = FALSE
    )


---

# 18. Native-library validation

For compiled packages, identify the package installation directory:

    system.file(
        package = "hdf5r"
    )

Shared objects are normally located under:

    libs/

Inspect them from the shell using:

    ldd /path/to/package/libs/package.so

Check for unresolved libraries:

    ldd /path/to/package/libs/package.so | grep "not found"

No output is expected.

During final validation of the reconstructed environment, all tested native
shared libraries resolved successfully.


---

# 19. Final rule

The purpose of these procedures is to reproduce the historical computational
environment as closely as possible.

Therefore:

- preserve exact R package versions;
- preserve recorded GitHub commits;
- preserve R 4.5.2;
- do not upgrade packages simply because an installation fails;
- investigate native ABI incompatibilities first;
- do not create fake ABI compatibility with symbolic links;
- document unavoidable deviations;
- validate both R package loading and native shared libraries.

For the complete reconstruction procedure, see:

    MICROMAMBA_AND_R_ENVIRONMENT.md
