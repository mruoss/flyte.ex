defmodule Flyteidl2.Dataproxy.ArtifactType do
  @moduledoc false

  use Protobuf,
    enum: true,
    full_name: "flyteidl2.dataproxy.ArtifactType",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :ARTIFACT_TYPE_UNSPECIFIED, 0
  field :ARTIFACT_TYPE_REPORT, 1
  field :ARTIFACT_TYPE_CODE_BUNDLE, 2
end

defmodule Flyteidl2.Dataproxy.CredentialAccess do
  @moduledoc false

  use Protobuf,
    enum: true,
    full_name: "flyteidl2.dataproxy.CredentialAccess",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :CREDENTIAL_ACCESS_UNSPECIFIED, 0
  field :CREDENTIAL_ACCESS_READ, 1
  field :CREDENTIAL_ACCESS_READ_WRITE, 2
end

defmodule Flyteidl2.Dataproxy.ProjectDataArea do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.dataproxy.ProjectDataArea",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3
end

defmodule Flyteidl2.Dataproxy.MetadataStore do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.dataproxy.MetadataStore",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :run_name, 1, type: :string, json_name: "runName", deprecated: false
  field :action_name, 2, type: :string, json_name: "actionName", deprecated: false
end

defmodule Flyteidl2.Dataproxy.VolumeData do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.dataproxy.VolumeData",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  oneof :identity, 0

  field :action_output, 1,
    type: Flyteidl2.Dataproxy.ActionOutput,
    json_name: "actionOutput",
    oneof: 0

  field :artifact_version, 2,
    type: Flyteidl2.Dataproxy.ArtifactVersion,
    json_name: "artifactVersion",
    oneof: 0
end

defmodule Flyteidl2.Dataproxy.ActionOutput do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.dataproxy.ActionOutput",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :run_name, 1, type: :string, json_name: "runName", deprecated: false
  field :action_name, 2, type: :string, json_name: "actionName", deprecated: false
  field :output_name, 3, type: :string, json_name: "outputName", deprecated: false
end

defmodule Flyteidl2.Dataproxy.ArtifactVersion do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.dataproxy.ArtifactVersion",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :name, 1, type: :string, deprecated: false
  field :version, 2, type: :string, deprecated: false
end

defmodule Flyteidl2.Dataproxy.GetStorageCredentialsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.dataproxy.GetStorageCredentialsRequest",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  oneof :target, 0

  oneof :resource, 1

  field :scope, 1, type: Flyteidl2.Common.ProjectIdentifier, oneof: 0
  field :organization, 2, type: Flyteidl2.Common.OrgIdentifier, oneof: 0

  field :project_data, 3,
    type: Flyteidl2.Dataproxy.ProjectDataArea,
    json_name: "projectData",
    oneof: 1

  field :volume, 4, type: Flyteidl2.Dataproxy.VolumeData, oneof: 1

  field :metadata_store, 5,
    type: Flyteidl2.Dataproxy.MetadataStore,
    json_name: "metadataStore",
    oneof: 1

  field :access, 6, type: Flyteidl2.Dataproxy.CredentialAccess, enum: true, deprecated: false
  field :subpaths, 7, repeated: true, type: :string, deprecated: false
  field :duration, 8, type: Google.Protobuf.Duration, deprecated: false
end

defmodule Flyteidl2.Dataproxy.GetStorageCredentialsResponse do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.dataproxy.GetStorageCredentialsResponse",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :grants, 1, repeated: true, type: Flyteidl2.Dataproxy.StorageGrant
end

defmodule Flyteidl2.Dataproxy.StorageGrant do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.dataproxy.StorageGrant",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  oneof :credentials, 0

  field :bucket_uri, 1, type: :string, json_name: "bucketUri"
  field :prefixes, 2, repeated: true, type: :string
  field :access, 3, type: Flyteidl2.Dataproxy.CredentialAccess, enum: true
  field :expiration, 4, type: Google.Protobuf.Timestamp
  field :store_enforced, 5, type: :bool, json_name: "storeEnforced"
  field :aws, 10, type: Flyteidl2.Dataproxy.AwsCredentials, oneof: 0
  field :gcp, 11, type: Flyteidl2.Dataproxy.GcpAccessToken, oneof: 0
  field :azure_sas, 12, type: Flyteidl2.Dataproxy.AzureSas, json_name: "azureSas", oneof: 0

  field :azure_token, 13,
    type: Flyteidl2.Dataproxy.AzureAccessToken,
    json_name: "azureToken",
    oneof: 0
end

defmodule Flyteidl2.Dataproxy.AwsCredentials do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.dataproxy.AwsCredentials",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :access_key_id, 1, type: :string, json_name: "accessKeyId"
  field :secret_access_key, 2, type: :string, json_name: "secretAccessKey", deprecated: false
  field :session_token, 3, type: :string, json_name: "sessionToken", deprecated: false
end

