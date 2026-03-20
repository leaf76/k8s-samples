# Publish a Public Nginx Mirror to GHCR

This sample mirrors an upstream `nginx` image into your personal GitHub Container Registry namespace so students can pull from `ghcr.io` instead of Docker Hub.

## Quick outcome

After one successful run, you will have a public image that students can download with:

```bash
docker pull ghcr.io/<your-github-username>/course-nginx:k8s-course-v1
```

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

## Recommended classroom setup

For a classroom distribution flow, use these values:

- `source_tag`: `1.27-alpine`
- `image_name`: `course-nginx`
- `target_tag`: leave blank
- `alias_tag`: `k8s-course-v1`

That will publish:

- `ghcr.io/<your-github-username>/course-nginx:1.27-alpine`
- `ghcr.io/<your-github-username>/course-nginx:k8s-course-v1`

## Recommended inputs

- `source_tag`: Use a fixed upstream tag such as `1.27-alpine` instead of `latest`.
- `image_name`: Keep the default `course-nginx` unless you need multiple images.
- `target_tag`: Leave blank to reuse `source_tag`, or set a course-specific tag such as `2026-spring`.
- `alias_tag`: Optional convenience tag such as `k8s-course-v1`.

## GitHub Actions usage

1. Open your repository on GitHub.
2. Go to `Actions`.
3. Select `Publish Nginx Image to GHCR`.
4. Click `Run workflow`.
5. Fill the inputs:
   - `source_tag`: the upstream nginx tag you want to mirror
   - `image_name`: the GHCR image name without owner
   - `target_tag`: optional GHCR tag; leave blank to reuse `source_tag`
   - `alias_tag`: optional extra classroom tag
6. Run the workflow and wait for the job to finish.
7. Open the workflow summary to copy the final image name and tags.

## First publish checklist

1. Run the workflow once.
2. Open your GitHub profile or organization package page.
3. Open the newly created container package.
4. Change visibility from `Private` to `Public`.
5. Test one anonymous `docker pull` before sharing it with students.

## Student pull command

After you make the package public, students can pull it without logging in:

```bash
docker pull ghcr.io/<your-github-username>/course-nginx:<tag>
```

For stable classroom instructions, share a fixed tag instead of `latest`.

Example:

```bash
docker pull ghcr.io/<your-github-username>/course-nginx:k8s-course-v1
docker run --rm -p 8080:80 ghcr.io/<your-github-username>/course-nginx:k8s-course-v1
```

Then open `http://localhost:8080`.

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

## Local push flow

If you want to publish from your own machine instead of GitHub Actions:

```bash
echo "<your-github-token>" | docker login ghcr.io -u <your-github-username> --password-stdin

SOURCE_TAG=1.27-alpine \
TARGET_IMAGE=ghcr.io/<your-github-username>/course-nginx \
TARGET_TAG=1.27-alpine \
ALIAS_TAG=k8s-course-v1 \
PUSH_IMAGE=1 \
./scripts/publish-nginx-to-ghcr.sh
```

Use a GitHub token with package write permission. Do not put the token in this repository.
