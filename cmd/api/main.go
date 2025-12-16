package main

import (
	"context"
	"log"
	"net/http"
	"os"
	"os/signal"
	"syscall"
	"time"

	"github.com/joho/godotenv"

	"marketplace-backend/internal/config"
	"marketplace-backend/internal/infrastructure/db"
	"marketplace-backend/internal/transport/http/router"
)

func main() {
	// ========= LOAD ENV =========
	_ = godotenv.Load() // только local/dev

	// ========= CONFIG =========
	cfg := config.Load()

	// ========= DB =========
	pg, err := db.NewPostgres(cfg.DB.DSN())
	if err != nil {
		log.Fatal(err)
	}
	defer pg.Close()

	log.Println("✅ connected to postgres")

	// ========= ROUTER =========
	// Для /ping нам не нужны зависимости
	r := router.New() // просто без аргументов

	// ========= HTTP SERVER =========
	srv := &http.Server{
		Addr:         ":" + cfg.HTTP.Port,
		Handler:      r,
		ReadTimeout:  10 * time.Second,
		WriteTimeout: 10 * time.Second,
		IdleTimeout:  60 * time.Second,
	}

	// ========= START SERVER =========
	go func() {
		log.Printf("🚀 server started on :%s\n", cfg.HTTP.Port)
		if err := srv.ListenAndServe(); err != nil && err != http.ErrServerClosed {
			log.Fatal(err)
		}
	}()

	// ========= GRACEFUL SHUTDOWN =========
	quit := make(chan os.Signal, 1)
	signal.Notify(quit, syscall.SIGINT, syscall.SIGTERM)
	<-quit

	log.Println("🛑 shutting down server...")

	ctx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
	defer cancel()

	if err := srv.Shutdown(ctx); err != nil {
		log.Fatal("server forced to shutdown:", err)
	}

	log.Println("✅ server stopped")
}
