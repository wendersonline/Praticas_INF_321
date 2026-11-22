defmodule HelloWeb.HelloHTML do
  use HelloWeb, :html

  # Carrega todos os templates da pasta hello_html/
  embed_templates "hello_html/*"

  # Função auxiliar de apresentação
  def format_name(name), do: String.capitalize(name)
end
