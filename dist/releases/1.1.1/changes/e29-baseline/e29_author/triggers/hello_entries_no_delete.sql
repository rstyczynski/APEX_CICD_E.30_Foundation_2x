-- liquibase formatted sql
-- changeset E29_AUTHOR:1796684067312 stripComments:false  logicalFilePath:e29-baseline/e29_author/triggers/hello_entries_no_delete.sql
-- sqlcl_snapshot src/database/e29_author/triggers/hello_entries_no_delete.sql:null:069bb5891a6ab12a429364ad15e4f6ea3b511ae6:create

create or replace editionable trigger hello_entries_no_delete before
    delete on hello_entries
begin
    raise_application_error(-20311, 'Deactivate Hello entries instead of deleting');
end;
/

alter trigger hello_entries_no_delete enable;

