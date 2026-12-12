defmodule Rumbl.Accounts.User do
  use Ecto.Schema
  import Ecto.Changeset

  schema "users" do
    field :name, :string
    field :username, :string
    # Campo virtual: existe só na struct, nunca vai para o banco
    field :password, :string, virtual: true, redact: true
    # Coluna real do PostgreSQL
    field :password_hash, :string, redact: true

    timestamps()
  end

  # Changeset para dados não sensíveis (edição de nome e username)
  def changeset(user, attrs) do
    user
    |> cast(attrs, [:name, :username])
    |> validate_required([:name, :username])
    |> validate_length(:username, min: 1, max: 20)
    |> validate_format(:username, ~r/^[a-zA-Z0-9_]+$/,
      message: "só pode conter letras, números e underlines"
    )
    |> unique_constraint(:username)
  end

  # Changeset de cadastro: inclui a senha e gera o hash
  def registration_changeset(user, params) do
    user
    |> changeset(params)
    |> cast(params, [:password])
    |> validate_required([:password])
    |> validate_length(:password, min: 6, max: 100)
    |> put_pass_hash()
  end

  # Só calcula o hash (operação pesada) se o changeset for válido
  defp put_pass_hash(changeset) do
    case changeset do
      %Ecto.Changeset{valid?: true, changes: %{password: pass}} ->
        put_change(changeset, :password_hash, Pbkdf2.hash_pwd_salt(pass))

      _ ->
        changeset
    end
  end
end
