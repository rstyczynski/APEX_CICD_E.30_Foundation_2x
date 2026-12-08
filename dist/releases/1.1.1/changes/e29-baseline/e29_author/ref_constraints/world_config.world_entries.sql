-- liquibase formatted sql
-- changeset E29_AUTHOR:1796684066856 stripComments:false  logicalFilePath:e29-baseline/e29_author/ref_constraints/world_config.world_entries.sql
-- sqlcl_snapshot src/database/e29_author/ref_constraints/world_config.world_entries.sql:null:8eb98b80d3ca26512d0f77899fd5232b8b646330:create

alter table world_config
    add
        foreign key ( default_entry_id )
            references world_entries ( entry_id )
        enable;

