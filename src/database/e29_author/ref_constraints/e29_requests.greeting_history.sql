alter table e29_requests
    add
        foreign key ( greeting_id )
            references greeting_history ( greeting_id )
        enable;


-- sqlcl_snapshot {"hash":"e202244842534a52c76d29a22f0f34516038c2e5","type":"REF_CONSTRAINT","name":"E29_REQUESTS.GREETING_HISTORY","schemaName":"E29_AUTHOR","sxml":""}