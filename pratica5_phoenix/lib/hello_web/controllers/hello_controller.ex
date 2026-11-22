defmodule HelloWeb.HelloController do
  use HelloWeb, :controller

  # Pattern matching no cabeçalho da função: cada idioma é uma cláusula.
  # Os parâmetros da URL chegam como STRINGS (%{"lang" => "pt"})
  def saudacao(conn, %{"lang" => "pt", "name" => nome}) do
    render(conn, :saudacao, saudacao: "Olá", name: nome, page_title: "Saudação")
  end

  def saudacao(conn, %{"lang" => "en", "name" => nome}) do
    render(conn, :saudacao, saudacao: "Hello", name: nome, page_title: "Greeting")
  end

  # Qualquer outro idioma (ex.: /saudacao/fr/lucas) não casa com nenhuma
  # cláusula e o Phoenix responde com erro 400 (Bad Request).
end
