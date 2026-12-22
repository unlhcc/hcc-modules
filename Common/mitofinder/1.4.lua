help(
[[
This module loads MitoFinder.
Version 1.4.2
]]
)
whatis("Name: MitoFinder")
whatis("Version: 1.4.2")
whatis("Category: computational biology")
whatis("Keywords: mitogenomic data,assembly,annotation")
whatis("URL: https://github.com/RemiAllio/MitoFinder")
whatis("Description: Mitofinder is a pipeline to assemble mitochondrial genomes and annotate mitochondrial genes from trimmed read sequencing data.")

pushenv("CONDA_DEFAULT_ENV", "mitofinder-1.4.2")
append_path("CONDA_ENVS_PATH", "/util/opt/anaconda/deployed-conda-envs/packages/mitofinder/envs")
prepend_path("PATH", "/util/opt/anaconda/deployed-conda-envs/packages/mitofinder/envs/mitofinder-1.4.2/bin")

family("python")
