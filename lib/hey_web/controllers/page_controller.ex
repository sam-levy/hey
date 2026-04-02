defmodule HeyWeb.PageController do
  use HeyWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
