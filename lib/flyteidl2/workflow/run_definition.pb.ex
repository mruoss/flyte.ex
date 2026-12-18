defmodule Flyteidl2.Workflow.ConditionPromptType do
  @moduledoc false

  use Protobuf,
    enum: true,
    full_name: "flyteidl2.workflow.ConditionPromptType",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :CONDITION_PROMPT_TYPE_UNSPECIFIED, 0
  field :CONDITION_PROMPT_TYPE_TEXT, 1
  field :CONDITION_PROMPT_TYPE_MARKDOWN, 2
end

defmodule Flyteidl2.Workflow.ActionType do
  @moduledoc false

  use Protobuf,
    enum: true,
    full_name: "flyteidl2.workflow.ActionType",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :ACTION_TYPE_UNSPECIFIED, 0
  field :ACTION_TYPE_TASK, 1
  field :ACTION_TYPE_TRACE, 2
  field :ACTION_TYPE_CONDITION, 3
end

defmodule Flyteidl2.Workflow.RetryBudget do
  @moduledoc false

  use Protobuf,
    enum: true,
    full_name: "flyteidl2.workflow.RetryBudget",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :RETRY_BUDGET_UNSPECIFIED, 0
  field :RETRY_BUDGET_USER, 1
  field :RETRY_BUDGET_SYSTEM, 2
end

defmodule Flyteidl2.Workflow.RunSource do
  @moduledoc false

  use Protobuf,
    enum: true,
    full_name: "flyteidl2.workflow.RunSource",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :RUN_SOURCE_UNSPECIFIED, 0
  field :RUN_SOURCE_WEB, 1
  field :RUN_SOURCE_CLI, 2
  field :RUN_SOURCE_SCHEDULE_TRIGGER, 3
  field :RUN_SOURCE_TRACKED, 4
  field :RUN_SOURCE_ARTIFACT_TRIGGER, 5
end

defmodule Flyteidl2.Workflow.ErrorInfo.Kind do
  @moduledoc false

  use Protobuf,
    enum: true,
    full_name: "flyteidl2.workflow.ErrorInfo.Kind",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :KIND_UNSPECIFIED, 0
  field :KIND_USER, 1
  field :KIND_SYSTEM, 2
end

defmodule Flyteidl2.Workflow.ClusterEvent.Type do
  @moduledoc false

  use Protobuf,
    enum: true,
    full_name: "flyteidl2.workflow.ClusterEvent.Type",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :TYPE_UNSPECIFIED, 0
  field :TYPE_NORMAL, 1
  field :TYPE_WARNING, 2
end

defmodule Flyteidl2.Workflow.Run.LabelsEntry do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.workflow.Run.LabelsEntry",
    map: true,
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :key, 1, type: :string
  field :value, 2, type: :string
end

defmodule Flyteidl2.Workflow.Run.AnnotationsEntry do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.workflow.Run.AnnotationsEntry",
    map: true,
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :key, 1, type: :string
  field :value, 2, type: :string
end

defmodule Flyteidl2.Workflow.Run do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.workflow.Run",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :action, 1, type: Flyteidl2.Workflow.Action
  field :labels, 2, repeated: true, type: Flyteidl2.Workflow.Run.LabelsEntry, map: true
  field :annotations, 3, repeated: true, type: Flyteidl2.Workflow.Run.AnnotationsEntry, map: true
end

defmodule Flyteidl2.Workflow.RunDetails do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.workflow.RunDetails",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :run_spec, 1, type: Flyteidl2.Task.RunSpec, json_name: "runSpec"
  field :action, 2, type: Flyteidl2.Workflow.ActionDetails
end

defmodule Flyteidl2.Workflow.TaskAction do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.workflow.TaskAction",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :id, 1, type: Flyteidl2.Task.TaskIdentifier
  field :spec, 2, type: Flyteidl2.Task.TaskSpec, deprecated: false
  field :cache_key, 3, type: Google.Protobuf.StringValue, json_name: "cacheKey"
  field :queue, 4, type: :string
end

