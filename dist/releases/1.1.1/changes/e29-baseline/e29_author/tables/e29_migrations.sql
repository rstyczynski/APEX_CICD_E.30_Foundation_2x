-- liquibase formatted sql
-- changeset E29_AUTHOR:1796684066892 stripComments:false  logicalFilePath:e29-baseline/e29_author/tables/e29_migrations.sql
-- sqlcl_snapshot src/database/e29_author/tables/e29_migrations.sql:null:f2ed009fde981e51e9db1d10592e902c023db814:create

create table e29_migrations (
    component varchar2(20 byte),
    version   varchar2(20 byte) not null enable
);

alter table e29_migrations add primary key ( component )
    using index enable;

