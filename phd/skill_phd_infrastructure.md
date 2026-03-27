---
name: Top 10 University PhD-Level Infrastructure Engineering
description: Top 10 uni PhD — virtualization, containers, Kubernetes, IaC, CI/CD, monitoring, storage, backup/DR, load balancing, CDN, DNS infra, hardware, data center, home lab
type: reference
---

# Top 10 University PhD-Level Infrastructure Engineering

**Curriculum internalized from:** MIT, Stanford, CMU, Berkeley, University of Washington, Georgia Tech, UIUC, ETH Zurich, University of Michigan, Cornell

## 1. Virtualization

### Hypervisor Types
- **Type 1 (bare-metal)**: Runs directly on hardware. ESXi, Proxmox (KVM), Hyper-V, Xen. Near-native performance.
- **Type 2 (hosted)**: Runs atop a host OS. VirtualBox, VMware Workstation, Parallels. Convenience over performance.
- **Hybrid**: KVM is technically a kernel module (Type 1-ish) but runs within Linux (Type 2-ish). Best of both worlds.

### Proxmox VE (KVM + LXC)

Architecture: Debian-based, corosync/pve-cluster for clustering, KVM for full VMs, LXC for lightweight containers.

```bash
# Cluster creation (first node)
pvecm create my-cluster
# Join additional nodes
pvecm add <first-node-ip>
# Verify cluster status
pvecm status

# Create VM from cloud-init template
qm create 9000 --name ubuntu-cloud --memory 2048 --cores 2 \
  --net0 virtio,bridge=vmbr0 --scsihw virtio-scsi-single \
  --scsi0 local-lvm:0,import-from=/var/lib/vz/template/iso/jammy-server-cloudimg-amd64.img \
  --ide2 local-lvm:cloudinit --boot order=scsi0 \
  --serial0 socket --vga serial0 \
  --ipconfig0 ip=dhcp --ciuser admin --cipassword <password> \
  --sshkeys /root/.ssh/authorized_keys.pub
qm template 9000

# Clone from template
qm clone 9000 100 --name webserver --full
qm set 100 --memory 4096 --cores 4
qm start 100
```

Storage backends:
| Backend | Use Case | Performance | Snapshots | Shared |
|---------|----------|-------------|-----------|--------|
| LVM-thin | Local VMs, thin provisioning | High | Yes | No |
| ZFS | Data integrity, compression | High | Yes (native) | No |
| Ceph | Shared cluster storage, HA | Medium-High | Yes | Yes |
| NFS/CIFS | Shared backups, ISOs | Low-Medium | No | Yes |
| Directory | Simple, any filesystem | Varies | No | No |

```bash
# ZFS pool creation on Proxmox
zpool create -f -o ashift=12 rpool mirror /dev/sda /dev/sdb
zfs create -o compression=lz4 -o atime=off rpool/data
# Add as Proxmox storage via GUI or:
pvesm add zfspool local-zfs -pool rpool/data -content rootdir,images
```

GPU Passthrough (VFIO):
```bash
# /etc/default/grub — enable IOMMU
GRUB_CMDLINE_LINUX_DEFAULT="quiet intel_iommu=on iommu=pt"
# For AMD: amd_iommu=on

# /etc/modules
vfio
vfio_iommu_type1
vfio_pci
vfio_virqfd

# Identify GPU PCI IDs
lspci -nn | grep -i nvidia
# e.g., 01:00.0 VGA [10de:2484] and 01:00.1 Audio [10de:228b]

# /etc/modprobe.d/vfio.conf
options vfio-pci ids=10de:2484,10de:228b disable_vga=1

# Blacklist host driver
echo "blacklist nouveau" >> /etc/modprobe.d/blacklist.conf
echo "blacklist nvidia" >> /etc/modprobe.d/blacklist.conf
update-initramfs -u && reboot

# Attach to VM
qm set 100 --hostpci0 01:00,pcie=1,x-vga=1
```

Backup with vzdump + PBS:
```bash
# Manual backup
vzdump 100 --storage pbs-store --mode snapshot --compress zstd
# Scheduled via /etc/cron.d/vzdump or GUI
# PBS prune: keep-last=3, keep-weekly=2, keep-monthly=1
# Verify backup integrity
proxmox-backup-client verify <snapshot>
```

HA configuration (requires 3+ nodes, fencing):
```bash
# Add VM to HA
ha-manager add vm:100 --group ha-group1 --state started --max_restart 3 --max_relocate 2
# Fencing via IPMI/iLO
pvecm expected 1  # DANGEROUS: only for split-brain recovery
```

### VMware ESXi/vSphere

Key components:
- **vCenter**: Centralized management, SSO, licensing
- **DRS (Distributed Resource Scheduler)**: Auto-balances VM workloads across hosts. Affinity/anti-affinity rules.
- **HA**: Restarts VMs on surviving hosts after failure. Admission control reserves capacity.
- **vMotion**: Live migration of running VMs. Requires shared storage + compatible CPUs (EVC mode).
- **VSAN**: Hyper-converged storage using local disks across ESXi hosts. Requires ≥3 hosts, cache tier (SSD) + capacity tier.
- **NSX-T**: Software-defined networking. Micro-segmentation, distributed firewall, load balancing.

```
# ESXi CLI useful commands
esxcli system version get
esxcli storage filesystem list
esxcli network nic list
esxcli vm process list
vim-cmd vmsvc/getallvms
vim-cmd vmsvc/power.on <vmid>
```

### KVM/QEMU Deep Dive

Performance tuning:
```bash
# Hugepages (2MB pages reduce TLB misses)
echo 4096 > /proc/sys/vm/nr_hugepages  # 8GB of hugepages
# In VM XML: <memoryBacking><hugepages/></memoryBacking>

# CPU pinning (pin vCPUs to physical cores, avoid NUMA crossing)
virsh vcpupin myvm 0 2    # vCPU 0 → pCPU 2
virsh vcpupin myvm 1 3    # vCPU 1 → pCPU 3

# NUMA topology (keep VM memory local to its CPU socket)
virsh numatune myvm --mode strict --nodeset 0

# Nested virtualization
echo "options kvm_intel nested=1" > /etc/modprobe.d/kvm-nested.conf
modprobe -r kvm_intel && modprobe kvm_intel
cat /sys/module/kvm_intel/parameters/nested  # should show Y

# Virtio drivers (essential for performance)
# Disk: virtio-scsi or virtio-blk (not ide/sata)
# Network: virtio-net (not e1000/rtl8139)
# Use io_uring for async I/O: <driver name='qemu' type='raw' io='io_uring'/>
```

### Resource Allocation Formulas

```
CPU overcommit ratio = total_vCPUs / total_pCPUs
  Conservative: 2:1 (production)
  Moderate: 4:1 (mixed workloads)
  Aggressive: 8:1 (dev/test, mostly idle VMs)

Memory overcommit (with KSM + ballooning):
  Effective RAM = Physical RAM × (1 + KSM_savings + ballooning_headroom)
  KSM savings: typically 10-30% for similar OS guests
  Rule: never overcommit memory for databases or latency-sensitive workloads

Memory balloon: guest driver returns unused pages to host
  virsh dommemstat myvm  # check balloon stats
```

### SR-IOV (Single Root I/O Virtualization)

Bypasses hypervisor for near-native I/O performance:
```bash
# Enable VFs on NIC (e.g., Intel X710)
echo 4 > /sys/class/net/ens1f0/device/sriov_numvfs
# Verify
lspci | grep "Virtual Function"
# Assign VF to VM in Proxmox:
qm set 100 --hostpci1 03:10.0  # PCI address of VF

# SR-IOV for GPU (NVIDIA vGPU requires license; Intel GVT-g is free)
# Intel GVT-g (integrated GPU sharing):
echo "i915.enable_gvt=1" >> /etc/default/grub  # kernel param
# Create mediated device
echo <uuid> > /sys/devices/pci.../mdev_supported_types/i915-GVTg_V5_4/create
```

### Comparison Matrix

| Feature | Proxmox | ESXi/vSphere | Hyper-V | KVM (manual) |
|---------|---------|--------------|---------|-------------|
| License | Free (paid support) | $$$ | Windows Server | Free |
| GUI | Web UI | vCenter Web | Hyper-V Manager | virt-manager |
| Clustering | Yes (corosync) | DRS/HA | Failover Cluster | Manual (Pacemaker) |
| Storage | ZFS/Ceph/LVM | VSAN/VMFS | ReFS/CSV | Any Linux FS |
| Containers | LXC native | No | No (use Docker) | No |
| Best for | Home lab → SMB | Enterprise | Windows shops | Embedded/custom |
| GPU passthrough | VFIO | DirectPath I/O | DDA | VFIO |


## 2. Containerization

### Docker Deep Dive

Linux kernel primitives:
```
Namespaces (isolation):
  PID  — Process tree isolation (PID 1 inside container)
  NET  — Network stack (own interfaces, routing, iptables)
  MNT  — Mount points (own filesystem view)
  UTS  — Hostname/domain name
  IPC  — Inter-process communication (shared memory, semaphores)
  USER — UID/GID mapping (rootless containers)
  CGROUP — cgroup visibility (since Linux 4.6)

Cgroups (resource limits):
  v1: Hierarchical controllers (/sys/fs/cgroup/<controller>/)
      Each resource (cpu, memory, blkio) is a separate hierarchy
  v2: Unified hierarchy (/sys/fs/cgroup/)
      Single tree, all controllers co-located
      Better pressure metrics (PSI), delegated subtrees
      Required for rootless containers and systemd-based managers
```

```bash
# Inspect container namespaces
ls -la /proc/$(docker inspect --format '{{.State.Pid}}' mycontainer)/ns/

# Check cgroup version
stat -fc %T /sys/fs/cgroup/  # "cgroup2fs" = v2, "tmpfs" = v1

# Resource limits (cgroups v2)
docker run -d --name app \
  --cpus="2.5" \              # 2.5 CPU cores max
  --cpu-shares=512 \          # relative weight (default 1024)
  --memory="1g" \             # hard memory limit
  --memory-swap="2g" \        # memory + swap limit
  --memory-reservation="512m" \ # soft limit
  --pids-limit=100 \          # max processes
  --blkio-weight=500 \        # relative I/O weight
  myimage
```

Storage driver (overlay2):
```
Image layers (read-only) + container layer (read-write)
┌─────────────────────────┐
│  Container Layer (RW)    │  ← copy-on-write
├─────────────────────────┤
│  Layer N (app code)      │
├─────────────────────────┤
│  Layer 2 (deps)          │
├─────────────────────────┤
│  Layer 1 (base OS)       │
└─────────────────────────┘

# Check storage driver
docker info | grep "Storage Driver"
# overlay2 uses OverlayFS (upper/lower dirs merged)
# Each layer = directory of files (not block-level diffs)
```

Networking:
```bash
# Bridge (default): containers on docker0 bridge, NAT to host
docker network create --driver bridge --subnet 172.20.0.0/16 mynet

# Host: shares host network namespace (no isolation, best performance)
docker run --network host nginx

# Macvlan: container gets own MAC address on physical network
docker network create -d macvlan \
  --subnet=192.168.1.0/24 --gateway=192.168.1.1 \
  -o parent=eth0 macnet
# Containers appear as physical devices on LAN

# IPvlan L3: routing-based, no ARP, better for large scale
docker network create -d ipvlan --subnet=10.0.1.0/24 \
  -o parent=eth0 -o ipvlan_mode=l3 ipvlan_net
```

