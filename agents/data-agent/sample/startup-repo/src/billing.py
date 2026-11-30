# Made-up code. Creates a Stripe subscription for a customer.
def create_subscription(stripe, customer_id, price_id):
    return stripe.Subscription.create(customer=customer_id, items=[{"price": price_id}])
