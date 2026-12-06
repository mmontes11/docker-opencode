# docker-opencode

Docker image equipped with AI tools, such as opencode, to be used as a [Pod of my homelab](https://github.com/mmontes11/k8s-ai/tree/main/apps/opencode)

## Features

- **CUDA 13.1**: Latest NVIDIA CUDA toolkit with Blackwell support
- **AI Models**: Configured with multiple LLM providers via Ollama and Llama.cpp
- **MCP Integration**: GitHub, Grafana, Kubernetes, and PhotoPrism MCP servers
- **Development Tools**: Go, Node.js, Python, essential CLI utilities, and [k8s-tooling](https://github.com/mmontes11/k8s-tooling)
- **Mermaid Diagrams**: Turnkey `mermaid-render` (mmdc) for rendering mermaid diagrams to SVG/PNG

## Installation

```bash
docker pull mmontes11/opencode:1.3.13
```

## Running

```bash
docker run -d \
  --name opencode \
  -p 4096:4096 \
  mmontes11/opencode:1.3.13
```

Access the web interface at `http://localhost:4096`.

## Configuration

The container serves the opencode API through `scripts/entrypoint.sh`. The serve defaults can be overridden with environment variables, and any extra arguments are appended to the serve command, so additional `opencode serve` flags can be passed without rebuilding the image:

| Variable | Default | Description |
| --- | --- | --- |
| `OPENCODE_PORT` | `4096` | Port to listen on |
| `OPENCODE_HOSTNAME` | `0.0.0.0` | Hostname to bind |
| `OPENCODE_CORS` | `opencode.mmontes-internal.duckdns.org` | Allowed CORS origin (pass additional `--cors` flags as extra arguments for more origins) |

```bash
# Override the port and add an extra CORS origin
docker run -d --name opencode -p 5000:5000 \
  -e OPENCODE_PORT=5000 \
  mmontes11/opencode:1.3.13 \
  --cors https://ai.example.com
```

On Kubernetes, set `args` on the container to append extra flags; the image `ENTRYPOINT` is preserved:

```yaml
containers:
  - name: opencode
    image: ghcr.io/mmontes11/opencode:v2.4.5
    args: ["--cors", "https://ai.example.com"]
```

### Permissions

`opencode serve` accepts only `--hostname`, `--port`, `--cors`, `--service` and `--stdio` — there is no flag to auto-accept tool permissions. The `--auto` flag exists only for the interactive and `run` clients, where it is handled client-side. To auto-accept, configure opencode's `permissions` ruleset instead (e.g. inject an override config through the `OPENCODE_CONFIG_CONTENT` environment variable); configured `deny` rules keep their effect. See the [k8s-ai deployment](https://github.com/mmontes11/k8s-ai/tree/main/apps/opencode) for an opt-in example.

## Skills

Installed skills include:
- GitHub CLI
- Git commit
- GitHub issues
- GitOps knowledge (Flux CD)
- OpenAPI to application code
- Security best practices
- SQL optimization and code review
- Architectural decision records

## Mermaid diagrams

The image ships with [`mermaid-cli`](https://mermaid.js.org/intro/getting-started.html) (`mmdc`) and its headless Chromium runtime (Chromium shared libraries + the Puppeteer Chrome binary) so diagrams can be rendered without any extra setup. A default `--no-sandbox` Puppeteer config is baked in (required to run headless Chromium as a non-root user in a container).

Render a diagram with the turnkey wrapper (any extra flag is passed through to `mmdc`):

```bash
mermaid-render diagram.mmd                 # -> diagram.svg
mermaid-render -i diagram.mmd -o out.png   # PNG output
mermaid-render -i diagram.mmd -o out.svg -b transparent -s 2
```

## License

See [LICENSE](LICENSE) file for details.
