-- ============================================================================
-- HỆ THỐNG QUẢN LÝ LỊCH ĐẶT SÂN, VẬN HÀNH & KINH DOANH NỘI BỘ
-- CỤM SÂN BÓNG ĐÁ CỎ NHÂN TẠO THÀNH CÔNG (03 SÂN 7 NGƯỜI)
-- ============================================================================
-- File 2/3 : 02_du_lieu_mau.sql
-- Nội dung : Dữ liệu mẫu thực tế cho toàn bộ 11 bảng (Tham số QT01-QT09, Nhân sự,
--            Cụm 03 sân, Bảng giá 5 khung giờ, Dịch vụ/Kho, Đơn đặt sân đủ 7
--            trạng thái, Chi tiết dịch vụ/đền bù, Giao dịch thanh toán, Bảo trì,
--            Bàn giao ca và Nhật ký thao tác).
-- Thứ tự chạy: Chạy sau 01_cau_truc_csdl.sql và trước 03_view_func_proc_trigger.sql
-- Mật khẩu mẫu tất cả tài khoản test: ThanhCong@123
-- ============================================================================

USE quan_ly_san_bong_thanh_cong;

-- ============================================================================
-- 1. THAM SỐ QUY TẮC NGHIỆP VỤ (QT01 - QT09)
-- ============================================================================
INSERT INTO CauHinhQuyTac (ma_quy_tac, ten_quy_tac, gia_tri, kieu_du_lieu, don_vi, ngay_hieu_luc, mo_ta) VALUES
('GIO_MO_CUA',                   'Giờ mở cửa cụm sân (QT01)',                  '06:00:00', 'TIME',    'giờ',   '2026-01-01', 'QT01: Mở cửa từ 06:00 hằng ngày'),
('GIO_DONG_CUA',                 'Giờ đóng cửa cụm sân (QT01)',                '23:30:00', 'TIME',    'giờ',   '2026-01-01', 'QT01: Đóng cửa lúc 23:30 hằng ngày'),
('THOI_LUONG_TOI_THIEU_PHUT',    'Thời lượng đặt sân tối thiểu (QT01)',        '60',       'INT',     'phút',  '2026-01-01', 'QT01: Thời lượng đặt tối thiểu 60 phút'),
('BUOC_NHAY_PHUT',               'Bước nhảy khung giờ đặt (QT01)',             '30',       'INT',     'phút',  '2026-01-01', 'QT01: Bước nhảy giờ bắt đầu/kết thúc 30 phút'),
('CAO_DIEM_BAT_DAU',             'Giờ bắt đầu khung cao điểm (QT01)',          '17:30:00', 'TIME',    'giờ',   '2026-01-01', 'QT01: Khung giờ vàng bắt đầu từ 17:30'),
('CAO_DIEM_KET_THUC',            'Giờ kết thúc khung cao điểm (QT01)',         '22:00:00', 'TIME',    'giờ',   '2026-01-01', 'QT01: Khung giờ vàng kết thúc lúc 22:00'),
('CA_CHUAN_PHUT',                'Thời lượng ca sân chuẩn (C_SC)',             '90',       'INT',     'phút',  '2026-01-01', 'QT01 & Mục 2: 01 ca sân chuẩn = 90 phút (1.5 giờ)'),
('GIU_CHO_TAM_PHUT',             'Thời hạn giữ chỗ tạm không cọc (QT02)',      '120',      'INT',     'phút',  '2026-01-01', 'QT02: Đơn giữ chỗ tạm tối đa 02 tiếng (120 phút)'),
('TY_LE_COC_MAC_DINH_PCT',       'Tỷ lệ tiền cọc mặc định',                    '50',       'DECIMAL', '%',     '2026-01-01', 'Mục 2: Tiền cọc tối thiểu 50% tiền sân hoặc theo mức cọc khung giờ'),
('GIAM_GIA_CO_DINH_THANG_PCT',   'Ưu đãi giảm giá đặt cố định tháng',          '10',       'DECIMAL', '%',     '2026-01-01', 'Mục 2: Đặt lịch cố định theo tháng được giảm 10% tiền sân'),
('GIAM_GIA_SINH_VIEN_TRUA_PCT',  'Ưu đãi sinh viên khung trưa - chiều',         '20',       'DECIMAL', '%',     '2026-01-01', 'Mục 1: Giờ trưa 250.000đ giảm 20% còn 200.000đ cho nhóm sinh viên'),
('SO_CA_COC_CO_DINH_THANG',      'Số ca cọc trước lịch cố định tháng (QT03)',  '2',        'INT',     'ca',    '2026-01-01', 'QT03: Lịch cố định tháng phải cọc trước tương đương 02 ca sân đầu tháng'),
('BAO_NGHI_CO_DINH_TOI_THIEU_GIO','Thời gian báo nghỉ lịch cố định (QT03)',    '24',       'INT',     'giờ',   '2026-01-01', 'QT03: Nghỉ đột xuất phải báo trước tối thiểu 24 giờ để dời/bảo lưu'),
('HUY_HOAN_100_GIO',             'Mốc hủy hoàn 100% cọc (QT04)',               '12',       'INT',     'giờ',   '2026-01-01', 'QT04: Hủy trước giờ bóng lăn >= 12 tiếng hoàn 100% cọc'),
('HUY_BAO_LUU_50_GIO',           'Mốc hủy bảo lưu 50% cọc (QT04)',             '4',        'INT',     'giờ',   '2026-01-01', 'QT04: Hủy trước từ 4 đến < 12 tiếng bảo lưu 50% cọc; < 4h mất cọc'),
('NO_SHOW_QUA_GIO_PHUT',         'Thời gian xác định Không đến (No-show)',     '20',       'INT',     'phút',  '2026-01-01', 'Mục 2: Quá 20 phút sau giờ bóng lăn không nhận sân -> hủy & giữ cọc'),
('DEN_BAT_TRUOC_PHUT',           'Thời gian bật đèn trước trận (QT07)',        '5',        'INT',     'phút',  '2026-01-01', 'QT07: Bật đèn pha trước giờ bóng lăn 05 phút từ 17:00 hoặc trời tối'),
('DEN_TAT_SAU_PHUT',             'Thời gian tắt đèn sau trận (QT07)',          '5',        'INT',     'phút',  '2026-01-01', 'QT07: Tắt đèn sau hết ca 05 phút nếu ca kế tiếp trống'),
('DEN_BU_MAT_BONG',              'Định mức đền bù mất bóng số 5 (QT08)',       '300000',   'DECIMAL', 'VNĐ',   '2026-01-01', 'QT08: Làm mất bóng đền 300.000đ/quả'),
('DEN_BU_MAT_BIB',               'Định mức đền bù mất áo bib (QT08)',          '30000',    'DECIMAL', 'VNĐ',   '2026-01-01', 'QT08: Làm mất áo bib đền 30.000đ/áo'),
('CONG_SUAT_KHA_DUNG_GIO_NGAY',  'Tổng giờ khả dụng 03 sân mỗi ngày',          '52.5',     'DECIMAL', 'giờ',   '2026-01-01', 'Mục 1-2: 3 sân x 17.5 giờ/ngày (06:00-23:30) = 52.5 giờ/ngày');

