select
    uc."USERID" as USERID,
    uc."SESSIONID" as SESSIONID,
    uc."CHANNEL" as CHANNEL,
    st."TS" as TS
from {{ ref('user_session_channel') }} uc
join {{ ref('session_timestamp') }} st
  on uc."SESSIONID" = st."SESSIONID"