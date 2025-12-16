// domain/product/repository.go
package product

import "context"

type Repository interface {
	Create(ctx context.Context, p Product) (int64, error)
	Update(ctx context.Context, p Product) error
	FindByID(ctx context.Context, id int64) (*Product, error)
	ListActive(ctx context.Context, limit, offset int) ([]Product, error)
}
