CREATE TABLE app_user (
  user_id BIGINT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE movie (
  movie_id BIGINT PRIMARY KEY,
  title    VARCHAR(512) NOT NULL,
  genres   TEXT NOT NULL
) ENGINE=InnoDB;

CREATE TABLE genre (
  genre_id BIGINT PRIMARY KEY AUTO_INCREMENT,
  name     VARCHAR(64) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE movie_genre (
  movie_id BIGINT NOT NULL,
  genre_id BIGINT NOT NULL,
  PRIMARY KEY (movie_id, genre_id),
  CONSTRAINT fk_mg_movie FOREIGN KEY (movie_id) REFERENCES movie(movie_id),
  CONSTRAINT fk_mg_genre FOREIGN KEY (genre_id) REFERENCES genre(genre_id)
) ENGINE=InnoDB;

CREATE TABLE rating (
  user_id  BIGINT NOT NULL,
  movie_id BIGINT NOT NULL,
  rating   DECIMAL(2,1) NOT NULL,
  rated_at TIMESTAMP     NOT NULL,
  PRIMARY KEY (user_id, movie_id, rated_at),
  CONSTRAINT fk_rating_user  FOREIGN KEY (user_id)  REFERENCES app_user(user_id),
  CONSTRAINT fk_rating_movie FOREIGN KEY (movie_id) REFERENCES movie(movie_id)
) ENGINE=InnoDB;

CREATE TABLE tag (
  user_id  BIGINT NOT NULL,
  movie_id BIGINT NOT NULL,
  tag      TEXT NOT NULL,
  tagged_at TIMESTAMP NOT NULL,
  PRIMARY KEY (user_id, movie_id, tagged_at, tag(100)),
  CONSTRAINT fk_tag_user  FOREIGN KEY (user_id)  REFERENCES app_user(user_id),
  CONSTRAINT fk_tag_movie FOREIGN KEY (movie_id) REFERENCES movie(movie_id)
) ENGINE=InnoDB;

CREATE TABLE link (
  movie_id BIGINT PRIMARY KEY,
  imdb_id  INT,
  tmdb_id  INT,
  CONSTRAINT fk_link_movie FOREIGN KEY (movie_id) REFERENCES movie(movie_id)
) ENGINE=InnoDB;

CREATE INDEX idx_rating_movie ON rating(movie_id);
CREATE INDEX idx_rating_user  ON rating(user_id);
CREATE INDEX idx_tag_movie    ON tag(movie_id);
CREATE INDEX idx_tag_user     ON tag(user_id);
