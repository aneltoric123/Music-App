from flask import Flask, jsonify, request
import stripe
from dotenv import load_dotenv
load_dotenv()


stripe.api_key = os.environ["STRIPE_SECRET_KEY"]
app = Flask(__name__)
PRICES = {
    "Tier 1": 199,
    "Tier 2": 299,
    "Tier 3": 499,
}

@app.route("/create-payment-intent", methods=["POST"])
def create_intent():
        amount = PRICES.get(request.args.get("tier"))
        if amount is None:
            return jsonify(error="Unknown tier"), 400
        intent = stripe.PaymentIntent.create(
            amount=amount,
            currency="eur",
            automatic_payment_methods={"enabled": True},
    )
        return jsonify(clientSecret=intent.client_secret)

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=4242)