defmodule Flyteidl2.Dataproxy.GcpAccessToken do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.dataproxy.GcpAccessToken",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :token, 1, type: :string, deprecated: false
end

defmodule Flyteidl2.Dataproxy.AzureSas do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.dataproxy.AzureSas",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :query, 1, type: :string, deprecated: false
end

defmodule Flyteidl2.Dataproxy.AzureAccessToken do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.dataproxy.AzureAccessToken",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :token, 1, type: :string, deprecated: false
end

defmodule Flyteidl2.Dataproxy.GetRegistryCredentialsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.dataproxy.GetRegistryCredentialsRequest",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :scope, 1, type: Flyteidl2.Common.ProjectIdentifier, deprecated: false
  field :registry, 2, type: Flyteidl2.Dataproxy.ImageRegistry, deprecated: false
  field :access, 3, type: Flyteidl2.Dataproxy.CredentialAccess, enum: true, deprecated: false
  field :duration, 4, type: Google.Protobuf.Duration, deprecated: false
end

defmodule Flyteidl2.Dataproxy.ImageRegistry do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.dataproxy.ImageRegistry",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :host, 1, type: :string, deprecated: false
  field :repository, 2, type: :string, deprecated: false
end

defmodule Flyteidl2.Dataproxy.GetRegistryCredentialsResponse do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.dataproxy.GetRegistryCredentialsResponse",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :login, 1, type: Flyteidl2.Dataproxy.RegistryLogin
  field :expiration, 2, type: Google.Protobuf.Timestamp
end

defmodule Flyteidl2.Dataproxy.RegistryLogin do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.dataproxy.RegistryLogin",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :host, 1, type: :string
  field :username, 2, type: :string
  field :password, 3, type: :string, deprecated: false
end

defmodule Flyteidl2.Dataproxy.CreateUploadLocationRequest do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.dataproxy.CreateUploadLocationRequest",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :project, 1, type: :string, deprecated: false
  field :domain, 2, type: :string, deprecated: false
  field :filename, 3, type: :string
  field :expires_in, 4, type: Google.Protobuf.Duration, json_name: "expiresIn"
  field :content_md5, 5, type: :bytes, json_name: "contentMd5", deprecated: false
  field :filename_root, 6, type: :string, json_name: "filenameRoot"
  field :add_content_md5_metadata, 7, type: :bool, json_name: "addContentMd5Metadata"
  field :org, 8, type: :string
  field :content_length, 9, type: :int64, json_name: "contentLength"
  field :queue, 10, type: :string
end

defmodule Flyteidl2.Dataproxy.CreateUploadLocationResponse.HeadersEntry do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.dataproxy.CreateUploadLocationResponse.HeadersEntry",
    map: true,
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :key, 1, type: :string
  field :value, 2, type: :string
end

defmodule Flyteidl2.Dataproxy.CreateUploadLocationResponse do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.dataproxy.CreateUploadLocationResponse",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :signed_url, 1, type: :string, json_name: "signedUrl"
  field :native_url, 2, type: :string, json_name: "nativeUrl"
  field :expires_at, 3, type: Google.Protobuf.Timestamp, json_name: "expiresAt"

  field :headers, 4,
    repeated: true,
    type: Flyteidl2.Dataproxy.CreateUploadLocationResponse.HeadersEntry,
    map: true
end

defmodule Flyteidl2.Dataproxy.UploadInputsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.dataproxy.UploadInputsRequest",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  oneof :id, 0

  oneof :task, 1

  field :run_id, 1, type: Flyteidl2.Common.RunIdentifier, json_name: "runId", oneof: 0
  field :project_id, 2, type: Flyteidl2.Common.ProjectIdentifier, json_name: "projectId", oneof: 0
  field :task_id, 3, type: Flyteidl2.Task.TaskIdentifier, json_name: "taskId", oneof: 1
  field :task_spec, 4, type: Flyteidl2.Task.TaskSpec, json_name: "taskSpec", oneof: 1
  field :trigger_name, 5, type: Flyteidl2.Common.TriggerName, json_name: "triggerName", oneof: 1
  field :inputs, 6, type: Flyteidl2.Task.Inputs
  field :base_dir, 7, type: :string, json_name: "baseDir"
  field :queue, 8, type: :string
  field :for_trigger, 9, type: :bool, json_name: "forTrigger"
end

defmodule Flyteidl2.Dataproxy.UploadInputsResponse do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.dataproxy.UploadInputsResponse",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :offloaded_input_data, 1,
    type: Flyteidl2.Common.OffloadedInputData,
    json_name: "offloadedInputData"
end

defmodule Flyteidl2.Dataproxy.PreSignedURLs do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.dataproxy.PreSignedURLs",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :signed_url, 1, repeated: true, type: :string, json_name: "signedUrl"
  field :expires_at, 2, type: Google.Protobuf.Timestamp, json_name: "expiresAt"
