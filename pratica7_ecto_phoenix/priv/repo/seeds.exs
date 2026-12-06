# Popula o banco com alguns usuários de exemplo:
#     mix run priv/repo/seeds.exs
alias Rumbl.Accounts

for {name, username} <- [
      {"José Valim", "josevalim"},
      {"Bruce Tate", "redrapids"},
      {"Chris McCord", "mccord"},
      {"Jackie Silva", "jackie"}
    ] do
  Accounts.create_user(%{name: name, username: username})
end
