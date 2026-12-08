-- liquibase formatted sql
-- changeset E29_AUTHOR:1796684066812 stripComments:false  logicalFilePath:e29-baseline/e29_author/ref_constraints/e29_requests.greeting_history.sql
-- sqlcl_snapshot src/database/e29_author/ref_constraints/e29_requests.greeting_history.sql:null:e202244842534a52c76d29a22f0f34516038c2e5:create

alter table e29_requests
    add
        foreign key ( greeting_id )
            references greeting_history ( greeting_id )
        enable;

