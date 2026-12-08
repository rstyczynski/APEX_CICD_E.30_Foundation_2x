-- liquibase formatted sql
-- changeset E29_AUTHOR:1796684066911 stripComments:false  logicalFilePath:e29-baseline/e29_author/tables/e29_requests.sql
-- sqlcl_snapshot src/database/e29_author/tables/e29_requests.sql:null:2b42dd72d8edeb755ca4532331474a1f8cc283ce:create

create table e29_requests (
    request_id    varchar2(80 byte),
    component     varchar2(20 byte) not null enable,
    contract      varchar2(20 byte) not null enable,
    greeting_id   number not null enable,
    greeting_text varchar2(261 byte) not null enable
);

alter table e29_requests add primary key ( request_id )
    using index enable;

