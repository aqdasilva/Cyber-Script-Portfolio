CREATE TABLE equipment (
    equipment_id INTEGER PRIMARY KEY,
    item_name TEXT NOT NULL,
    borrowed_by TEXT,
    status TEXT NOT NULL
);

INSERT INTO equipment (item_name, borrowed_by, status) VALUES
    ('tablet',    'Daniel', 'Not Available'),
    ('laptop',    'Sofia',  'Not Available'),
    ('camera',    NULL,     'Available'),
    ('projector', NULL,     'Available'),
    ('laptop',    'Maya',   'Not Available');