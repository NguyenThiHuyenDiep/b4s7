-- not in tương đương:
-- id != 1 and id != 2 and id != null
-- trong mysql:
-- mọi so sánh với null => unknown
-- ví dụ: id != null => unknown
-- biểu thức trở thành:
-- true and true and unknown => unknown
-- trong where:
-- chỉ nhận true
-- false hoặc unknown => bị loại

-- mọi dòng đều bị loại => trả về rỗng

select *
from courses
where id not in (
    select course_id
    from enrollments
    where course_id is not null
);