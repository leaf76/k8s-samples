# Publish a Public Nginx Mirror to GHCR

This sample mirrors an upstream `nginx` image into your personal GitHub Container Registry namespace so students can pull from `ghcr.io` instead of Docker Hub.

## What it publishes

- Source image: `nginx:<source_tag>`
- Target image: `ghcr.io/<your-github-username>/<image_name>:<target_tag>`
- Optional extra alias tag, for example `k8s-course-v1`

The workflow uses the repository `GITHUB_TOKEN`, so you do not need to create a personal access token just to publish from Actions.

## First-time setup

1. Initialize a git repository in this directory if you have not done that yet.
2. Push it to the GitHub account that will own the package.
3. Open the `Actions` tab in GitHub.
4. Run the `Publish Nginx Image to GHCR` workflow.
5. After the first successful push, open the package page under your GitHub profile and change the package visibility to `Public`.

GitHub Container Registry packages are private by default on first publish.

## Recommended inputs

- `source_tag`: Use a fixed upstream tag such as `1.27-alpine` instead of `latest`.
- `image_name`: Keep the default `course-nginx` unless you need multiple images.
- `target_tag`: Leave blank to reuse `source_tag`, or set a course-specific tag such as `2026-spring`.
- `alias_tag`: Optional convenience tag such as `k8s-course-v1`.

## Student pull command

After you make the package public, students can pull it without logging in:

```bash
docker pull ghcr.io/<your-github-username>/course-nginx:<tag>
```

For stable classroom instructions, share a fixed tag instead of `latest`.

## Local dry-run

If you want to test the mirror flow locally without pushing, run:

```bash
SOURCE_TAG=alpine \
TARGET_IMAGE=ghcr.io/<your-github-username>/course-nginx \
TARGET_TAG=test-local \
PUSH_IMAGE=0 \
./scripts/publish-nginx-to-ghcr.sh
```

This will pull and retag the image locally but skip the push step.