defmodule Flyteidl2.Workflow.TraceAction do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.workflow.TraceAction",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :name, 1, type: :string, deprecated: false
  field :phase, 2, type: Flyteidl2.Common.ActionPhase, enum: true
  field :start_time, 3, type: Google.Protobuf.Timestamp, json_name: "startTime"
  field :end_time, 4, proto3_optional: true, type: Google.Protobuf.Timestamp, json_name: "endTime"
  field :outputs, 5, type: Flyteidl2.Task.OutputReferences
  field :spec, 6, type: Flyteidl2.Task.TraceSpec, deprecated: false
end

defmodule Flyteidl2.Workflow.ConditionAction do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.workflow.ConditionAction",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :name, 1, type: :string, deprecated: false
  field :type, 6, type: Flyteidl2.Core.LiteralType
  field :prompt, 7, type: :string, deprecated: false
  field :description, 8, type: :string, deprecated: false

  field :prompt_type, 9,
    type: Flyteidl2.Workflow.ConditionPromptType,
    json_name: "promptType",
    enum: true

  field :timeout, 10, type: Google.Protobuf.Duration
  field :webhook, 11, type: Flyteidl2.Workflow.ConditionWebhook
end

defmodule Flyteidl2.Workflow.ConditionWebhook do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.workflow.ConditionWebhook",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :url, 1, type: :string
  field :payload, 2, type: Google.Protobuf.Struct
end

defmodule Flyteidl2.Workflow.TaskActionMetadata do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.workflow.TaskActionMetadata",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :id, 1, type: Flyteidl2.Task.TaskIdentifier
  field :task_type, 2, type: :string, json_name: "taskType"
  field :short_name, 3, type: :string, json_name: "shortName"
  field :queue, 4, proto3_optional: true, type: :string
end

defmodule Flyteidl2.Workflow.TraceActionMetadata do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.workflow.TraceActionMetadata",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :name, 1, type: :string
end

defmodule Flyteidl2.Workflow.ConditionActionMetadata do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.workflow.ConditionActionMetadata",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :name, 1, type: :string
  field :type, 5, type: Flyteidl2.Core.LiteralType
end

defmodule Flyteidl2.Workflow.ActionMetadata do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.workflow.ActionMetadata",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  oneof :spec, 0

  field :parent, 3, type: :string
  field :group, 5, type: :string
  field :executed_by, 6, type: Flyteidl2.Common.EnrichedIdentity, json_name: "executedBy"
  field :task, 7, type: Flyteidl2.Workflow.TaskActionMetadata, oneof: 0
  field :trace, 8, type: Flyteidl2.Workflow.TraceActionMetadata, oneof: 0
  field :condition, 9, type: Flyteidl2.Workflow.ConditionActionMetadata, oneof: 0
  field :action_type, 10, type: Flyteidl2.Workflow.ActionType, json_name: "actionType", enum: true
  field :trigger_id, 11, type: Flyteidl2.Common.TriggerIdentifier, json_name: "triggerId"
  field :environment_name, 12, type: :string, json_name: "environmentName"
  field :funtion_name, 13, type: :string, json_name: "funtionName", deprecated: true
  field :trigger_name, 14, type: :string, json_name: "triggerName"
  field :trigger_type, 15, type: Flyteidl2.Task.TriggerAutomationSpec, json_name: "triggerType"
  field :source, 16, type: Flyteidl2.Workflow.RunSource, enum: true
  field :relation, 17, type: Flyteidl2.Common.Relation
  field :recovered_from, 18, type: Flyteidl2.Common.ActionIdentifier, json_name: "recoveredFrom"
  field :override_applied, 19, type: :bool, json_name: "overrideApplied"
  field :function_name, 20, type: :string, json_name: "functionName"
end

