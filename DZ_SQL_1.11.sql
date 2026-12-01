CREATE TABLE IF NOT EXISTS genres(
    id_genres SERIAL PRIMARY KEY,
    name_genres VARCHAR(40) NOT NULL
);

CREATE TABLE IF NOT EXISTS performers(
    id_performers SERIAL PRIMARY KEY,
    name_performers VARCHAR(40) NOT NULL
);

CREATE TABLE IF NOT EXISTS album(
    id_album SERIAL PRIMARY KEY,
    name_album VARCHAR(40) NOT NULL,
    year_album VARCHAR(4) NOT NULL
);

CREATE TABLE IF NOT EXISTS track(
    id_track SERIAL PRIMARY KEY,
    name_track VARCHAR(40) NOT NULL,
    duration_track TIME NOT NULL,
    id_album INTEGER NOT NULL REFERENCES album(id_album)
);

CREATE TABLE IF NOT EXISTS collections(
    id_collections SERIAL PRIMARY KEY,
    name_collections VARCHAR(40) NOT NULL,
    year_collections VARCHAR(4) NOT NULL
);
CREATE TABLE IF NOT EXISTS genres_performers(
    id_genres INTEGER NOT NULL REFERENCES genres(id_genres),
    id_performers INTEGER NOT NULL REFERENCES performers(id_performers)
);

CREATE TABLE IF NOT EXISTS broke_performers_album(
    id_album INTEGER NOT NULL REFERENCES album(id_album),
    id_performers INTEGER NOT NULL REFERENCES performers(id_performers)
);

CREATE TABLE IF NOT EXISTS collection_track(
    id_collections INTEGER NOT NULL REFERENCES collections(id_collections),
    id_track INTEGER NOT NULL REFERENCES track(id_track)
);