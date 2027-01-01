-- The yearly update changed one link to a retired 2027 address (it redirects to a category). Back to the live article.
UPDATE posts SET content_html = replace(content_html, '<a href="/rozsviceni-vanocnich-stromu-2027/">rozsvěcení vánočních stromů 2027</a>', '<a href="/rozsviceni-vanocnich-stromu-2026/">rozsvěcení vánočních stromů</a>') WHERE slug = 'advent-2026';
