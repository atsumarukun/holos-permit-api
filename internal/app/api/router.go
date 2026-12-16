package api

import "github.com/labstack/echo/v5"

func registerRouter(e *echo.Echo) {
	health := e.Group("health")
	health.GET("", healthHandler.Check)
}
