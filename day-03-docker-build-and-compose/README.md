# Day 03 Docker Build and Compose

This day restores the original volume, Dockerfile, and Compose teaching flow with source-mapped labs.

## Dual-track index

| Sample hour | Course hour | Source reference | Labs |
| --- | --- | --- | --- |
| `day3-hour1` | `Hour 8` | [day3-hour1.md](source-reference/day3-hour1.md) | [01-volume-mysql-run](labs/day3-hour1/01-volume-mysql-run) |
| `day3-hour2` | `Hour 9` | [day3-hour2.md](source-reference/day3-hour2.md) | [01-custom-bridge-and-isolation](labs/day3-hour2/01-custom-bridge-and-isolation) |
| `day3-hour3` | `Hour 10` | [day3-hour3.md](source-reference/day3-hour3.md) | [01-first-dockerfile](labs/day3-hour3/01-first-dockerfile), [02-dockerfile-fundamentals](labs/day3-hour3/02-dockerfile-fundamentals), [03-flask-dockerfile-basic](labs/day3-hour3/03-flask-dockerfile-basic) |
| `day3-hour4` | `Hour 11` | [day3-hour4.md](source-reference/day3-hour4.md) | [01-go-multi-stage-runtime](labs/day3-hour4/01-go-multi-stage-runtime), [02-node-frontend-multi-stage](labs/day3-hour4/02-node-frontend-multi-stage), [03-java-springboot-multi-stage](labs/day3-hour4/03-java-springboot-multi-stage) |
| `day3-hour5` | `Hour 12` | [day3-hour5.md](source-reference/day3-hour5.md) | [01-node-api-production](labs/day3-hour5/01-node-api-production), [02-node-typescript-production](labs/day3-hour5/02-node-typescript-production), [03-springboot-production](labs/day3-hour5/03-springboot-production) |
| `day3-hour6` | `Hour 13` | [day3-hour6.md](source-reference/day3-hour6.md) | [01-compose-web-stack](labs/day3-hour6/01-compose-web-stack) |
| `day3-hour7` | `Hour 14` | [day3-hour7.md](source-reference/day3-hour7.md) | [01-compose-practice-stack](labs/day3-hour7/01-compose-practice-stack) |
| `day3-hour8` | `Hour 15` | [day3-hour8.md](source-reference/day3-hour8.md) | [01-docker-k8s-bridge](labs/day3-hour8/01-docker-k8s-bridge) |

## Layout

- `source-reference/`: source-faithful notes and block-by-block mappings
- `labs/`: repo-safe runnable samples linked back to the source blocks

## Source reference

- [README](source-reference/README.md)
- [source-map](source-reference/source-map.md)
- [day3-hour1.md](source-reference/day3-hour1.md)
- [day3-hour2.md](source-reference/day3-hour2.md)
- [day3-hour3.md](source-reference/day3-hour3.md)
- [day3-hour4.md](source-reference/day3-hour4.md)
- [day3-hour5.md](source-reference/day3-hour5.md)
- [day3-hour6.md](source-reference/day3-hour6.md)
- [day3-hour7.md](source-reference/day3-hour7.md)
- [day3-hour8.md](source-reference/day3-hour8.md)

## Labs

- [day3-hour1/01-volume-mysql-run](labs/day3-hour1/01-volume-mysql-run)
- [day3-hour2/01-custom-bridge-and-isolation](labs/day3-hour2/01-custom-bridge-and-isolation)
- [day3-hour3/01-first-dockerfile](labs/day3-hour3/01-first-dockerfile)
- [day3-hour3/02-dockerfile-fundamentals](labs/day3-hour3/02-dockerfile-fundamentals)
- [day3-hour3/03-flask-dockerfile-basic](labs/day3-hour3/03-flask-dockerfile-basic)
- [day3-hour4/01-go-multi-stage-runtime](labs/day3-hour4/01-go-multi-stage-runtime)
- [day3-hour4/02-node-frontend-multi-stage](labs/day3-hour4/02-node-frontend-multi-stage)
- [day3-hour4/03-java-springboot-multi-stage](labs/day3-hour4/03-java-springboot-multi-stage)
- [day3-hour5/01-node-api-production](labs/day3-hour5/01-node-api-production)
- [day3-hour5/02-node-typescript-production](labs/day3-hour5/02-node-typescript-production)
- [day3-hour5/03-springboot-production](labs/day3-hour5/03-springboot-production)
- [day3-hour6/01-compose-web-stack](labs/day3-hour6/01-compose-web-stack)
- [day3-hour7/01-compose-practice-stack](labs/day3-hour7/01-compose-practice-stack)
- [day3-hour8/01-docker-k8s-bridge](labs/day3-hour8/01-docker-k8s-bridge)

## Notes

- `source-reference/` preserves the original teaching order.
- `labs/` are renumbered to `day3-hour1` through `day3-hour8` for the samples repo presentation layer.
- `day3-hour5/02-node-typescript-production` and `day3-hour5/03-springboot-production` are schedule-aligned supplements from `course-schedule.md`, not extra block mappings.
- `labs/` may adapt paths or secrets so the materials stay safe inside this repository.
