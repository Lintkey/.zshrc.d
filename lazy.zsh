## 懒加载

__lazy_scripts_path="$__zsh_cfg_path/lazy"

# 需要该环境的命令列表
lazy_example_aliases=('lazy_example' 'lazy_exp')
# 添加环境路径，方便切换环境和移植脚本，命名方式是为了防止与环境变量冲突
__example_path="/path/to/lazy/load/env"
source "$__lazy_scripts_path/example.zsh"

lazy_conda_aliases=('conda')
__conda_path="$HOME/miniforge"
source "$__lazy_scripts_path/conda.zsh"

lazy_nvm_aliases=('nvm')
__nvm_path="/usr/share/nvm"
source "$__lazy_scripts_path/nvm.zsh"

lazy_esp_idf_aliases=('idf.py')
__esp_idf_path="/opt/esp-idf"
source "$__lazy_scripts_path/esp_idf.zsh"
alias esp_dev_install="$__esp_idf_path/install.sh"

unset __lazy_scripts_path