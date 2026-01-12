const express = require('express');
const Stripe = require('stripe');
const app = express();

const stripe = new Stripe(process.env.STRIPE_SECRET_KEY);
app.use(express.json());

app.post('/create-subscription', async (req, res) => {
  const { email, paymentMethodId, priceId } = req.body;

  const customer = await stripe.customers.create({
    email,
    payment_method: paymentMethodId,
    invoice_settings: {
      default_payment_method: paymentMethodId,
    },
  });

  const subscription = await stripe.subscriptions.create({
    customer: customer.id,
    items: [{ price: priceId }],
    payment_settings: {
      payment_method_types: ['card'],
    },
    expand: ['latest_invoice.payment_intent'],
  });

  res.send(subscription);
});

app.listen(3000, () => console.log('🔥 Stripe ativo'));
