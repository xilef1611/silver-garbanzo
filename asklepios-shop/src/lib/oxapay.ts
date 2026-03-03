const OXAPAY_API_URL = "https://api.oxapay.com/merchants/request";
const MERCHANT_KEY = process.env.OXAPAY_MERCHANT_KEY!;
const SITE_URL = process.env.NEXT_PUBLIC_SITE_URL!;

export interface CreatePaymentParams {
  orderId: string;
  amount: number;
  currency?: string;
  description?: string;
}

export async function createOxaPayPayment(params: CreatePaymentParams) {
  const response = await fetch(OXAPAY_API_URL, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({
      merchant: MERCHANT_KEY,
      amount: params.amount,
      currency: params.currency || "EUR",
      lifeTime: 60,
      feePaidByPayer: 0,
      underPaidCover: 2.5,
      callbackUrl: `${SITE_URL}/api/oxapay/callback`,
      returnUrl: `${SITE_URL}/payment-success?order=${params.orderId}`,
      description: params.description || `Order ${params.orderId}`,
      orderId: params.orderId,
    }),
  });

  if (!response.ok) throw new Error(`OxaPay API error: ${response.status}`);
  return response.json();
}
