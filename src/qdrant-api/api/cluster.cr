require "json"

module Qdrant::Api
  class Cluster
    def initialize(@conn : Connection); end

    # Tries to recover current peer Raft state.
    def recover : Response(Qdrant::Api::CreateShardKey200Response)
      @conn.request(Qdrant::Api::CreateShardKey200Response,
        method: :POST,
        path: "/cluster/recover",
        accept: %w[application/json],
        auth: %w[api-key bearerAuth])
    end

    # Get shared indexing switch Get whether new index builds may go to the shared indexing service. The switch is the same on every peer; &#x60;configured&#x60; tells whether the peer serving this request has a usable indexing service configured.
    def settings_shared_indexing : Response(Qdrant::Api::GetSharedIndexing200Response)
      @conn.request(Qdrant::Api::GetSharedIndexing200Response,
        method: :GET,
        path: "/cluster/settings/shared_indexing",
        accept: %w[application/json],
        auth: %w[api-key bearerAuth])
    end

    # Enable or disable shared indexing Let new index builds go to the shared indexing service, or keep them local, on every peer of the cluster. The switch is propagated through consensus and persisted, so it survives restarts. Only the switch can be changed: the indexing service and its parameters come from the configuration, and the request fails if it is not configured on the peer serving it. Index builds already running on the shared indexing service are not affected.
    def settings_shared_indexing_put(set_shared_indexing : Qdrant::Api::SetSharedIndexing? = nil, *, wait : Bool? = nil) : Response(Qdrant::Api::CreateShardKey200Response)
      @conn.request(Qdrant::Api::CreateShardKey200Response,
        method: :PUT,
        path: "/cluster/settings/shared_indexing",
        body: set_shared_indexing,
        query: {"wait" => wait},
        accept: %w[application/json],
        content_type: %w[application/json],
        auth: %w[api-key bearerAuth])
    end

    # Get cluster status info Get information about the current state and composition of the cluster
    def status : Response(Qdrant::Api::ClusterStatus200Response)
      @conn.request(Qdrant::Api::ClusterStatus200Response,
        method: :GET,
        path: "/cluster",
        accept: %w[application/json],
        auth: %w[api-key bearerAuth])
    end

    # Collect cluster telemetry data Get telemetry data, from the point of view of the cluster. This includes peers info, collections info, shard transfers, and resharding status
    def telemetry(*, details_level : Int32? = nil, timeout : Int32? = nil) : Response(Qdrant::Api::ClusterTelemetry200Response)
      @conn.request(Qdrant::Api::ClusterTelemetry200Response,
        method: :GET,
        path: "/cluster/telemetry",
        query: {"details_level" => details_level, "timeout" => timeout},
        accept: %w[application/json],
        auth: %w[api-key bearerAuth])
    end
  end
end
