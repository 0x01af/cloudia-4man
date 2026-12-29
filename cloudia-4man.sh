#!/bin/bash
# cloudia-4man: Orchestration Service
#
# Author: Olaf Sonderegger (github.com/0x01af)
# License: Apache-2.0
# Version: v2026.12
# based on:
# - https://linuxize.com/post/bash-functions/
# - https://github.com/RileyMeta/Bash-Dialog/blob/main/Examples/All_Menus/All_Menus.sh
set -o pipefail
trap 'c4m_aborted' INT

### Configuration
# Konstanten als assoziatives Array (Benötigt Bash 4.0+)
declare -A C4M_CONFIG=(
    [base_path]="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
    [venv_path]="${base_path}/.c4m"
    [inventory_path]="${base_path}/inventory"
    [dialog_backtitle]="Cloudia - the foreman (cloudia-4man)"
)

### Preparation
# Liste der Umgebungen (C4M_ENVIRONMENTS) dynamisch füllen
C4M_ENVIRONMENTS=()
# Überprüfen, ob das Verzeichnis existiert
if [ -d "${C4M_CONFIG[inventory_path]}" ]; then
    # Scanne Unterverzeichnisse, schliesse "0-template" aus
    for dir in "${C4M_CONFIG[inventory_path]}"/*/; do
        dir_name=$(basename "$dir")
        if [[ "$dir_name" != "0-template" && "$dir_name" != "*" ]]; then
            C4M_ENVIRONMENTS+=("$dir_name")
        fi
    done
else
    echo "Warnung: Inventory-Pfad ${C4M_CONFIG[inventory_path]} nicht gefunden."
    exit 1
fi

# Checking prerequisite


VENV_DIR="${SCRIPT_DIR}/c4m"
REQ_FILE="${SCRIPT_DIR}/requirements.txt"
REQ_STAMP="${VENV_DIR}/.requirements.sha256"

# Hilfsfunktion: SHA-256-Prüfsumme der requirements.txt ermitteln
calc_req_hash() {
    if command -v sha256sum >/dev/null 2>&1; then
        sha256sum "${REQ_FILE}" | awk '{print $1}'
    else
        shasum -a 256 "${REQ_FILE}" | awk '{print $1}'
    fi
}

# 1. Prüfen, ob VENV existiert; falls nicht, erstellen
if [ ! -d "${C4M_CONFIG[venv_path]}" ] || [ ! -x "${C4M_CONFIG[venv_path]}/bin/python" ]; then
    echo "Erstelle virtuelle Umgebung '.c4m' unter ${C4M_CONFIG[venv_path]}..."
    python3 -m venv "${C4M_CONFIG[venv_path]}"
fi

# 2. VENV aktivieren
# shellcheck disable=SC1091
source "${C4M_CONFIG[venv_path]}/bin/activate"

# 3. Soll-Version prüfen und bei Abweichung aktualisieren
needs_update=0

if [ ! -f "${REQ_FILE}" ]; then
    echo "Fehler: ${REQ_FILE} nicht gefunden." >&2
    exit 1
fi

target_hash="$(calc_req_hash)"
current_hash=""
if [ -f "${REQ_STAMP}" ]; then
    current_hash="$(cat "${REQ_STAMP}")"
fi



if [ "${target_hash}" != "${current_hash}" ]; then
    needs_update=1
fi

if [ "${needs_update}" -eq 1 ]; then
    echo "Abweichung zur Soll-Version erkannt – aktualisiere Pakete in 'c4m'..."
    python -m pip install --upgrade pip
    python -m pip install --upgrade -r "${REQ_FILE}"
    printf '%s\n' "${target_hash}" > "${REQ_STAMP}"
else
    echo "Ansible-Umgebung 'c4m' entspricht der Soll-Version."
fi


# 0x01af/ROADMAP: Move into a separate menu function.
# - ansible-core & libraries: ensure, ansible-core and all required python libraries are installed (https://packaging.python.org/en/latest/tutorials/installing-packages/)
python3 -m pip install --user -r "${base_path}/backend/python/requirements.txt"
# - ansible collections: ensure, all required collections are installed
ansible-galaxy collection install --force -r  "${base_path}/backend/ansible/requirements.yaml" --no-deps
# - ansible roles: ensure, all required roles are installed
ansible-galaxy role install --force --roles-path  "${base_path}/backend/ansible/roles" -r "${base_path}/backend/ansible/requirements.yaml" --no-deps

### Main Functions
# INCLUDED AT ANSIBLE: Running provisioning service
# mkdir /inventory/{$environment}/states/{$server}
# cd /inventory/{$environment}/states/{$server}

# ==============================================================================
# Helper functions
# ==============================================================================
function c4m_aborted() {
  clear
  echo "ERROR: Program has been aborted unexpectedly!"
  echo "Cloudia hopes to get well soon."
  exit 0
}

# ==============================================================================
# Run ansible ...
# ==============================================================================
function c4m_run_ansible() {
  local action="${1}"
  local scope="${2}"
  local env="${3}"
  
  # Starting provisioning service, and configuration & deployment management
  # ansible-playbook backend/ansible/c4m-bootstrap.yaml -i inventory/{$environment}/environment.yaml --tags "{$scope}" --ask-vault-pass
  local ANSIBLE_ARGS=("backend/ansible/c4m-$action.yaml" -i "${C4M_CONFIG[inventory_path]}/$env/environment.yaml" --ask-vault-pass)
  if [[ -n "$scope" && "$scope" != "any" ]]; then
    ANSIBLE_ARGS+=(--tags "$scope")
  fi
  
  clear
  printf -- "Cloudia - the foreman - executes an ansible-playbook with following arguments:\n"
  printf -- "%s\n" "${ANSIBLE_ARGS[*]}"
  printf -- "Please stand by for any requests or warnings...\n\n"
  
  ansible-playbook "${ANSIBLE_ARGS[@]}" | tee "c4m-last-run.log"
  local ansible_status=${PIPESTATUS[0]}
  case $ansible_status in
    0) # everything okay
       dialog --clear \
         --backtitle "${C4M_CONFIG[dialog_backtitle]}" \
         --title "Info" \
         --cr-wrap \
         --msgbox "Cloudia - the foreman - was successfull.\n\nFor more information, read the last-run logfile (c4m-last-run.log)." 0 0
       ;;
    *) # everythin else
       dialog --clear \
         --backtitle "${C4M_CONFIG[dialog_backtitle]}" \
         --title "Error" \
         --cr-wrap \
         --msgbox "ERROR: Cloudia - the foreman - detected an error!\n\nPlease visit the last-run logfile (c4m-last-run.log)." 0 0
       ;;
    esac
  
}

# ==============================================================================
# Execute action on environments ...
# ==============================================================================
function c4m_action() {
  local action="${1}"
  local scope="${2:-any}"
  
  local i=1
  local options=()
  for env in "${C4M_ENVIRONMENTS[@]}"; do
    options+=("$i" "$env" off)
    ((i++))
  done
  
  while true; do
    local environments
    environments=$(dialog --clear \
    --backtitle "${C4M_CONFIG[dialog_backtitle]}" \
    --title "Inventory" \
    --extra-button --extra-label "All environments" \
    --checklist "Choose environment(s) to executing $action (scope: $scope):" 0 0 15 \
    "${options[@]}" \
    3>&1 1>&2 2>&3)
   
    case $? in
      0)  # OK was pressed
          for env in "${environments[@]}"; do
            c4m_run_ansible "$action" "$scope" "${C4M_ENVIRONMENTS[$env-1]}"
          done
          break
          ;;
      3)  # Extra button (More Info) was pressed
          for env in "${C4M_ENVIRONMENTS[@]}"; do
            c4m_run_ansible "$action" "$scope" "$env"
          done
          break
          ;;
      1 | 255)  # Cancel was pressed
          break
          ;;
    esac
  done
}

# ==============================================================================
# Choose execution scope ...
# ==============================================================================
function c4m_scope() {
  local scope=$(dialog --clear \
    --backtitle "${C4M_CONFIG[dialog_backtitle]}" \
    --title "Playbook scope" \
    --nocancel \
    --checklist "Set a scope: " 0 0 15 \
    "scope_infrastructure" "infrastructure" off \
    "scope_platform" "platform" off \
    "scope_application" "application" off \
    "scope_tooling" "tooling" off \
    3>&1 1>&2 2>&3)

  if [ -z "$scope" ]; then
    echo "any"
  else
    echo "$scope" | sed 's/"//g' | tr ' ' ','
  fi
}

# ==============================================================================
# MAIN MENU
# ==============================================================================
function c4m_main() {
  while true; do
    local action
    
    action=$(dialog --clear \
    --backtitle "${C4M_CONFIG[dialog_backtitle]}" \
    --title "Cloudia - the foreman - welcomes you." \
    --cancel-label "Exit" \
    --menu "Choose an action: " 0 0 15 \
    1 "Execute bootstrap ..." \
    2 "Execute housekeeping ..." \
    3 "Execute shutdown ..." \
    3>&1 1>&2 2>&3)
    
    case $? in
      0) # OK was pressed
         case $action in
           1) local scope=$(c4m_scope)
              c4m_action "bootstrap" "$scope"
              ;;
           1) local scope=$(c4m_scope)
              c4m_action "housekeeping" "$scope"
              ;;
           1) local scope=$(c4m_scope)
              c4m_action "shutdown" "$scope"
              ;;
         esac
         ;;
      1 | 255) # Cancel was pressed
         break
         ;;
    esac
  done
}

c4m_main
clear
echo "Cloudia wishes a good day."
exit 0
