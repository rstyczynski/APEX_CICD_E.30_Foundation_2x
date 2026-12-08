-- liquibase formatted sql
-- changeset E29_AUTHOR:1796684066867 stripComments:false  logicalFilePath:e29-baseline/e29_author/tables/e29_consumers.sql
-- sqlcl_snapshot src/database/e29_author/tables/e29_consumers.sql:null:baf35c8b44f8b361dafabe12fcbff59fc7e451c3:create

create table e29_consumers (
    component   varchar2(20 byte),
    version     varchar2(20 byte) not null enable,
    maintenance number(1, 0) default 0 not null enable
);

alter table e29_consumers
    add
        check ( maintenance in ( 0, 1 ) ) enable;

alter table e29_consumers add primary key ( component )
    using index enable;