-- ============================================================================
-- 2. NGƯỜI DÙNG NỘI BỘ (Mật khẩu gốc: ThanhCong@123)
-- ============================================================================
INSERT INTO NguoiDung (ma_nd, ho_ten, ten_dang_nhap, mat_khau_hash, vai_tro, trang_thai) VALUES
(1, 'Nghiêm Văn Nam',  'nam.ql',    SHA2('ThanhCong@123', 256), 'QL', TRUE),
(2, 'Hoàng Thị Ngọc',  'ngoc.nv',   SHA2('ThanhCong@123', 256), 'NV', TRUE),
(3, 'Nguyễn Văn Long', 'long.nv',   SHA2('ThanhCong@123', 256), 'NV', TRUE),
(4, 'Vũ Ngọc Hoàng',   'hoang.ktv', SHA2('ThanhCong@123', 256), 'NV', TRUE),
(5, 'Trần Minh Tuấn',  'tuan.kt',   SHA2('ThanhCong@123', 256), 'KT', TRUE),
(6, 'Lê Thu Hà',       'ha.nv',     SHA2('ThanhCong@123', 256), 'NV', FALSE);

-- ============================================================================
-- 3. DANH MỤC CỤM 03 SÂN BÓNG 7 NGƯỜI
-- ============================================================================
INSERT INTO SanBong (ma_san, ten_san, loai_san, kich_thuoc, cong_suat_den, trang_thai) VALUES
(1, 'Sân 01', '7 người', '52m x 32m', 3000, 'HOAT_DONG'),
(2, 'Sân 02', '7 người', '52m x 32m', 3000, 'HOAT_DONG'),
(3, 'Sân 03', '7 người', '52m x 32m', 3000, 'HOAT_DONG');

