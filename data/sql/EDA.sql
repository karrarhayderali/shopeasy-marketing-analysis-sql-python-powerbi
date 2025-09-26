select * from engagement_data
select ContentType from engagement_data
-- ContentType newsletter is not required
-- ContentType Socialmedia replace with Social media
select ViewsClicksCombined from engagement_data
-- ViewsClicksCombined need to be seperated

-- check duplicates
with dups as (
select * ,
row_number() over(

partition by EngagementID,ContentID,ContentType,Likes, EngagementDate,CampaignID,ProductID,ViewsClicksCombined

order by EngagementID

) as row_num
from engagement_data
)
select count(*) from dups
where row_num >1
--
-- check for nulls 
select * from engagement_data 
where EngagementID is null or ContentID is null or ContentType is null
or Likes is null or EngagementDate is null or CampaignID is null or ProductID is null or ViewsClicksCombined is null


-- customer_journey TABLE EDA

select * from customer_journey
where JourneyID is null or CustomerID is null or ProductID is null
or VisitDate is null or Stage is null or Action is null or Duration is null

-- count of nulls
select 
sum(case when Duration is null then 1 else 0 end) as Duration_null
from customer_journey


-- duplicates
with dups as(
select JourneyID,CustomerID,ProductID,
VisitDate,Stage,Action,Duration,
ROW_NUMBER() over (
partition by CustomerID, ProductID,VisitDate,Stage, Action

order by JourneyID

) as row_num

from customer_journey
)
select * from dups
where row_num >1




-- customer_reviews TABLE

select ReviewText from customer_reviews
-- ReviewText has multispace between words