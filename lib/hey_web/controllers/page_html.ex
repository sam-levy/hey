defmodule HeyWeb.PageHTML do
  @moduledoc """
  This module contains pages rendered by PageController.

  See the `page_html` directory for all templates available.
  """
  use HeyWeb, :html

  embed_templates "page_html/*"
end