-- ============================================================================
-- 4. BẢNG GIÁ & KHUNG GIỜ HOẠT ĐỘNG (THEO MỤC 1 TRANG 1-2)
-- ============================================================================
INSERT INTO BangGia (ma_gia, ten_khung_gio, gio_bat_dau, gio_ket_thuc, loai_ngay, don_gia, thoi_luong_chuan_phut, coc_toi_thieu, la_gio_cao_diem, bat_den, ngay_hieu_luc, trang_thai) VALUES
(1, 'Giờ sáng (06:00 - 11:30)',          '06:00:00', '11:30:00', 'TAT_CA', 300000, 90, 150000, FALSE, FALSE, '2026-01-01', TRUE),
(2, 'Giờ trưa - chiều (11:30 - 16:30)',  '11:30:00', '16:30:00', 'TAT_CA', 250000, 90, 125000, FALSE, FALSE, '2026-01-01', TRUE),
(3, 'Cận cao điểm (16:30 - 17:30)',      '16:30:00', '17:30:00', 'TAT_CA', 450000, 60, 200000, FALSE, TRUE,  '2026-01-01', TRUE),
(4, 'Giờ vàng / Cao điểm (17:30 - 22:00)','17:30:00','22:00:00', 'TAT_CA', 750000, 90, 200000, TRUE,  TRUE,  '2026-01-01', TRUE),
(5, 'Giờ muộn (22:00 - 23:30)',          '22:00:00', '23:30:00', 'TAT_CA', 500000, 90, 200000, FALSE, TRUE,  '2026-01-01', TRUE);

-- ============================================================================
-- 5. DỊCH VỤ ĐI KÈM & TỒN KHO CĂNG TIN - DỤNG CỤ
-- Lưu ý: Tồn kho phản ánh trạng thái hiện tại sau các đơn đang diễn ra/hoàn thành
-- ============================================================================
INSERT INTO DichVu (ma_dv, ten_dv, don_vi_tinh, loai_dv, don_gia, don_gia_den_bu, so_luong_ton, dinh_muc_canh_bao, trang_thai) VALUES
(1,  'Bóng số 5 Động Lực',          'Quả',  'CHO_THUE', 30000,   300000, 23, 6,  TRUE),
(2,  'Áo bib thi đấu (Bộ 7 áo)',    'Bộ',   'CHO_THUE', 20000,   30000,  17, 4,  TRUE),
(3,  'Găng tay thủ môn',            'Đôi',  'CHO_THUE', 30000,   150000, 10, 3,  TRUE),
(4,  'Nước suối Aquafina 500ml',    'Chai', 'BAN_DUT',  10000,   0,      93, 24, TRUE),
(5,  'Nước điện giải Revive',       'Chai', 'BAN_DUT',  15000,   0,      34, 15, TRUE),
(6,  'Nước ngọt Coca / Sting',      'Chai', 'BAN_DUT',  18000,   0,      14, 15, TRUE),
(7,  'Băng keo thể thao',           'Cuộn', 'BAN_DUT',  35000,   0,      10, 5,  TRUE),
(8,  'Bình xịt lạnh giảm đau',      'Bình', 'BAN_DUT',  85000,   0,      4,  5,  TRUE),
(9,  'Trọng tài trận 90 phút',      'Trận', 'DICH_VU',  200000,  0,      0,  0,  TRUE),
(10, 'Gói tổ chức giải phong trào', 'Gói',  'DICH_VU',  1500000, 0,      0,  0,  TRUE);

-- ============================================================================
-- 6. ĐƠN ĐẶT SÂN (ĐỦ CÁC LOẠI ĐẶT, KHUNG GIỜ & TRẠNG THÁI)
-- ============================================================================
INSERT INTO DonDatSan (
    ma_don, ma_san, ma_gia, nguoi_tao, ten_doi_khach, sdt_lien_he,
    loai_dat, ma_chuoi_co_dinh, ngay_da, gio_bat_dau, gio_ket_thuc, la_sinh_vien,
    tien_san, giam_gia, tien_dich_vu, tong_tien, da_coc, con_lai,
    trang_thai, han_giu_cho, thoi_diem_tao, ghi_chu
) VALUES
-- Ngày 2026-12-15
('DDS-20261215-001', 1, 1, 2, 'FC Thành Công',          '0912345678', 'LE', NULL, '2026-12-15', '07:30:00', '09:00:00', FALSE,
 300000, 0, 150000, 450000, 150000, 0, 'HOAN_THANH', NULL, '2026-12-14 18:50:00', 'Đặt lẻ giờ sáng'),

('DDS-20261215-002', 2, 2, 2, 'FC Sinh Viên Bách Khoa', '0987654321', 'LE', NULL, '2026-12-15', '14:00:00', '15:30:00', TRUE,
 250000, 50000, 130000, 330000, 100000, 0, 'HOAN_THANH', NULL, '2026-12-15 09:50:00', 'Ưu đãi nhóm sinh viên khung trưa - chiều'),

('DDS-20261215-003', 1, 4, 3, 'FC Phố Cổ',              '0903112233', 'LE', NULL, '2026-12-15', '19:00:00', '20:30:00', FALSE,
 750000, 0, 480000, 1230000, 375000, 0, 'HOAN_THANH', NULL, '2026-12-15 14:45:00', 'Có thuê trọng tài, mất 1 áo bib đền 30.000đ theo QT08'),

