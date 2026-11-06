package main

import "fmt"

// greet returns a greeting for name.
func greet(name string) string {
	return "Hello, " + name + "!"
}

func main() {
	fmt.Println(greet("world"))
}
