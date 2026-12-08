-- liquibase formatted sql
-- changeset E29_AUTHOR:1796684067229 stripComments:false  logicalFilePath:e29-baseline/e29_author/triggers/greeting_history_insert_guard.sql
-- sqlcl_snapshot src/database/e29_author/triggers/greeting_history_insert_guard.sql:null:cafd28f9c7a8f90364a7db753cd11815b1763318:create

create or replace editionable trigger greeting_history_insert_guard before
    insert on greeting_history
begin
    lab_runtime.assert_ready;
end;
/

alter trigger greeting_history_insert_guard enable;

