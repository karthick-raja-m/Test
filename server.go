package main

import (
	"fmt"
	"net/http"
)

func main() {
	password := "admin123"  // INVALID: hardcoded
	
	http.HandleFunc("/", func(w http.ResponseWriter, r *http.Request) {
		query := r.URL.Query().Get("q")
		fmt.Fprintf(w, "Search: %s", query)  // INVALID: XSS
		
		// INVALID: SQL injection
		db.Query("SELECT * FROM users WHERE name = '" + query + "'")
	})
	
	// INVALID: no TLS
	http.ListenAndServe(":8080", nil)
}

func divide(a, b int) int {
	return a / b  // INVALID: no zero check
}

func readFile(path string) {
	// INVALID: path traversal
	data, _ := ioutil.ReadFile(path)  // INVALID: error ignored
	fmt.Println(string(data))
}
