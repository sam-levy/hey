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

## About this app

This app was built as a learning project to explore Elixir and Phoenix LiveView. It implements a simple blog with full CRUD for posts, generated with:

```bash
mix phx.gen.live Blog Post posts title:string body:text
```

This scaffolded the `Hey.Blog` context (the data layer), the `Hey.Blog.Post` Ecto schema, database migrations, and three LiveView modules under `lib/hey_web/live/post_live/`.

### Routes

| Path | LiveView | Description |
|------|----------|-------------|
| `GET /posts` | `PostLive.Index` | List all posts |
| `GET /posts/new` | `PostLive.Form` (`:new`) | New post form |
| `GET /posts/:id` | `PostLive.Show` | Show a post |
| `GET /posts/:id/edit` | `PostLive.Form` (`:edit`) | Edit post form |

## LiveView for React / Elm developers

If you're coming from React or Elm, LiveView will feel surprisingly familiar — with one key difference: **the component lives on the server**, not in the browser.

When a user opens a LiveView page, Phoenix upgrades the HTTP connection to a persistent WebSocket. From that point on, all interaction happens over that socket. The server holds the state, handles events, and sends only the minimal HTML diff back to the browser — no JSON API, no client-side state management.

### The mental model

| Concept | React | Elm | LiveView |
|---|---|---|---|
| Initial state | `useState` / `useEffect` | `init` | `mount/3` |
| State container | component state / Redux | `Model` | `socket.assigns` |
| View | `render()` / JSX | `view` | `render/1` / HEEx |
| Event handling | `onClick`, `onChange`… | `update` | `handle_event/3` |
| Navigation | React Router `navigate` | `Browser.Navigation` | `push_navigate/2` |
| Templates | JSX | HTML via `Html.*` | HEEx (`~H"""`) |

### How it maps to this app

**`mount/3`** sets up the initial state — like `init` in Elm or a component's constructor. In `PostLive.Index`, it loads all posts into a stream:

```elixir path=/Users/samuel/code/tests/hey/lib/hey_web/live/post_live/index.ex start=46
def mount(_params, _session, socket) do
  {:ok,
   socket
   |> assign(:page_title, "Listing Posts")
   |> stream(:posts, Blog.list_posts())}
end
```

**`socket.assigns`** is the LiveView equivalent of React's `state` or Elm's `Model`. Anything you `assign` to the socket is available in the template as `@my_assign`. When assigns change, LiveView re-renders only the affected parts of the DOM — just like React's virtual DOM diffing.

**`handle_event/3`** is the equivalent of Elm's `update` function. It receives an event name, its payload, and the current socket, and returns an updated socket:

```elixir path=/Users/samuel/code/tests/hey/lib/hey_web/live/post_live/index.ex start=54
def handle_event("delete", %{"id" => id}, socket) do
  post = Blog.get_post!(id)
  {:ok, _} = Blog.delete_post(post)
  {:noreply, stream_delete(socket, :posts, post)}
end
```

In the template, `phx-click`, `phx-submit`, and `phx-change` wire DOM events to `handle_event` — much like `onClick` or `onSubmit` in React, but they send the event over the WebSocket to the server instead of running a local function.

**Streams** are LiveView's answer to rendering large, dynamic lists efficiently. Rather than storing a full list in assigns (which gets serialized and sent on every update), streams track insertions and deletions incrementally. Think of it as LiveView's built-in virtualization — you get the same list behaviour without the overhead.

**`PostLive.Form`** handles both `:new` and `:edit` actions in a single module, distinguished by `socket.assigns.live_action`. The form uses an Ecto changeset as its backing model — changesets carry the current values, validation rules, and errors all in one place. `phx-change="validate"` triggers live validation as the user types (like a controlled input with `onChange`), while `phx-submit="save"` commits the change.

**HEEx** (HTML + Embedded Elixir) is the template syntax — the closest thing to JSX. It compiles to efficient Elixir code and supports components (`<.header>`, `<.input>`, `<.table>`) that are defined in `core_components.ex`, similar to a React component library.

## Learn more

- Official website: https://www.phoenixframework.org/
- Guides: https://hexdocs.pm/phoenix/overview.html
- Docs: https://hexdocs.pm/phoenix
- Forum: https://elixirforum.com/c/phoenix-forum
