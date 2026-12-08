-- liquibase formatted sql
-- changeset E29_AUTHOR:1796684066620 stripComments:false  logicalFilePath:e29-baseline/e29_author/package_bodies/e29_bridge.sql
-- sqlcl_snapshot src/database/e29_author/package_bodies/e29_bridge.sql:null:58eb189474c62b2a0104ab5ff7989b5eac9775f8:create

create or replace package body e29_bridge as

    procedure save_message (
        c             varchar2,
        r             varchar2,
        contract_name varchar2
    ) is
        m   number;
        v   varchar2(261);
        n   number;
        gid number;
    begin
        savepoint e29_request;
        select
            maintenance
        into m
        from
            e29_consumers
        where
            component = c;

        if m <> 0 then
            raise_application_error(-20201, 'component maintenance');
        end if;
        select
            count(*)
        into n
        from
            e29_requests
        where
            request_id = r;

        if n <> 0 then
            raise_application_error(-20202, 'duplicate request');
        end if;
  -- The actual application API serializes this history insert with its existing
  -- readiness lock. The new row is identified within that same transaction.
        v := lab_runtime.record_greeting;
        select
            max(greeting_id)
        into gid
        from
            greeting_history;

        insert into e29_requests values ( r,
                                          c,
                                          contract_name,
                                          gid,
                                          v );

    exception
        when others then
            rollback to e29_request;
            raise;
    end;

    procedure legacy_write (
        p_component varchar2,
        p_request   varchar2
    ) is
    begin
        save_message(p_component, p_request, 'legacy');
    end;

    procedure template_write (
        p_component  varchar2,
        p_request    varchar2,
        p_template   varchar2,
        p_parameters sys.odcivarchar2list
    ) is
    begin
        if p_template <> 'configured-greeting'
        or p_parameters.count <> 1
        or p_parameters(1) <> p_component then
            raise_application_error(-20203, 'unsupported template/parameters');
        end if;

        save_message(p_component, p_request, 'template');
    end;

    function read_message (
        p_request varchar2
    ) return varchar2 is
        v varchar2(261);
    begin
        select
            h.greeting_text
        into v
        from
                 e29_requests r
            join greeting_history h on h.greeting_id = r.greeting_id
        where
            r.request_id = p_request;

        return v;
    end;

end;
/

