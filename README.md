# Hey

A Phoenix web application.

## Requirements

- [Docker](https://www.docker.com/) (for PostgreSQL)
- [Erlang 27 / Elixir 1.18](https://elixir-lang.org/install.html) — managed via [mise](https://mise.jdx.dev/) or [asdf](https://asdf-vm.com/)

## Setup

### 1. Install Elixir & Erlang

The project includes a `.tool-versions` file that specifies the required Erlang and Elixir versions. You can use either [mise](https://mise.jdx.dev/) or [asdf](https://asdf-vm.com/) to install them.

**Using mise:**

```bash
# Install mise (if not already installed)
curl https://mise.run | sh

# Install Erlang and Elixir (reads versions from .tool-versions)
mise install
```

**Using asdf:**

```bash
# Install asdf (if not already installed)
brew install asdf

# Add the required plugins
asdf plugin add erlang
asdf plugin add elixir

# Install Erlang and Elixir (reads versions from .tool-versions)
asdf install
```

### 2. Start PostgreSQL

```bash
docker compose up -d
```

This starts a PostgreSQL 17 instance on `localhost:5432` with:

- User: `postgres`
- Password: `postgres`
- Database: `hey_dev`

### 3. Install dependencies and set up the database

```bash
mix setup
```

### 4. Start the server

```bash
mix phx.server
```

Now you can visit [`localhost:4000`](http://localhost:4000) from your browser.

You can also start it inside IEx for an interactive shell:

```bash
iex -S mix phx.server
```

## Learn more

- Official website: https://www.phoenixframework.org/
- Guides: https://hexdocs.pm/phoenix/overview.html
- Docs: https://hexdocs.pm/phoenix
- Forum: https://elixirforum.com/c/phoenix-forum
