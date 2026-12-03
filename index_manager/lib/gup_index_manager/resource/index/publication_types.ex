defmodule GupIndexManager.Resource.Index.PublicationTypes do
  alias GupIndexManager.Resource.Index
  def index_publication_types(publication_types_data) do
    Index.reset_index(Index.get_publication_types_index())
    bulk_index_data = Index.remap_for_bulk(publication_types_data, Index.get_publication_types_index())
    Elastix.Bulk.post(Index.elastic_url(), bulk_index_data)
  end
end
