-- Cơ chế 'Short-circuit'
-- Chỉ cần tìm thấy 1 dòng thỏa điều kiện sẽ trả kết quả ngay
-- Không quét tiếp phần còn lại của Payments nữa

select s.email
from students s
where not exists (
	select 1 
    from payments p 
	where p.studentId = s.id
		and p.paymentDate >= 2024-01-01
		and p.paymentDate < 2025-01-01
	);

