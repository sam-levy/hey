defmodule Hey.BlogFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `Hey.Blog` context.
  """

  @doc """
  Generate a post.
  """
  def post_fixture(attrs \\ %{}) do
    {:ok, post} =
      attrs
      |> Enum.into(%{
        body: "some body",
        title: "some title"
      })
      |> Hey.Blog.create_post()

    post
  end
end