('DDS-20261215-004', 3, 4, 3, 'FC Tia Chớp',            '0977889900', 'LE', NULL, '2026-12-15', '20:30:00', '22:00:00', FALSE,
 750000, 0, 0, 750000, 375000, 0, 'KHONG_DEN', NULL, '2026-12-15 16:00:00', 'Quá 20 phút sau 20:30 không nhận sân (No-show), giữ cọc'),

-- Ngày 2026-12-16
('DDS-20261216-001', 1, 1, 2, 'FC Lão Tướng',           '0911223344', 'LE', NULL, '2026-12-16', '09:00:00', '10:30:00', FALSE,
 300000, 0, 100000, 400000, 150000, 0, 'HOAN_THANH', NULL, '2026-12-16 07:00:00', NULL),

('DDS-20261216-002', 2, 3, 3, 'FC Doanh Nhân',          '0933445566', 'LE', NULL, '2026-12-16', '16:30:00', '17:30:00', FALSE,
 450000, 0, 0, 450000, 0, 0, 'DA_HUY', NULL, '2026-12-16 10:50:00', 'Hủy do mưa lớn ngập sân theo QT05, đã hoàn 100% cọc 225.000đ'),

('DDS-20261216-003', 1, 4, 3, 'FC Anh Em',              '0944556677', 'LE', NULL, '2026-12-16', '17:30:00', '19:00:00', FALSE,
 750000, 0, 305000, 1055000, 375000, 0, 'HOAN_THANH', NULL, '2026-12-16 14:35:00', NULL),

('DDS-20261216-004', 3, 5, 3, 'FC Cú Đêm',              '0966778899', 'LE', NULL, '2026-12-16', '22:00:00', '23:30:00', FALSE,
 500000, 0, 90000, 590000, 250000, 0, 'HOAN_THANH', NULL, '2026-12-16 17:50:00', NULL),

-- Ngày 2026-12-17 (Hôm nay)
('DDS-20261217-001', 1, 1, 2, 'FC Bình Minh',           '0918887766', 'LE', NULL, '2026-12-17', '07:00:00', '08:30:00', FALSE,
 300000, 0, 80000, 380000, 150000, 0, 'HOAN_THANH', NULL, '2026-12-17 06:40:00', NULL),

('DDS-20261217-002', 2, 2, 2, 'FC Đại Học Mở',          '0922334455', 'LE', NULL, '2026-12-17', '14:30:00', '16:00:00', TRUE,
 250000, 50000, 50000, 250000, 100000, 150000, 'DANG_THI_DAU', NULL, '2026-12-17 12:10:00', 'Đang thi đấu, chưa thu hồi bóng và áo bib'),

('DDS-20261217-003', 3, 3, 3, 'FC Ngân Hàng',           '0955667788', 'GIAI_DAU', 'GD-202612-001', '2026-12-17', '16:30:00', '17:30:00', FALSE,
 450000, 0, 1700000, 2150000, 1000000, 1150000, 'DA_XAC_NHAN', NULL, '2026-12-17 10:15:00', 'Giải phong trào Ngân hàng (kèm trọng tài & gói giải)'),

('DDS-20261217-004', 1, 4, 3, 'FC Rồng Vàng',           '0909123456', 'LE', NULL, '2026-12-17', '17:30:00', '19:00:00', FALSE,
 750000, 0, 0, 750000, 375000, 375000, 'DA_XAC_NHAN', NULL, '2026-12-17 12:55:00', NULL),

('DDS-20261217-006', 1, 4, 3, 'FC Hoa Phượng',          '0988776655', 'LE', NULL, '2026-12-17', '20:30:00', '22:00:00', FALSE,
 750000, 0, 0, 750000, 0, 750000, 'CHO_COC_GIU_CHO', '2026-12-17 13:30:00', '2026-12-17 11:30:00', 'Đơn giữ chỗ tạm quá hạn 120 phút chưa cọc (QT02)'),

('DDS-20261217-007', 3, 4, 3, 'FC Sao Mai',             '0915556677', 'LE', NULL, '2026-12-17', '19:00:00', '20:30:00', FALSE,
 750000, 0, 0, 750000, 0, 750000, 'CHO_COC_GIU_CHO', '2026-12-17 17:30:00', '2026-12-17 15:30:00', 'Đơn giữ chỗ tạm giờ vàng, chờ khách chuyển cọc'),

-- Chuỗi đặt lịch cố định theo tháng (4 thứ Năm 19:00-20:30 Sân 02, giảm 10% tiền sân, cọc 2 ca đầu)
('DDS-20261217-005', 2, 4, 3, 'FC Công Ty Minh Phát',  '0901223344', 'CO_DINH_THANG', 'CD-202612-001', '2026-12-17', '19:00:00', '20:30:00', FALSE,
 750000, 75000, 0, 675000, 675000, 0, 'DA_XAC_NHAN', NULL, '2026-12-15 17:55:00', 'Tuần 1/4 - Lịch cố định tháng CD-202612-001'),

