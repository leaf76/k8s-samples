package main

import (
	"encoding/json"
	"log"
	"net/http"
	"os"
)

func main() {
	version := os.Getenv("APP_VERSION")
	if version == "" {
		version = "v1"
	}

	http.HandleFunc("/", func(writer http.ResponseWriter, _ *http.Request) {
		writer.Header().Set("Content-Type", "application/json")
		payload := map[string]string{
			"service": "go-runtime",
			"version": version,
		}
		if err := json.NewEncoder(writer).Encode(payload); err != nil {
			http.Error(writer, "encoding failed", http.StatusInternalServerError)
		}
	})

	log.Println("server on :8080")
	if err := http.ListenAndServe(":8080", nil); err != nil {
		log.Fatal(err)
	}
}
