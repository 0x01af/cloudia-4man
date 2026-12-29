# cloudia-4man - Cloudia as foreman
Cloudia - as foreman - accounts for providing, configuring and managing IT ressources.

Why?

How?

What?


## Features and supported components

All supported components are marked by their implementation state:
*  :rocket: production-ready - I use it in my own home environment.
*  :mag: dev-mode - I am currently integrating this feature/component.
*  :bulb: idea - Not available, but I want to integrate it. Raise a feature request, if you also want it.

### Provisioning Service: typically a once-only job
It's done with 'cloud-init' and 'operating system auto-install' by booting an USB stick.

> [!NOTE]
> Unfortunately, this feature isn't well maintained by myself. If you need help, raise an issue.

| Component | Description | State | Recommendation | Ansible Collection |
| --- | --- | :---: | --- | --- |
| Topton Mini PC with Ubuntu x64 server | My home environment consists of three Topton Mini PC with Ubuntu x64 server (Intel N100, 32 GB RAM, 128 GB SSD)  |  :mag: dev-mode | |  |
| Raspberry Pi with Ubuntu x64 server |    | :bulb: idea | |  |
| Raspberry Pi with Raspberry Pi OS |    | :bulb: idea | |  |

### Configuration & Deployment Management: needs to be repeatedly done
It's done with 'ansible'.

#### Operating System (OS)

| Component | Description | State |
| --- | --- | :---: |
| Ubuntu | Ubuntu Operating System operations (with tools cURL, and VIM) |  :rocket: production-ready | 
| ArchLinux | ArchLinux Operating System operations |  :bulb: idea |
| Raspberry Pi OS | Raspberry Pi OS operations | :bulb: idea |

#### Virtual Machine Runtime Plattform

| Component | Description | State |
| --- | --- | :---: |
| Canonical Microcloud | LXD-based Virtualization Runtime |  :bulb: idea |

#### Container Runtime Plattform

