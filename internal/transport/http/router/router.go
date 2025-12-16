package router

import (
	"github.com/go-chi/chi/v5"
	"github.com/go-chi/chi/v5/middleware"

	"marketplace-backend/internal/transport/http/handlers"
)

func New() *chi.Mux {
	r := chi.NewRouter()

	r.Use(middleware.Logger)    // лог запросов
	r.Use(middleware.Recoverer) // безопасное восстановление при панике

	// healthcheck
	r.Get("/ping", handlers.Ping)

	return r
}
