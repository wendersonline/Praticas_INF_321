# Cria usuários de exemplo, todos com a senha "temppass":
#     mix run priv/repo/seeds.exs
alias Rumbl.Accounts

for {name, username} <- [
      {"José Valim", "josevalim"},
      {"Bruce Tate", "redrapids"},
      {"Chris McCord", "mccord"},
      {"Jackie Silva", "jackie"}
    ] do
  Accounts.register_user(%{name: name, username: username, password: "temppass"})
end
