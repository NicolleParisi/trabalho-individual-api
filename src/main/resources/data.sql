INSERT INTO livro (titulo, qtd_paginas, autor, data_publicacao, editora) 
SELECT 'Harry Potter e a Pedra Filosofal', 264, 'J.K. Rowling', '1997-06-26', 'Rocco'
WHERE NOT EXISTS (SELECT 1 FROM livro WHERE titulo = 'Harry Potter e a Pedra Filosofal');

INSERT INTO livro (titulo, qtd_paginas, autor, data_publicacao, editora) 
SELECT 'Harry Potter e a Câmara Secreta', 288, 'J.K. Rowling', '1998-07-02', 'Rocco'
WHERE NOT EXISTS (SELECT 1 FROM livro WHERE titulo = 'Harry Potter e a Câmara Secreta');

INSERT INTO livro (titulo, qtd_paginas, autor, data_publicacao, editora) 
SELECT 'Harry Potter e o Prisioneiro de Azkaban', 348, 'J.K. Rowling', '1999-07-08', 'Rocco'
WHERE NOT EXISTS (SELECT 1 FROM livro WHERE titulo = 'Harry Potter e o Prisioneiro de Azkaban');

INSERT INTO livro (titulo, qtd_paginas, autor, data_publicacao, editora) 
SELECT 'Harry Potter e o Cálice de Fogo', 636, 'J.K. Rowling', '2000-07-08', 'Rocco'
WHERE NOT EXISTS (SELECT 1 FROM livro WHERE titulo = 'Harry Potter e o Cálice de Fogo');

INSERT INTO livro (titulo, qtd_paginas, autor, data_publicacao, editora) 
SELECT 'Harry Potter e a Ordem da Fênix', 798, 'J.K. Rowling', '2003-06-21', 'Rocco'
WHERE NOT EXISTS (SELECT 1 FROM livro WHERE titulo = 'Harry Potter e a Ordem da Fênix');

INSERT INTO livro (titulo, qtd_paginas, autor, data_publicacao, editora) 
SELECT 'Harry Potter e o Enigma do Príncipe', 512, 'J.K. Rowling', '2005-07-16', 'Rocco'
WHERE NOT EXISTS (SELECT 1 FROM livro WHERE titulo = 'Harry Potter e o Enigma do Príncipe');

INSERT INTO livro (titulo, qtd_paginas, autor, data_publicacao, editora) 
SELECT 'Harry Potter e as Relíquias da Morte', 607, 'J.K. Rowling', '2007-07-21', 'Rocco'
WHERE NOT EXISTS (SELECT 1 FROM livro WHERE titulo = 'Harry Potter e as Relíquias da Morte');