| Component | Description | State |
| --- | --- | :---: |
| Suse K3s | (inspired by https://github.com/k3s-io/k3s-ansible) with storage (local-path-provisioner, Longhorn), network (Flannel), ingress (Traefik, NGINX-deprecated), and load-balancing (Kube-VIP for Kube-API AND K8s Apps) |  :rocket: production-ready |
| Canonical Microcloud | LXC-based Container Runtime |  :bulb: idea |

#### K8s Apps (platform-independent)

| Component | Description | State | Recommendation |
| --- | --- | :---: | --- |
| cert-manager | Certificate Manager for Kubernetes Ingress/Services |  :rocket: production-ready |  ⭐ |
| Gatus | Monitoring Solution |  :rocket: production-ready |  ⭐ |
| Home Assistant | Smart Home (with HACS support) |  :rocket: production-ready |  ⭐ |
| Mosquitto | MQTT Broker (WARNING: Don't use v2.1.0 to v2.1.3 - see bugs: #3461, #3498) |  :rocket: production-ready |  ⭐ |
| Zigbee2MQTT | Zigbee to MQTT Bridge |  :rocket: production-ready |  ⭐ |
| TaskView | It combines task management, custom workflows, developer integrations, analytics, and AI-assisted automation in a platform you can run on your own infrastructure. (https://github.com/Gimanh/taskview-community) |  :bulb: idea | |
| SilverBullet | Personal Knowledge Management (see https://silverbullet.md/) |  :bulb: idea | |
| CloudNativePG (CNPG) | PostgreSQL Database (Operator with 1 Shared Cluster) for any K8s app (https://medium.com/@surbhi19/we-put-our-production-database-on-kubernetes-heres-what-dbre-taught-us-c0875f3acfc3). |  :mag: dev-mode |  ⭐ |
| Databasus | Databasus is a free, open source and self-hosted tool to backup PostgreSQL |  :bulb: idea | |
| Kubernetes Reflector | Reflector for Kubernetes ConfigMaps and Secrets (original use case didn't work as expected - therefore postponed) |  :mag: dev-mode | |
| Karakeep |  |  :bulb: idea | |
| Immich | Photo Management like Google Photos |  :bulb: idea | |
| SearXNG | Search machine proxy |  :bulb: idea | |
| Seafile | File-Sharing like Dropbox or OneDrive |  :bulb: idea | |
| Jellyfin | Media and Streaming Service, like Netflix or Spotify |  :bulb: idea | |
| ConvertX | A self-hosted online file converter. Supports over a thousand different formats. |  :bulb: idea | |
| Kimai | timetracker (working hours, holidays, ...) |  :bulb: idea | |
| PocketID | The most user-friendly OpenID Connect Certified™ and OAuth 2.0 provider that lets users sign in to your applications with passkeys. |  :bulb: idea |  ⭐ |
| Dex | Light-weight Identity Broker (because everyone already has a preferred Identity Provider - like Microsoft Entra ID, Google Identity, or your local Synology User Directory) |  :bulb: idea | |
| Authentik | Light-weight Identity and Access Management |  :bulb: idea | |
| Authelia | Light-weight Identity and Access Management (https://www.reddit.com/r/selfhosted/comments/1vs2t4u/best_2fa_selfhosted_recommendations/) |  :bulb: idea |  ⭐ |
| rauthy | Light-weight Identity and Access Management |  :bulb: idea | |
| Vaultwarden | Bitwarden compatible Password Manager (other solution: Keepass with database hosting on Seafile or local NAS) |  :bulb: idea | |
| NetBird | Secure Access to Kubernetes Resource Access (Nodes, Pods, Services, see https://netbird.io/knowledge-hub/using-netbird-for-kubernetes-access) |  :bulb: idea | |
| Headlamp | Kubernetes Dashboard (idea from https://raveeshagarwal.medium.com/building-the-observability-stack-for-my-4-node-homelab-kubernetes-cluster-with-headlamp-and-beszel-b48fa73674ea) |  :bulb: idea | |
| Hermes-Agent | Self-improving AI agent (https://github.com/nousresearch/hermes-agent) |  :bulb: idea | |
| WasmEdge | Server-side WebAssembly Runtime on K3s (https://wasmedge.org/docs/develop/deploy/kubernetes/k3s) |  :bulb: idea | |
| Instatic | A self-hosted CMS where the visual editor, content engine, and publisher all live in one Bun server — and the pages it ships are clean enough to read in view-source. (https://github.com/corebunch/instatic)  |  :bulb: idea | |
| Huginn | Huginn is a system for building agents that perform automated tasks for you online. (https://github.com/huginn/huginn) |  :bulb: idea |  ⭐ |

#### WebAssembly Apps
needs to be proofed


#### Linux Apps (platform-independent)

| Component | Description | State | Recommendation |
| --- | --- | :---: | --- |
| NetBird Hub / Agent | Secure Access Platform (https://netbird.io/) |  :bulb: idea | |
| FlexiWAN |  Open Source SD-WAN & SASE (! critical license !) |  :bulb: idea | |
| Beszel | Lightweight server monitoring platform built on PocketBase (idea from https://raveeshagarwal.medium.com/building-the-observability-stack-for-my-4-node-homelab-kubernetes-cluster-with-headlamp-and-beszel-b48fa73674ea) |  :bulb: idea | |
| Sculptor | Sculptor is an extensible, open source app for running coding agents in parallel (https://imbue.com/product/sculptor) |  :bulb: idea | |


#### Admin Tools (Linux-dependent)

| Component | Description | State | Recommendation |
| --- | --- | :---: | --- |
| k9s | Kubernetes CLI To Manage Your Clusters In Style (https://k9scli.io/) |  :rocket: production-ready |
| kubectl | K8s/K3s Console Tool |  :rocket: production-ready |  ⭐ |
| mqttx | MQTT Client |  :rocket: production-ready | |
| etcdctl | ETCD Console Tool |  :mag: dev-mode | |
| trufflehog | most powerful secrets Discovery, Classification, Validation, and Analysis tool|  :mag: dev-mode | |
| k8sgpt | AI-powered tool that helps diagnose and fix Kubernetes issues with intelligent insights and automated troubleshooting |  :mag: dev-mode | |
| Kubescape | Security Scanning for Your Cluster |  :bulb: idea | ⭐ |
| Popeye | Popeye scans a live cluster and grades it from A to F, surfacing misconfigurations that quietly accumulate over time. |  :bulb: idea |   |
| Dnsglobe | A global DNS propagation checker for your terminal — a Rust TUI that queries 34 public DNS resolvers around the world in parallel, compares their answers, and shows the propagation of your record on a world map. (https://github.com/514-labs/dnsglobe)  |  :bulb: idea |   |
| LLMfit | Find out which open-source Large Language Models (LLMs) your hardware can comfortably run. llmfit inspects your CPU, system RAM, GPU(s), VRAM, and accelerator configuration to recommend models across popular quantizations. (https://github.com/AlexsJones/llmfit)  |  :bulb: idea |   |

## Architecture

* Inventory
  * Multiple environments with Ansible inventories
* Orchestration Service: Shell script cloudia-4man.sh
  * controls Provisioning Service ( :mag: dev-mode ) and Configuration & Deployment Management ( :rocket: production-ready)
* Provisioning Service: cloud-init ( :mag: dev-mode )
  * stages Infrastructure like Bare Metal Server (e.g. Raspberry Pi, Topton Mini-PC) based on initial state definition
* Configuration & Deployment Management: Ansible ( :rocket: production-ready)
  * installs and updes Middleware, Software, and so on based on recommendation
  * configures Middleware, Software, and so on based on Best-Practice guidelines

## How to
### Installation
> [!IMPORTANT]
> Requirements: You need a computer with any kind of Linux operating system. If you have a computer with Windows operating system installed, use Windows Subsystem for Linux (WSL, more info: https://learn.microsoft.com/en-us/windows/wsl/about).

1. Ensure, that python3 and pip are installed (eg. `apt install python3 pip`)
2. Change working directory to your preferred location (eg. home directory: `cd ~`)
3. Clone this repository to your computer (`git clone git@github.com:0x01af/cloudia-4man.git`)
4. Change file mode of main script cloudia-4man.sh to executable (`chmod 755 cloudia-4man.sh`)

### Updating

> [!NOTE]
> All your own environment definitions won't be touched. Therefore, never change the file `.gitignore`.

1. Because you change the state of the main script, you need to restore it first (`git restore cloudia-4man.sh`).
2. Afterwards, use `git pull` to download the newest release of **cloudia-4man**.

### Orchestrate a new environment
1. Define a new environment based on the template in folder /inventory
   1. copy the folder /0-template and name it using your environment name.
   2. describe your environment within file environment.yaml
   3. configure your components by variables under group_vars and host_vars
2. Run Orchestration Service shell script cloudia-4man.sh (`./cloudia-4man.sh`)
   1. Orchestration Service detects new infrastructure component, asks about any special parameters like one-time-passwords, or similar,
      run provisioning service, and start configuration & deployment management.

### Advanced usage
Cloudia as foreman allows you to control Ansible plays by setting variable `playbook_action`. The Orchestration Service shell script cloudia-4man.sh will guide you by menu. If a role supports this advanced usage, well-suited tasks are executed by the role.

| `playbook_action` Value | Description | State |
| --- | --- | :---: |
| **bootstrap** (default) | install/update/configure, it's the typically behavior of Ansible playbooks |  :mag: dev-mode |
| **housekeeping** | save/backup/clean logs/remove temporary/verify/validate/test |  :mag: dev-mode |
| **shutdown** | save/backup/stop |  :mag: dev-mode |
| **uninstall** | save/backup/stop/uninstall/remove files | :bulb: idea |

If a role doesn't apply with set `playbook_action`, than Cloudia as foreman informs you.

## Feature Request

### Never ever
* *rr-Stack: It seems, that all components of *rr-Stack are calling home. I don't like that.


# Further reading
* https://blog.devgenius.io/provisioning-vs-configuration-management-with-terraform-4bf07b9c79db
* Why Terraform and Ansible? -> https://serverfault.com/questions/1022690/is-it-possible-to-run-ansible-on-a-bare-metal
* Using YAML instead INI -> https://docs.ansible.com/ansible/latest/user_guide/intro_inventory.html#inventory-aliases
* Ansible collections are better than standalone Ansible roles -> https://docs.ansible.com/projects/ansible/latest/dev_guide/developing_collections_creating.html
* Kubernetes Deployments: Stop using CPU limits, set Memory limit equals to requested: https://home.robusta.dev/blog/stop-using-cpu-limits / https://medium.com/@danielvalev/stop-setting-kubernetes-cpu-limits-yes-really-285dbdf8ff51
  * Class idea: Guaranteed / critical workload (Highest Priority) -> set cpu and memory, memory limits = requests; Burstable / default (Medium Priority) -> set memory limits = 2 x requests, no cpu; best effort (low priority, kill if necessary) -> neither set cpu nor memory.
* Kubara: If you only need to initialize K8s cluster, and you are a DevOps engineer. -> https://github.com/kubara-io/kubara

