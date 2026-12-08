-- liquibase formatted sql
-- changeset E29_AUTHOR:1796684066790 stripComments:false  logicalFilePath:e29-baseline/e29_author/procedures/world_consumer.sql
-- sqlcl_snapshot src/database/e29_author/procedures/world_consumer.sql:null:c350f0372237b86dc40e063452e616d15ff56d0c:create

create or replace procedure world_consumer (
    p_request varchar2
) as
begin
    e29_bridge.legacy_write('World', p_request);
end;
/

