select * from {{ ref('int_gl_classified') }} where reason is not null
