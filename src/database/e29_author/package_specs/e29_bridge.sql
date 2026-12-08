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


-- sqlcl_snapshot {"hash":"69a0603071e0464d30c2d4fe1948b922ffc5e1e2","type":"PACKAGE_SPEC","name":"E29_BRIDGE","schemaName":"E29_AUTHOR","sxml":""}