defmodule Flyteidl2.Workflow.ActionStatus do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.workflow.ActionStatus",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :phase, 1, type: Flyteidl2.Common.ActionPhase, enum: true
  field :start_time, 2, type: Google.Protobuf.Timestamp, json_name: "startTime"
  field :end_time, 3, proto3_optional: true, type: Google.Protobuf.Timestamp, json_name: "endTime"
  field :attempts, 4, type: :uint32, deprecated: false

  field :cache_status, 5,
    type: Flyteidl2.Core.CatalogCacheStatus,
    json_name: "cacheStatus",
    enum: true

  field :duration_ms, 6, proto3_optional: true, type: :uint64, json_name: "durationMs"
  field :queued_at, 7, type: Google.Protobuf.Timestamp, json_name: "queuedAt"
  field :worker_assigned_at, 9, type: Google.Protobuf.Timestamp, json_name: "workerAssignedAt"
end

defmodule Flyteidl2.Workflow.AttemptRetryBudget do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.workflow.AttemptRetryBudget",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :budget, 1, type: Flyteidl2.Workflow.RetryBudget, enum: true
  field :failure_number, 2, type: :uint32, json_name: "failureNumber"
  field :max_retries, 3, type: :uint32, json_name: "maxRetries"
end

defmodule Flyteidl2.Workflow.Action do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.workflow.Action",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :id, 1, type: Flyteidl2.Common.ActionIdentifier
  field :metadata, 2, type: Flyteidl2.Workflow.ActionMetadata
  field :status, 3, type: Flyteidl2.Workflow.ActionStatus
end

defmodule Flyteidl2.Workflow.EnrichedAction.ChildrenPhaseCountsEntry do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.workflow.EnrichedAction.ChildrenPhaseCountsEntry",
    map: true,
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :key, 1, type: :int32
  field :value, 2, type: :int32
end

defmodule Flyteidl2.Workflow.EnrichedAction do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.workflow.EnrichedAction",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :action, 1, type: Flyteidl2.Workflow.Action
  field :meets_filter, 2, type: :bool, json_name: "meetsFilter"

  field :children_phase_counts, 3,
    repeated: true,
    type: Flyteidl2.Workflow.EnrichedAction.ChildrenPhaseCountsEntry,
    json_name: "childrenPhaseCounts",
    map: true
end

defmodule Flyteidl2.Workflow.ErrorInfo do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.workflow.ErrorInfo",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :message, 1, type: :string
  field :kind, 2, type: Flyteidl2.Workflow.ErrorInfo.Kind, enum: true
  field :code, 3, type: :string
  field :gpu_fault, 4, type: Flyteidl2.Core.GpuFault, json_name: "gpuFault"
  field :category, 5, type: Flyteidl2.Core.ExecutionError.Category, enum: true
end

defmodule Flyteidl2.Workflow.AbortInfo do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.workflow.AbortInfo",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :reason, 1, type: :string
  field :aborted_by, 2, type: Flyteidl2.Common.EnrichedIdentity, json_name: "abortedBy"
end

defmodule Flyteidl2.Workflow.SignalInfo do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.workflow.SignalInfo",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :signalled_by, 1, type: Flyteidl2.Common.EnrichedIdentity, json_name: "signalledBy"
  field :output, 2, type: Flyteidl2.Core.Literal
end

defmodule Flyteidl2.Workflow.ActionDetails do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.workflow.ActionDetails",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  oneof :result, 0

  oneof :spec, 1

  field :id, 1, type: Flyteidl2.Common.ActionIdentifier
  field :metadata, 2, type: Flyteidl2.Workflow.ActionMetadata
  field :status, 3, type: Flyteidl2.Workflow.ActionStatus
  field :error_info, 4, type: Flyteidl2.Workflow.ErrorInfo, json_name: "errorInfo", oneof: 0
  field :abort_info, 5, type: Flyteidl2.Workflow.AbortInfo, json_name: "abortInfo", oneof: 0
  field :signal_info, 10, type: Flyteidl2.Workflow.SignalInfo, json_name: "signalInfo", oneof: 0
  field :task, 6, type: Flyteidl2.Task.TaskSpec, oneof: 1
  field :trace, 8, type: Flyteidl2.Task.TraceSpec, oneof: 1
  field :condition, 9, type: Flyteidl2.Workflow.ConditionAction, oneof: 1
  field :attempts, 7, repeated: true, type: Flyteidl2.Workflow.ActionAttempt
