// Package issues has deliberate problems that should show as diagnostics.
package issues

import "fmt"

// Check compiles, but gopls should report both lines below.
func Check(x int) bool {
	fmt.Printf("%d\n", "not a number") // printf: wrong verb for a string
	return x == x                      // staticcheck: identical expressions
}
