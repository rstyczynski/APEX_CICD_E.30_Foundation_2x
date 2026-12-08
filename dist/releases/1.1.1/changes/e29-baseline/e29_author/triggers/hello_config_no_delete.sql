-- liquibase formatted sql
-- changeset E29_AUTHOR:1796684067267 stripComments:false  logicalFilePath:e29-baseline/e29_author/triggers/hello_config_no_delete.sql
-- sqlcl_snapshot src/database/e29_author/triggers/hello_config_no_delete.sql:null:fa742bef7a607471d493db9ba3cf0cb02cdd7d10:create

create or replace editionable trigger hello_config_no_delete before
    delete on hello_config
begin
    raise_application_error(-20313, 'Hello configuration cannot be deleted');
end;
/

alter trigger hello_config_no_delete enable;