('DDS-20261224-001', 2, 4, 3, 'FC Công Ty Minh Phát',  '0901223344', 'CO_DINH_THANG', 'CD-202612-001', '2026-12-24', '19:00:00', '20:30:00', FALSE,
 750000, 75000, 0, 675000, 675000, 0, 'DA_XAC_NHAN', NULL, '2026-12-15 17:55:00', 'Tuần 2/4 - Đã thu cọc 2 ca đầu theo QT03'),

('DDS-20261231-001', 2, 4, 3, 'FC Công Ty Minh Phát',  '0901223344', 'CO_DINH_THANG', 'CD-202612-001', '2026-12-31', '19:00:00', '20:30:00', FALSE,
 750000, 75000, 0, 675000, 0, 675000, 'DA_XAC_NHAN', NULL, '2026-12-15 17:55:00', 'Tuần 3/4 - Lịch cố định tháng CD-202612-001'),

('DDS-20270107-001', 2, 4, 3, 'FC Công Ty Minh Phát',  '0901223344', 'CO_DINH_THANG', 'CD-202612-001', '2027-01-07', '19:00:00', '20:30:00', FALSE,
 750000, 75000, 0, 675000, 0, 675000, 'DA_XAC_NHAN', NULL, '2026-12-15 17:55:00', 'Tuần 4/4 - Lịch cố định tháng CD-202612-001');

-- ============================================================================
-- 7. CHI TIẾT DỊCH VỤ PHÁT SINH & ĐỀN BÙ DỤNG CỤ
-- ============================================================================
INSERT INTO ChiTietDichVu (ma_ct, ma_don, ma_dv, so_luong, so_luong_da_tra, so_luong_mat, don_gia_ban, tien_den_bu, thanh_tien, trang_thai_tra_do, ghi_chu) VALUES
-- DDS-20261215-001
('CTDV-0001', 'DDS-20261215-001', 1,  1,  1, 0, 30000,   0, 30000,   'DA_TRA_DU',     'Đã kiểm đếm đủ bóng số 5'),
('CTDV-0002', 'DDS-20261215-001', 4,  12, 0, 0, 10000,   0, 120000,  'KHONG_AP_DUNG', NULL),
-- DDS-20261215-002
('CTDV-0003', 'DDS-20261215-002', 2,  2,  2, 0, 20000,   0, 40000,   'DA_TRA_DU',     'Đủ 14 áo bib (2 bộ)'),
('CTDV-0004', 'DDS-20261215-002', 5,  6,  0, 0, 15000,   0, 90000,   'KHONG_AP_DUNG', NULL),
-- DDS-20261215-003 (Mất 1 áo bib -> đền 30.000đ theo QT08)
('CTDV-0005', 'DDS-20261215-003', 1,  1,  1, 0, 30000,   0, 30000,   'DA_TRA_DU',     NULL),
('CTDV-0006', 'DDS-20261215-003', 2,  2,  2, 1, 20000,   30000, 70000, 'THIEU_DEN_BU',  'Trả thiếu 1 áo bib trong bộ số 2 -> Đền bù 30.000đ (QT08)'),
('CTDV-0007', 'DDS-20261215-003', 9,  1,  0, 0, 200000,  0, 200000,  'KHONG_AP_DUNG', 'Trọng tài trận 90 phút'),
('CTDV-0008', 'DDS-20261215-003', 6,  10, 0, 0, 18000,   0, 180000,  'KHONG_AP_DUNG', NULL),
-- DDS-20261216-001
('CTDV-0009', 'DDS-20261216-001', 4,  10, 0, 0, 10000,   0, 100000,  'KHONG_AP_DUNG', NULL),
-- DDS-20261216-003
('CTDV-0010', 'DDS-20261216-003', 1,  1,  1, 0, 30000,   0, 30000,   'DA_TRA_DU',     NULL),
('CTDV-0011', 'DDS-20261216-003', 8,  1,  0, 0, 85000,   0, 85000,   'KHONG_AP_DUNG', 'Xử lý căng cơ cuối trận'),
('CTDV-0012', 'DDS-20261216-003', 7,  2,  0, 0, 35000,   0, 70000,   'KHONG_AP_DUNG', NULL),
('CTDV-0013', 'DDS-20261216-003', 5,  8,  0, 0, 15000,   0, 120000,  'KHONG_AP_DUNG', NULL),
-- DDS-20261216-004
('CTDV-0014', 'DDS-20261216-004', 6,  5,  0, 0, 18000,   0, 90000,   'KHONG_AP_DUNG', NULL),
-- DDS-20261217-001
('CTDV-0015', 'DDS-20261217-001', 1,  1,  1, 0, 30000,   0, 30000,   'DA_TRA_DU',     NULL),
('CTDV-0016', 'DDS-20261217-001', 4,  5,  0, 0, 10000,   0, 50000,   'KHONG_AP_DUNG', NULL),
-- DDS-20261217-002 (Đang thi đấu -> chưa trả đồ)
('CTDV-0017', 'DDS-20261217-002', 1,  1,  0, 0, 30000,   0, 30000,   'CHUA_TRA',      'Đang sử dụng trên Sân 02'),
('CTDV-0018', 'DDS-20261217-002', 2,  1,  0, 0, 20000,   0, 20000,   'CHUA_TRA',      'Đang sử dụng trên Sân 02'),
-- DDS-20261217-003 (Giải đấu)
('CTDV-0019', 'DDS-20261217-003', 10, 1,  0, 0, 1500000, 0, 1500000, 'KHONG_AP_DUNG', 'Gói tổ chức giải Ngân hàng'),
('CTDV-0020', 'DDS-20261217-003', 9,  1,  0, 0, 200000,  0, 200000,  'KHONG_AP_DUNG', NULL);

