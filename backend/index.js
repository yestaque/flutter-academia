const express = require('express');
const Stripe = require('stripe');
const app = express();

const stripe = new Stripe('SUA_SECRET_KEY');

app.use(express.json());

app.post('/pagamento', async (req, res) => {
  const paymentIntent = await stripe.paymentIntents.create({
    amount: 9990,
    currency: 'brl',
    payment_method_types: ['card', 'pix'],
  });

  res.send(paymentIntent);
});

app.listen(3000);
