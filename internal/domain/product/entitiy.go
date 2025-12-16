// domain/product/entity.go
package product

type Product struct {
	ID     int64
	ShopID int64
	Title  string
	Price  int64
	Status string // draft / active / blocked
}