Multi-stage builds + BuildKit:
```dockerfile
# syntax=docker/dockerfile:1
FROM node:20-alpine AS deps
WORKDIR /app
COPY package*.json ./
RUN --mount=type=cache,target=/root/.npm \
    npm ci --production

FROM node:20-alpine AS builder
WORKDIR /app
COPY --from=deps /app/node_modules ./node_modules
COPY . .
RUN npm run build

FROM node:20-alpine AS runner
RUN addgroup -g 1001 -S nodejs && adduser -S nextjs -u 1001
WORKDIR /app
COPY --from=builder --chown=nextjs:nodejs /app/.next/standalone ./
COPY --from=builder --chown=nextjs:nodejs /app/.next/static ./.next/static
COPY --from=builder --chown=nextjs:nodejs /app/public ./public
USER nextjs
EXPOSE 3000
ENV NODE_ENV=production
CMD ["node", "server.js"]
```

```bash
# BuildKit features
DOCKER_BUILDKIT=1 docker build \
  --secret id=npmrc,src=$HOME/.npmrc \    # mount secrets (not in layers)
  --ssh default \                          # forward SSH agent
  --cache-from type=registry,ref=myapp:cache \  # remote cache
  --cache-to type=registry,ref=myapp:cache \
  -t myapp:latest .
```

### Docker Compose v2

```yaml
# compose.yaml (v2 spec, no "version:" key needed)
services:
  app:
    build:
      context: .
      dockerfile: Dockerfile
      args:
        NODE_ENV: production
    image: myapp:latest
    restart: unless-stopped
    ports:
      - "3000:3000"
    environment:
      - DATABASE_URL=mongodb://mongo:27017/mydb
    depends_on:
      mongo:
        condition: service_healthy
      redis:
        condition: service_started
    deploy:
      resources:
        limits:
          cpus: '2.0'
          memory: 1G
        reservations:
          cpus: '0.5'
          memory: 256M
    healthcheck:
      test: ["CMD", "wget", "-qO-", "http://localhost:3000/health"]
      interval: 30s
      timeout: 10s
      retries: 3
      start_period: 40s
    logging:
      driver: json-file
      options:
        max-size: "10m"
        max-file: "3"
    profiles:
      - production

  mongo:
    image: mongo:7
    volumes:
      - mongo_data:/data/db
    healthcheck:
      test: ["CMD", "mongosh", "--eval", "db.adminCommand('ping')"]
      interval: 10s
      timeout: 5s
      retries: 5

  redis:
    image: redis:7-alpine
    command: redis-server --appendonly yes --maxmemory 256mb --maxmemory-policy allkeys-lru

volumes:
  mongo_data:
    driver: local

networks:
  default:
    driver: bridge
    ipam:
      config:
        - subnet: 172.28.0.0/16
```

### Podman

```bash
# Rootless containers (no daemon, no root)
podman run -d --name web -p 8080:80 nginx

# Pod concept (shared network namespace, like K8s pod)
podman pod create --name mypod -p 8080:80
podman run -d --pod mypod --name web nginx
podman run -d --pod mypod --name sidecar mylogger

# Generate systemd unit (auto-restart, boot integration)
podman generate systemd --new --name web > ~/.config/systemd/user/container-web.service
systemctl --user daemon-reload
systemctl --user enable --now container-web.service

# Quadlet (Podman 4.4+, native systemd integration)
# ~/.config/containers/systemd/web.container
[Container]
Image=docker.io/nginx:latest
PublishPort=8080:80
Volume=web-data.volume:/usr/share/nginx/html:Z

[Service]
Restart=always

[Install]
WantedBy=default.target
```

### Container Security

```bash
# Read-only rootfs
docker run --read-only --tmpfs /tmp --tmpfs /run nginx

# No new privileges (prevent setuid escalation)
docker run --security-opt no-new-privileges myapp

# Drop all capabilities, add only what's needed
docker run --cap-drop ALL --cap-add NET_BIND_SERVICE myapp

# Seccomp profile (restrict syscalls)
docker run --security-opt seccomp=custom-profile.json myapp

# User namespace remapping (/etc/docker/daemon.json)
{ "userns-remap": "default" }
# Maps root inside container to unprivileged UID on host

# Image scanning
trivy image myapp:latest
grype myapp:latest

# Content trust (image signing)
export DOCKER_CONTENT_TRUST=1
docker push myregistry/myapp:latest  # signs automatically
```

### Container Runtimes

```
┌──────────────────────────────┐
│  Container Engine            │
│  (Docker/Podman)             │
├──────────────────────────────┤
│  High-level Runtime          │
│  containerd / CRI-O          │
├──────────────────────────────┤
│  Low-level Runtime (OCI)     │
│  runc / crun / gVisor / kata │
├──────────────────────────────┤
│  Linux Kernel                │
│  namespaces + cgroups        │
└──────────────────────────────┘

containerd: Docker's runtime, also used by K8s. Full lifecycle management.
CRI-O: K8s-only, lighter, CRI-native. No docker CLI compat.
runc: Reference OCI runtime (Go). Default for Docker/containerd.
crun: OCI runtime in C. 2x faster startup, lower memory. Used by Podman.
gVisor: User-space kernel (runsc). Sandboxed, slower but secure.
Kata: Lightweight VM per container. Hardware isolation. Best for multi-tenant.
```


## 3. Kubernetes

### Architecture

```
┌─────────────────────────────────────────────────┐
│                  Control Plane                   │
│  ┌──────────┐ ┌──────────┐ ┌─────────────────┐  │
│  │API Server│ │Scheduler │ │Controller Manager│  │
│  └────┬─────┘ └──────────┘ └─────────────────┘  │
│       │       ┌──────────┐                       │
│       └───────│   etcd   │ (Raft consensus)      │
│               └──────────┘                       │
├─────────────────────────────────────────────────┤
│              Worker Nodes                        │
│  ┌─────────┐ ┌──────────┐ ┌───────────────────┐ │
│  │ kubelet │ │kube-proxy│ │container runtime  │ │
│  └─────────┘ └──────────┘ │(containerd/CRI-O) │ │
│                            └───────────────────┘ │
│  ┌─────────────────────────────────────────────┐ │
│  │  Pods (containers + shared network/storage) │ │
│  └─────────────────────────────────────────────┘ │
└─────────────────────────────────────────────────┘

API Server: RESTful API, admission controllers, authentication, audit logging
etcd: Distributed KV store (Raft). Linear reads, watch API. 3 or 5 nodes for HA.
Scheduler: Assigns pods to nodes (predicates → priorities → binding)
Controller Manager: Runs controllers (Deployment, ReplicaSet, Node, Service, etc.)
kubelet: Node agent, talks to container runtime via CRI
kube-proxy: iptables/IPVS rules for Service → Pod routing
```

### Networking (CNI)

| CNI | Approach | NetworkPolicy | eBPF | Encryption | Best For |
|-----|----------|---------------|------|------------|----------|
| Calico | BGP/VXLAN/IPIP | Yes (rich) | Optional | WireGuard | Production, policy-heavy |
| Cilium | eBPF native | Yes (L3-L7) | Yes | WireGuard/IPsec | High perf, observability |
| Flannel | VXLAN | No (basic) | No | No | Simple/small clusters |
| Weave | Mesh/VXLAN | Yes | No | IPsec | Easy multi-cloud |

```yaml
# NetworkPolicy: deny all ingress, allow only from app=frontend
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: backend-allow-frontend
spec:
  podSelector:
    matchLabels:
      app: backend
  policyTypes:
    - Ingress
  ingress:
    - from:
        - podSelector:
            matchLabels:
              app: frontend
      ports:
        - port: 8080
          protocol: TCP
```

Ingress controllers:
```yaml
# Nginx Ingress with TLS
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: app-ingress
  annotations:
    nginx.ingress.kubernetes.io/ssl-redirect: "true"
    nginx.ingress.kubernetes.io/rate-limit: "100"
    cert-manager.io/cluster-issuer: letsencrypt-prod
spec:
  tls:
    - hosts:
        - app.example.com
      secretName: app-tls
  rules:
    - host: app.example.com
      http:
        paths:
          - path: /
            pathType: Prefix
            backend:
              service:
                name: app-service
                port:
                  number: 80
```

### Storage

```yaml
# StorageClass for dynamic provisioning (Longhorn example)
apiVersion: storage.k8s.io/v1
kind: StorageClass
metadata:
  name: longhorn-fast
provisioner: driver.longhorn.io
allowVolumeExpansion: true
reclaimPolicy: Retain
parameters:
  numberOfReplicas: "2"
  staleReplicaTimeout: "2880"
  diskSelector: "ssd"

---
# PVC
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: app-data
spec:
  storageClassName: longhorn-fast
  accessModes:
    - ReadWriteOnce
  resources:
    requests:
      storage: 10Gi
```

CSI drivers ecosystem:
- **Longhorn**: Distributed block storage for K8s, easy HA, built-in backup to S3
- **Rook-Ceph**: Production-grade, block/file/object, complex but powerful
- **local-path-provisioner**: K3s default, local node storage, no replication
- **NFS CSI**: Shared filesystem, simple but no native snapshots

### Workloads

```yaml
# StatefulSet with PVC template (databases)
apiVersion: apps/v1
kind: StatefulSet
metadata:
  name: postgres
spec:
  serviceName: postgres
  replicas: 3
  selector:
    matchLabels:
      app: postgres
  template:
    metadata:
      labels:
        app: postgres
    spec:
      containers:
        - name: postgres
          image: postgres:16
          ports:
            - containerPort: 5432
          env:
            - name: POSTGRES_PASSWORD
              valueFrom:
                secretKeyRef:
                  name: pg-secret
                  key: password
          volumeMounts:
            - name: pg-data
              mountPath: /var/lib/postgresql/data
          resources:
            requests:
              cpu: 500m
              memory: 1Gi
            limits:
              cpu: 2000m
              memory: 4Gi
          livenessProbe:
            exec:
              command: ["pg_isready", "-U", "postgres"]
            initialDelaySeconds: 30
            periodSeconds: 10
          readinessProbe:
            exec:
              command: ["pg_isready", "-U", "postgres"]
            initialDelaySeconds: 5
            periodSeconds: 5
  volumeClaimTemplates:
    - metadata:
        name: pg-data
      spec:
        storageClassName: longhorn-fast
        accessModes: ["ReadWriteOnce"]
        resources:
          requests:
            storage: 50Gi
```

### Autoscaling

```yaml
# HPA with custom metrics
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata:
  name: app-hpa
spec:
  scaleTargetRef:
    apiVersion: apps/v1
    kind: Deployment
    name: app
  minReplicas: 2
  maxReplicas: 20
  behavior:
    scaleDown:
      stabilizationWindowSeconds: 300  # prevent flapping
      policies:
        - type: Percent
          value: 10
          periodSeconds: 60
    scaleUp:
      stabilizationWindowSeconds: 0
      policies:
        - type: Percent
          value: 100
          periodSeconds: 15
  metrics:
    - type: Resource
      resource:
        name: cpu
        target:
          type: Utilization
          averageUtilization: 70
    - type: Pods
      pods:
        metric:
          name: http_requests_per_second
        target:
          type: AverageValue
          averageValue: "1000"
```

