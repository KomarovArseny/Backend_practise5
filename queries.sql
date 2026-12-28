-- Практическое занятие 5. Запросы частей C3, C4 и заданий E1, E2.
-- ВАЖНО: запускать на чистом состоянии (сначала schema.sql, затем seed.sql), один раз целиком или по порядку.
-- Все SQL-файлы в кодировке UTF-8.

-- C3.1 Количество авторов (ожидается 6)
SELECT COUNT(*) AS authors_count FROM authors;

-- C3.2 Количество книг (ожидается 15)
SELECT COUNT(*) AS books_count FROM books;

-- C3.3 Название и год книг, изданных раньше 1880 года (ожидается 7 строк)
SELECT title, year FROM books WHERE year < 1880 ORDER BY id;

-- C3.4 Количество книг Достоевского, author_id = 2 (ожидается 4)
SELECT COUNT(*) AS dostoevsky_books FROM books WHERE author_id = 2;

-- C3.5 Название и цена книг дороже 500 и в наличии (ожидается 4 строки)
SELECT title, price FROM books WHERE price > 500 AND in_stock = true ORDER BY id;

-- C3.6 Имя и год рождения авторов, родившихся после 1850 (ожидается 2 строки: NULL не попадает)
SELECT name, born_year FROM authors WHERE born_year > 1850 ORDER BY id;

-- C3.7 Название и год книг с 1865 по 1875 включительно через AND (ожидается 4 строки)
SELECT title, year FROM books WHERE year >= 1865 AND year <= 1875 ORDER BY id;

-- C3.8 Количество книг Чехова, author_id = 3 (ожидается 4)
SELECT COUNT(*) AS chekhov_books FROM books WHERE author_id = 3;

-- C3.9 Имена авторов, у которых не указана страна (IS NULL, ожидается 1 строка)
SELECT name FROM authors WHERE country IS NULL;

-- C3.10 Название и год книг Льва Толстого с алиасами (ожидается 3 строки)
SELECT title AS "Название", year AS "Год" FROM books WHERE author_id = 1 ORDER BY id;

-- C4.1 Проверка перед UPDATE: книги Достоевского
SELECT id, title, price FROM books WHERE author_id = 2 ORDER BY id;

-- C4.1 Повышение цен Достоевского на 10% (ожидается UPDATE 4)
UPDATE books SET price = price * 1.10 WHERE author_id = 2;

-- C4.1 Проверка новой цены Идиота (ожидается 528.00)
SELECT title, price FROM books WHERE title = 'Идиот';

-- C4.2 Проверка перед UPDATE: книги раньше 1870 года
SELECT id, title, year FROM books WHERE year < 1870 ORDER BY id;

-- C4.2 Пометить книги раньше 1870 как отсутствующие (ожидается UPDATE 5)
UPDATE books SET in_stock = false WHERE year < 1870;

-- C4.3 Проверка перед DELETE: книга «Палата № 6»
SELECT id, title FROM books WHERE title = 'Палата № 6';

-- C4.3 Удаление «Палаты № 6» (ожидается DELETE 1)
DELETE FROM books WHERE title = 'Палата № 6';

-- C4.4 Добавление автора Иван Тургенев (столбец id не указан)
INSERT INTO authors (name, country, born_year) VALUES ('Иван Тургенев', 'Россия', 1818);

-- C4.4 Узнаём id нового автора Тургенева
SELECT id, name FROM authors WHERE name = 'Иван Тургенев';

-- C4.4 Добавление книги Тургенева с найденным id автора (подзапрос подставляет тот же id)
INSERT INTO books (title, author_id, year, price) VALUES ('Отцы и дети', (SELECT id FROM authors WHERE name = 'Иван Тургенев'), 1862, 400.00);

-- C4 Контрольная проверка: количество книг (ожидается 15)
SELECT COUNT(*) AS books_count FROM books;

-- C4 Контрольная проверка: книг не в наличии (ожидается 5)
SELECT COUNT(*) AS out_of_stock_count FROM books WHERE in_stock = false;

-- E1.1 ALTER TABLE: добавление столбца pages с CHECK (pages > 0)
ALTER TABLE books ADD COLUMN pages INTEGER CHECK (pages > 0);

-- E1.2 Задать число страниц первой книге
UPDATE books SET pages = 1225 WHERE title = 'Война и мир';

-- E1.3 Задать число страниц второй книге
UPDATE books SET pages = 672 WHERE title = 'Преступление и наказание';

-- E1.4 Задать число страниц третьей книге
UPDATE books SET pages = 480 WHERE title = 'Мастер и Маргарита';

-- E1.5 Вывести только книги, у которых указано число страниц (3 строки)
SELECT id, title, pages FROM books WHERE pages IS NOT NULL ORDER BY id;

-- E2.1 Начало транзакции
BEGIN;

-- E2.2 Временное обнуление всех цен внутри транзакции
UPDATE books SET price = 0;

-- E2.3 Проверка внутри транзакции (ожидается 15)
SELECT COUNT(*) AS count_in_transaction FROM books WHERE price = 0;

-- E2.4 Откат транзакции
ROLLBACK;

-- E2.5 Проверка после ROLLBACK (ожидается 0)
SELECT COUNT(*) AS count_after_rollback FROM books WHERE price = 0;
