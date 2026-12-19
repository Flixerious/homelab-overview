# Что это?

Это мой домашний репозиторий, который используется для обучения, хостинга нужных мне приложений и в качестве витрины для потенциальных работодателей. На данный момент содержит 5 хостов Proxmox: 6 нод Kubernetes, 15+ сервисов,
полный цикл от провижининга до алертинга.  Вся представленная инфраструктура развернута с нуля, представлена и эксплуатируется в формате IaC. Репозиторий активно развивается и дополняется новыми технологиями.

# Мой стек

| Слой | Технологии |
|---|---|
| OS | Все базовые production дистрибутивы Linux (systemd-driven - Debian/Ubuntu/RHEL/CentOS/Rocky и т.д) + Alpine + Arch + FreeBSD|
| Network | TCP/IP, OSI, DHCP, DNS, BGP, OSPF, iptables и т.д. + Практические навыки работы с Cisco IOS, JunOS (VyOS) + Mikrotik |
| Virtualisation | Proxmox  |
| Provisioning | Terrraform/Opentofu |
| Configuration | Ansible |
| Observability | Prometheus-Grafana stack + Alloy/Vector|
| Logs | Legacy (rsyslog) + Loki|
| Containers | Docker |
| Orchestration | Kubernetes + Helm + Kustomize |
| CI/CD | Gitlab + ArgoCD |
| DB and Storage | PostgreSQL + Firebird + S3 |



## Структура репозитория

```text
ansible/            inventory, playbooks, roles
  playbooks/        common, nginx, gitlab, postgres, ntfy, pihole, network, proxmox
  roles/            users, alloy
opentofu/           01-base-infra, 02-k8s-cluster, modules, environments
k8s/
  infra/            argocd, monitoring, loki, alloy, metallb, traefik, nfs-prov
  apps/             foundry, teamspeak
docker_images/      ansible_hl, quality_hl, opentofu_hl
edge-proxy/         nginx sites/snippets для внешнего edge
local-proxy/        nginx sites/snippets для внутреннего прокси
garage/             конфиг и бинарник Garage S3
gitlab/             gitlab.rb
gitlab-runner/      config.toml
postgres/           postgresql.conf, pg_hba.conf
pihole/             pihole-exporter unit и env
ntfy/               server.yml и systemd unit
network/            VyOS конфиг, Cisco IOS конфиг
grafana/            дашборд
.ci_templates/      parent-child пайплайны
secrets/            локальные секреты (в .gitignore)
```

## Физическая схема сети

```
                              Internet
                                 │ PPPoE (VyOS eth7 / pppoe0)
                        ┌────────▼─────────┐
                        │ VyOS 10.0.0.1/30 │  NAT, firewall, PPPoE
                        └────────┬─────────┘
                          10.0.0.0/30
                        ┌────────▼─────────┐
                        │ OPNsense         │  firewall, inter-VLAN routing
                        │ 10.0.0.2/30      │  VLAN10 192.168.10.1/24
                        └────────┬─────────┘  VLAN20 192.168.20.1/24
                                 │ 802.1Q trunk: VLAN10 + VLAN20
                        ┌────────▼─────────┐
                        │ Cisco 2960G      │  L2-коммутатор
                        │ Vlan10 10.3/24   │
                        └───┬──────────┬───┘
                  VLAN10    │          │ VLAN20
            192.168.10.0/24│          │192.168.20.0/24
                            │          │
        ┌───────────────────▼──┐   ┌───▼──────────────────────────────┐
        │ VLAN10               │   │ VLAN20                           │
        │ local-proxy  .10.5   │   │ edge-proxy  .20.5                │
        │ Pi-hole      .10.2   │   │ Traefik     .20.50               │
        │ GitLab       .10.31  │   │ k8s CP .81–.83, workers .84–.86  │
        │ Runner       .10.32  │   │ nfs .17, postgres .33, ntfy .70  │
        │ Garage S3    .10.33  │   │ obsidian .9, foundry .12,        │
        │ PVE .4/.10–.13       │   │ nextexplorer .200                │
        │ PBS .99              │   │                                  │
        └──────────────────────┘   └──────────────────────────────────┘
```


