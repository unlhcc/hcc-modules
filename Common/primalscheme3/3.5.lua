help(
[[
This module loads Primalscheme3.
Version 3.5.0
]]
)
whatis("Name: Primalscheme3")
whatis("Version: 3.5.0")
whatis("Category: Bioinformatics")
whatis("Keywords: PCR, Multiplex PCR, Primer Design")
whatis("URL: https://github.com/artic-network/primalscheme3")
whatis("Description: Generation of highly multiplexed primer schemes.")

pushenv("CONDA_DEFAULT_ENV", "primalscheme3-3.5.0")
append_path("CONDA_ENVS_PATH", "/util/opt/anaconda/deployed-conda-envs/packages/primalscheme3/envs")
prepend_path("PATH", "/util/opt/anaconda/deployed-conda-envs/packages/primalscheme3/envs/primalscheme3-3.5.0/bin")

family("python")
