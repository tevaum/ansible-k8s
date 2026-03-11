# tevaum/ansible-k8s

Docker image for running Ansible playbooks that manage Kubernetes clusters. Built for CI/CD pipelines.

## What's included

- **Ansible** — with `kubernetes.core`, `community.general`, and `ansible.posix` collections
- **Helm** — for deploying Helm charts via `kubernetes.core.helm`
- **Python kubernetes client** — used by `kubernetes.core.k8s` and related modules

## Usage

```bash
docker run --rm \
  -v ~/.kube:/root/.kube \
  -v $(pwd):/work -w /work \
  tevaum/ansible-k8s:latest \
  ansible-playbook site.yml
```

## Versions

See [`requirements.txt`](requirements.txt) for Python packages and [`requirements.yml`](requirements.yml) for Ansible collections.
