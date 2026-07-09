package gateway

import (
	"context"

	pb "github.com/DsThakurRawat/goOMS/common/api"
)

type KitchenGateway interface {
	UpdateOrder(context.Context, *pb.Order) error
}