```yaml
# KEDA ScaledObject (event-driven, scale to zero)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  name: queue-processor
spec:
  scaleTargetRef:
    name: queue-worker
  minReplicaCount: 0
  maxReplicaCount: 50
  pollingInterval: 15
  triggers:
    - type: rabbitmq
      metadata:
        queueName: jobs
        queueLength: "5"  # 1 pod per 5 messages
```

### GitOps with ArgoCD

```yaml
# Application
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: myapp
  namespace: argocd
spec:
  project: default
  source:
    repoURL: https://github.com/org/k8s-manifests.git
    targetRevision: main
    path: apps/myapp/overlays/production
  destination:
    server: https://kubernetes.default.svc
    namespace: myapp
  syncPolicy:
    automated:
      prune: true
      selfHeal: true
    syncOptions:
      - CreateNamespace=true
    retry:
      limit: 5
      backoff:
        duration: 5s
        factor: 2
        maxDuration: 3m

---
# ApplicationSet (multi-cluster/multi-env)
apiVersion: argoproj.io/v1alpha1
kind: ApplicationSet
metadata:
  name: myapp-set
spec:
  generators:
    - git:
        repoURL: https://github.com/org/k8s-manifests.git
        revision: main
        directories:
          - path: apps/myapp/overlays/*
  template:
    metadata:
      name: 'myapp-{{path.basename}}'
    spec:
      source:
        repoURL: https://github.com/org/k8s-manifests.git
        targetRevision: main
        path: '{{path}}'
      destination:
        server: https://kubernetes.default.svc
        namespace: 'myapp-{{path.basename}}'
```

### etcd Operations

```bash
# Snapshot
ETCDCTL_API=3 etcdctl snapshot save /backup/etcd-$(date +%Y%m%d).db \
  --endpoints=https://127.0.0.1:2379 \
  --cacert=/etc/kubernetes/pki/etcd/ca.crt \
  --cert=/etc/kubernetes/pki/etcd/server.crt \
  --key=/etc/kubernetes/pki/etcd/server.key

# Restore
ETCDCTL_API=3 etcdctl snapshot restore /backup/etcd-20260327.db \
  --data-dir=/var/lib/etcd-restored

# Check cluster health
etcdctl endpoint health --cluster
etcdctl endpoint status --cluster -w table

# Compaction + defragmentation (prevent DB growth)
etcdctl compact $(etcdctl endpoint status -w json | jq '.[0].Status.header.revision')
etcdctl defrag --cluster

# Raft consensus: leader election, log replication
# Quorum = floor(N/2) + 1 (3 nodes: tolerates 1 failure, 5 nodes: tolerates 2)
# NEVER run 2-node etcd (no fault tolerance, worse than 1 node)
```

### K3s for Home Lab / Edge

```bash
# Server (control plane)
curl -sfL https://get.k3s.io | sh -s - server \
  --cluster-init \
  --tls-san=k3s.home.lab \
  --disable=traefik \  # use nginx-ingress instead
  --write-kubeconfig-mode=644

# Agent (worker)
curl -sfL https://get.k3s.io | K3S_URL=https://k3s-server:6443 \
  K3S_TOKEN=$(cat /var/lib/rancher/k3s/server/node-token) sh -

# K3s differences from K8s:
# - SQLite default (can use etcd, MySQL, PostgreSQL)
# - Bundled: containerd, Flannel, CoreDNS, Traefik, local-path-provisioner
# - Single binary (~70MB), ARM64 support
# - Ideal for: Raspberry Pi clusters, edge, IoT, home lab
```

### RBAC

```yaml
# Namespace-scoped role for dev team
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  namespace: dev
  name: developer
rules:
  - apiGroups: ["", "apps", "batch"]
    resources: ["pods", "deployments", "services", "configmaps", "jobs"]
    verbs: ["get", "list", "watch", "create", "update", "patch", "delete"]
  - apiGroups: [""]
    resources: ["pods/log", "pods/exec"]
    verbs: ["get", "create"]
  - apiGroups: [""]
    resources: ["secrets"]
    verbs: ["get", "list"]  # no create/delete

---
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata:
  namespace: dev
  name: dev-team-binding
subjects:
  - kind: Group
    name: dev-team
    apiGroup: rbac.authorization.k8s.io
roleRef:
  kind: Role
  name: developer
  apiGroup: rbac.authorization.k8s.io
```


## 4. Infrastructure as Code (IaC)

### Terraform

```hcl
# main.tf — VPC + EC2 example
terraform {
  required_version = ">= 1.5"
  required_providers {
    aws = { source = "hashicorp/aws", version = "~> 5.0" }
  }
  backend "s3" {
    bucket         = "mycompany-tfstate"
    key            = "prod/vpc/terraform.tfstate"
    region         = "ap-southeast-1"
    encrypt        = true
    dynamodb_table = "terraform-locks"  # state locking
  }
}

variable "environment" {
  type    = string
  default = "production"
}

module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "5.0.0"

  name = "${var.environment}-vpc"
  cidr = "10.0.0.0/16"

  azs             = ["ap-southeast-1a", "ap-southeast-1b", "ap-southeast-1c"]
  private_subnets = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
  public_subnets  = ["10.0.101.0/24", "10.0.102.0/24", "10.0.103.0/24"]

  enable_nat_gateway   = true
  single_nat_gateway   = false  # one per AZ for HA
  enable_dns_hostnames = true

  tags = { Environment = var.environment, ManagedBy = "terraform" }
}

resource "aws_instance" "web" {
  count = 3

  ami           = data.aws_ami.ubuntu.id
  instance_type = "t3.medium"
  subnet_id     = module.vpc.private_subnets[count.index]

  root_block_device {
    volume_size = 50
    volume_type = "gp3"
    encrypted   = true
  }

  lifecycle {
    create_before_destroy = true
    prevent_destroy       = true  # safety for production
  }

  tags = { Name = "${var.environment}-web-${count.index}" }
}

# State manipulation commands
# terraform state list
# terraform state show aws_instance.web[0]
# terraform state mv aws_instance.old aws_instance.new
# terraform state rm aws_instance.decommissioned
# terraform import aws_instance.existing i-1234567890abcdef0
```

Terragrunt for DRY configs:
```hcl
# terragrunt.hcl (root)
remote_state {
  backend = "s3"
  generate = { path = "backend.tf", if_exists = "overwrite_terragrunt" }
  config = {
    bucket         = "mycompany-tfstate"
    key            = "${path_relative_to_include()}/terraform.tfstate"
    region         = "ap-southeast-1"
    encrypt        = true
    dynamodb_table = "terraform-locks"
  }
}

# environments/prod/vpc/terragrunt.hcl
include "root" {
  path = find_in_parent_folders()
}
terraform {
  source = "../../../modules//vpc"
}
inputs = {
  environment = "production"
  cidr        = "10.0.0.0/16"
}
```

### Ansible

```yaml
# inventory/production.yml
all:
  children:
    webservers:
      hosts:
        web1: { ansible_host: 10.0.1.10 }
        web2: { ansible_host: 10.0.1.11 }
    databases:
      hosts:
        db1: { ansible_host: 10.0.2.10, pg_role: primary }
        db2: { ansible_host: 10.0.2.11, pg_role: replica }
  vars:
    ansible_user: deploy
    ansible_ssh_private_key_file: ~/.ssh/deploy_key

---
# playbooks/webserver.yml
- hosts: webservers
  become: true
  vars:
    app_version: "1.5.0"
  roles:
    - common
    - nginx
    - app-deploy
  handlers:
    - name: restart nginx
      service: name=nginx state=restarted
    - name: reload nginx
      service: name=nginx state=reloaded

---
# roles/nginx/tasks/main.yml
- name: Install nginx
  apt:
    name: nginx
    state: present
    update_cache: true
  tags: [nginx, install]

- name: Deploy nginx config
  template:
    src: nginx.conf.j2
    dest: /etc/nginx/sites-available/app
    validate: 'nginx -t -c %s'
  notify: reload nginx

- name: Enable site
  file:
    src: /etc/nginx/sites-available/app
    dest: /etc/nginx/sites-enabled/app
    state: link
  notify: reload nginx
```

```bash
# Ansible Vault (secret management)
ansible-vault create group_vars/all/vault.yml
ansible-vault edit group_vars/all/vault.yml
ansible-playbook site.yml --ask-vault-pass
# Or use vault password file:
ansible-playbook site.yml --vault-password-file=~/.vault_pass

# Dynamic inventory (AWS example)
ansible-inventory -i aws_ec2.yml --graph
# aws_ec2.yml:
# plugin: amazon.aws.aws_ec2
# regions: [ap-southeast-1]
# keyed_groups:
#   - key: tags.Environment
#     prefix: env
```

### IaC Testing

```bash
# Terraform security scanning
tfsec .                    # static analysis for security issues
checkov -d .               # policy-as-code (CIS, SOC2, etc.)
terraform validate         # syntax + provider validation
terraform plan -out=plan.tfplan
terraform show -json plan.tfplan | jq  # machine-readable plan

# Ansible linting
ansible-lint playbooks/    # best practices
yamllint .                 # YAML syntax
# Molecule (role testing)
molecule init scenario -r nginx
molecule test              # create → converge → verify → destroy
```

### Declarative vs Imperative

```
Terraform (Declarative):
  "I want 3 web servers" → figures out what to create/destroy
  + Drift detection, state-based, idempotent by design
  - State file management, import pain, provider bugs

Ansible (Imperative/Procedural):
  "Run these steps in order" → executes tasks sequentially
  + Agentless (SSH), good for config management, ad-hoc commands
  - Idempotency requires discipline, no drift detection

Best practice: Terraform for infrastructure provisioning, Ansible for configuration management
  Terraform creates the VM → Ansible configures the software
```


## 5. CI/CD Pipelines

### GitHub Actions

```yaml
# .github/workflows/ci.yml
name: CI/CD Pipeline
on:
  push:
    branches: [main]
  pull_request:
    branches: [main]

concurrency:
  group: ${{ github.workflow }}-${{ github.ref }}
  cancel-in-progress: true

jobs:
  test:
    runs-on: ubuntu-latest
    strategy:
      matrix:
        node-version: [18, 20, 22]
    steps:
      - uses: actions/checkout@v4

      - uses: actions/setup-node@v4
        with:
          node-version: ${{ matrix.node-version }}
          cache: 'npm'

      - run: npm ci
      - run: npm test -- --coverage
      - run: npm run lint

      - uses: actions/upload-artifact@v4
        if: always()
        with:
          name: coverage-${{ matrix.node-version }}
          path: coverage/

  build-and-push:
    needs: test
    if: github.ref == 'refs/heads/main'
    runs-on: ubuntu-latest
    permissions:
      contents: read
      packages: write
      id-token: write  # OIDC for cloud auth
    steps:
      - uses: actions/checkout@v4

      - uses: docker/setup-buildx-action@v3

      - uses: docker/login-action@v3
        with:
          registry: ghcr.io
          username: ${{ github.actor }}
          password: ${{ secrets.GITHUB_TOKEN }}

      - uses: docker/build-push-action@v5
        with:
          context: .
          push: true
          tags: ghcr.io/${{ github.repository }}:${{ github.sha }}
          cache-from: type=gha
          cache-to: type=gha,mode=max

  deploy:
    needs: build-and-push
    runs-on: ubuntu-latest
    environment: production
    steps:
      - uses: aws-actions/configure-aws-credentials@v4
        with:
          role-to-assume: arn:aws:iam::123456789:role/github-deploy
          aws-region: ap-southeast-1
          # Uses OIDC — no static AWS keys needed

      - run: |
          aws ecs update-service \
            --cluster production \
            --service myapp \
            --force-new-deployment
```

