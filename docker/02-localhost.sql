-- Point the MyBB forum at the local setup (only relevant if settings.php gets rebuilt from the DB).
UPDATE forum_settings SET value = 'http://localhost:8080/forum' WHERE name = 'bburl';
UPDATE forum_settings SET value = 'http://localhost:8080'       WHERE name = 'homeurl';
UPDATE forum_settings SET value = ''                            WHERE name = 'cookiedomain';
UPDATE forum_settings SET value = '/'                           WHERE name = 'cookiepath';
