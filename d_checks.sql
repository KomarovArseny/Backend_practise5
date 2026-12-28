-- Часть D. Проверки ограничений. Запускать ПОСЛЕ schema.sql и seed.sql (ДО C4 либо независимо).
-- Команды D1–D5 НАМЕРЕННО завершаются ошибками PostgreSQL.
-- Не запускайте файл с флагом psql -v ON_ERROR_STOP=1 — иначе psql остановится на первой ошибке.
-- Удобнее запускать каждую команду по отдельности в интерактивном psql -U postgres -d library.

-- D1: Книга без названия (NOT NULL)
INSERT INTO books (author_id, year, price) VALUES (1, 2000, 100.00);

-- D2: Книга с годом 3000 (CHECK)
INSERT INTO books (title, author_id, year, price) VALUES ('Проверка года', 1, 3000, 100.00);

-- D3: Повтор автора «Лев Толстой» (UNIQUE)
INSERT INTO authors (name, country, born_year) VALUES ('Лев Толстой', 'Россия', 1828);

-- D4: Год книги — текст abc (тип INTEGER)
INSERT INTO books (title, author_id, year, price) VALUES ('Проверка типа', 1, 'abc', 100.00);

-- D5: Страна длиннее 50 символов (VARCHAR(50))
INSERT INTO authors (name, country) VALUES ('Тест длины страны', repeat('Р', 60));

-- D6: Книга с несуществующим author_id = 999 (без внешнего ключа)
INSERT INTO books (title, author_id) VALUES ('Сирота', 999);

-- D6: убедиться, что «Сирота» добавилась, и сразу удалить её (чтобы в E2 count не вернул 1 из-за price = 0):
SELECT id, title, author_id, price FROM books WHERE author_id = 999;
DELETE FROM books WHERE author_id = 999;
