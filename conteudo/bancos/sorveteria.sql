-- O total vendido em cada dia. No dia 4, a loja da Praia não abriu.
CREATE TABLE vendas (dia TEXT, loja TEXT, valor INTEGER);
INSERT INTO vendas VALUES
    ('2026-01-01', 'Centro', 100), ('2026-01-01', 'Praia', 300),
    ('2026-01-02', 'Centro', 150), ('2026-01-02', 'Praia', 250),
    ('2026-01-03', 'Centro', 150), ('2026-01-03', 'Praia', 500),
    ('2026-01-04', 'Centro', 80),
    ('2026-01-05', 'Centro', 200), ('2026-01-05', 'Praia', 400);