Self-hosted runner:
```bash
# On your NAS/server
mkdir actions-runner && cd actions-runner
curl -o actions-runner-linux-x64.tar.gz -L \
  https://github.com/actions/runner/releases/download/v2.311.0/actions-runner-linux-x64-2.311.0.tar.gz
tar xzf actions-runner-linux-x64.tar.gz
./config.sh --url https://github.com/org/repo --token <token>
sudo ./svc.sh install && sudo ./svc.sh start
```

### Pipeline Patterns

```
Trunk-Based Development:
  main ← short-lived feature branches (< 1 day)
  Every merge triggers: test → build → deploy staging → smoke test → deploy prod

Feature Flags (decouple deploy from release):
  if (featureFlags.isEnabled('new-checkout')) { ... }
  Tools: LaunchDarkly, Unleash, Flagsmith, simple env vars

Blue-Green Deployment:
  ┌─────────┐     ┌─────────┐
  │ Blue    │     │ Green   │
  │ (live)  │     │ (new)   │
  └────┬────┘     └────┬────┘
       │               │
  ┌────┴───────────────┴────┐
  │    Load Balancer         │  ← switch traffic atomically
  └─────────────────────────┘

Canary Deployment:
  Route 5% traffic to new version → monitor → increase to 25% → 50% → 100%
  Rollback if error rate > threshold

Rolling Update (K8s default):
  maxSurge: 25%       # extra pods during update
  maxUnavailable: 25%  # max pods down during update
```

### Secret Management in CI

```yaml
# External Secrets Operator (K8s ← Vault/AWS SM)
apiVersion: external-secrets.io/v1beta1
kind: ExternalSecret
metadata:
  name: app-secrets
spec:
  refreshInterval: 1h
  secretStoreRef:
    name: vault-backend
    kind: ClusterSecretStore
  target:
    name: app-secrets
    creationPolicy: Owner
  data:
    - secretKey: DB_PASSWORD
      remoteRef:
        key: secret/data/myapp
        property: db_password

---
# Sealed Secrets (encrypt secrets in git)
# Install kubeseal CLI
kubeseal --format=yaml < secret.yaml > sealed-secret.yaml
# Only the cluster's controller can decrypt
```

```bash
# SOPS (Secrets OPerationS) with age encryption
# Encrypt
sops --encrypt --age $(cat ~/.sops/age-key.pub) secrets.yaml > secrets.enc.yaml
# Decrypt
sops --decrypt secrets.enc.yaml
# Edit in-place
sops secrets.enc.yaml

# .sops.yaml (per-directory rules)
creation_rules:
  - path_regex: .*\.enc\.yaml$
    age: age1xxxxxxxxxx
```


## 6. Monitoring & Observability

### Three Pillars

```
Metrics: Numeric time-series data (CPU%, request latency, error rate)
  → Prometheus, Datadog, CloudWatch
  Cardinality warning: labels × values = series. High cardinality kills Prometheus.

Logs: Discrete events with context (structured JSON preferred)
  → Loki, ELK, CloudWatch Logs
  Always use structured logging: {"level":"error","msg":"failed","user_id":"123","err":"timeout"}

Traces: Request flow across services (spans with parent-child relationships)
  → Jaeger, Zipkin, Tempo, Datadog APM
  Propagate trace context: W3C traceparent header or B3 headers
```

### Prometheus

```yaml
# prometheus.yml
global:
  scrape_interval: 15s
  evaluation_interval: 15s

rule_files:
  - "alerts/*.yml"
  - "recording/*.yml"

scrape_configs:
  - job_name: 'node'
    static_configs:
      - targets: ['node1:9100', 'node2:9100']

  - job_name: 'kubernetes-pods'
    kubernetes_sd_configs:
      - role: pod
    relabel_configs:
      - source_labels: [__meta_kubernetes_pod_annotation_prometheus_io_scrape]
        action: keep
        regex: true
      - source_labels: [__meta_kubernetes_pod_annotation_prometheus_io_path]
        action: replace
        target_label: __metrics_path__
        regex: (.+)
```

PromQL essentials:
```promql
# Request rate (per second, 5m window)
rate(http_requests_total{job="api"}[5m])

# 99th percentile latency
histogram_quantile(0.99, rate(http_request_duration_seconds_bucket[5m]))

# Error rate percentage
sum(rate(http_requests_total{status=~"5.."}[5m]))
/ sum(rate(http_requests_total[5m])) * 100

# CPU usage per container
sum(rate(container_cpu_usage_seconds_total{namespace="production"}[5m])) by (pod)

# Memory usage percentage
(node_memory_MemTotal_bytes - node_memory_MemAvailable_bytes)
/ node_memory_MemTotal_bytes * 100

# Disk I/O (bytes/sec)
rate(node_disk_read_bytes_total{device="sda"}[5m])

# Prediction: disk full in N hours (linear extrapolation)
predict_linear(node_filesystem_free_bytes{mountpoint="/"}[6h], 24*3600) < 0

# Recording rule (pre-compute expensive queries)
# recording_rules.yml
groups:
  - name: api_metrics
    interval: 30s
    rules:
      - record: job:http_requests:rate5m
        expr: sum(rate(http_requests_total[5m])) by (job)
      - record: job:http_latency:p99
        expr: histogram_quantile(0.99, sum(rate(http_request_duration_seconds_bucket[5m])) by (le, job))
```

Alert rules:
```yaml
groups:
  - name: critical
    rules:
      - alert: HighErrorRate
        expr: sum(rate(http_requests_total{status=~"5.."}[5m])) / sum(rate(http_requests_total[5m])) > 0.05
        for: 5m
        labels:
          severity: critical
        annotations:
          summary: "High error rate ({{ $value | humanizePercentage }})"
          runbook: "https://wiki.internal/runbooks/high-error-rate"

      - alert: DiskSpaceLow
        expr: (node_filesystem_avail_bytes / node_filesystem_size_bytes) * 100 < 10
        for: 15m
        labels:
          severity: warning
        annotations:
          summary: "Disk space below 10% on {{ $labels.instance }}"
```

Long-term storage:
```
Thanos: Sidecar uploads blocks to object storage (S3/GCS/MinIO)
  Query: Thanos Query → deduplicates from multiple Prometheus + object storage
  Compactor: Downsamples old data (5m, 1h resolutions)
  Retention: raw=30d, 5m=180d, 1h=forever

Cortex/Mimir: Multi-tenant, horizontally scalable Prometheus
  Remote write from Prometheus → Cortex ingesters → long-term storage
```

### Loki + Grafana

```yaml
# Promtail config (log agent → Loki)
server:
  http_listen_port: 9080
positions:
  filename: /tmp/positions.yaml
clients:
  - url: http://loki:3100/loki/api/v1/push
scrape_configs:
  - job_name: containers
    docker_sd_configs:
      - host: unix:///var/run/docker.sock
        refresh_interval: 5s
    relabel_configs:
      - source_labels: ['__meta_docker_container_name']
        regex: '/(.*)'
        target_label: 'container'
```

LogQL:
```logql
# Filter logs by label and content
{namespace="production", app="api"} |= "error" | json | status >= 500

# Count errors per minute
sum(count_over_time({app="api"} |= "error" [1m])) by (container)

# Extract and aggregate from structured logs
{app="api"} | json | unwrap duration | avg_over_time(duration[5m]) by (endpoint)

# Pattern matching
{app="api"} | pattern `<ip> - - [<timestamp>] "<method> <path> <_>" <status> <size>` | status = "500"
```

### OpenTelemetry

```javascript
// Node.js auto-instrumentation
const { NodeSDK } = require('@opentelemetry/sdk-node');
const { getNodeAutoInstrumentations } = require('@opentelemetry/auto-instrumentations-node');
const { OTLPTraceExporter } = require('@opentelemetry/exporter-trace-otlp-http');
const { OTLPMetricExporter } = require('@opentelemetry/exporter-metrics-otlp-http');

const sdk = new NodeSDK({
  traceExporter: new OTLPTraceExporter({ url: 'http://otel-collector:4318/v1/traces' }),
  metricReader: new PeriodicExportingMetricReader({
    exporter: new OTLPMetricExporter({ url: 'http://otel-collector:4318/v1/metrics' }),
  }),
  instrumentations: [getNodeAutoInstrumentations()],
  serviceName: 'my-api',
});
sdk.start();
```

```yaml
# OTel Collector config
receivers:
  otlp:
    protocols:
      grpc: { endpoint: "0.0.0.0:4317" }
      http: { endpoint: "0.0.0.0:4318" }

processors:
  batch:
    timeout: 5s
    send_batch_size: 1000
  tail_sampling:
    policies:
      - name: error-sampling
        type: status_code
        status_code: { status_codes: [ERROR] }  # keep all errors
      - name: slow-sampling
        type: latency
        latency: { threshold_ms: 1000 }  # keep slow requests

exporters:
  otlp:
    endpoint: "tempo:4317"
  prometheus:
    endpoint: "0.0.0.0:8889"
  loki:
    endpoint: "http://loki:3100/loki/api/v1/push"

service:
  pipelines:
    traces:
      receivers: [otlp]
      processors: [batch, tail_sampling]
      exporters: [otlp]
    metrics:
      receivers: [otlp]
      processors: [batch]
      exporters: [prometheus]
```

### SLOs / SLIs / Error Budgets

```
SLI (Service Level Indicator): Measured metric
  e.g., "proportion of requests served within 200ms"

SLO (Service Level Objective): Target for an SLI
  e.g., "99.9% of requests within 200ms over 30 days"

Error Budget = 1 - SLO = 0.1% = 43.2 minutes/month of allowed downtime

  Availability   Downtime/month   Downtime/year
  99%            7.3 hours        3.65 days
  99.9%          43.8 minutes     8.77 hours
  99.95%         21.9 minutes     4.38 hours
  99.99%         4.38 minutes     52.6 minutes
  99.999%        26.3 seconds     5.26 minutes

Burn rate alert:
  Fast burn (2%/hour):  alert if 14.4x error budget consumed in 1h
  Slow burn (5%/day):   alert if 6x error budget consumed in 6h
```


## 7. Storage Systems

### RAID

```
RAID 0: Stripe. No redundancy. N× capacity, N× speed.
RAID 1: Mirror. 50% capacity. Read N×, write 1×. Survives N-1 disk failures.
RAID 5: Stripe + 1 parity. (N-1)× capacity. Survives 1 disk failure.
        Write penalty: read-modify-write (RAID5 write hole without BBU).
RAID 6: Stripe + 2 parity. (N-2)× capacity. Survives 2 disk failures.
        Recommended for drives > 2TB (rebuild time is long, URE risk).
RAID 10: Mirror + stripe. 50% capacity. Survives 1 per mirror pair.
         Best for databases (random I/O).

Rebuild time estimate:
  T_rebuild = disk_capacity / (rebuild_speed × (1 - IO_load_fraction))
  Example: 8TB disk, 100MB/s rebuild, 50% load:
  T = 8,000,000MB / (100 × 0.5) = 160,000s ≈ 44 hours

URE (Unrecoverable Read Error) risk during rebuild:
  P(URE) = 1 - (1 - URE_rate)^bytes_read
  Consumer disk (10^14): 1 URE per 12.5TB read
  RAID 5 with 4×8TB: reading ~24TB during rebuild → P(URE) ≈ 86%!
  → Use RAID 6 for large consumer drives
```

