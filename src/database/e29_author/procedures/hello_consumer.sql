create or replace procedure hello_consumer (
    p_request varchar2
) as
begin
    e29_bridge.legacy_write('Hello', p_request);
end;
/


-- sqlcl_snapshot {"hash":"60b3958367a6ce24e3bf596eb0a917e361e3cd08","type":"PROCEDURE","name":"HELLO_CONSUMER","schemaName":"E29_AUTHOR","sxml":""}