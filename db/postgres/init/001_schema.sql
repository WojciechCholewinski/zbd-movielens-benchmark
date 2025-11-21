CREATE TABLE app_user (
  user_id BIGINT PRIMARY KEY
);

CREATE TABLE movie (
  movie_id BIGINT PRIMARY KEY,
  title    TEXT NOT NULL,
  genres   TEXT NOT NULL
);

CREATE TABLE genre (
  genre_id SERIAL PRIMARY KEY,
  name     TEXT NOT NULL UNIQUE
);

CREATE TABLE movie_genre (
  movie_id BIGINT NOT NULL REFERENCES movie(movie_id),
  genre_id INT    NOT NULL REFERENCES genre(genre_id),
  PRIMARY KEY (movie_id, genre_id)
);

CREATE TABLE rating (
  user_id  BIGINT NOT NULL REFERENCES app_user(user_id),
  movie_id BIGINT NOT NULL REFERENCES movie(movie_id),
  rating   NUMERIC(2,1) NOT NULL,
  rated_at TIMESTAMPTZ  NOT NULL,
  PRIMARY KEY (user_id, movie_id, rated_at)
);

CREATE TABLE tag (
  user_id  BIGINT NOT NULL REFERENCES app_user(user_id),
  movie_id BIGINT NOT NULL REFERENCES movie(movie_id),
  tag      TEXT   NOT NULL,
  tagged_at TIMESTAMPTZ NOT NULL,
  PRIMARY KEY (user_id, movie_id, tag, tagged_at)
);

CREATE TABLE link (
  movie_id BIGINT PRIMARY KEY REFERENCES movie(movie_id),
  imdb_id  INT,
  tmdb_id  INT
);

CREATE INDEX idx_rating_movie ON rating(movie_id);
CREATE INDEX idx_rating_user  ON rating(user_id);
CREATE INDEX idx_tag_movie    ON tag(movie_id);
CREATE INDEX idx_tag_user     ON tag(user_id);