### ZFS

```bash
# Pool creation
zpool create -f -o ashift=12 -O compression=lz4 -O atime=off \
  -O xattr=sa -O acltype=posixacl \
  tank mirror /dev/sda /dev/sdb mirror /dev/sdc /dev/sdd
# Result: 2-way mirrors striped (like RAID 10)

# Add SLOG (ZIL) for sync write performance
zpool add tank log mirror /dev/nvme0n1p1 /dev/nvme1n1p1
# Add L2ARC (read cache) — only useful if ARC is full
zpool add tank cache /dev/nvme0n1p2

# Dataset hierarchy
zfs create tank/data
zfs create -o recordsize=16K tank/data/postgres  # small records for DB
zfs create -o recordsize=1M tank/data/media      # large records for video
zfs create -o compression=zstd-3 tank/data/backups

# Snapshots
zfs snapshot tank/data@daily-$(date +%Y%m%d)
zfs list -t snapshot
zfs rollback tank/data@daily-20260327

# Send/receive (replication)
# Initial full send
zfs send tank/data@snap1 | ssh backup-server zfs recv backup/data
# Incremental send
zfs send -i tank/data@snap1 tank/data@snap2 | ssh backup-server zfs recv backup/data

# Scrub (verify data integrity, run monthly)
zpool scrub tank
zpool status tank  # check scrub progress

# Key tuning
# ARC (Adaptive Replacement Cache): uses RAM, default = 50% of RAM
echo "options zfs zfs_arc_max=8589934592" > /etc/modprobe.d/zfs.conf  # 8GB

# Dedup: DON'T unless you have 5GB RAM per TB of data + ECC RAM
# Check dedup ratio before enabling:
zdb -S tank  # simulated dedup ratio
```

ZFS architecture:
```
ARC (RAM)  → L2ARC (SSD, read cache)
    ↕
ZIL (RAM)  → SLOG (SSD, sync write log)
    ↕
vdevs: mirror / raidz1 / raidz2 / raidz3
    ↕
Physical disks (ashift=12 for 4K sectors, ashift=13 for some NVMe)

Key rule: NEVER add a single disk to a pool expecting redundancy
  Each vdev is independent; pool survives only if ALL vdevs survive
  zpool add tank /dev/sde  ← DANGEROUS: creates single-disk vdev (no redundancy)
  zpool add tank mirror /dev/sde /dev/sdf  ← CORRECT
```

### NAS Platforms

```
Synology DSM:
  + Polished GUI, Docker support, Hyper Backup, Active Backup
  + Surveillance Station, Drive (Dropbox replacement)
  - Proprietary, limited hardware flexibility
  - Btrfs (good) or ext4 (no snapshots)
  Best for: Home/SMB, Docker hosting, media, backup

TrueNAS SCALE (Linux):
  + ZFS native, Apps (Kubernetes-based), VMs, iSCSI
  + Open source, runs on any hardware
  - Apps ecosystem less polished than Synology
  - ZFS RAM hunger (1GB per TB rule of thumb)
  Best for: Data integrity focused, large storage, homelab

TrueNAS CORE (FreeBSD):
  + Mature ZFS, jails, bhyve VMs
  - Being deprecated in favor of SCALE
  - No Docker (jails only)
```

### Distributed Storage

```
Ceph architecture:
  ┌─────────┐  ┌─────────┐  ┌─────────┐
  │   MON   │  │   MON   │  │   MON   │  Monitors (Paxos, cluster map)
  └─────────┘  └─────────┘  └─────────┘
  ┌─────────┐  ┌─────────┐  ┌─────────┐
  │   MGR   │  │   MDS   │  │   RGW   │  Manager / Metadata / RADOS GW
  └─────────┘  └─────────┘  └─────────┘
  ┌─────────────────────────────────────┐
  │  OSD  │  OSD  │  OSD  │  OSD  │ ...│  Object Storage Daemons (1 per disk)
  └─────────────────────────────────────┘

CRUSH algorithm: deterministic pseudo-random placement
  No central lookup table — any client can compute object location
  Failure domains: host, rack, row, datacenter

Minimum: 3 nodes, 3 MONs, 1 OSD per disk
Pool types: replicated (3× default) or erasure-coded (k+m, like RAID 5/6)
Access: RBD (block), CephFS (file), RGW (S3/Swift object)
```

### Disk Performance Metrics

```bash
# fio benchmarking
# Sequential read (throughput)
fio --name=seq-read --rw=read --bs=1M --size=1G --numjobs=4 --runtime=30

# Random read (IOPS)
fio --name=rand-read --rw=randread --bs=4k --size=1G --numjobs=4 \
    --iodepth=32 --runtime=30 --ioengine=libaio --direct=1

# Random write (IOPS)
fio --name=rand-write --rw=randwrite --bs=4k --size=1G --numjobs=4 \
    --iodepth=32 --runtime=30 --ioengine=libaio --direct=1 --fsync=1

# Key metrics:
# IOPS: ops/sec (4K random: HDD ~150, SATA SSD ~50K, NVMe ~500K)
# Throughput: MB/s (sequential: HDD ~200, SATA SSD ~550, NVMe ~3500)
# Latency: avg/p99 (HDD ~10ms, SSD ~0.1ms, NVMe ~0.02ms)
# Queue depth: how many concurrent I/O requests (NVMe supports 64K queues)
```


## 8. DNS Infrastructure

### Architecture

```
┌───────────────────────────────────────────────┐
│ Client query: app.example.com                  │
│   ↓                                           │
│ Local resolver (Pi-hole/AdGuard)              │
│   ↓ (if not cached/blocked)                   │
│ Recursive resolver (Unbound)                   │
│   ↓ (walks the DNS tree)                      │
│ Root → .com TLD → example.com authoritative   │
│   ↓                                           │
│ Authoritative answer: 10.0.1.50              │
└───────────────────────────────────────────────┘
```

### Pi-hole + Unbound (home lab gold standard)

```bash
# Pi-hole (ad blocking + DNS sinkhole)
curl -sSL https://install.pi-hole.net | bash
# Or Docker:
docker run -d --name pihole \
  -p 53:53/tcp -p 53:53/udp -p 80:80 \
  -e TZ='Asia/Hong_Kong' \
  -e WEBPASSWORD='secure-password' \
  -v pihole_data:/etc/pihole \
  -v dnsmasq_data:/etc/dnsmasq.d \
  --dns=127.0.0.1 --dns=1.1.1.1 \
  pihole/pihole:latest

# Unbound (recursive resolver, no upstream needed)
# /etc/unbound/unbound.conf
server:
    interface: 0.0.0.0
    port: 5335
    do-ip6: no
    prefer-ip6: no
    access-control: 10.0.0.0/8 allow
    access-control: 172.16.0.0/12 allow
    access-control: 192.168.0.0/16 allow

    # Performance
    num-threads: 4
    msg-cache-size: 128m
    rrset-cache-size: 256m
    cache-min-ttl: 3600
    cache-max-ttl: 86400
    prefetch: yes
    prefetch-key: yes

    # Privacy
    hide-identity: yes
    hide-version: yes
    qname-minimisation: yes
    aggressive-nsec: yes

    # DNSSEC
    auto-trust-anchor-file: "/var/lib/unbound/root.key"

    # Local zones (internal DNS)
    local-zone: "home.lab." static
    local-data: "nas.home.lab. A 192.168.1.10"
    local-data: "proxmox.home.lab. A 192.168.1.11"

# Pi-hole → Unbound: set upstream DNS to 127.0.0.1#5335
```

### DNSSEC

```bash
# Generate keys
dnssec-keygen -a ECDSAP256SHA256 -n ZONE example.com       # ZSK
dnssec-keygen -a ECDSAP256SHA256 -n ZONE -f KSK example.com # KSK

# Sign zone
dnssec-signzone -A -3 $(head -c 1000 /dev/random | sha1sum | cut -b 1-16) \
  -N INCREMENT -o example.com -t example.com.zone

# Key rotation schedule:
#   ZSK: every 3 months (smaller key, more frequent)
#   KSK: every 1-2 years (publish DS record to parent)
#   Algorithm: ECDSAP256SHA256 recommended (RFC 8624)
```

### Split-Horizon DNS

```
Internal query (10.0.0.0/8):
  app.company.com → 10.0.1.50 (internal IP)

External query:
  app.company.com → 203.0.113.50 (public IP)

Implementation:
  BIND views, PowerDNS Lua records, or separate resolvers per network
```

### Service Discovery

```
Consul DNS: service.consul → healthy instances
  dig @consul-server app.service.consul SRV

CoreDNS (Kubernetes):
  pod-name.namespace.svc.cluster.local → Pod IP
  service-name.namespace.svc.cluster.local → ClusterIP
  Configured via Corefile, supports plugins

Tailscale MagicDNS:
  hostname.tailnet-name.ts.net → Tailscale IP
  Auto-registered, zero config
```


## 9. Load Balancing & Reverse Proxy

### HAProxy

```
# /etc/haproxy/haproxy.cfg
global
    maxconn 50000
    log /dev/log local0
    stats socket /run/haproxy/admin.sock mode 660 level admin
    ssl-default-bind-ciphers ECDHE-ECDSA-AES128-GCM-SHA256:ECDHE-RSA-AES128-GCM-SHA256
    ssl-default-bind-options ssl-min-ver TLSv1.2

defaults
    mode http
    log global
    option httplog
    option dontlognull
    timeout connect 5s
    timeout client 30s
    timeout server 30s
    timeout http-keep-alive 10s
    retries 3
    option redispatch
    default-server inter 3s fall 3 rise 2

frontend https_front
    bind *:443 ssl crt /etc/haproxy/certs/ alpn h2,http/1.1
    bind *:80
    http-request redirect scheme https unless { ssl_fc }

    # ACL-based routing
    acl is_api path_beg /api
    acl is_ws  hdr(Upgrade) -i WebSocket
    acl is_static path_end .js .css .png .jpg .svg

    use_backend api_servers if is_api
    use_backend ws_servers if is_ws
    use_backend static_servers if is_static
    default_backend web_servers

    # Rate limiting with stick tables
    stick-table type ip size 100k expire 30s store http_req_rate(10s)
    http-request track-sc0 src
    http-request deny deny_status 429 if { sc_http_req_rate(0) gt 100 }

backend web_servers
    balance roundrobin
    option httpchk GET /health
    http-check expect status 200
    server web1 10.0.1.10:3000 check weight 100
    server web2 10.0.1.11:3000 check weight 100
    server web3 10.0.1.12:3000 check weight 100 backup

backend api_servers
    balance leastconn
    option httpchk GET /api/health
    cookie SERVERID insert indirect nocache
    server api1 10.0.2.10:8080 check cookie s1
    server api2 10.0.2.11:8080 check cookie s2

listen stats
    bind *:8404
    stats enable
    stats uri /stats
    stats refresh 10s
    stats admin if TRUE
```

### Nginx

