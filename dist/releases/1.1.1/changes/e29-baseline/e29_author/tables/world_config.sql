-- liquibase formatted sql
-- changeset E29_AUTHOR:1796684067150 stripComments:false  logicalFilePath:e29-baseline/e29_author/tables/world_config.sql
-- sqlcl_snapshot src/database/e29_author/tables/world_config.sql:null:74401c9d651336bf6004466919d3fabec625afd2:create

create table world_config (
    config_id        number,
    prefix           varchar2(30 char),
    default_entry_id number
);

alter table world_config add check ( config_id = 1 ) enable;

alter table world_config add primary key ( config_id )
    using index enable;

