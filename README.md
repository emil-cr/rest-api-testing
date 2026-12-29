# API tests with Insomnia

This starter runs an Insomnia collection with the Inso CLI in Docker. The
included request is an example against the public JSONPlaceholder API, not a
test of your API.

## Run

Requires Docker with a running Linux container engine and network access to the
API. From this directory:

```powershell
podman build -t api-tests .
podman run --rm api-tests
```

Inso returns a nonzero exit code when a request or assertion fails, making the
same command suitable for CI.

To override the base URL:

```powershell
podman run --rm api-tests --env-var "base_url=https://api.example.com"
```

The sample still expects `GET /posts/1` and its JSONPlaceholder response; adapt
the request and assertions before pointing it at a different API. For an API
running on the host, use a hostname reachable from containers (often
`host.docker.internal`) rather than `localhost`.

The image includes standard trusted CA certificates. If HTTPS requests still
fail certificate validation, ensure the container also trusts any private CA
used by the API or a corporate proxy. Do not disable certificate validation for
normal test runs.

## Add your API tests

Edit `insomnia.yaml`, or import it into Insomnia, add requests and
**Scripts > After-response** tests, and export the collection back to this file.
Keep the collection name `API tests` or update the Dockerfile's entrypoint to
match. Rebuild the image after changing the collection.

Keep credentials out of the collection and image. Insomnia exports environment
values in plain text, and command-line arguments may be visible in shell
history or process listings. Use your CI secret manager and an appropriate
Insomnia secret or vault integration for sensitive values.
