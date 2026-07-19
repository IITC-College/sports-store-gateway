# sports-store-gateway

NGINX API gateway for the Sports Store platform. Serves the built
`sports-store-frontend` bundle and reverse-proxies `/api/*` to the backend
microservices (auth, catalog, cart, order, payment).

Part of the CloudCart DevOps final-lab polyrepo. See
[sports-store-local](https://github.com/IITC-College/sports-store-local) to
run the full stack together.

## Branching Strategy

- `main` — protected, always deployable. Direct pushes are disabled; all
  changes land via pull request with at least one approval.
- `feature/<short-description>` — new features, branched from `main`.
- `bugfix/<short-description>` — non-urgent fixes, branched from `main`.
- `hotfix/<short-description>` — urgent production fixes, branched from
  `main`, merged back via PR as soon as verified.

Open a PR against `main` when a branch is ready for review. At least one
approval is required before merging.