-- ============================================================================
-- 8. GIAO DỊCH THANH TOÁN (TIỀN MẶT & CHUYỂN KHOẢN QR ĐỘNG)
-- ============================================================================
INSERT INTO ThanhToan (ma_gd, ma_don, nguoi_thu, loai_gd, so_tien, phuong_thuc, ma_tham_chieu_nh, noi_dung_qr, thoi_diem, ghi_chu) VALUES
('GD-0001', 'DDS-20261215-001', 3, 'THU_COC',  150000,  'CHUYEN_KHOAN_QR', 'VCB-1214-001',  'COC SAN DDS-20261215-001', '2026-12-14 19:00:00', NULL),
('GD-0002', 'DDS-20261215-001', 2, 'TAT_TOAN', 300000,  'TIEN_MAT',        NULL,            NULL,                       '2026-12-15 09:05:00', 'Thu phần còn lại sau trận'),
('GD-0003', 'DDS-20261215-002', 2, 'THU_COC',  100000,  'TIEN_MAT',        NULL,            NULL,                       '2026-12-15 10:00:00', NULL),
('GD-0004', 'DDS-20261215-002', 3, 'TAT_TOAN', 230000,  'CHUYEN_KHOAN_QR', 'MB-1215-002',   'TT SAN DDS-20261215-002',  '2026-12-15 15:35:00', NULL),
('GD-0005', 'DDS-20261215-003', 3, 'THU_COC',  375000,  'CHUYEN_KHOAN_QR', 'TCB-1215-003',  'COC SAN DDS-20261215-003', '2026-12-15 15:00:00', NULL),
('GD-0006', 'DDS-20261215-003', 3, 'TAT_TOAN', 855000,  'TIEN_MAT',        NULL,            NULL,                       '2026-12-15 20:40:00', 'Bao gồm 30.000đ đền bù 1 áo bib'),
('GD-0007', 'DDS-20261215-004', 3, 'THU_COC',  375000,  'CHUYEN_KHOAN_QR', 'BIDV-1215-004', 'COC SAN DDS-20261215-004', '2026-12-15 16:15:00', 'Khách không đến (No-show), giữ cọc'),

('GD-0008', 'DDS-20261216-001', 2, 'THU_COC',  150000,  'TIEN_MAT',        NULL,            NULL,                       '2026-12-16 07:10:00', NULL),
('GD-0009', 'DDS-20261216-001', 2, 'TAT_TOAN', 250000,  'CHUYEN_KHOAN_QR', 'ACB-1216-001',  'TT SAN DDS-20261216-001',  '2026-12-16 10:35:00', NULL),
('GD-0010', 'DDS-20261216-002', 2, 'THU_COC',  225000,  'CHUYEN_KHOAN_QR', 'TPB-1216-002',  'COC SAN DDS-20261216-002', '2026-12-16 11:00:00', NULL),
('GD-0011', 'DDS-20261216-002', 3, 'HOAN_COC', 225000,  'CHUYEN_KHOAN_QR', 'HOAN-1216-002', 'HOAN COC QT05 DDS-20261216-002', '2026-12-16 16:15:00', 'Hoàn 100% cọc do mưa ngập sân (QT05)'),
('GD-0012', 'DDS-20261216-003', 3, 'THU_COC',  375000,  'TIEN_MAT',        NULL,            NULL,                       '2026-12-16 14:40:00', NULL),
('GD-0013', 'DDS-20261216-003', 3, 'TAT_TOAN', 680000,  'TIEN_MAT',        NULL,            NULL,                       '2026-12-16 19:05:00', NULL),
('GD-0014', 'DDS-20261216-004', 3, 'THU_COC',  250000,  'CHUYEN_KHOAN_QR', 'VPB-1216-004',  'COC SAN DDS-20261216-004', '2026-12-16 18:00:00', NULL),
('GD-0015', 'DDS-20261216-004', 3, 'TAT_TOAN', 340000,  'CHUYEN_KHOAN_QR', 'VPB-1216-005',  'TT SAN DDS-20261216-004',  '2026-12-16 23:35:00', NULL),

