# K8s File Operations Lab

This lab materializes the Day 1 `touch`, `cp`, `mv`, and `rm` exercises around a small Kubernetes-style project tree.

## Suggested commands

```bash
cd workshop/my-k8s-project
ls -la deployments
cp deployments/nginx.yaml deployments/nginx.yaml.bak
cp deployments/*.yaml configs/
mv deployments/nginx.yaml.bak configs/nginx-old.yaml
rm configs/nginx-old.yaml
```

## Files

- `deployments/*.yaml`: placeholder deployment manifests
- `services/nginx-svc.yaml`: simple service example
- `configs/app.conf`: app configuration for copy and move drills
