# Compose multi-service web stack

Sample hour: `day3-hour6`
Course hour: `Hour 13`

Source blocks: D3H13-B03, D3H13-B04, D3H13-B05, D3H13-B07, D3H13-B08, D3H13-B09, D3H13-B10, D3H13-B11, D3H13-B12, D3H13-B13, D3H13-B14, D3H13-B15, D3H13-B18, D3H13-B19, D3H13-B20, D3H13-B21, D3H13-B22, D3H13-B23, D3H13-B24

## Execution intent

Use `compose.yaml`, `compose.override.yaml`, and `compose.prod.yaml` to model a small web stack.

## Differences from source

- The stack uses MySQL rather than Redis so it stays aligned with the Day 3 database examples already present in the repo.
- Credentials come from local `.env` values and examples stay in `.env.example` only.

## Key files

- `compose.yaml`
- `compose.override.yaml`
- `compose.prod.yaml`
- `.env.example`
