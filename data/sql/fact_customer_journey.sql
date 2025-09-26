

--****************************************************************************
--****************************************************************************
--  query selects the final cleaned and standardized data


select 
JourneyID, CustomerID,ProductID,VisitDate,Stage,Action,
coalesce(Duration,avg_duration) as Duration -- fill null values with avg duration

FROM 
	(
		--subquery to process and clean data
		select 
		JourneyID,CustomerID, ProductID , VisitDate,
		upper(Stage) as Stage, Action , Duration,
		avg(Duration) over (partition by VisitDate) as avg_duration,
		row_number() over(
		partition by CustomerID, ProductID , VisitDate, upper(Stage), Action
		order by JourneyID

		) as row_num
 
		from customer_journey

		) as subquery

where row_num =1 -- to drop duplicates

--------------

