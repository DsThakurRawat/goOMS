package main

import pb "github.com/DsThakurRawat/goOMS/common/api"

type CreateOrderRequest struct {
	Order         *pb.Order `"json": order`
	RedirectToURL string    `"json": redirectToURL`
}