```nginx
# /etc/nginx/nginx.conf
worker_processes auto;
worker_rlimit_nofile 65535;

events {
    worker_connections 16384;
    multi_accept on;
    use epoll;
}

http {
    # Performance
    sendfile on;
    tcp_nopush on;
    tcp_nodelay on;
    keepalive_timeout 65;
    keepalive_requests 1000;

    # Caching
    proxy_cache_path /var/cache/nginx levels=1:2 keys_zone=app_cache:10m
                     max_size=10g inactive=60m use_temp_path=off;

    # Rate limiting
    limit_req_zone $binary_remote_addr zone=api:10m rate=10r/s;
    limit_conn_zone $binary_remote_addr zone=addr:10m;

    # Upstream with health checks
    upstream backend {
        least_conn;
        server 10.0.1.10:3000 weight=5 max_fails=3 fail_timeout=30s;
        server 10.0.1.11:3000 weight=5 max_fails=3 fail_timeout=30s;
        server 10.0.1.12:3000 backup;
        keepalive 32;
    }

    server {
        listen 443 ssl http2;
        server_name app.example.com;

        ssl_certificate /etc/letsencrypt/live/app.example.com/fullchain.pem;
        ssl_certificate_key /etc/letsencrypt/live/app.example.com/privkey.pem;
        ssl_protocols TLSv1.2 TLSv1.3;
        ssl_prefer_server_ciphers off;
        ssl_session_cache shared:SSL:10m;
        ssl_session_timeout 1d;
        ssl_session_tickets off;

        # Security headers
        add_header Strict-Transport-Security "max-age=63072000; includeSubDomains; preload";
        add_header X-Frame-Options DENY;
        add_header X-Content-Type-Options nosniff;

        # Static files with caching
        location /static/ {
            alias /var/www/static/;
            expires 1y;
            add_header Cache-Control "public, immutable";
        }

        # API with rate limiting
        location /api/ {
            limit_req zone=api burst=20 nodelay;
            proxy_pass http://backend;
            proxy_http_version 1.1;
            proxy_set_header Connection "";
            proxy_set_header Host $host;
            proxy_set_header X-Real-IP $remote_addr;
            proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
            proxy_set_header X-Forwarded-Proto $scheme;

            # Response caching
            proxy_cache app_cache;
            proxy_cache_valid 200 10m;
            proxy_cache_use_stale error timeout updating;
            add_header X-Cache-Status $upstream_cache_status;
        }

        # WebSocket
        location /ws {
            proxy_pass http://backend;
            proxy_http_version 1.1;
            proxy_set_header Upgrade $http_upgrade;
            proxy_set_header Connection "upgrade";
            proxy_read_timeout 3600s;
        }
    }
}
```

### Traefik (Docker/K8s native)

```yaml
# docker-compose.yml
services:
  traefik:
    image: traefik:v3
    command:
      - --providers.docker=true
      - --providers.docker.exposedbydefault=false
      - --entrypoints.web.address=:80
      - --entrypoints.websecure.address=:443
      - --certificatesresolvers.letsencrypt.acme.email=admin@example.com
      - --certificatesresolvers.letsencrypt.acme.storage=/acme/acme.json
      - --certificatesresolvers.letsencrypt.acme.dnschallenge.provider=cloudflare
      - --api.dashboard=true
    ports:
      - "80:80"
      - "443:443"
    volumes:
      - /var/run/docker.sock:/var/run/docker.sock:ro
      - acme_data:/acme
    environment:
      - CF_API_EMAIL=admin@example.com
      - CF_DNS_API_TOKEN=xxxx

  app:
    image: myapp:latest
    labels:
      - traefik.enable=true
      - traefik.http.routers.app.rule=Host(`app.example.com`)
      - traefik.http.routers.app.tls.certresolver=letsencrypt
      - traefik.http.routers.app.middlewares=rate-limit,headers
      - traefik.http.middlewares.rate-limit.ratelimit.average=100
      - traefik.http.middlewares.rate-limit.ratelimit.burst=50
      - traefik.http.middlewares.headers.headers.stsSeconds=31536000
```

### Load Balancing Algorithms

```
Round Robin: Equal distribution. Simple. No awareness of server load.
Weighted Round Robin: Distribute by server capacity weights.
Least Connections: Route to server with fewest active connections.
  Best for: variable-length requests (APIs, WebSocket)
IP Hash: Same client IP → same server. Session affinity without cookies.
  Problem: uneven distribution behind NAT
Consistent Hashing: Minimal redistribution when servers added/removed.
  ring_hash with virtual nodes (150+ vnodes per server)
Random with Two Choices (P2C): Pick 2 random servers, route to less loaded.
  Surprisingly effective, used by Envoy/gRPC
```

### Keepalived (VRRP HA)

```
# /etc/keepalived/keepalived.conf (master)
vrrp_instance VI_1 {
    state MASTER
    interface eth0
    virtual_router_id 51
    priority 100
    advert_int 1
    authentication {
        auth_type PASS
        auth_pass secretpass
    }
    virtual_ipaddress {
        192.168.1.100/24
    }
    track_script {
        chk_haproxy
    }
}

vrrp_script chk_haproxy {
    script "killall -0 haproxy"
    interval 2
    weight -20  # reduce priority if haproxy dies
    fall 3
    rise 2
}

# Backup node: same config but state BACKUP, priority 90
# Virtual IP 192.168.1.100 floats between nodes
```


## 10. Network Infrastructure

### VLAN Architecture (Home Lab)

```
VLAN Layout:
  VLAN 1   (native)  — Management (switches, APs, IPMI)  10.0.1.0/24
  VLAN 10  (trusted) — Personal devices, workstations     10.0.10.0/24
  VLAN 20  (servers) — NAS, Proxmox, Docker hosts         10.0.20.0/24
  VLAN 30  (IoT)     — Smart home devices, cameras         10.0.30.0/24
  VLAN 40  (guest)   — Guest WiFi, isolated                10.0.40.0/24
  VLAN 50  (DMZ)     — Public-facing services              10.0.50.0/24

Inter-VLAN firewall rules:
  Trusted → Servers:  ALLOW (management)
  Trusted → IoT:     ALLOW established, DENY new from IoT
  IoT → Internet:    ALLOW (restricted: DNS, NTP, MQTT only)
  IoT → Servers:     DENY (except MQTT broker on 10.0.20.x:1883)
  Guest → Internet:  ALLOW
  Guest → ALL:       DENY
  DMZ → Internet:    ALLOW
  DMZ → Servers:     ALLOW specific ports only
```

### Firewall (nftables)

```bash
# /etc/nftables.conf
table inet filter {
    chain input {
        type filter hook input priority 0; policy drop;

        # Established/related
        ct state established,related accept
        ct state invalid drop

        # Loopback
        iif lo accept

        # ICMP (rate limited)
        ip protocol icmp limit rate 5/second accept
        ip6 nexthdr icmpv6 limit rate 5/second accept

        # SSH (from management VLAN only)
        tcp dport 22 ip saddr 10.0.1.0/24 accept

        # HTTP/HTTPS
        tcp dport { 80, 443 } accept

        # DNS (from internal only)
        ip saddr { 10.0.0.0/8, 172.16.0.0/12, 192.168.0.0/16 } \
            udp dport 53 accept

        # Log + drop everything else
        log prefix "DROPPED: " limit rate 5/minute
        drop
    }

    chain forward {
        type filter hook forward priority 0; policy drop;
        ct state established,related accept

        # VLAN routing rules
        iifname "vlan10" oifname "vlan20" accept  # trusted → servers
        iifname "vlan10" oifname "eth0" accept     # trusted → internet
        iifname "vlan30" oifname "eth0" tcp dport { 53, 123, 8883 } accept  # IoT limited
        iifname "vlan40" oifname "eth0" accept     # guest → internet
    }

    chain output {
        type filter hook output priority 0; policy accept;
    }
}
```

### WireGuard

```bash
# Generate keys
wg genkey | tee server-private.key | wg pubkey > server-public.key
wg genkey | tee client-private.key | wg pubkey > client-public.key

# /etc/wireguard/wg0.conf (server)
[Interface]
PrivateKey = <server-private-key>
Address = 10.100.0.1/24
ListenPort = 51820
PostUp = iptables -A FORWARD -i wg0 -j ACCEPT; iptables -t nat -A POSTROUTING -o eth0 -j MASQUERADE
PostDown = iptables -D FORWARD -i wg0 -j ACCEPT; iptables -t nat -D POSTROUTING -o eth0 -j MASQUERADE

[Peer]
PublicKey = <client-public-key>
AllowedIPs = 10.100.0.2/32  # only route this IP through tunnel
PersistentKeepalive = 25

# Client config
[Interface]
PrivateKey = <client-private-key>
Address = 10.100.0.2/24
DNS = 10.0.1.53

[Peer]
PublicKey = <server-public-key>
Endpoint = vpn.example.com:51820
AllowedIPs = 0.0.0.0/0  # route ALL traffic (full tunnel)
# Or: AllowedIPs = 10.0.0.0/8  # split tunnel (only internal traffic)
PersistentKeepalive = 25

# Start
wg-quick up wg0
systemctl enable wg-quick@wg0
```

### Tailscale

```bash
# Install + authenticate
curl -fsSL https://tailscale.com/install.sh | sh
tailscale up --advertise-routes=10.0.0.0/8 --accept-dns=false

# Key features:
# - WireGuard underneath, NAT traversal via DERP relays
# - MagicDNS: hostname.tailnet.ts.net
# - ACL-based access control (JSON policy)
# - Exit nodes (route all traffic through a node)
# - Subnet routing (expose entire LAN)
# - Funnel (expose local services to internet)
# - SSH (Tailscale SSH, no keys needed)

# Docker container as subnet router (NAS pattern)
docker run -d --name tailscale \
  --cap-add=NET_ADMIN --cap-add=SYS_MODULE \
  --net=host \
  -v tailscale-state:/var/lib/tailscale \
  -e TS_AUTHKEY=tskey-auth-xxxx \
  -e TS_ROUTES=192.168.1.0/24 \
  -e TS_EXTRA_ARGS=--advertise-exit-node \
  tailscale/tailscale
```

### WiFi Design

```
Channel Planning (5GHz):
  Non-overlapping: 36,40,44,48 | 52,56,60,64 | 149,153,157,161
  DFS channels (52-144): radar detection required, may cause drops
  80MHz channels: 36-48, 52-64, 100-112, 116-128, 149-161
  160MHz: only 2 channels in most regions

AP Placement:
  - 1 AP per 1000-1500 sq ft (open floor)
  - Mount on ceiling, center of coverage area
  - -67 dBm minimum signal for reliable operation
  - 20-25% cell overlap for roaming
  - Reduce power, add APs (don't max power)

Roaming (802.11r/k/v):
  802.11r (Fast BSS Transition): pre-auth to next AP, < 50ms roam
  802.11k (Radio Resource Management): AP tells client about neighbors
  802.11v (BSS Transition Management): AP steers client to better AP

Enterprise: 802.1X / RADIUS
  WPA3-Enterprise → EAP-TLS (certificate-based, most secure)
  WPA2-Enterprise → PEAP-MSCHAPv2 (username/password, common)
  RADIUS server: FreeRADIUS, NPS (Windows)
```

### Structured Cabling

