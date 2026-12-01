defmodule Flyteidl2.Task.FixedRateUnit do
  @moduledoc false

  use Protobuf,
    enum: true,
    full_name: "flyteidl2.task.FixedRateUnit",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :FIXED_RATE_UNIT_UNSPECIFIED, 0
  field :FIXED_RATE_UNIT_MINUTE, 1
  field :FIXED_RATE_UNIT_HOUR, 2
  field :FIXED_RATE_UNIT_DAY, 3
end

defmodule Flyteidl2.Task.TriggerAutomationSpecType do
  @moduledoc false

  use Protobuf,
    enum: true,
    full_name: "flyteidl2.task.TriggerAutomationSpecType",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :TYPE_UNSPECIFIED, 0
  field :TYPE_NONE, 1
  field :TYPE_SCHEDULE, 2
  field :TYPE_ARTIFACT, 3
end

defmodule Flyteidl2.Task.NamedParameter do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.task.NamedParameter",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :name, 1, type: :string
  field :parameter, 2, type: Flyteidl2.Core.Parameter
end

defmodule Flyteidl2.Task.FixedRate do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.task.FixedRate",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :value, 1, type: :uint32, deprecated: false
  field :unit, 2, type: Flyteidl2.Task.FixedRateUnit, enum: true, deprecated: false
  field :start_time, 3, type: Google.Protobuf.Timestamp, json_name: "startTime"
end

defmodule Flyteidl2.Task.Cron do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.task.Cron",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :expression, 1, type: :string, deprecated: false
  field :timezone, 2, type: :string
end

defmodule Flyteidl2.Task.Schedule do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.task.Schedule",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  oneof :expression, 0

  field :rate, 1, type: Flyteidl2.Task.FixedRate, oneof: 0

  field :cron_expression, 2,
    type: :string,
    json_name: "cronExpression",
    oneof: 0,
    deprecated: true

  field :cron, 4, type: Flyteidl2.Task.Cron, oneof: 0
  field :kickoff_time_input_arg, 3, type: :string, json_name: "kickoffTimeInputArg"
end

defmodule Flyteidl2.Task.ArtifactTrigger.PartitionsEntry do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.task.ArtifactTrigger.PartitionsEntry",
    map: true,
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :key, 1, type: :string
  field :value, 2, type: :string
end

defmodule Flyteidl2.Task.ArtifactTrigger.PartitionInputArgsEntry do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.task.ArtifactTrigger.PartitionInputArgsEntry",
    map: true,
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :key, 1, type: :string
  field :value, 2, type: :string
end

defmodule Flyteidl2.Task.ArtifactTrigger do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.task.ArtifactTrigger",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :artifact_name, 1, type: :string, json_name: "artifactName", deprecated: false
  field :version, 2, type: :string
  field :input_arg, 3, type: :string, json_name: "inputArg"

  field :partitions, 4,
    repeated: true,
    type: Flyteidl2.Task.ArtifactTrigger.PartitionsEntry,
    map: true

  field :partition_input_args, 5,
    repeated: true,
    type: Flyteidl2.Task.ArtifactTrigger.PartitionInputArgsEntry,
    json_name: "partitionInputArgs",
    map: true

  field :project, 6, type: :string
  field :domain, 7, type: :string
end

defmodule Flyteidl2.Task.TriggerAutomationSpec do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.task.TriggerAutomationSpec",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  oneof :automation, 0

  field :type, 1, type: Flyteidl2.Task.TriggerAutomationSpecType, enum: true, deprecated: false
  field :schedule, 2, type: Flyteidl2.Task.Schedule, oneof: 0
  field :artifact, 3, type: Flyteidl2.Task.ArtifactTrigger, oneof: 0
end

defmodule Flyteidl2.Task.NamedLiteral do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.task.NamedLiteral",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :name, 1, type: :string
  field :value, 2, type: Flyteidl2.Core.Literal
end

defmodule Flyteidl2.Task.OutputReferences do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.task.OutputReferences",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :output_uri, 1, type: :string, json_name: "outputUri"
  field :report_uri, 2, type: :string, json_name: "reportUri"
end

defmodule Flyteidl2.Task.Inputs do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.task.Inputs",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :literals, 1, repeated: true, type: Flyteidl2.Task.NamedLiteral
  field :context, 2, repeated: true, type: Flyteidl2.Core.KeyValuePair
end

defmodule Flyteidl2.Task.ActionOverridesData.InputUrisEntry do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.task.ActionOverridesData.InputUrisEntry",
    map: true,
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :key, 1, type: :string
  field :value, 2, type: :string
end

defmodule Flyteidl2.Task.ActionOverridesData.CodeBundlesEntry do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.task.ActionOverridesData.CodeBundlesEntry",
    map: true,
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :key, 1, type: :string
  field :value, 2, type: Flyteidl2.Task.ActionCodeBundle
end

defmodule Flyteidl2.Task.ActionOverridesData do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.task.ActionOverridesData",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :input_uris, 1,
    repeated: true,
    type: Flyteidl2.Task.ActionOverridesData.InputUrisEntry,
    json_name: "inputUris",
    map: true

  field :code_bundles, 2,
    repeated: true,
    type: Flyteidl2.Task.ActionOverridesData.CodeBundlesEntry,
    json_name: "codeBundles",
    map: true

  field :ancestor_actions, 3, repeated: true, type: :string, json_name: "ancestorActions"
end

defmodule Flyteidl2.Task.ActionCodeBundle do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.task.ActionCodeBundle",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :tgz, 1, type: :string, deprecated: false
  field :version, 2, type: :string
end

defmodule Flyteidl2.Task.ProducedArtifact do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.task.ProducedArtifact",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :output, 1, type: :string, deprecated: false
  field :name, 2, type: :string, deprecated: false
  field :version, 3, type: :string
  field :info, 4, type: Flyteidl2.Core.ArtifactInfo
  field :type, 5, type: Flyteidl2.Core.LiteralType

  field :parent_artifacts, 6,
    repeated: true,
    type: Flyteidl2.Core.ArtifactVersionId,
    json_name: "parentArtifacts",
    deprecated: false

  field :partitions, 7, type: Flyteidl2.Core.Partitions
  field :time_partition, 8, type: Flyteidl2.Core.TimePartition, json_name: "timePartition"
end

defmodule Flyteidl2.Task.Outputs do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.task.Outputs",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :literals, 1, repeated: true, type: Flyteidl2.Task.NamedLiteral

  field :produced_artifacts, 3,
    repeated: true,
    type: Flyteidl2.Task.ProducedArtifact,
    json_name: "producedArtifacts"
end