('GD-0016', 'DDS-20261217-001', 2, 'THU_COC',  150000,  'TIEN_MAT',        NULL,            NULL,                       '2026-12-17 06:45:00', NULL),
('GD-0017', 'DDS-20261217-001', 2, 'TAT_TOAN', 230000,  'TIEN_MAT',        NULL,            NULL,                       '2026-12-17 08:35:00', NULL),
('GD-0018', 'DDS-20261217-002', 2, 'THU_COC',  100000,  'CHUYEN_KHOAN_QR', 'MB-1217-002',   'COC SAN DDS-20261217-002', '2026-12-17 12:15:00', NULL),
('GD-0019', 'DDS-20261217-003', 2, 'THU_COC',  1000000, 'CHUYEN_KHOAN_QR', 'VCB-1217-003',  'COC GIAI DDS-20261217-003','2026-12-17 10:20:00', 'Cọc giải đấu FC Ngân Hàng'),
('GD-0020', 'DDS-20261217-004', 2, 'THU_COC',  375000,  'CHUYEN_KHOAN_QR', 'TCB-1217-004',  'COC SAN DDS-20261217-004', '2026-12-17 13:00:00', NULL),

-- Cọc 2 ca đầu chuỗi cố định tháng CD-202612-001 (thu chiều 15/12)
('GD-0021', 'DDS-20261217-005', 3, 'THU_COC',  675000,  'CHUYEN_KHOAN_QR', 'VCB-1215-021',  'COC CD1 DDS-20261217-005', '2026-12-15 18:00:00', 'Cọc ca 1/2 đầu tháng chuỗi CD-202612-001'),
('GD-0022', 'DDS-20261224-001', 3, 'THU_COC',  675000,  'CHUYEN_KHOAN_QR', 'VCB-1215-022',  'COC CD2 DDS-20261224-001', '2026-12-15 18:01:00', 'Cọc ca 2/2 đầu tháng chuỗi CD-202612-001');

-- ============================================================================
-- 9. BẢO TRÌ ĐỊNH KỲ & SỰ CỐ SÂN
-- ============================================================================
INSERT INTO BaoTriSuCo (ma_phieu, ma_san, nguoi_tao, loai_su_co, tu_thoi_diem, den_thoi_diem, chi_phi, mo_ta, trang_thai, ngay_tao) VALUES
(1, 1, 4, 'BAO_DUONG', '2026-12-14 06:00:00', '2026-12-14 08:30:00', 1500000, 'Chải sợi cỏ nhân tạo định kỳ và bổ sung 200kg hạt cao su Sân 01', 'HOAN_THANH', '2026-12-13 16:00:00'),
(2, 2, 4, 'THOI_TIET', '2026-12-16 16:00:00', '2026-12-16 17:45:00', 0,       'Mưa giông lớn gây ngập mặt Sân 02, tạm khóa lịch và hoàn cọc cho FC Doanh Nhân', 'HOAN_THANH', '2026-12-16 16:05:00'),
(3, 3, 4, 'SUA_CHUA',  '2026-12-18 09:00:00', '2026-12-18 11:30:00', 850000,  'Thay bộ nguồn đèn pha LED 250W tại cột đèn số 4 Sân 03', 'CHO_XU_LY', '2026-12-17 14:00:00');

-- ============================================================================
-- 10. PHIẾU BÀN GIAO CA TRỰC (CHỐT CA)
-- ============================================================================
INSERT INTO BanGiaoCa (
    ma_ca, nv_giao, nv_nhan, ngay_truc, ca_truc,
    tong_thu_tien_mat, tong_thu_chuyen_khoan, tong_hoan_coc_tien_mat, tong_hoan_coc_ck,
    tien_mat_thuc_kiem, chenh_lech, ton_bong_con, ton_bib_con, trang_thai, thoi_diem_chot, ghi_chu
) VALUES
('CA-20261215-SANG', 2, 3, '2026-12-15', 'SANG', 400000,  0,       0, 0,      400000,  0,      24, 18, 'DA_XAC_NHAN', '2026-12-15 14:30:00', 'Ca sáng đối chiếu khớp két 100%'),
('CA-20261215-TOI',  3, 2, '2026-12-15', 'TOI',  855000,  2330000, 0, 0,      855000,  0,      24, 18, 'DA_XAC_NHAN', '2026-12-15 23:35:00', 'Đã thu tiền đền bù 1 áo bib 30.000đ đơn FC Phố Cổ'),
('CA-20261216-SANG', 2, 3, '2026-12-16', 'SANG', 150000,  475000,  0, 0,      150000,  0,      24, 18, 'DA_XAC_NHAN', '2026-12-16 14:30:00', 'Khớp số liệu két và sao kê QR'),
('CA-20261216-TOI',  3, 2, '2026-12-16', 'TOI',  1055000, 590000,  0, 225000, 1035000, -20000, 24, 18, 'DA_CHOT',     '2026-12-16 23:40:00', 'Lệch thiếu 20.000đ do thối nhầm tiền nước ngọt cho đội FC Anh Em'),
('CA-20261217-SANG', 2, 3, '2026-12-17', 'SANG', 380000,  1475000, 0, 0,      380000,  0,      23, 17, 'DA_XAC_NHAN', '2026-12-17 14:30:00', 'Đã giao 1 bóng + 1 bộ bib cho đội FC Đại Học Mở đang thi đấu');

