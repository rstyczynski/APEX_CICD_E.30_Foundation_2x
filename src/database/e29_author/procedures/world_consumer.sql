create or replace procedure world_consumer (
    p_request varchar2
) as
begin
    e29_bridge.legacy_write('World', p_request);
end;
/


-- sqlcl_snapshot {"hash":"c350f0372237b86dc40e063452e616d15ff56d0c","type":"PROCEDURE","name":"WORLD_CONSUMER","schemaName":"E29_AUTHOR","sxml":""}