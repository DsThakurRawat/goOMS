package processor

import pb "github.com/DsThakurRawat/goOMS/common/api"

type PaymentProcessor interface {
	CreatePaymentLink(*pb.Order) (string, error)
}