-- ============================================================================
-- 11. NHẬT KÝ THAO TÁC BẤT BIẾN (QT09)
-- ============================================================================
INSERT INTO NhatKyThaoTac (ma_nd, doi_tuong, ma_doi_tuong, hanh_dong, du_lieu_cu, du_lieu_moi, ly_do, thoi_diem) VALUES
(2, 'DonDatSan', 'DDS-20261215-002', 'GIAM_GIA',
 JSON_OBJECT('tien_san', 250000, 'giam_gia', 0),
 JSON_OBJECT('tien_san', 250000, 'giam_gia', 50000, 'la_sinh_vien', TRUE),
 'Áp dụng ưu đãi nhóm sinh viên ĐH Bách Khoa khung trưa - chiều (còn 200.000đ)',
 '2026-12-15 09:51:00'),

(3, 'DonDatSan', 'DDS-20261215-004', 'HUY_DON',
 JSON_OBJECT('trang_thai', 'DA_XAC_NHAN', 'da_coc', 375000),
 JSON_OBJECT('trang_thai', 'KHONG_DEN', 'da_coc', 375000),
 'Khách quá 20 phút sau giờ bóng lăn (20:30) không nhận sân -> đánh dấu No-show, giữ tiền cọc',
 '2026-12-15 20:55:00'),

(3, 'DonDatSan', 'CD-202612-001', 'TAO',
 NULL,
 JSON_OBJECT('chuoi', 'CD-202612-001', 'so_buoi', 4, 'giam_gia_moi_buoi', 75000, 'coc_2_ca', 1350000),
 'Tạo chuỗi đặt lịch cố định tháng 4 tuần Sân 02 (19:00-20:30), giảm 10% tiền sân và thu cọc 2 ca đầu theo QT03',
 '2026-12-15 18:01:30'),

(4, 'BaoTriSuCo', '2', 'BAO_TRI',
 NULL,
 JSON_OBJECT('ma_san', 2, 'loai_su_co', 'THOI_TIET', 'tu', '2026-12-16 16:00:00', 'den', '2026-12-16 17:45:00'),
 'Mưa lớn ngập mặt Sân 02, lập phiếu sự cố khóa lịch khẩn cấp',
 '2026-12-16 16:05:00'),

(3, 'DonDatSan', 'DDS-20261216-002', 'HUY_DON',
 JSON_OBJECT('trang_thai', 'DA_XAC_NHAN', 'da_coc', 225000),
 JSON_OBJECT('trang_thai', 'DA_HUY', 'da_coc', 0, 'hoan_coc', 225000),
 'Hủy lịch do mưa lớn ngập Sân 02 (QT05), hoàn 100% tiền cọc qua chuyển khoản',
 '2026-12-16 16:15:00'),

(3, 'BanGiaoCa', 'CA-20261216-TOI', 'CHOT_CA',
 NULL,
 JSON_OBJECT('tong_thu_tm', 1055000, 'tien_mat_thuc_kiem', 1035000, 'chenh_lech', -20000),
 'Chốt ca tối 16/12 có chênh lệch -20.000đ: Thối nhầm tiền lẻ nước uống cho FC Anh Em',
 '2026-12-16 23:40:00'),

(1, 'DichVu', '4', 'NHAP_KHO',
 JSON_OBJECT('ten_dv', 'Nước suối Aquafina 500ml', 'so_luong_ton', 48),
 JSON_OBJECT('ten_dv', 'Nước suối Aquafina 500ml', 'so_luong_ton', 120, 'nhap_them', 72),
 'Nhập bổ sung 03 thùng nước suối Aquafina (72 chai) vào kho căng tin',
 '2026-12-15 08:00:00'),

(1, 'DonDatSan', 'DDS-20261217-004', 'DOI_SAN_GIO',
 JSON_OBJECT('ma_san', 3, 'gio_bat_dau', '17:30:00', 'gio_ket_thuc', '19:00:00'),
 JSON_OBJECT('ma_san', 1, 'gio_bat_dau', '17:30:00', 'gio_ket_thuc', '19:00:00'),
 'Chuyển FC Rồng Vàng từ Sân 03 sang Sân 01 theo yêu cầu của đội trưởng trước giờ đá > 4 tiếng',
 '2026-12-17 13:10:00');
