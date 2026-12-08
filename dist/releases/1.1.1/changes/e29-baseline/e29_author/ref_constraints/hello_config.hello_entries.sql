-- liquibase formatted sql
-- changeset E29_AUTHOR:1796684066834 stripComments:false  logicalFilePath:e29-baseline/e29_author/ref_constraints/hello_config.hello_entries.sql
-- sqlcl_snapshot src/database/e29_author/ref_constraints/hello_config.hello_entries.sql:null:4ec1cc7f8c23b111de92e96fb425d78eb9709e2d:create

alter table hello_config
    add
        foreign key ( default_entry_id )
            references hello_entries ( entry_id )
        enable;

