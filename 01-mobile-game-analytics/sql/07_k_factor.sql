-- Расчёт K-factor и прогноз вирусного роста аудитории

with referral_stats as (
    select 
          u.id_user
         ,count(r.id_user) as cnt_inv
         ,sum(coalesce(r.ref_reg, 0)) as cnt_reg
    from skygame.users as u
         left join skygame.referral as r
             on u.id_user = r.id_user
    group by
         1
),

k_factor as (
    select 
          avg(cnt_inv) as avg_cnt_inv
         ,sum(cnt_reg)::numeric
             / nullif(sum(cnt_inv), 0) as conversion
         ,avg(cnt_reg) as k_factor
    from referral_stats
),

cohort_size as (
    select 
          date_trunc('month', reg_date) as reg_month
         ,count(*) as cnt_users
    from skygame.users
    group by
         1
),

average_cohort_size as (
    select 
        avg(cnt_users) as avg_cnt_cohort
    from cohort_size
)

select 
      round(k.avg_cnt_inv, 2) as avg_invitations
     ,round(k.conversion * 100, 2) as conversion_pct
     ,round(k.k_factor, 4) as k_factor
     ,round(c.avg_cnt_cohort, 2) as avg_cohort_size
     ,round(k.k_factor * c.avg_cnt_cohort, 2) as expected_new_users
from k_factor as k
     cross join average_cohort_size as c;