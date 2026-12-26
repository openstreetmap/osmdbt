BEGIN;

INSERT INTO nodes (node_id, version, changeset_id, latitude, longitude, "timestamp", tile, visible, redaction_id)
    VALUES (10, 1, 1, 10000000, 20000000, '2020-02-20T20:20:10Z', 0, true, 10),
           (11, 1, 1, 11000000, 21000000, '2020-02-20T20:20:10Z', 0, true, NULL),
           (12, 1, 1, 12000000, 22000000, '2020-02-20T20:20:10Z', 0, true, NULL);

INSERT INTO node_tags (node_id, version, k, v)
    VALUES (10, 1, 'name', 'secret'),
           (11, 1, 'name', 'node 11'),
           (12, 1, 'name', 'node 12');

INSERT INTO ways (way_id, version, changeset_id, "timestamp", visible, redaction_id)
    VALUES (20, 1, 1, '2020-02-20T20:20:20Z', true, 10),
           (21, 1, 1, '2020-02-20T20:20:20Z', true, NULL);

INSERT INTO way_nodes (way_id, version, sequence_id, node_id)
    VALUES (20, 1, 0, 11),
           (20, 1, 1, 12),
           (21, 1, 0, 11),
           (21, 1, 1, 12);

INSERT INTO way_tags (way_id, version, k, v)
    VALUES (20, 1, 'name', 'secret'),
           (21, 1, 'name', 'way 21');

INSERT INTO relations (relation_id, version, changeset_id, "timestamp", visible, redaction_id)
    VALUES (30, 1, 1, '2020-02-20T20:20:30Z', true, 10),
           (31, 1, 1, '2020-02-20T20:20:30Z', true, NULL);

INSERT INTO relation_members (relation_id, version, sequence_id, member_type, member_id, member_role)
    VALUES (30, 1, 0, 'Way', 21, 'outer'),
           (31, 1, 0, 'Way', 21, 'outer');

INSERT INTO relation_tags (relation_id, version, k, v)
    VALUES (30, 1, 'name', 'secret'),
           (31, 1, 'name', 'relation 31');

COMMIT;
