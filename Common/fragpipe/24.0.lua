help(
[[
This module loads FragPipe.
Version 24.0
]]
)

if mode() == "load" then
  LmodMessage("----------------------------------------------------------------------------------------")
  LmodMessage("NOTE: To use FragPipe with the MSFragger and IonQuant academic keys, please use:")
  LmodMessage("fragpipe --msfragger_key ${MSFRAGGER_KEY} --ionquant_key ${IONQUANT_KEY}")
  LmodMessage("----------------------------------------------------------------------------------------")
  LmodMessage("To find the location of MSFragger.jar, please use the variable MSFRAGGER_JAR, e.g.,:")
  LmodMessage("echo ${MSFRAGGER_JAR}")
  LmodMessage("----------------------------------------------------------------------------------------")
  LmodMessage("To find the location of IonQuant.jar, please use the variable IONQUANT_JAR, e.g.,:")
  LmodMessage("echo ${IONQUANT_JAR}")
  LmodMessage("----------------------------------------------------------------------------------------")
  LmodMessage("To run FragPipe in CLI mode, please use:")
  LmodMessage("fragpipe --msfragger_key ${MSFRAGGER_KEY} --ionquant_key ${IONQUANT_KEY} \\")
  LmodMessage("    --headless --config-tools-folder ${FP_TOOLS_FOLDER} --config-python `which python`")
  LmodMessage("----------------------------------------------------------------------------------------")
  LmodMessage("To run FragPipe in GUI mode, please use the Open OnDemand Virtual Desktop.")
  LmodMessage("----------------------------------------------------------------------------------------")

  local jobid=os.getenv("SLURM_JOB_ID") or ""
  if jobid == "" then
    LmodError("\n\tPlease do not run FragPipe on the login node.\n\tUse an interactive job instead: https://hcc.unl.edu/docs/submitting_jobs/creating_an_interactive_job/")
  end
end

whatis("Name: FragPipe")
whatis("Version: 24.0")
whatis("Category: mass spectrometry, proteomics")
whatis("Keywords: mass spectrometry, proteomics, Java")
whatis("URL: https://github.com/Nesvilab/FragPipe")
whatis("Description: Pipeline for comprehensive analysis of shotgun proteomics data")

package.path = package.path .. ";/util/opt/fragpipe/24/"
local keys = require("/util/opt/fragpipe/24/fragpipe_keys")
setenv("IONQUANT_KEY", keys.IONQUANTKEY)
setenv("MSFRAGGER_KEY", keys.MSFRAGGERKEY)


-- fix non-writeable directories by using symlinks in /scratch
local target_cache_dir = "/util/opt/anaconda/deployed-conda-envs/packages/fragpipe/envs/fragpipe-24.0/share/fragpipe-24.0-3/cache"
local target_jobs_dir = "/util/opt/anaconda/deployed-conda-envs/packages/fragpipe/envs/fragpipe-24.0/share/fragpipe-24.0-3/jobs"
local jobid=os.getenv("SLURM_JOB_ID")
local scratch_path = pathJoin("/scratch/", jobid)
if (not isDir(scratch_path)) then
  lfs.mkdir(scratch_path)
end
local link_cache_dir = pathJoin(scratch_path, "cache")
local link_jobs_dir = pathJoin(scratch_path, "jobs")
-- create the symlink on load
execute{cmd="ln -sfn '"..target_cache_dir.."' '"..link_cache_dir.."'", modeA={"load"}}
execute{cmd="ln -sfn '"..target_jobs_dir.."' '"..link_jobs_dir.."'", modeA={"load"}}
-- remove the symlink on unload
execute{cmd="unlink '"..link_cache_dir.."'", modeA={"unload"}}
execute{cmd="unlink '"..link_jobs_dir.."'", modeA={"unload"}}


pushenv("CONDA_DEFAULT_ENV", "fragpipe-24.0")
append_path("CONDA_ENVS_PATH", "/util/opt/anaconda/deployed-conda-envs/packages/fragpipe/envs")
prepend_path("PATH", "/util/opt/anaconda/deployed-conda-envs/packages/fragpipe/envs/fragpipe-24.0/bin")
prepend_path("LD_LIBRARY_PATH", "/util/opt/anaconda/deployed-conda-envs/packages/fragpipe/envs/fragpipe-24.0/share/msfragger-4.4.1-0/MSFragger-4.4.1/ext/bruker/")
setenv("CONDA_PREFIX", "/util/opt/anaconda/deployed-conda-envs/packages/fragpipe/envs/fragpipe-24.0")

setenv("MSFRAGGER_JAR", "/util/opt/anaconda/deployed-conda-envs/packages/fragpipe/envs/fragpipe-24.0/share/msfragger-4.4.1-0/MSFragger-4.4.1/MSFragger-4.4.1.jar")
setenv("IONQUANT_JAR", "/util/opt/anaconda/deployed-conda-envs/packages/fragpipe/envs/fragpipe-24.0/share/ionquant-1.11.20-0/IonQuant.jar")
setenv("FP_TOOLS_FOLDER", "/util/opt/anaconda/deployed-conda-envs/packages/fragpipe/envs/fragpipe-24.0/share/")

family("java")
family("python")
