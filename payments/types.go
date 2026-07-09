package main

import (
	"context"

	pb "github.com/DsThakurRawat/goOMS/common/api"
)

type PaymentsService interface {
	CreatePayment(context.Context, *pb.Order) (string, error)
}
