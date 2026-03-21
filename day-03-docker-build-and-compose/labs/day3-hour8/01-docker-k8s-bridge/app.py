import os
import socket

from fastapi import FastAPI

app = FastAPI()


@app.get("/")
def read_root() -> dict[str, str]:
    return {
        "hostname": socket.gethostname(),
        "version": os.getenv("APP_VERSION", "v1"),
    }