end

defmodule Flyteidl2.Workflow.ActionAttempt do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.workflow.ActionAttempt",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :phase, 1, type: Flyteidl2.Common.ActionPhase, enum: true
  field :start_time, 2, type: Google.Protobuf.Timestamp, json_name: "startTime"
  field :end_time, 3, proto3_optional: true, type: Google.Protobuf.Timestamp, json_name: "endTime"

  field :error_info, 4,
    proto3_optional: true,
    type: Flyteidl2.Workflow.ErrorInfo,
    json_name: "errorInfo"

  field :attempt, 5, type: :uint32, deprecated: false
  field :log_info, 6, repeated: true, type: Flyteidl2.Core.TaskLog, json_name: "logInfo"
  field :outputs, 7, type: Flyteidl2.Task.OutputReferences
  field :logs_available, 8, type: :bool, json_name: "logsAvailable"

  field :cache_status, 9,
    type: Flyteidl2.Core.CatalogCacheStatus,
    json_name: "cacheStatus",
    enum: true

  field :cluster_events, 10,
    repeated: true,
    type: Flyteidl2.Workflow.ClusterEvent,
    json_name: "clusterEvents"

  field :phase_transitions, 11,
    repeated: true,
    type: Flyteidl2.Workflow.PhaseTransition,
    json_name: "phaseTransitions"

  field :cluster, 12, type: :string
  field :log_context, 13, type: Flyteidl2.Core.LogContext, json_name: "logContext"
  field :cache_metadata, 14, type: Flyteidl2.Common.CacheMetadata, json_name: "cacheMetadata"

  field :retry_budget, 15,
    proto3_optional: true,
    type: Flyteidl2.Workflow.AttemptRetryBudget,
    json_name: "retryBudget"
end

defmodule Flyteidl2.Workflow.ClusterEvent do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.workflow.ClusterEvent",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :occurred_at, 1, type: Google.Protobuf.Timestamp, json_name: "occurredAt"
  field :message, 2, type: :string
  field :type, 3, type: Flyteidl2.Workflow.ClusterEvent.Type, enum: true
  field :reason, 4, type: :string
  field :source_component, 5, type: :string, json_name: "sourceComponent"
  field :count, 6, type: :int32
  field :gpu_fault, 7, type: Flyteidl2.Core.GpuFault, json_name: "gpuFault"
end

defmodule Flyteidl2.Workflow.PhaseTransition do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.workflow.PhaseTransition",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :phase, 1, type: Flyteidl2.Common.ActionPhase, enum: true
  field :start_time, 2, type: Google.Protobuf.Timestamp, json_name: "startTime"
  field :end_time, 3, proto3_optional: true, type: Google.Protobuf.Timestamp, json_name: "endTime"
end

defmodule Flyteidl2.Workflow.ActionEvent do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.workflow.ActionEvent",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :id, 1, type: Flyteidl2.Common.ActionIdentifier, deprecated: false
  field :attempt, 2, type: :uint32, deprecated: false
  field :phase, 3, type: Flyteidl2.Common.ActionPhase, enum: true
  field :version, 4, type: :uint32
  field :start_time, 5, type: Google.Protobuf.Timestamp, json_name: "startTime", deprecated: true
  field :updated_time, 6, type: Google.Protobuf.Timestamp, json_name: "updatedTime"

  field :end_time, 7,
    proto3_optional: true,
    type: Google.Protobuf.Timestamp,
    json_name: "endTime",
    deprecated: true

  field :error_info, 8,
    proto3_optional: true,
    type: Flyteidl2.Workflow.ErrorInfo,
    json_name: "errorInfo"

  field :log_info, 9, repeated: true, type: Flyteidl2.Core.TaskLog, json_name: "logInfo"
  field :log_context, 10, type: Flyteidl2.Core.LogContext, json_name: "logContext"
  field :cluster, 11, type: :string
  field :outputs, 12, type: Flyteidl2.Task.OutputReferences

  field :cache_status, 13,
    type: Flyteidl2.Core.CatalogCacheStatus,
    json_name: "cacheStatus",
    enum: true

  field :cluster_events, 14,
    repeated: true,
    type: Flyteidl2.Workflow.ClusterEvent,
    json_name: "clusterEvents"

  field :reported_time, 15, type: Google.Protobuf.Timestamp, json_name: "reportedTime"
  field :cache_metadata, 16, type: Flyteidl2.Common.CacheMetadata, json_name: "cacheMetadata"
