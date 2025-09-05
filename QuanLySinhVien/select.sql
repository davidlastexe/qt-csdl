SELECT
  sv.MaSV,
  sv.TenSV,
  AVG(
    (isnull (d.DiemLan1, 0) + isnull (d.DiemLan2, 0)) / CASE
      WHEN d.DiemLan2 IS NULL THEN 1
      ELSE 2
    END
  ) AS DTB
FROM
  SinhVien sv
  JOIN Diem d ON sv.MaSV = d.MaSV