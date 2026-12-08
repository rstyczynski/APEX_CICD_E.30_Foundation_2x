-- liquibase formatted sql
-- changeset E29_AUTHOR:1796684066711 stripComments:false  logicalFilePath:e29-baseline/e29_author/package_specs/e29_bridge.sql
-- sqlcl_snapshot src/database/e29_author/package_specs/e29_bridge.sql:null:69a0603071e0464d30c2d4fe1948b922ffc5e1e2:create

create or replace package e29_bridge authid definer as
    procedure legacy_write (
        p_component varchar2,
        p_request   varchar2
    );

    procedure template_write (
        p_component  varchar2,
        p_request    varchar2,
        p_template   varchar2,
        p_parameters sys.odcivarchar2list
    );

    function read_message (
        p_request varchar2
    ) return varchar2;

end;
/

