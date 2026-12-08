-- liquibase formatted sql
-- changeset E29_AUTHOR:1796684066763 stripComments:false  logicalFilePath:e29-baseline/e29_author/procedures/hello_consumer.sql
-- sqlcl_snapshot src/database/e29_author/procedures/hello_consumer.sql:null:60b3958367a6ce24e3bf596eb0a917e361e3cd08:create

create or replace procedure hello_consumer (
    p_request varchar2
) as
begin
    e29_bridge.legacy_write('Hello', p_request);
end;
/