```
Category  Max Speed       Max Length  Use Case
Cat5e     1 Gbps          100m       Legacy, avoid for new
Cat6      1/10 Gbps*      100m/55m   Standard for home/office
Cat6A     10 Gbps         100m       Recommended for new builds
Cat7      10 Gbps         100m       Shielded, overkill for most
Cat8      25/40 Gbps      30m        Data center interconnects

*Cat6 supports 10G only up to 55m

Termination: T568B standard (most common in US/Asia)
  Pin 1: white/orange  Pin 5: white/blue
  Pin 2: orange        Pin 6: green
  Pin 3: white/green   Pin 7: white/brown
  Pin 4: blue          Pin 8: brown

Cable testing: Fluke DSX CableAnalyzer
  Tests: wiremap, length, insertion loss, NEXT, PSNEXT, return loss, propagation delay
  Required for: warranty claims, compliance (TIA-568)

Patch panel: terminate all runs to patch panel in rack
  Punch down with Krone/110 tool, label both ends
  Run from patch panel → switch via short patch cables
```


## 11. Backup & Disaster Recovery

### Strategy

```
RPO (Recovery Point Objective):
  Maximum acceptable data loss measured in time
  RPO = 1 hour → must backup at least hourly
  RPO = 0 → synchronous replication required

RTO (Recovery Time Objective):
  Maximum acceptable downtime
  RTO = 15 min → need hot standby
  RTO = 4 hours → warm standby acceptable
  RTO = 24 hours → cold restore from backup OK

3-2-1-1-0 Rule:
  3 copies of data (original + 2 backups)
  2 different media types (disk + tape/cloud)
  1 offsite copy (different geographic location)
  1 immutable copy (ransomware protection)
  0 errors (verified by regular restore tests)
```

### Restic (Modern Backup Tool)

```bash
# Initialize repository (S3/local/SFTP/B2/rest-server)
restic -r s3:s3.amazonaws.com/mybucket/backups init

# Backup with tags and exclude patterns
restic -r s3:... backup /data \
  --tag daily --tag production \
  --exclude-file=/etc/restic/excludes.txt \
  --exclude-caches \
  --one-file-system

# Snapshots
restic -r s3:... snapshots

# Restore
restic -r s3:... restore latest --target /restore \
  --include "/data/important"

# Prune (retention policy)
restic -r s3:... forget \
  --keep-last 7 \
  --keep-daily 30 \
  --keep-weekly 12 \
  --keep-monthly 24 \
  --keep-yearly 5 \
  --prune

# Verify backup integrity
restic -r s3:... check --read-data

# Key features:
# - Content-addressable deduplication (across all backups)
# - AES-256 encryption (repository password)
# - Supports: local, SFTP, S3, B2, Azure, GCS, rest-server
# - Incremental forever (no full/differential distinction)
```

### Borg Backup

```bash
# Initialize (repokey = encrypted, key in repo)
borg init --encryption=repokey-blake2 /backup/borg-repo

# Backup with compression
borg create --stats --progress \
  --compression zstd,3 \
  --exclude-caches \
  --exclude '*.tmp' \
  /backup/borg-repo::'{hostname}-{now:%Y%m%d-%H%M}' \
  /data /etc /home

# Prune
borg prune --keep-daily=7 --keep-weekly=4 --keep-monthly=12 /backup/borg-repo

# Verify
borg check --verify-data /backup/borg-repo

# Key difference vs Restic:
# Borg: faster for large repos, append-only mode, no native cloud support (needs FUSE/SFTP)
# Restic: native S3/cloud, simpler CLI, slightly slower
```

### Database Backup

```bash
# PostgreSQL
# Logical backup (SQL dump, portable, slow for large DBs)
pg_dump -Fc -Z9 mydb > mydb_$(date +%Y%m%d).dump
# Restore:
pg_restore -d mydb mydb_20260327.dump

# Physical backup + PITR (Point-in-Time Recovery)
# 1. Enable WAL archiving in postgresql.conf:
#    wal_level = replica
#    archive_mode = on
#    archive_command = 'cp %p /backup/wal/%f'
# 2. Base backup:
pg_basebackup -D /backup/base -Ft -Xs -z -P
# 3. Restore to specific time:
#    Copy base backup, set recovery_target_time in recovery.conf

# MongoDB
mongodump --uri="mongodb://localhost:27017" --db=mydb --gzip --archive=backup.gz
# Restore:
mongorestore --uri="mongodb://localhost:27017" --gzip --archive=backup.gz --drop

# MongoDB PITR: enable oplog, use mongodump --oplog
# Restore with --oplogReplay --oplogLimit=<timestamp>
```

### DR Patterns

```
Hot Standby (RTO: minutes):
  Active-passive replication, auto failover
  Example: PostgreSQL streaming replica + Patroni
  Cost: 2× infrastructure

Warm Standby (RTO: hours):
  Periodic replication, manual/semi-auto failover
  Example: Restic backups every hour + documented restore procedure
  Cost: 1.3-1.5× infrastructure

Cold Standby (RTO: days):
  Offline backups, full rebuild required
  Example: Daily backups to S3, terraform to rebuild infra
  Cost: 1.1× infrastructure

Active-Active (RTO: zero):
  Multi-region deployment, traffic split across sites
  Requires: conflict resolution, distributed consensus
  Cost: 2-3× infrastructure + complexity

Pilot Light:
  Minimal core services running (DB replicas), scale up on failover
  Cost: 1.2× infrastructure
```

### Immutable Backups

```bash
# S3 Object Lock (WORM: Write Once Read Many)
aws s3api put-object-lock-configuration \
  --bucket mybucket \
  --object-lock-configuration '{
    "ObjectLockEnabled": "Enabled",
    "Rule": {
      "DefaultRetention": {
        "Mode": "COMPLIANCE",  # even root cannot delete
        "Days": 30
      }
    }
  }'

# Restic with append-only rest-server
rest-server --append-only --path /backup/restic-repos

# Borg append-only mode
borg config /backup/repo append_only 1
# Client can add new archives but cannot delete/prune
# Admin must prune from server side
```


## 12. Home Lab Architecture

### Beginner Lab ($500-1000)

```
┌─────────────────────────────────────┐
│ Router/Firewall (OPNsense on mini PC│
│ or consumer router with VLANs)      │
└───────────┬─────────────────────────┘
            │
┌───────────┴─────────────────────────┐
│ Managed Switch (8-port PoE)         │
│ Netgear GS308T / TP-Link TL-SG108E │
├─────────────────────────────────────┤
│ Synology NAS (DS224+)               │
│  - Docker containers (10+)          │
│  - Surveillance Station             │
│  - Hyper Backup → cloud             │
│  - Tailscale subnet router          │
├─────────────────────────────────────┤
│ WiFi AP (UniFi U6 Lite or similar)  │
└─────────────────────────────────────┘

Services: Pi-hole, Home Assistant, Vaultwarden,
  Uptime Kuma, Portainer, media (Plex/Jellyfin)
```

### Intermediate Lab ($2000-5000)

```
┌─────────────────────────────────────┐
│ OPNsense/pfSense (dedicated mini PC)│
│ Intel N100, 4-port NIC, 8GB RAM     │
└───────────┬─────────────────────────┘
            │
┌───────────┴─────────────────────────┐
│ Managed Switch (16/24-port PoE+)    │
│ UniFi USW-Pro-24-PoE                │
│ VLANs: mgmt/trusted/server/IoT     │
├─────────────┬───────────────────────┤
│             │                       │
│  ┌──────────┴────────┐              │
│  │ Synology NAS      │              │
│  │ DS1621+ (6-bay)   │              │
│  │ 32GB RAM, NVMe    │              │
│  │ - Docker host     │              │
│  │ - Backup target   │              │
│  │ - iSCSI (Proxmox) │              │
│  └───────────────────┘              │
│                                     │
│  ┌───────────────────┐              │
│  │ Proxmox VE        │              │
│  │ Mini PC cluster   │              │
│  │ (3× Beelink SER5) │              │
│  │ 64GB RAM each     │              │
│  │ - K3s cluster     │              │
│  │ - VMs             │              │
│  │ - Ceph storage    │              │
│  └───────────────────┘              │
│                                     │
│  WiFi: 2-3× UniFi U6 Pro           │
│  UPS: CyberPower 1500VA            │
└─────────────────────────────────────┘
```

### Power & UPS Sizing

```
UPS Sizing:
  VA = W / PF (Power Factor, typically 0.6-0.7 for computer loads)

  Equipment        Typical Watts
  NAS (4-bay)      40-80W
  Mini PC          25-65W
  Switch (24-port) 15-30W (+ PoE budget)
  WiFi AP          12-18W (PoE)
  Proxmox host     30-80W idle

  Example: 350W total load
  VA = 350 / 0.6 = 583 VA minimum
  Recommend: 1000-1500 VA (headroom for surges + growth)

  Runtime at 350W with 1500VA UPS (typical 900Wh battery):
  T = (battery_Wh × efficiency) / load_W
  T = (900 × 0.85) / 350 ≈ 2.2 hours

# NUT (Network UPS Tools) monitoring
# /etc/nut/ups.conf
[myups]
    driver = usbhid-ups
    port = auto
    desc = "CyberPower 1500VA"

# /etc/nut/upsmon.conf
MONITOR myups@localhost 1 admin password master
SHUTDOWNCMD "/sbin/shutdown -h +0"
MINSUPPLIES 1
POLLFREQ 5
FINALDELAY 5

# Alert at 50% battery, shutdown at 20%
```

### Self-Hosted Service Stack

```
Essential:
  Reverse proxy:   Traefik / Nginx Proxy Manager / Caddy
  DNS:             Pi-hole + Unbound
  VPN:             Tailscale / WireGuard
  Passwords:       Vaultwarden (Bitwarden compatible)
  Monitoring:      Uptime Kuma + Prometheus + Grafana
  Git:             Gitea / Forgejo
  File sync:       Nextcloud / Syncthing

Productivity:
  Photos:          Immich (Google Photos replacement)
  Documents:       Paperless-ngx
  Bookmarks:       Linkding / Hoarder
  Notes:           Obsidian (local) + Syncthing
  RSS:             Miniflux / FreshRSS

Smart Home:
  Hub:             Home Assistant
  NVR:             Frigate (AI object detection)
  MQTT:            Mosquitto

Media:
  Server:          Jellyfin / Plex
  *arr stack:      Sonarr, Radarr, Prowlarr, qBittorrent

Dev:
  CI/CD:           Gitea Actions / Drone
  Registry:        Harbor / Distribution
  DB admin:        pgAdmin / Mongo Express
```

### Certificate Management

```bash
# Let's Encrypt (public domains)
# Certbot with DNS challenge (wildcard certs, no port 80 needed)
certbot certonly --dns-cloudflare \
  --dns-cloudflare-credentials /root/.cloudflare.ini \
  -d "*.example.com" -d "example.com"

# Auto-renewal: /etc/cron.d/certbot (installed by default)
# 0 */12 * * * root certbot renew --quiet --deploy-hook "systemctl reload nginx"

# Internal CA with step-ca (for .local / internal domains)
step ca init --name="Home Lab CA" --dns="ca.home.lab" --address=":443"
step ca certificate "nas.home.lab" nas.crt nas.key
# Auto-renewal with step-ca ACME server:
step ca provisioner add acme --type ACME
# Then use certbot/Traefik with your internal ACME endpoint

# Dev certificates with mkcert
mkcert -install  # installs local CA in system trust store
mkcert "*.home.lab" home.lab localhost 127.0.0.1 ::1
# Creates: _wildcard.home.lab+3.pem and _wildcard.home.lab+3-key.pem
```


## 13. Cloud Infrastructure

### AWS Core Architecture

