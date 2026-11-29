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

--Question 2.	Top 5 publishers by total sales, with the number of distinct games each published.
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