end

defmodule Flyteidl2.Dataproxy.CreateDownloadLinkRequest do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.dataproxy.CreateDownloadLinkRequest",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  oneof :source, 0

  field :artifact_type, 1,
    type: Flyteidl2.Dataproxy.ArtifactType,
    json_name: "artifactType",
    enum: true,
    deprecated: false

  field :expires_in, 2, type: Google.Protobuf.Duration, json_name: "expiresIn"

  field :action_attempt_id, 3,
    type: Flyteidl2.Common.ActionAttemptIdentifier,
    json_name: "actionAttemptId",
    oneof: 0

  field :app_id, 4, type: Flyteidl2.App.Identifier, json_name: "appId", oneof: 0
  field :task_id, 5, type: Flyteidl2.Task.TaskIdentifier, json_name: "taskId", oneof: 0
end

defmodule Flyteidl2.Dataproxy.CreateDownloadLinkResponse do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.dataproxy.CreateDownloadLinkResponse",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :pre_signed_urls, 1, type: Flyteidl2.Dataproxy.PreSignedURLs, json_name: "preSignedUrls"
end

defmodule Flyteidl2.Dataproxy.GetActionDataRequest do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.dataproxy.GetActionDataRequest",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :action_id, 1,
    type: Flyteidl2.Common.ActionIdentifier,
    json_name: "actionId",
    deprecated: false

  field :run_source, 2, type: Flyteidl2.Workflow.RunSource, json_name: "runSource", enum: true
end

defmodule Flyteidl2.Dataproxy.GetActionDataResponse do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.dataproxy.GetActionDataResponse",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :inputs, 1, type: Flyteidl2.Task.Inputs
  field :outputs, 2, type: Flyteidl2.Task.Outputs
  field :inputs_uri, 3, type: :string, json_name: "inputsUri"
  field :outputs_uri, 4, type: :string, json_name: "outputsUri"
end

defmodule Flyteidl2.Dataproxy.TailLogsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.dataproxy.TailLogsRequest",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  oneof :pod_selector, 0

  field :action_id, 1,
    type: Flyteidl2.Common.ActionIdentifier,
    json_name: "actionId",
    deprecated: false

  field :attempt, 2, type: :uint32, deprecated: false
  field :primary_pod, 6, type: :bool, json_name: "primaryPod", oneof: 0
  field :all_pods, 5, type: :bool, json_name: "allPods", oneof: 0
  field :pod_name, 3, type: :string, json_name: "podName", oneof: 0

  field :connector_endpoint, 4,
    proto3_optional: true,
    type: :string,
    json_name: "connectorEndpoint"
end

defmodule Flyteidl2.Dataproxy.TailLogsResponse.Logs do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.dataproxy.TailLogsResponse.Logs",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :lines, 1, repeated: true, type: Flyteidl2.Logs.Dataplane.LogLine
  field :container, 2, type: Flyteidl2.Logs.Dataplane.ContainerIdentifier
end

defmodule Flyteidl2.Dataproxy.TailLogsResponse do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.dataproxy.TailLogsResponse",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :logs, 1, repeated: true, type: Flyteidl2.Dataproxy.TailLogsResponse.Logs
end

defmodule Flyteidl2.Dataproxy.DataProxyService.Service do
  @moduledoc false

  use GRPC.Service,
    name: "flyteidl2.dataproxy.DataProxyService",
    protoc_gen_elixir_version: "0.17.1"

  rpc :CreateUploadLocation,
      Flyteidl2.Dataproxy.CreateUploadLocationRequest,
      Flyteidl2.Dataproxy.CreateUploadLocationResponse

  rpc :UploadInputs,
      Flyteidl2.Dataproxy.UploadInputsRequest,
      Flyteidl2.Dataproxy.UploadInputsResponse

  rpc :CreateDownloadLink,
      Flyteidl2.Dataproxy.CreateDownloadLinkRequest,
      Flyteidl2.Dataproxy.CreateDownloadLinkResponse

  rpc :GetActionData,
      Flyteidl2.Dataproxy.GetActionDataRequest,
      Flyteidl2.Dataproxy.GetActionDataResponse

  rpc :TailLogs, Flyteidl2.Dataproxy.TailLogsRequest, stream(Flyteidl2.Dataproxy.TailLogsResponse)

  rpc :GetStorageCredentials,
      Flyteidl2.Dataproxy.GetStorageCredentialsRequest,
      Flyteidl2.Dataproxy.GetStorageCredentialsResponse

  rpc :GetRegistryCredentials,
      Flyteidl2.Dataproxy.GetRegistryCredentialsRequest,
      Flyteidl2.Dataproxy.GetRegistryCredentialsResponse
end

defmodule Flyteidl2.Dataproxy.DataProxyService.Stub do
  @moduledoc false

  use GRPC.Stub, service: Flyteidl2.Dataproxy.DataProxyService.Service
end