```
┌────────────────────────── Region (ap-southeast-1) ──────────────────────┐
│  ┌─────────────────────── VPC (10.0.0.0/16) ──────────────────────────┐ │
│  │                                                                     │ │
│  │  AZ-a                    AZ-b                    AZ-c              │ │
│  │  ┌────────────────┐      ┌────────────────┐      ┌──────────────┐  │ │
│  │  │Public Subnet   │      │Public Subnet   │      │Public Subnet │  │ │
│  │  │10.0.1.0/24     │      │10.0.2.0/24     │      │10.0.3.0/24   │  │ │
│  │  │ NAT GW  ALB    │      │ NAT GW  ALB    │      │ NAT GW       │  │ │
│  │  └────────────────┘      └────────────────┘      └──────────────┘  │ │
│  │  ┌────────────────┐      ┌────────────────┐      ┌──────────────┐  │ │
│  │  │Private Subnet  │      │Private Subnet  │      │Private Sub   │  │ │
│  │  │10.0.11.0/24    │      │10.0.12.0/24    │      │10.0.13.0/24  │  │ │
│  │  │ EC2  ECS Tasks │      │ EC2  ECS Tasks │      │ EC2          │  │ │
│  │  └────────────────┘      └────────────────┘      └──────────────┘  │ │
│  │  ┌────────────────┐      ┌────────────────┐      ┌──────────────┐  │ │
│  │  │Data Subnet     │      │Data Subnet     │      │Data Subnet   │  │ │
│  │  │10.0.21.0/24    │      │10.0.22.0/24    │      │10.0.23.0/24  │  │ │
│  │  │ RDS Primary    │      │ RDS Standby    │      │ ElastiCache  │  │ │
│  │  └────────────────┘      └────────────────┘      └──────────────┘  │ │
│  └─────────────────────────────────────────────────────────────────────┘ │
│                                                                          │
│  Route53 → CloudFront (CDN) → ALB → ECS/EC2                            │
│  S3 (static assets, backups)                                            │
│  IAM (least-privilege policies, OIDC for CI/CD)                         │
└──────────────────────────────────────────────────────────────────────────┘
```

### Cost Optimization

```
# EC2 pricing tiers (from expensive to cheap):
On-Demand    → Full price, no commitment
Reserved     → 30-60% savings, 1-3 year term
Savings Plans → Similar to RI, more flexible
Spot         → 60-90% savings, can be interrupted (2 min warning)

# When to use Spot:
  Batch processing, CI/CD runners, stateless workers, data analysis
  NOT for: databases, stateful apps, critical real-time services

# Right-sizing workflow:
  1. Enable CloudWatch detailed monitoring
  2. Use AWS Compute Optimizer (free recommendations)
  3. Check: avg CPU < 20%? → downsize. Memory < 30%? → downsize.
  4. Consider Graviton (ARM): 20% cheaper, often faster

# Cost monitoring:
  AWS Cost Explorer → daily spend tracking
  AWS Budgets → alert at 80% of monthly budget
  Infracost (IaC) → show cost impact of terraform changes
```

### Cloud-Native Patterns

```
12-Factor App:
  1. Codebase: one repo per service
  2. Dependencies: explicitly declared (package.json, requirements.txt)
  3. Config: environment variables, NOT config files in code
  4. Backing services: treat DB/queue/cache as attached resources
  5. Build/release/run: strict separation
  6. Processes: stateless, share-nothing
  7. Port binding: self-contained, export HTTP
  8. Concurrency: scale out via process model
  9. Disposability: fast startup, graceful shutdown
  10. Dev/prod parity: keep environments as similar as possible
  11. Logs: write to stdout, let platform handle collection
  12. Admin processes: run as one-off tasks (migrations, scripts)

Serverless decision matrix:
  Use Lambda/Cloud Functions when:
    - Execution < 15 minutes
    - Stateless, event-driven
    - Sporadic/unpredictable traffic
    - Cost sensitivity at low scale

  Use containers (ECS/GKE) when:
    - Long-running processes
    - Stateful or need local storage
    - Consistent high traffic
    - Need full control over runtime
```


## 14. Security Infrastructure

### Zero Trust Architecture

```
Traditional: Castle-and-moat (trust inside, block outside)
Zero Trust:  Never trust, always verify, regardless of network location

Principles:
  1. Verify explicitly (authenticate every request)
  2. Least privilege access (JIT, JEA)
  3. Assume breach (minimize blast radius)

Implementation layers:
  Identity:   SSO + MFA + device trust (Authentik, Keycloak)
  Network:    Micro-segmentation (Cilium NetworkPolicy, Tailscale ACL)
  Application: Service mesh mTLS (Istio, Linkerd)
  Data:       Encryption at rest + in transit, DLP
  Endpoint:   Device compliance (MDM, osquery)
  Monitoring: SIEM, anomaly detection, audit logs
```

### Identity & SSO

```yaml
# Authentik (self-hosted identity provider)
# docker-compose.yml
services:
  authentik-server:
    image: ghcr.io/goauthentik/server:latest
    command: server
    environment:
      AUTHENTIK_SECRET_KEY: ${AUTHENTIK_SECRET_KEY}
      AUTHENTIK_REDIS__HOST: redis
      AUTHENTIK_POSTGRESQL__HOST: postgres
      AUTHENTIK_POSTGRESQL__PASSWORD: ${PG_PASS}
    ports:
      - "9000:9000"    # HTTP
      - "9443:9443"    # HTTPS
    volumes:
      - authentik_media:/media
      - authentik_templates:/templates

  authentik-worker:
    image: ghcr.io/goauthentik/server:latest
    command: worker

# Supports: SAML 2.0, OIDC, OAuth2, LDAP, SCIM, RADIUS
# SSO for: Proxmox, Grafana, Gitea, Portainer, any OIDC-capable app
```

SSO protocol comparison:
```
SAML 2.0:
  XML-based, mature, enterprise standard
  Flow: SP → redirect to IdP → authenticate → POST assertion back
  Best for: enterprise apps, legacy systems

OIDC (OpenID Connect):
  JSON/JWT-based, built on OAuth 2.0
  Flow: Client → redirect to IdP → authenticate → return JWT (id_token + access_token)
  Best for: modern web/mobile apps, APIs

OAuth 2.0 (authorization, not authentication):
  Grants: Authorization Code (web), PKCE (SPA/mobile), Client Credentials (M2M)
  NEVER use Implicit grant (deprecated, tokens in URL)
```

### HashiCorp Vault

```bash
# Initialize (generates unseal keys + root token)
vault operator init -key-shares=5 -key-threshold=3
# Unseal (need 3 of 5 keys)
vault operator unseal <key1>
vault operator unseal <key2>
vault operator unseal <key3>

# Auth methods
vault auth enable kubernetes
vault auth enable oidc
vault auth enable approle

# Secret engines
vault secrets enable -path=secret kv-v2
vault kv put secret/myapp db_password="s3cret" api_key="xxx"
vault kv get secret/myapp

# Dynamic secrets (auto-rotating database creds)
vault secrets enable database
vault write database/config/postgres \
  plugin_name=postgresql-database-plugin \
  connection_url="postgresql://{{username}}:{{password}}@db:5432/mydb" \
  allowed_roles="readonly" \
  username="vault" password="vault-password"

vault write database/roles/readonly \
  db_name=postgres \
  creation_statements="CREATE ROLE \"{{name}}\" WITH LOGIN PASSWORD '{{password}}' VALID UNTIL '{{expiration}}'; GRANT SELECT ON ALL TABLES IN SCHEMA public TO \"{{name}}\";" \
  default_ttl="1h" max_ttl="24h"

# Get dynamic credentials (auto-expire after 1h)
vault read database/creds/readonly

# Policy (least privilege)
vault policy write app-policy - <<EOF
path "secret/data/myapp/*" {
  capabilities = ["read"]
}
path "database/creds/readonly" {
  capabilities = ["read"]
}
EOF
```

### Network Security

```bash
# Suricata IDS/IPS
# /etc/suricata/suricata.yaml
af-packet:
  - interface: eth0
    cluster-id: 99
    cluster-type: cluster_flow
    defrag: yes

# Rule example (detect SSH brute force)
alert ssh any any -> $HOME_NET 22 (msg:"SSH brute force attempt";
  flow:to_server,established;
  threshold: type both, track by_src, count 5, seconds 60;
  sid:1000001; rev:1;)

# Enable IPS mode (inline, not just detection)
# af-packet → set copy-mode: ips
# Requires two interfaces (bridge mode)
```

### Audit Logging

```
Requirements:
  - Immutable (append-only, tamper-evident)
  - Centralized (single source of truth)
  - Structured (JSON, parseable)
  - Retained (per compliance: SOC2 = 1 year, PCI = 1 year, HIPAA = 6 years)

What to log:
  - Authentication events (login, logout, failed attempts, MFA)
  - Authorization decisions (access granted/denied)
  - Data access (reads of sensitive data)
  - Configuration changes (infra, security, user management)
  - Admin actions (create/delete users, change permissions)

Architecture:
  Apps → Fluentbit → Loki/Elasticsearch → Grafana/Kibana
  Immutability: S3 Object Lock or append-only Loki buckets

  # Kubernetes audit policy
  apiVersion: audit.k8s.io/v1
  kind: Policy
  rules:
    - level: Metadata
      resources:
        - group: ""
          resources: ["secrets", "configmaps"]
    - level: RequestResponse
      users: ["system:admin"]
    - level: None
      resources:
        - group: ""
          resources: ["events"]
```

### Compliance Quick Reference

```
SOC 2 (Type II):
  Trust principles: Security, Availability, Processing Integrity,
                    Confidentiality, Privacy
  Evidence: 3-12 months of continuous controls
  Key: access reviews, change management, incident response, encryption

ISO 27001:
  ISMS (Information Security Management System)
  Annex A: 93 controls in 4 themes (organizational, people, physical, technological)
  Certification: external audit, 3-year cycle with annual surveillance

PCI-DSS (v4.0):
  Scope: anywhere cardholder data is stored/processed/transmitted
  Key requirements: firewall, encryption, access control, logging, testing
  Scope reduction: tokenization, P2PE, SAQ eligibility
  Self-assessment (SAQ-A) if using hosted payment page (Stripe Elements)

For home lab / small business:
  Focus on: access control, encryption, backup verification, update patching
  Document: incident response plan, backup procedures, access reviews
  Tools: Wazuh (open-source SIEM), osquery (endpoint visibility)
```


## Quick Reference: Tool Selection Matrix

```
Task                      Tool                    Alternative
─────────────────────────────────────────────────────────────
VM management             Proxmox VE              ESXi (enterprise)
Container orchestration   K3s (home lab)          K8s (production)
IaC - Provision           Terraform               Pulumi
IaC - Configure           Ansible                 Salt
CI/CD                     GitHub Actions           GitLab CI
GitOps                    ArgoCD                  Flux
Monitoring                Prometheus + Grafana     Datadog ($$$)
Logging                   Loki + Promtail          ELK stack
Tracing                   Tempo + OTel             Jaeger
Reverse proxy (simple)    Caddy                   Traefik
Reverse proxy (advanced)  HAProxy                 Nginx
DNS (home)                Pi-hole + Unbound        AdGuard Home
VPN                       Tailscale               WireGuard (manual)
Secrets                   Vault                   SOPS + age
Backup                    Restic                  Borg
Storage (FS)              ZFS                     Btrfs
Identity/SSO              Authentik               Keycloak
Certificate               Let's Encrypt            step-ca (internal)
Uptime monitoring         Uptime Kuma              Blackbox Exporter
```
