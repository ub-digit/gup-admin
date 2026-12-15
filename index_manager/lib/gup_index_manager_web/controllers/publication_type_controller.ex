defmodule GupIndexManagerWeb.PublicationTypeController do
  use GupIndexManagerWeb, :controller
  alias GupIndexManagerResource.Index.PublicationTypes

  def index_publication_types(conn, %{"api_key" => api_key, "data" => publication_types_data}) do
     with true <- GupIndexManagerWeb.ControllerHelpers.check_api_key(api_key) do
      with {:ok, _} <- GupIndexManager.Resource.Index.PublicationTypes.index_publication_types(publication_types_data) do
        send_response(200, conn, %{message: "Publication types indexed successfully"})
      else
        {:error, reason} ->
          send_response(500, conn, %{errors: %{im_message: "Failed to index publication_types", reason: reason}})
      end
    else
      false ->
        send_response(401, conn, %{errors: %{im_message: "Unauthorized"}})
    end
  end

  defp send_response(status, conn, body) do
    conn |> put_status(status)
    |> json(body)
  end
end
