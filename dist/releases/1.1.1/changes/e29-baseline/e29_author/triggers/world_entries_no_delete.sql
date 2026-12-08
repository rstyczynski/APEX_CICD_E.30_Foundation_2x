-- liquibase formatted sql
-- changeset E29_AUTHOR:1796684067389 stripComments:false  logicalFilePath:e29-baseline/e29_author/triggers/world_entries_no_delete.sql
-- sqlcl_snapshot src/database/e29_author/triggers/world_entries_no_delete.sql:null:9baaace8cc0097746ccb8f1fc2653eef89d5c035:create

create or replace editionable trigger world_entries_no_delete before
    delete on world_entries
begin
    raise_application_error(-20321, 'Deactivate World entries instead of deleting');
end;
/

alter trigger world_entries_no_delete enable;

