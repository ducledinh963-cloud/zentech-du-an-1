-- Phân quyền trang quản trị: mỗi tài khoản quản trị làm một việc (xem app/core/Acl.php)
--   admin           : toàn quyền
--   staff           : Nhân viên bán hàng  -> tổng quan, đơn hàng, hoàn hàng
--   product_manager : Quản lý sản phẩm    -> tổng quan, sản phẩm, mã giảm giá
-- Mật khẩu 2 tài khoản nhân viên demo: Zentech@123
UPDATE roles SET description = 'Nhân viên bán hàng: xử lý đơn hàng và hoàn hàng' WHERE name = 'staff';
INSERT INTO roles (id, name, description) SELECT 4, 'product_manager', 'Quản lý sản phẩm: sản phẩm, tồn kho và mã giảm giá' FROM DUAL
  WHERE NOT EXISTS (SELECT 1 FROM roles WHERE name = 'product_manager');

UPDATE users SET full_name = 'Lê Minh Cường', email = 'donhang@zentech.vn', password_hash = '$2y$10$RapL3MQmfQZK1b4fpfIFReYEd5GISjqBMiB5ZWTa.Rr2vZ560N51m', is_active = 1
  WHERE email IN ('leminhcuong@zentech.vn', 'donhang@zentech.vn');
INSERT INTO users (role_id, full_name, email, phone, password_hash, is_active)
  SELECT (SELECT id FROM roles WHERE name = 'product_manager'), 'Phạm Thu Hà', 'sanpham@zentech.vn', '0901234567', '$2y$10$RapL3MQmfQZK1b4fpfIFReYEd5GISjqBMiB5ZWTa.Rr2vZ560N51m', 1 FROM DUAL
  WHERE NOT EXISTS (SELECT 1 FROM users WHERE email = 'sanpham@zentech.vn');
