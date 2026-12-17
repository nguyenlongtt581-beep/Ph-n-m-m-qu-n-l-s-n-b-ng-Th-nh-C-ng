-- ============================================================================
-- HỆ THỐNG QUẢN LÝ LỊCH ĐẶT SÂN, VẬN HÀNH & KINH DOANH NỘI BỘ
-- CỤM SÂN BÓNG ĐÁ CỎ NHÂN TẠO THÀNH CÔNG (03 SÂN 7 NGƯỜI)
-- ============================================================================
-- File 1/3 : 01_cau_truc_csdl.sql
-- Nội dung : Khởi tạo CSDL, bảng cấu hình tham số, 10 bảng thực thể cốt lõi,
--            ràng buộc khóa chính, khóa ngoại, CHECK, UNIQUE và INDEX.
-- Hệ QTCSDL: MySQL 8.0+ (utf8mb4_unicode_ci)
-- Thứ tự chạy: 01_cau_truc_csdl.sql -> 02_du_lieu_mau.sql -> 03_view_func_proc_trigger.sql
-- ============================================================================

DROP DATABASE IF EXISTS quan_ly_san_bong_thanh_cong;
CREATE DATABASE quan_ly_san_bong_thanh_cong
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE quan_ly_san_bong_thanh_cong;

