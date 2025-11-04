-- snapshots/snapshot_session_summary.sql
-- Snapshot of the output table (session_summary)

{% snapshot snapshot_session_summary %}
  {{ config(
      target_schema='SNAPSHOTS',
      unique_key='SESSIONID',
      strategy='timestamp',
      updated_at='TS'
  ) }}
  select * from  {{ ref('session_summary') }}
{% endsnapshot %}