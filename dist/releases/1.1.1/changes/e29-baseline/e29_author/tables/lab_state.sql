-- liquibase formatted sql
-- changeset E29_AUTHOR:1796684067126 stripComments:false  logicalFilePath:e29-baseline/e29_author/tables/lab_state.sql
-- sqlcl_snapshot src/database/e29_author/tables/lab_state.sql:null:ec658061d5670fe1e1b13d7aa9124f14ba8c6a38:create

create table lab_state (
    state_key  varchar2(30 byte),
    parent_key varchar2(30 byte),
    state      varchar2(20 byte),
    reason     varchar2(1000 byte)
);

alter table lab_state
    add
        check ( state in ( 'ready', 'maintenance', 'failed' ) ) enable;

alter table lab_state add primary key ( state_key )
    using index enable;