-- ============================================================================
-- 1. BẢNG THAM SỐ QUY TẮC NGHIỆP VỤ (QT01 - QT09)
-- Mục đích: Cấu hình tham số linh hoạt theo thời gian hiệu lực, không viết cứng
-- ============================================================================
CREATE TABLE CauHinhQuyTac (
    ma_quy_tac      VARCHAR(50)  NOT NULL PRIMARY KEY,
    ten_quy_tac     VARCHAR(150) NOT NULL,
    gia_tri         VARCHAR(100) NOT NULL,
    kieu_du_lieu    ENUM('INT', 'DECIMAL', 'TIME', 'STRING') NOT NULL DEFAULT 'STRING',
    don_vi          VARCHAR(30)  NULL,
    ngay_hieu_luc   DATE         NOT NULL DEFAULT '2026-01-01',
    mo_ta           TEXT         NULL,
    ngay_cap_nhat   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB COMMENT='Tham số cấu hình quy tắc vận hành QT01-QT09';

-- ============================================================================
-- 2. BẢNG NGƯỜI DÙNG / TÀI KHOẢN NỘI BỘ (NguoiDung)
-- ============================================================================
CREATE TABLE NguoiDung (
    ma_nd               INT          AUTO_INCREMENT PRIMARY KEY,
    ho_ten              VARCHAR(100) NOT NULL,
    ten_dang_nhap       VARCHAR(50)  NOT NULL,
    mat_khau_hash       VARCHAR(255) NOT NULL COMMENT 'Mật khẩu băm một chiều (SHA-256 / bcrypt)',
    vai_tro             ENUM('QL', 'NV', 'KT') NOT NULL COMMENT 'QL: Chủ sân/Quản lý, NV: Nhân viên trực sân, KT: Kế toán',
    trang_thai          BOOLEAN      NOT NULL DEFAULT TRUE COMMENT 'TRUE: Hoạt động, FALSE: Đã khóa',
    so_lan_dang_nhap_sai INT         NOT NULL DEFAULT 0,
    khoa_den            DATETIME     NULL COMMENT 'Thời điểm mở khóa tạm thời khi nhập sai quá số lần',
    ngay_tao            DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_nguoidung_tendangnhap UNIQUE (ten_dang_nhap),
    CONSTRAINT chk_nguoidung_solansai CHECK (so_lan_dang_nhap_sai >= 0)
) ENGINE=InnoDB COMMENT='Tài khoản nhân sự vận hành nội bộ (QL, NV, KT)';

-- ============================================================================
-- 3. BẢNG SÂN BÓNG (SanBong)
-- ============================================================================
CREATE TABLE SanBong (
    ma_san          INT         AUTO_INCREMENT PRIMARY KEY,
    ten_san         VARCHAR(50) NOT NULL,
    loai_san        VARCHAR(30) NOT NULL DEFAULT '7 người',
    kich_thuoc      VARCHAR(30) NOT NULL DEFAULT '52m x 32m',
    cong_suat_den   INT         NOT NULL DEFAULT 3000 COMMENT 'Tổng công suất đèn pha LED (W): 6 cột x 2 bộ x 250W',
    trang_thai      ENUM('HOAT_DONG', 'BAO_TRI') NOT NULL DEFAULT 'HOAT_DONG',
    CONSTRAINT uq_sanbong_tensan UNIQUE (ten_san),
    CONSTRAINT chk_sanbong_congsuat CHECK (cong_suat_den >= 0)
) ENGINE=InnoDB COMMENT='Danh mục cụm 03 sân bóng cỏ nhân tạo 7 người';

-- ============================================================================
-- 4. BẢNG GIÁ & KHUNG GIỜ HOẠT ĐỘNG (BangGia)
-- ============================================================================
CREATE TABLE BangGia (
    ma_gia                  INT           AUTO_INCREMENT PRIMARY KEY,
    ten_khung_gio           VARCHAR(100)  NOT NULL,
    gio_bat_dau             TIME          NOT NULL,
    gio_ket_thuc            TIME          NOT NULL,
    loai_ngay               ENUM('TAT_CA', 'NGAY_THUONG', 'CUOI_TUAN', 'NGAY_LE') NOT NULL DEFAULT 'TAT_CA',
    don_gia                 DECIMAL(12,0) NOT NULL COMMENT 'Đơn giá chuẩn theo ca (VND)',
    thoi_luong_chuan_phut   INT           NOT NULL DEFAULT 90 COMMENT '90 phút hoặc 60 phút (cận cao điểm)',
    coc_toi_thieu           DECIMAL(12,0) NOT NULL DEFAULT 0,
    la_gio_cao_diem         BOOLEAN       NOT NULL DEFAULT FALSE,
    bat_den                 BOOLEAN       NOT NULL DEFAULT FALSE,
    ngay_hieu_luc           DATE          NOT NULL,
    trang_thai              BOOLEAN       NOT NULL DEFAULT TRUE,
    CONSTRAINT chk_banggia_giokhup CHECK (gio_bat_dau < gio_ket_thuc),
    CONSTRAINT chk_banggia_dongia CHECK (don_gia > 0),
    CONSTRAINT chk_banggia_thoiluong CHECK (thoi_luong_chuan_phut >= 60 AND thoi_luong_chuan_phut % 30 = 0),
    CONSTRAINT chk_banggia_coc CHECK (coc_toi_thieu >= 0)
) ENGINE=InnoDB COMMENT='Khung giờ hoạt động, bảng giá thuê sân linh hoạt và mức cọc tối thiểu';

-- ============================================================================
-- 5. BẢNG ĐƠN ĐẶT SÂN (DonDatSan)
-- ============================================================================
CREATE TABLE DonDatSan (
    ma_don              VARCHAR(25)   NOT NULL PRIMARY KEY,
    ma_san              INT           NOT NULL,
    ma_gia              INT           NULL COMMENT 'Tham chiếu khung giá chính áp dụng',
    nguoi_tao           INT           NOT NULL,
    ten_doi_khach       VARCHAR(120)  NOT NULL,
    sdt_lien_he         VARCHAR(15)   NOT NULL,
    loai_dat            ENUM('LE', 'CO_DINH_THANG', 'GIAI_DAU') NOT NULL DEFAULT 'LE',
    ma_chuoi_co_dinh    VARCHAR(25)   NULL COMMENT 'Mã nhóm chuỗi đơn đặt cố định tháng (4-5 tuần) hoặc giải đấu',
    ngay_da             DATE          NOT NULL,
    gio_bat_dau         TIME          NOT NULL,
    gio_ket_thuc        TIME          NOT NULL,
    la_sinh_vien        BOOLEAN       NOT NULL DEFAULT FALSE COMMENT 'Áp dụng ưu đãi sinh viên khung trưa - chiều',
    tien_san            DECIMAL(12,0) NOT NULL DEFAULT 0,
    giam_gia            DECIMAL(12,0) NOT NULL DEFAULT 0,
    tien_dich_vu        DECIMAL(12,0) NOT NULL DEFAULT 0,
    tong_tien           DECIMAL(12,0) NOT NULL DEFAULT 0,
    da_coc              DECIMAL(12,0) NOT NULL DEFAULT 0,
    con_lai             DECIMAL(12,0) NOT NULL DEFAULT 0,
    trang_thai          ENUM(
                            'CHO_COC_GIU_CHO',
                            'DA_XAC_NHAN',
                            'DANG_THI_DAU',
                            'HOAN_THANH',
                            'DA_HUY',
                            'KHONG_DEN',
                            'BAO_TRI'
                        ) NOT NULL DEFAULT 'CHO_COC_GIU_CHO',
    han_giu_cho         DATETIME      NULL COMMENT 'QT02: Giữ chỗ tạm tối đa 120 phút nếu chưa cọc',
    thoi_diem_tao       DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ghi_chu             TEXT          NULL,
    CONSTRAINT fk_dondatsan_sanbong   FOREIGN KEY (ma_san)    REFERENCES SanBong(ma_san),
    CONSTRAINT fk_dondatsan_banggia   FOREIGN KEY (ma_gia)    REFERENCES BangGia(ma_gia),
    CONSTRAINT fk_dondatsan_nguoidung FOREIGN KEY (nguoi_tao) REFERENCES NguoiDung(ma_nd),
    CONSTRAINT chk_dondatsan_gio CHECK (gio_bat_dau < gio_ket_thuc),
    CONSTRAINT chk_dondatsan_tien CHECK (
        tien_san >= 0 AND giam_gia >= 0 AND tien_dich_vu >= 0
        AND tong_tien >= 0 AND da_coc >= 0 AND con_lai >= 0
    )
) ENGINE=InnoDB COMMENT='Đơn đặt sân (07 trạng thái vận hành tại quầy)';

-- ============================================================================
-- 6. BẢNG DỊCH VỤ & KHO HÀNG HÓA (DichVu)
-- ============================================================================
CREATE TABLE DichVu (
    ma_dv               INT           AUTO_INCREMENT PRIMARY KEY,
    ten_dv              VARCHAR(100)  NOT NULL,
    don_vi_tinh         VARCHAR(30)   NOT NULL,
    loai_dv             ENUM('CHO_THUE', 'BAN_DUT', 'DICH_VU') NOT NULL COMMENT 'CHO_THUE: Dụng cụ thuê; BAN_DUT: Nước/Y tế; DICH_VU: Trọng tài/Giải đấu',
    don_gia             DECIMAL(12,0) NOT NULL,
    don_gia_den_bu      DECIMAL(12,0) NOT NULL DEFAULT 0 COMMENT 'QT08: Bóng 300.000đ/quả, Áo bib 30.000đ/áo',
    so_luong_ton        INT           NOT NULL DEFAULT 0,
    dinh_muc_canh_bao   INT           NOT NULL DEFAULT 5,
    trang_thai          BOOLEAN       NOT NULL DEFAULT TRUE,
    CONSTRAINT uq_dichvu_tendv UNIQUE (ten_dv),
    CONSTRAINT chk_dichvu_gia CHECK (don_gia >= 0 AND don_gia_den_bu >= 0),
    CONSTRAINT chk_dichvu_ton CHECK (so_luong_ton >= 0 AND dinh_muc_canh_bao >= 0)
) ENGINE=InnoDB COMMENT='Danh mục dịch vụ đi kèm, dụng cụ cho thuê và tồn kho căng tin';

-- ============================================================================
-- 7. BẢNG CHI TIẾT DỊCH VỤ TRONG ĐƠN (ChiTietDichVu)
-- ============================================================================
CREATE TABLE ChiTietDichVu (
    ma_ct               VARCHAR(30)   NOT NULL PRIMARY KEY,
    ma_don              VARCHAR(25)   NOT NULL,
    ma_dv               INT           NOT NULL,
    so_luong            INT           NOT NULL,
    so_luong_da_tra     INT           NOT NULL DEFAULT 0,
    so_luong_mat        INT           NOT NULL DEFAULT 0,
    don_gia_ban         DECIMAL(12,0) NOT NULL,
    tien_den_bu         DECIMAL(12,0) NOT NULL DEFAULT 0,
    thanh_tien          DECIMAL(12,0) NOT NULL,
    trang_thai_tra_do   ENUM('KHONG_AP_DUNG', 'CHUA_TRA', 'DA_TRA_DU', 'THIEU_DEN_BU') NOT NULL DEFAULT 'KHONG_AP_DUNG',
    ghi_chu             VARCHAR(255)  NULL,
    CONSTRAINT fk_ctdv_dondatsan FOREIGN KEY (ma_don) REFERENCES DonDatSan(ma_don) ON DELETE CASCADE,
    CONSTRAINT fk_ctdv_dichvu    FOREIGN KEY (ma_dv)  REFERENCES DichVu(ma_dv),
    CONSTRAINT chk_ctdv_soluong  CHECK (so_luong > 0 AND so_luong_da_tra >= 0 AND so_luong_mat >= 0),
    CONSTRAINT chk_ctdv_tien     CHECK (don_gia_ban >= 0 AND tien_den_bu >= 0 AND thanh_tien >= 0)
) ENGINE=InnoDB COMMENT='Chi tiết dịch vụ phát sinh, kiểm đếm trả đồ và tính đền bù (QT08)';

-- ============================================================================
-- 8. BẢNG GIAO DỊCH THANH TOÁN (ThanhToan)
-- ============================================================================
CREATE TABLE ThanhToan (
    ma_gd               VARCHAR(30)   NOT NULL PRIMARY KEY,
    ma_don              VARCHAR(25)   NOT NULL,
    nguoi_thu           INT           NOT NULL,
    loai_gd             ENUM('THU_COC', 'TAT_TOAN', 'HOAN_COC') NOT NULL,
    so_tien             DECIMAL(12,0) NOT NULL,
    phuong_thuc         ENUM('TIEN_MAT', 'CHUYEN_KHOAN_QR') NOT NULL,
    ma_tham_chieu_nh    VARCHAR(80)   NULL COMMENT 'Mã giao dịch ngân hàng khi quét QR động',
    noi_dung_qr         VARCHAR(255)  NULL,
    thoi_diem           DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ghi_chu             VARCHAR(255)  NULL,
    CONSTRAINT fk_thanhtoan_dondatsan FOREIGN KEY (ma_don)    REFERENCES DonDatSan(ma_don),
    CONSTRAINT fk_thanhtoan_nguoidung FOREIGN KEY (nguoi_thu) REFERENCES NguoiDung(ma_nd),
    CONSTRAINT chk_thanhtoan_sotien CHECK (so_tien > 0)
) ENGINE=InnoDB COMMENT='Lịch sử dòng tiền thu cọc, tất toán và hoàn cọc theo từng đơn';

-- ============================================================================
-- 9. BẢNG BẢO TRÌ & SỰ CỐ SÂN (BaoTriSuCo)
-- ============================================================================
CREATE TABLE BaoTriSuCo (
    ma_phieu        INT           AUTO_INCREMENT PRIMARY KEY,
    ma_san          INT           NOT NULL,
    nguoi_tao       INT           NOT NULL,
    loai_su_co      ENUM('BAO_DUONG', 'SUA_CHUA', 'THOI_TIET') NOT NULL,
    tu_thoi_diem    DATETIME      NOT NULL,
    den_thoi_diem   DATETIME      NOT NULL,
    chi_phi         DECIMAL(12,0) NOT NULL DEFAULT 0,
    mo_ta           TEXT          NULL,
    trang_thai      ENUM('CHO_XU_LY', 'DANG_XU_LY', 'HOAN_THANH', 'DA_HUY') NOT NULL DEFAULT 'DANG_XU_LY',
    ngay_tao        DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_baotri_sanbong   FOREIGN KEY (ma_san)    REFERENCES SanBong(ma_san),
    CONSTRAINT fk_baotri_nguoidung FOREIGN KEY (nguoi_tao) REFERENCES NguoiDung(ma_nd),
    CONSTRAINT chk_baotri_thoigian CHECK (tu_thoi_diem < den_thoi_diem),
    CONSTRAINT chk_baotri_chiphi   CHECK (chi_phi >= 0)
) ENGINE=InnoDB COMMENT='Lịch bảo dưỡng định kỳ, sửa chữa đèn/mặt sân và sự cố mưa ngập';

-- ============================================================================
-- 10. BẢNG PHIẾU BÀN GIAO CA TRỰC / CHỐT CA (BanGiaoCa)
-- ============================================================================
CREATE TABLE BanGiaoCa (
    ma_ca                   VARCHAR(25)   NOT NULL PRIMARY KEY,
    nv_giao                 INT           NOT NULL,
    nv_nhan                 INT           NULL,
    ngay_truc               DATE          NOT NULL,
    ca_truc                 ENUM('SANG', 'TOI') NOT NULL COMMENT 'SANG: 06:00-14:30, TOI: 14:30-23:30',
    tong_thu_tien_mat       DECIMAL(12,0) NOT NULL DEFAULT 0,
    tong_thu_chuyen_khoan   DECIMAL(12,0) NOT NULL DEFAULT 0,
    tong_hoan_coc_tien_mat  DECIMAL(12,0) NOT NULL DEFAULT 0,
    tong_hoan_coc_ck        DECIMAL(12,0) NOT NULL DEFAULT 0,
    tien_mat_thuc_kiem      DECIMAL(12,0) NOT NULL DEFAULT 0,
    chenh_lech              DECIMAL(12,0) NOT NULL DEFAULT 0 COMMENT 'tien_mat_thuc_kiem - (tong_thu_tien_mat - tong_hoan_coc_tien_mat)',
    ton_bong_con            INT           NULL,
    ton_bib_con             INT           NULL,
    trang_thai              ENUM('DA_CHOT', 'DA_XAC_NHAN') NOT NULL DEFAULT 'DA_CHOT',
    thoi_diem_chot          DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ghi_chu                 TEXT          NULL,
    CONSTRAINT fk_bangiaoca_nvgiao FOREIGN KEY (nv_giao) REFERENCES NguoiDung(ma_nd),
    CONSTRAINT fk_bangiaoca_nvnhan FOREIGN KEY (nv_nhan) REFERENCES NguoiDung(ma_nd),
    CONSTRAINT uq_bangiaoca_ngay_ca UNIQUE (ngay_truc, ca_truc),
    CONSTRAINT chk_bangiaoca_tien CHECK (
        tong_thu_tien_mat >= 0 AND tong_thu_chuyen_khoan >= 0
        AND tong_hoan_coc_tien_mat >= 0 AND tong_hoan_coc_ck >= 0
        AND tien_mat_thuc_kiem >= 0
    )
) ENGINE=InnoDB COMMENT='Biên bản chốt ca đối chiếu tiền két, chuyển khoản và tồn kho vật tư';

-- ============================================================================
-- 11. BẢNG NHẬT KÝ THAO TÁC BẤT BIẾN (NhatKyThaoTac)
-- ============================================================================
CREATE TABLE NhatKyThaoTac (
    ma_log          BIGINT       AUTO_INCREMENT PRIMARY KEY,
    ma_nd           INT          NOT NULL,
    doi_tuong       VARCHAR(50)  NOT NULL COMMENT 'DonDatSan, BangGia, CauHinhQuyTac, DichVu, BaoTriSuCo, BanGiaoCa',
    ma_doi_tuong    VARCHAR(50)  NOT NULL,
    hanh_dong       ENUM(
                        'TAO',
                        'DOI_SAN_GIO',
                        'HUY_DON',
                        'GIAM_GIA',
                        'SUA_GIA',
                        'XAC_NHAN_COC',
                        'TAT_TOAN',
                        'CHOT_CA',
                        'BAO_TRI',
                        'NHAP_KHO',
                        'CAP_NHAT'
                    ) NOT NULL,
    du_lieu_cu      JSON         NULL,
    du_lieu_moi     JSON         NULL,
    ly_do           TEXT         NOT NULL,
    thoi_diem       DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_nhatky_nguoidung FOREIGN KEY (ma_nd) REFERENCES NguoiDung(ma_nd)
) ENGINE=InnoDB COMMENT='Nhật ký truy vết bất biến chống gian lận và kiểm soát thất thoát (QT09)';

-- ============================================================================
-- CHỈ MỤC TỐI ƯU HIỆU NĂNG TRUY VẤN (< 1.5s SƠ ĐỒ LỊCH SÂN & BÁO CÁO)
-- ============================================================================
CREATE INDEX idx_banggia_tracuugia    ON BangGia (loai_ngay, trang_thai, ngay_hieu_luc, gio_bat_dau, gio_ket_thuc);
CREATE INDEX idx_dondatsan_lichsan    ON DonDatSan (ma_san, ngay_da, gio_bat_dau, gio_ket_thuc, trang_thai);
CREATE INDEX idx_dondatsan_ngay_tt    ON DonDatSan (ngay_da, trang_thai);
CREATE INDEX idx_dondatsan_giucho     ON DonDatSan (trang_thai, han_giu_cho);
CREATE INDEX idx_dondatsan_chuoicd    ON DonDatSan (ma_chuoi_co_dinh);
CREATE INDEX idx_ctdv_don             ON ChiTietDichVu (ma_don, trang_thai_tra_do);
CREATE INDEX idx_thanhtoan_thoidiem   ON ThanhToan (thoi_diem, loai_gd, phuong_thuc);
CREATE INDEX idx_thanhtoan_don        ON ThanhToan (ma_don, loai_gd);
CREATE INDEX idx_baotri_san_thoigian  ON BaoTriSuCo (ma_san, tu_thoi_diem, den_thoi_diem, trang_thai);
CREATE INDEX idx_nhatky_truyvet       ON NhatKyThaoTac (doi_tuong, ma_doi_tuong, thoi_diem);
CREATE INDEX idx_nhatky_nd_hd         ON NhatKyThaoTac (ma_nd, hanh_dong, thoi_diem);
