defmodule Rumbl.Multimedia do
  alias Rumbl.Multimedia.Video

  def list_videos do
    [
      %Video{id: "1", title: "Elixir Conf Keynote", url: "https://www.youtube.com/embed/RMgN4CksEM0"},
      %Video{id: "2", title: "Phoenix 1.8 Features", url: "https://www.youtube.com/embed/RMgN4CksEM0"}
    ]
  end

  def get_video(id) do
    Enum.find(list_videos(), fn video -> video.id == id end)
  end
end
