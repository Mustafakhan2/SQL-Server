-- Question 1.Sales by genre: join game, genre, game_publisher, game_platform and region_sales (5 tables). Show genre name and total num_sales (in millions), highest first.
SELECT 
	g.genre_name, 
	sum(rs.num_sales) AS total
FROM genre g
INNER JOIN game g1 ON g.id = g1.genre_id
INNER JOIN game_publisher gp ON g1.id = gp.game_id
INNER JOIN game_platform gp1 ON gp.id = gp1.game_publisher_id
INNER JOIN region_sales rs ON gp1.id = rs.game_platform_id
GROUP BY g.genre_name
ORDER BY total DESC

--Question 2.Top 5 publishers by total sales, with the number of distinct games each published.
SELECT Top 5
	pub.publisher_name, 
	sum(rsales.num_sales) AS Total_sales, 
	COUNT(DISTINCT gms.id) AS distinct_games
FROM game gms
INNER JOIN game_publisher gpub ON gms.id = gpub.game_id
INNER JOIN publisher pub ON gpub.publisher_id = pub.id
INNER JOIN game_platform gplat ON gpub.id = gplat.game_publisher_id
INNER JOIN region_sales rsales ON gplat.id = rsales.game_platform_id
GROUP BY pub.publisher_name
ORDER BY Total_sales DESC

--Question 3.Platform summary: for each platform, the number of distinct games and the total sales. Each platform must appear once.
SELECT 
	plat.platform_name,
	COUNT(DISTINCT gp.game_id) AS Games, 
	SUM(rsale.num_sales) AS Total_Sales
FROM platform plat
LEFT JOIN game_platform gplat ON plat.id = gplat.platform_id
LEFT JOIN region_sales rsale ON gplat.id = rsale.game_platform_id
LEFT JOIN game_publisher gp ON gplat.game_publisher_id = gp.id
GROUP BY plat.platform_name

/* Question 2.Create one list of the games released on PS3 or on X360,
with a column saying which platform each came from. In a comment, explain the difference between
UNION and UNION ALL for this query. Then, using INTERSECT and EXCEPT, list the games on both platforms
and the games on PS3 only. */ 
SELECT
	g.game_name, 
	p.platform_name
FROM game g
 JOIN  game_publisher gp ON g.id = gp.game_id
 JOIN game_platform gp1 ON gp.id = gp1.game_publisher_id
 JOIN platform p ON gp1.platform_id = p.id
WHERE p.platform_name = 'PS3'

UNION ALL --Using Union will remove any duplicates like GTA3 in ps3 and in X360, and union all will keep everything

SELECT
	g.game_name, 
	p.platform_name
FROM game g
 JOIN game_publisher gp ON g.id = gp.game_id
 JOIN game_platform gp1 ON gp.id = gp1.game_publisher_id
INNER JOIN platform p ON gp1.platform_id = p.id
WHERE p.platform_name = 'X360'
ORDER BY game_name

--IN PS3 ONLY
SELECT
    g.game_name
FROM game g
INNER JOIN game_publisher gp ON g.id = gp.game_id
INNER JOIN game_platform gp1 ON gp.id = gp1.game_publisher_id
INNER JOIN platform p ON gp1.platform_id = p.id
WHERE p.platform_name = 'PS3'

EXCEPT

SELECT
    g.game_name
FROM game g
INNER JOIN game_publisher gp ON g.id = gp.game_id
INNER JOIN game_platform gp1 ON gp.id = gp1.game_publisher_id
INNER JOIN platform p ON gp1.platform_id = p.id
WHERE p.platform_name = 'X360'
ORDER BY game_name;
-- IN BOTH TABLES
SELECT
    g.game_name
FROM game g
INNER JOIN game_publisher gp ON g.id = gp.game_id
INNER JOIN game_platform gp1 ON gp.id = gp1.game_publisher_id
INNER JOIN platform p ON gp1.platform_id = p.id
WHERE p.platform_name = 'PS3'

INTERSECT

SELECT
    g.game_name
FROM game g
INNER JOIN game_publisher gp ON g.id = gp.game_id
INNER JOIN game_platform gp1 ON gp.id = gp1.game_publisher_id
INNER JOIN platform p ON gp1.platform_id = p.id
WHERE p.platform_name = 'X360'
ORDER BY game_name;