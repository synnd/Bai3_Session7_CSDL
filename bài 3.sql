use session_07;
-- cơ chế 'Short-circuit' (Dừng sớm) của EXISTS
-- EXISTS chỉ kiểm tra có tồn tại hay không và trả về true false 
-- subquery chạy để tìm bản ghi tương ứng trong Payments
-- khi tìm thấy 1 dòng thỏa mãn điều kiện ==> dừng ngay và trả về true false
-- EXISTS tốt hơn vì nó dừng ngay khi thấy bản ghi , nó chỉ quan tâm có dòng đó hay không, không bị ảnh hưởng bới null
-- câu lệnh truy vấn 
SELECT s.email
FROM Students s
WHERE NOT EXISTS (
    SELECT 1 -- vì exists không quan tâm select cái gì nó chỉ trả về true false nên select 1 tương đương select *
    FROM Payments p
    WHERE p.student_id = s.id
      AND YEAR(p.payment_date) = 2024
);