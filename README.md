# CloudPOS Retail Platform

Flask point-of-sale prototype with product inventory, customer records, checkout and a sales dashboard. Python, Flask-Login, SQLAlchemy, Jinja, Docker and a Helm chart.

## Status

Working local demo using synthetic products and a disposable SQLite database. Login, inventory and checkout are verified. This is a monolithic prototype; the Kubernetes/observability stack has not been verified in this review. Receipts currently contain placeholder line items, so this is not ready for real retail accounting. Review input validation, CSRF protection, authorization, currency precision and persistent sessions before production use.

## Run locally

Build with `docker build -f Dockerfile.demo -t cloudpos-demo .`. Generate a local password and set `DEMO_PASSWORD` in your shell, then run:

`docker run --rm -p 127.0.0.1:5000:5000 -e PORTFOLIO_DEMO=1 -e DEMO_PASSWORD cloudpos-demo`

Open http://localhost:5000/demo-login for the isolated demo. Demo login bypass is enabled only by `PORTFOLIO_DEMO=1`; do not enable it on a real deployment. No customer data or database is included.

## Kubernetes reference

The chart reads `DATABASE_URL` from an existing Kubernetes Secret named by `database.existingSecret`, key `database-url`. Provision that secret securely before running `automate.sh`; no database password is stored here. Cluster provisioning is outside the verified demo.

## Screenshot

![Checkout with synthetic products](docs/checkout-demo.jpg)

By [Lakshay Walia](https://lakshaywalia.com).
