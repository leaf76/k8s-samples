# Day 02 Docker Basics

This directory materializes the Day 2 Docker and Nginx labs as repo-backed sample files.

## Labs

- `01-practice-site-bind-mount`: static HTML content for a basic `-v` bind-mount flow
- `02-custom-nginx-config`: a website directory plus a custom `default.conf`
- `03-multi-site-demo`: two independent static sites for multiple-container practice

## Suggested flow

1. Start with the bind-mount lab and confirm that file changes appear immediately.
2. Move to the custom-config lab and reload Nginx after editing `default.conf`.
3. Finish with the multi-site lab to compare two containers on different ports.

## Source mapping

- `01-practice-site-bind-mount` comes from the Day 2 Nginx static content and practice-site examples.
- `02-custom-nginx-config` comes from the Day 2 `docker cp` plus config-mount walkthrough.
- `03-multi-site-demo` comes from the Day 2 multi-container Nginx exercise.
