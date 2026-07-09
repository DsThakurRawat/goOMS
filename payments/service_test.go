package main

import (
	"context"
	"testing"

	"github.com/DsThakurRawat/goOMS/common/api"
	inmemRegistry "github.com/DsThakurRawat/goOMS/common/discovery/inmem"
	"github.com/DsThakurRawat/goOMS/payments/gateway"
	"github.com/DsThakurRawat/goOMS/payments/processor/inmem"
)

func TestService(t *testing.T) {
	processor := inmem.NewInmem()
	registry := inmemRegistry.NewRegistry()

	gateway := gateway.NewGateway(registry)
	svc := NewService(processor, gateway)

	t.Run("should create a payment link", func(t *testing.T) {
		link, err := svc.CreatePayment(context.Background(), &api.Order{})
		if err != nil {
			t.Errorf("CreatePayment() error = %v, want nil", err)
		}

		if link == "" {
			t.Error("CreatePayment() link is empty")
		}
	})
}