## Схема деплоя

Монорепозиторий GitLab — единственный source of truth: в нём лежат и инфраструктура, и конфигурация сервисов (это сделано намеренно, чтобы быть единой витриной навыков). Дальше есть три пути доставки после предварительного линтинга и тестов:


```
┌────────────────────┐        ┌──────────────────────────────────────────────┐
│                    │── 1 ──►│ quality                                      │
│                    │        │ предварительные проверки: lint + secrets     │
│      GitLab        │        └──────────────────────────────────────────────┘
│  source of truth   │        ┌──────────────────────────────────────────────┐
│  repo + CI +       │── 2 ──►│ OpenTofu pipeline                            │
│  container registry│        │ plan / apply → Proxmox API → VM / LXC        │
│                    │        │ state → Garage S3                            │
│                    │        └──────────────────────────────────────────────┘
│                    │        ┌──────────────────────────────────────────────┐
│                    │── 3 ──►│ Ansible pipelines                            │
│                    │        │ manual jobs → Linux-хосты и LXC:             │
│                    │        │ users, Alloy, nginx, GitLab, Runner,         │
│                    │        │ PostgreSQL, Garage, Pi-hole, ntfy, VyOS      │
│                    │        └──────────────────────────────────────────────┘
│                    │        ┌──────────────────────────────────────────────┐
└────────────────────┘── 4 ──►│ ArgoCD                                       │
                              │ pull main → Kubernetes-кластер               │
                              │ Helm: MetalLB, Traefik, kube-prometheus-stack│
                              │       Loki, Alloy, NFS-provisioner,          │
                              │       Sealed Secrets                         │
                              │ манифесты: Foundry, Teamspeak                │
                              └──────────────────────────────────────────────┘

```


## Линтинг и тесты

В CI используется статический анализ и проверки конфигурации; полноценных unit/integration/load/smoke-тестов пока нет — это осознанно отложено.

**Используется:**

| Категория | Инструмент |
|---|---|
| YAML | yamllint |
| Ansible | ansible-lint |
| OpenTofu форматирование | `tofu fmt -check` |
| OpenTofu линтинг | tflint |
| OpenTofu валидация | `tofu validate` |
| OpenTofu план | `tofu plan` (артефакт для apply) |
| Kubernetes-схемы | kubeconform (CRD-схемы) |
| Kubernetes-практики | kube-linter |
| Dockerfile | hadolint |
| Секреты | gitleaks |
| Опечатки | codespell |




## Observability и алертинг

- **Метрики:** Prometheus (`kube-prometheus-stack`), scrape через Alloy и экспортеры.
- **Логи:** Loki, приём через Alloy (journald и файлы).
- **Визуализация:** Grafana.
- **Алерты:** правила `kube-prometheus-stack` + собственные `homelab.*`, Alertmanager → ntfy.

## Безопасность

- Никакого хард-кода секретов, переменные заданы в Gitlab (Masked+hidden), ручная ротация + gitleaks для проверки утечек
- Kubernetes-секреты — SealedSecrets, приватный ключ контроллера вне Git.
- Минимальные привилегии для контейнеров

## Известные ограничения

- Bootstrap Kubernetes/ArgoCD/SealedSecrets пока ручной (WIP: вынести в OpenTofu/Ansible).
- Конфиги Pi-hole и OPNSense пока не переведены в IaC (в поисках хорошего tofu-провайдера).
- Нет метрик состояния CI-пайплайнов (нужен `gitlab-ci-pipelines-exporter`).
- Уведомления Alertmanager → ntfy пока в виде сырого JSON (мост отложен).

## Планы на внедрение и изучение

- Преодоление известных ограничений
- Плавный переход на NixOS
- Системное программировние (cpp, rust, zig)
