defmodule RumblWeb.VideoHTML do
  use RumblWeb, :html

  # Incorpora index.html.heex e show.html.heex da pasta video_html/
  embed_templates "video_html/*"
end
