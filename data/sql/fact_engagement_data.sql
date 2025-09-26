
--**********************************************
select 
EngagementID,
ContentID,
CampaignID,
ProductID,
upper(replace(ContentType,'Socialmedia','Social Media')) as ContentType,
left(ViewsClicksCombined,charindex('-',ViewsClicksCombined) - 1   ) AS Views,
right(ViewsClicksCombined, len(ViewsClicksCombined) - charindex('-', ViewsClicksCombined)) 
AS Clicks,
Likes,
format(convert(date,EngagementDate),'dd.MM.yyyy') as EngagementDate

from engagement_data
where ContentType != 'NEWSLETTER'


