// Example: credentials come from HITECHCLOUD_TOKEN.
package main

import (
	"context"
	"fmt"
	"log"

	gpu "github.com/hitechcloudvn/hitechcloud-gpu-sdk/go"
)

func main() {
	client, err := gpu.NewClient(gpu.Options{})
	if err != nil {
		log.Fatal(err)
	}
	result, err := client.Services.Service(context.Background())
	if err != nil {
		log.Fatal(err)
	}
	fmt.Println(result)
}