end

defmodule Flyteidl2.Workflow.ActionSpec do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.workflow.ActionSpec",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  oneof :spec, 0

  field :action_id, 1,
    type: Flyteidl2.Common.ActionIdentifier,
    json_name: "actionId",
    deprecated: false

  field :parent_action_name, 2,
    proto3_optional: true,
    type: :string,
    json_name: "parentActionName"

  field :run_spec, 3, type: Flyteidl2.Task.RunSpec, json_name: "runSpec"
  field :input_uri, 4, type: :string, json_name: "inputUri", deprecated: false
  field :run_output_base, 5, type: :string, json_name: "runOutputBase", deprecated: false
  field :task, 6, type: Flyteidl2.Workflow.TaskAction, oneof: 0
  field :condition, 7, type: Flyteidl2.Workflow.ConditionAction, oneof: 0
  field :trace, 10, type: Flyteidl2.Workflow.TraceAction, oneof: 0
  field :group, 8, type: :string
end

defmodule Flyteidl2.Workflow.TaskGroup.RecentStatus do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.workflow.TaskGroup.RecentStatus",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :run_name, 1, type: :string, json_name: "runName"
  field :phase, 2, type: Flyteidl2.Common.ActionPhase, enum: true
end

defmodule Flyteidl2.Workflow.TaskGroup.ErrorCounts do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.workflow.TaskGroup.ErrorCounts",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :user_error, 1, type: :int64, json_name: "userError"
  field :system_error, 2, type: :int64, json_name: "systemError"
  field :unspecified_error, 3, type: :int64, json_name: "unspecifiedError"
end

defmodule Flyteidl2.Workflow.TaskGroup.PhaseCounts do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.workflow.TaskGroup.PhaseCounts",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :phase, 1, type: Flyteidl2.Common.ActionPhase, enum: true
  field :count, 2, type: :int64
end

defmodule Flyteidl2.Workflow.TaskGroup do
  @moduledoc false

  use Protobuf,
    full_name: "flyteidl2.workflow.TaskGroup",
    protoc_gen_elixir_version: "0.17.1",
    syntax: :proto3

  field :task_name, 1, type: :string, json_name: "taskName"
  field :environment_name, 2, type: :string, json_name: "environmentName"
  field :total_runs, 3, type: :int64, json_name: "totalRuns"
  field :latest_run_time, 4, type: Google.Protobuf.Timestamp, json_name: "latestRunTime"

  field :recent_statuses, 5,
    repeated: true,
    type: Flyteidl2.Workflow.TaskGroup.RecentStatus,
    json_name: "recentStatuses"

  field :average_failure_rate, 6, type: :double, json_name: "averageFailureRate"
  field :average_duration, 7, type: Google.Protobuf.Duration, json_name: "averageDuration"
  field :latest_finished_time, 8, type: Google.Protobuf.Timestamp, json_name: "latestFinishedTime"

  field :created_by, 9,
    repeated: true,
    type: Flyteidl2.Common.EnrichedIdentity,
    json_name: "createdBy"

  field :should_delete, 10, type: :bool, json_name: "shouldDelete"
  field :short_name, 11, type: :string, json_name: "shortName"

  field :error_counts, 12,
    type: Flyteidl2.Workflow.TaskGroup.ErrorCounts,
    json_name: "errorCounts"

  field :phase_counts, 13,
    repeated: true,
    type: Flyteidl2.Workflow.TaskGroup.PhaseCounts,
    json_name: "phaseCounts"

  field :average_time_to_running, 14,
    type: Google.Protobuf.Duration,
    json_name: "averageTimeToRunning"
end
