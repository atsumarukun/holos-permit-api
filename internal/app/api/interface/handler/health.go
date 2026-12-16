package handler

import (
	"net/http"

	"github.com/labstack/echo/v5"
)

type HealthHandler interface {
	Check(*echo.Context) error
}

type healthHandler struct{}

func NewHealthHandler() HealthHandler {
	return &healthHandler{}
}

func (h *healthHandler) Check(c *echo.Context) error {
	return c.NoContent(http.StatusNoContent)
}
