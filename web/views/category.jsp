<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:set var="baseURL" value="${pageContext.request.contextPath}" />

<style>
.breadcrumb-custom {
  list-style: none;
  display: flex;
  align-items: center;
  gap: 10px;
  padding: 0;
  margin: 0;
  flex-wrap: wrap;
}

.breadcrumb-item {
  display: flex;
  align-items: center;
  color: #a0a0b0;
  font-size: 14px;
}

.breadcrumb-item::after {
  content: '>';
  margin-left: 10px;
  color: #a0a0b0;
}

.breadcrumb-item:last-child::after {
  display: none;
}

.breadcrumb-item a {
  color: #3b82f6;
  text-decoration: none;
  transition: color 0.3s ease;
}

.breadcrumb-item a:hover {
  color: #8b5cf6;
}

.breadcrumb-item.active {
  color: #ef4444;
}

.category-page-header {
  text-align: center;
  margin-bottom: 30px;
}

.category-page-title {
  font-size: 36px;
  font-weight: 900;
  color: #8b5cf6;
  margin-bottom: 10px;
  text-transform: uppercase;
  letter-spacing: 1px;
  font-family: "Orbitron", sans-serif;
}

.category-page-subtitle {
  color: #a0a0b0;
  font-size: 16px;
  margin: 0;
}

.filter-sort-section {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 20px;
  background: #16213e;
  border-radius: 12px;
  border: 2px solid rgba(139, 92, 246, 0.5);
  flex-wrap: wrap;
  gap: 15px;
}

.filter-sort-left,
.filter-sort-right {
  display: flex;
  gap: 10px;
  flex-wrap: wrap;
}

.btn-filter,
.btn-sort {
  padding: 10px 20px;
  background: #1a1a2e;
  border: 2px solid rgba(139, 92, 246, 0.5);
  border-radius: 8px;
  color: #ffffff;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  gap: 8px;
  position: relative;
}

.btn-filter:hover,
.btn-sort:hover {
  background: rgba(139, 92, 246, 0.2);
  border-color: #8b5cf6;
  transform: translateY(-2px);
}

.btn-sort.active {
  background: #8b5cf6;
  border-color: #8b5cf6;
  color: white;
}

.filter-badge {
  background: #ef4444;
  color: white;
  border-radius: 50%;
  width: 20px;
  height: 20px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 11px;
  font-weight: bold;
  margin-left: 5px;
}

.products-grid-skin {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 15px;
  margin-bottom: 40px;
}

@media (max-width: 1400px) {
  .products-grid-skin {
    grid-template-columns: repeat(3, 1fr);
    gap: 15px;
  }
}

@media (max-width: 1200px) {
  .products-grid-skin {
    grid-template-columns: repeat(3, 1fr);
    gap: 12px;
  }
}

@media (max-width: 992px) {
  .products-grid-skin {
    grid-template-columns: repeat(2, 1fr);
    gap: 12px;
  }
}

@media (max-width: 576px) {
  .products-grid-skin {
    grid-template-columns: 1fr;
    gap: 15px;
  }
}

.product-card-skin {
  background: #16213e;
  border: 2px solid rgba(139, 92, 246, 0.5);
  border-radius: 12px;
  padding: 12px;
  position: relative;
  transition: all 0.3s ease;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.3);
  max-width: 100%;
  overflow: hidden;
}

.product-card-skin:hover {
  transform: translateY(-5px);
  border-color: #8b5cf6;
  box-shadow: 0 8px 30px rgba(139, 92, 246, 0.4);
}

.product-discount-badge {
  position: absolute;
  top: 10px;
  left: 10px;
  background: #ef4444;
  color: white;
  padding: 4px 10px;
  border-radius: 15px;
  font-size: 11px;
  font-weight: bold;
  z-index: 1;
  box-shadow: 0 2px 10px rgba(239, 68, 68, 0.5);
}

.skin-hexagon-grid {
  position: relative;
  width: 100%;
  height: 280px;
  margin-bottom: 20px;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
}

.hexagon-main {
  width: 120px;
  height: 120px;
  margin-bottom: 15px;
  position: relative;
  clip-path: polygon(50% 0%, 100% 25%, 100% 75%, 50% 100%, 0% 75%, 0% 25%);
  background: linear-gradient(135deg, #8b5cf6, #3b82f6);
  overflow: hidden;
}

.hexagon-main .hexagon-image {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.hexagon-cluster {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 5px;
  width: 100%;
  max-width: 200px;
}

.hexagon-small {
  width: 60px;
  height: 60px;
  clip-path: polygon(50% 0%, 100% 25%, 100% 75%, 50% 100%, 0% 75%, 0% 25%);
  background: linear-gradient(135deg, #8b5cf6, #3b82f6);
  overflow: hidden;
  margin: 0 auto;
}

.hexagon-small .hexagon-image {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.product-stats {
  background: #fbbf24;
  padding: 10px;
  border-radius: 8px;
  margin-bottom: 10px;
  display: flex;
  flex-wrap: wrap;
  gap: 6px;
}

.stat-item {
  display: flex;
  align-items: center;
  gap: 4px;
  font-size: 12px;
  color: #1a1a2e;
}

.stat-label {
  font-weight: 500;
}

.stat-value {
  font-weight: bold;
}

.stat-matches .stat-value {
  color: #ef4444;
  font-weight: 900;
}

.product-account-info {
  margin-bottom: 10px;
}

.product-account-id {
  color: #8b5cf6;
  font-size: 15px;
  font-weight: bold;
  margin-bottom: 6px;
  font-family: "Orbitron", sans-serif;
  line-height: 1.3;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.product-account-rank {
  color: #a0a0b0;
  font-size: 12px;
  margin-bottom: 4px;
  line-height: 1.4;
}

.rank-value {
  color: #3b82f6;
  font-weight: bold;
}

.product-account-details {
  color: #a0a0b0;
  font-size: 12px;
  margin: 0;
  line-height: 1.4;
}

.product-pricing {
  display: flex;
  align-items: center;
  gap: 10px;
  margin-bottom: 10px;
  flex-wrap: wrap;
}

.product-original-price {
  color: #a0a0b0;
  font-size: 13px;
  text-decoration: line-through;
}

.product-discount-price {
  color: #ef4444;
  font-size: 20px;
  font-weight: bold;
  font-family: "Orbitron", sans-serif;
  text-shadow: 0 0 10px rgba(239, 68, 68, 0.5);
}

.product-actions {
  display: flex;
  gap: 8px;
  margin-top: 10px;
}

.btn-add-to-cart {
  flex: 1;
  padding: 8px 10px;
  background: linear-gradient(135deg, #8b5cf6, #7c3aed);
  border: none;
  border-radius: 8px;
  color: #ffffff;
  font-weight: bold;
  font-size: 13px;
  cursor: pointer;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  white-space: nowrap;
}

.btn-add-to-cart:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 15px rgba(139, 92, 246, 0.4);
}

.btn-view-details-skin {
  flex: 1;
  padding: 8px 10px;
  background: #1a1a2e;
  border: 2px solid #8b5cf6;
  border-radius: 8px;
  color: #ffffff;
  font-weight: bold;
  font-size: 13px;
  cursor: pointer;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  justify-content: center;
  white-space: nowrap;
}

.btn-view-details-skin:hover {
  background: #8b5cf6;
  transform: scale(1.02);
}

.product-footer-link {
  text-align: center;
  padding-top: 8px;
  margin-top: 8px;
  border-top: 1px solid rgba(139, 92, 246, 0.3);
}

.product-footer-link a {
  color: #3b82f6;
  text-decoration: none;
  font-size: 11px;
  transition: color 0.3s ease;
  display: block;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.product-footer-link a:hover {
  color: #8b5cf6;
  text-decoration: underline;
}

.modal-content {
  background: #16213e;
  border: 2px solid rgba(139, 92, 246, 0.5);
  border-radius: 16px;
  color: #ffffff;
}

.modal-header {
  border-bottom: 2px solid rgba(139, 92, 246, 0.5);
  padding: 20px;
}

.modal-title {
  color: #8b5cf6;
  font-family: "Orbitron", sans-serif;
  font-weight: bold;
  display: flex;
  align-items: center;
  gap: 10px;
}

.btn-close {
  filter: invert(1);
}

.modal-body {
  padding: 30px;
}

.filter-group {
  margin-bottom: 25px;
}

.filter-label {
  display: block;
  color: #ffffff;
  margin-bottom: 10px;
  font-weight: 500;
  font-size: 14px;
}

.filter-input,
.filter-select {
  width: 100%;
  padding: 12px 15px;
  background: #1a1a2e;
  border: 2px solid rgba(139, 92, 246, 0.5);
  border-radius: 8px;
  color: #ffffff;
  font-size: 14px;
  transition: all 0.3s ease;
}

.filter-input:focus,
.filter-select:focus {
  outline: none;
  border-color: #8b5cf6;
  box-shadow: 0 0 15px rgba(139, 92, 246, 0.3);
}

.price-range {
  display: flex;
  align-items: center;
  gap: 15px;
}

.price-range .filter-input {
  flex: 1;
}

.price-separator {
  color: #8b5cf6;
  font-weight: bold;
}

.filter-actions {
  display: flex;
  gap: 15px;
  margin-top: 30px;
}

.btn-apply-filter,
.btn-reset-filter {
  flex: 1;
  padding: 12px 20px;
  border-radius: 8px;
  font-weight: bold;
  cursor: pointer;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  border: none;
}

.btn-apply-filter {
  background: linear-gradient(135deg, #8b5cf6, #7c3aed);
  color: white;
}

.btn-apply-filter:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(139, 92, 246, 0.4);
}

.btn-reset-filter {
  background: #1a1a2e;
  border: 2px solid rgba(139, 92, 246, 0.5);
  color: #ffffff;
}

.btn-reset-filter:hover {
  background: rgba(139, 92, 246, 0.2);
  border-color: #8b5cf6;
}

.empty-products-state {
  text-align: center;
  padding: 60px 20px;
  background: #16213e;
  border-radius: 16px;
  border: 2px solid rgba(139, 92, 246, 0.5);
}

.empty-icon {
  font-size: 64px;
  color: #a0a0b0;
  margin-bottom: 20px;
  opacity: 0.5;
}

.empty-products-state h3 {
  color: #a0a0b0;
  margin-bottom: 10px;
}

.empty-products-state p {
  color: #a0a0b0;
  margin: 0;
}

.pagination-custom {
  display: flex;
  justify-content: center;
  align-items: center;
  gap: 10px;
  list-style: none;
  padding: 0;
  margin: 0;
  flex-wrap: wrap;
}

.page-item {
  display: flex;
  align-items: center;
}

.page-link {
  padding: 10px 18px;
  background: #16213e;
  border: 2px solid rgba(139, 92, 246, 0.5);
  border-radius: 8px;
  color: #ffffff;
  text-decoration: none;
  font-weight: 500;
  transition: all 0.3s ease;
  display: block;
}

.page-link:hover {
  background: rgba(139, 92, 246, 0.2);
  border-color: #8b5cf6;
  color: #ffffff;
}

.page-item.active .page-link {
  background: #8b5cf6;
  border-color: #8b5cf6;
  color: white;
}

.page-item.disabled .page-link {
  opacity: 0.5;
  cursor: not-allowed;
  pointer-events: none;
}

.floating-notification-btn {
  position: fixed;
  bottom: 100px;
  left: 30px;
  width: 50px;
  height: 50px;
  background: #3b82f6;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  color: white;
  cursor: pointer;
  box-shadow: 0 4px 20px rgba(59, 130, 246, 0.4);
  transition: all 0.3s ease;
  z-index: 1000;
}

.floating-notification-btn:hover {
  transform: scale(1.1);
  box-shadow: 0 6px 30px rgba(59, 130, 246, 0.6);
}

.floating-notification-btn i {
  font-size: 20px;
}

.floating-scroll-top-btn {
  position: fixed;
  bottom: 30px;
  right: 30px;
  width: 50px;
  height: 50px;
  background: #1a1a2e;
  border: 2px solid rgba(139, 92, 246, 0.5);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  color: #8b5cf6;
  cursor: pointer;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.3);
  transition: all 0.3s ease;
  z-index: 1000;
}

.floating-scroll-top-btn:hover {
  background: #8b5cf6;
  color: white;
  transform: translateY(-3px);
  box-shadow: 0 6px 30px rgba(139, 92, 246, 0.4);
}

.floating-scroll-top-btn i {
  font-size: 20px;
}

/* Sidebar Filter Styles */
.filter-option {
  display: flex;
  align-items: center;
  gap: 10px;
  padding: 10px 12px;
  color: #333;
  text-decoration: none;
  font-size: 15px;
  border-radius: 6px;
  transition: all 0.2s ease;
  margin-bottom: 5px;
}

.filter-option:hover {
  background: #f5f5f5;
  color: #8b5cf6;
}

.filter-option i {
  font-size: 14px;
  color: #666;
  width: 16px;
}

.filter-option:hover i {
  color: #8b5cf6;
}

.filter-section {
  border-bottom: 1px solid #e5e5e5;
  padding-bottom: 20px;
}

.filter-section:last-child {
  border-bottom: none;
}

.filter-options {
  display: flex;
  flex-direction: column;
}

.sidebar-filter-container {
  max-height: calc(100vh - 40px);
  overflow-y: auto;
}

.sidebar-filter-container::-webkit-scrollbar {
  width: 6px;
}

.sidebar-filter-container::-webkit-scrollbar-track {
  background: #f1f1f1;
  border-radius: 10px;
}

.sidebar-filter-container::-webkit-scrollbar-thumb {
  background: #888;
  border-radius: 10px;
}

.sidebar-filter-container::-webkit-scrollbar-thumb:hover {
  background: #555;
}

/* Category Main Layout */
.category-main-layout {
  padding: 0 200px !important;
  box-sizing: border-box;
}

.category-content {
  width: 100%;
  max-width: 100%;
  box-sizing: border-box;
  overflow-x: hidden;
}

.category-sidebar.active {
  left: 0 !important;
}

.filter-overlay.active {
  display: block !important;
}

@media (max-width: 1400px) {
  .category-main-layout {
    padding: 0 100px !important;
  }
  
  .products-grid-skin {
    grid-template-columns: repeat(3, 1fr);
    gap: 15px;
  }
}

@media (max-width: 1200px) {
  .category-main-layout {
    padding: 0 50px !important;
  }
  
  .products-grid-skin {
    grid-template-columns: repeat(3, 1fr);
    gap: 12px;
  }
  
  .product-card-skin {
    padding: 10px;
  }
  
  .product-image-container {
    height: 180px !important;
  }
}

@media (max-width: 992px) {
  .category-main-layout {
    padding: 0 20px !important;
  }
  
  .products-grid-skin {
    grid-template-columns: repeat(2, 1fr);
    gap: 12px;
  }
  
  .category-sidebar {
    width: 280px !important;
  }
  
  .product-image-container {
    height: 160px !important;
  }
}

@media (max-width: 768px) {
  .products-grid-skin {
    gap: 10px;
  }
  
  .product-card-skin {
    padding: 8px;
  }
  
  .product-image-container {
    height: 150px !important;
  }
  
  .product-discount-price {
    font-size: 18px;
  }
}

@media (max-width: 576px) {
  .products-grid-skin {
    grid-template-columns: 1fr;
    gap: 15px;
  }
  
  .category-sidebar {
    width: 100% !important;
  }
  
  .product-image-container {
    height: 200px !important;
  }
}

@media (max-width: 768px) {
  .category-page-title {
    font-size: 24px;
  }
  
  .filter-sort-section {
    flex-direction: column;
    align-items: stretch;
  }
  
  .filter-sort-left,
  .filter-sort-right {
    width: 100%;
    justify-content: center;
  }
  
  .btn-filter,
  .btn-sort {
    flex: 1;
    justify-content: center;
  }
}
</style>

<!-- Import Header -->
<c:import url="/inc/header.jsp" />

<!-- Import Header Top -->
<c:import url="/inc/header-top.jsp" />

<!-- Import Navbar Main -->
<c:import url="/inc/navbar-main.jsp" />

<!-- Breadcrumb -->
<div class="container-fluid my-3">
    <nav aria-label="breadcrumb">
        <ol class="breadcrumb-custom">
            <li class="breadcrumb-item"><a href="${baseURL}/trangchu">Trang chủ</a></li>
            <li class="breadcrumb-item"><a href="${baseURL}/trangchu">Acc Game Liên Quân</a></li>
            <li class="breadcrumb-item active">Shop Acc LQ Skin Trang Phục HOT Giá Rẻ</li>
        </ol>
    </nav>
</div>

<!-- Page Header -->
<div class="container-fluid my-4">
    <div class="category-page-header">
        <h1 class="category-page-title">Shop Acc LQ Skin Trang Phục HOT Giá Rẻ</h1>
        <p class="category-page-subtitle">Acc liên quân có trang phục VIP và HOT nhất hiện tại giá rẻ</p>
    </div>
</div>

<!-- Main Content Layout with Sidebar -->
<div class="category-main-layout" style="max-width: 1600px; margin: 0 auto; padding: 0 200px; position: relative;">
    <!-- Sidebar Filter Overlay -->
    <div class="filter-overlay" id="filterOverlay" onclick="closeFilterSidebar()" style="display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.5); z-index: 999; transition: opacity 0.3s ease;"></div>
    
    <!-- Sidebar Filter -->
    <div class="category-sidebar" id="categorySidebar" style="position: fixed; left: -300px; top: 0; width: 300px; height: 100vh; background: #ffffff; z-index: 1000; transition: left 0.3s ease; overflow-y: auto; box-shadow: 2px 0 10px rgba(0,0,0,0.1);">
        <div class="sidebar-filter-container" style="padding: 20px;">
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; position: sticky; top: 0; background: #ffffff; padding-bottom: 15px; border-bottom: 1px solid #e5e5e5; z-index: 10;">
                <h3 style="margin: 0; font-size: 18px; font-weight: bold; color: #1a1a2e;">Bộ lọc</h3>
                <button class="close-sidebar-btn" onclick="closeFilterSidebar()" style="background: none; border: none; font-size: 28px; cursor: pointer; color: #666; width: 30px; height: 30px; display: flex; align-items: center; justify-content: center; line-height: 1;">&times;</button>
            </div>
            
            <!-- TÌM NHANH -->
            <div class="filter-section" style="margin-bottom: 25px;">
                <h4 style="font-size: 16px; font-weight: bold; color: #1a1a2e; margin-bottom: 15px;">TÌM NHANH</h4>
                <div class="filter-options">
                    <a href="danhmuc?slug=${param.slug}&discount=50" class="filter-option"><i class="fas fa-eye"></i> Giảm Giá > 50%</a>
                    <a href="danhmuc?slug=${param.slug}&win_rate=55" class="filter-option"><i class="fas fa-eye"></i> Tỉ Lệ Thắng >= 55%</a>
                    <a href="danhmuc?slug=${param.slug}&name_cards=1" class="filter-option"><i class="fas fa-eye"></i> Có Thẻ Đổi Tên</a>
                    <a href="danhmuc?slug=${param.slug}&gold=100000" class="filter-option"><i class="fas fa-eye"></i> Có Vàng > 100K</a>
                    <a href="danhmuc?slug=${param.slug}&precious_stones=1" class="filter-option"><i class="fas fa-eye"></i> Có Đá Quý</a>
                    <a href="danhmuc?slug=${param.slug}&top_heroes=1" class="filter-option"><i class="fas fa-eye"></i> Có TOP Tướng</a>
                    <a href="danhmuc?slug=${param.slug}&badge=Chiến Tướng" class="filter-option"><i class="fas fa-eye"></i> Mác Chiến Tướng</a>
                    <a href="danhmuc?slug=${param.slug}&badge=Chiến Thần" class="filter-option"><i class="fas fa-eye"></i> Mác Chiến Thần</a>
                    <a href="danhmuc?slug=${param.slug}&matches=5000" class="filter-option"><i class="fas fa-eye"></i> Số Trận > 5.000</a>
                </div>
            </div>
            
            <!-- GIÁ GIẢM THEO % -->
            <div class="filter-section" style="margin-bottom: 25px;">
                <h4 style="font-size: 16px; font-weight: bold; color: #1a1a2e; margin-bottom: 15px;">GIÁ GIẢM THEO %</h4>
                <div class="filter-options">
                    <a href="danhmuc?slug=${param.slug}&discount=50" class="filter-option"><i class="fas fa-eye"></i> Giảm giá > 50%</a>
                    <a href="danhmuc?slug=${param.slug}&discount=30-50" class="filter-option"><i class="fas fa-eye"></i> Giảm giá 30-50%</a>
                    <a href="danhmuc?slug=${param.slug}&discount=20-30" class="filter-option"><i class="fas fa-eye"></i> Giảm giá 20-30%</a>
                    <a href="danhmuc?slug=${param.slug}&discount=0-20" class="filter-option"><i class="fas fa-eye"></i> Giảm giá dưới 20%</a>
                </div>
            </div>
            
            <!-- TÌM THEO SKIN -->
            <div class="filter-section" style="margin-bottom: 25px;">
                <h4 style="font-size: 16px; font-weight: bold; color: #1a1a2e; margin-bottom: 15px;">TÌM THEO SKIN</h4>
                <div class="filter-options">
                    <a href="danhmuc?slug=${param.slug}&skins=500" class="filter-option"><i class="fas fa-eye"></i> Trên 500 trang phục</a>
                    <a href="danhmuc?slug=${param.slug}&skins=400-500" class="filter-option"><i class="fas fa-eye"></i> 400-500 trang phục</a>
                    <a href="danhmuc?slug=${param.slug}&skins=300-400" class="filter-option"><i class="fas fa-eye"></i> 300-400 trang phục</a>
                    <a href="danhmuc?slug=${param.slug}&skins=200-300" class="filter-option"><i class="fas fa-eye"></i> 200-300 trang phục</a>
                    <a href="danhmuc?slug=${param.slug}&skins=100-200" class="filter-option"><i class="fas fa-eye"></i> 100-200 trang phục</a>
                    <a href="danhmuc?slug=${param.slug}&skins=0-100" class="filter-option"><i class="fas fa-eye"></i> Dưới 100 trang phục</a>
                </div>
            </div>
            
            <!-- TÌM THEO TƯỚNG -->
            <div class="filter-section" style="margin-bottom: 25px;">
                <h4 style="font-size: 16px; font-weight: bold; color: #1a1a2e; margin-bottom: 15px;">TÌM THEO TƯỚNG</h4>
                <div class="filter-options">
                    <a href="danhmuc?slug=${param.slug}&champions=120" class="filter-option"><i class="fas fa-eye"></i> Full Tướng (120+)</a>
                    <a href="danhmuc?slug=${param.slug}&champions=90-120" class="filter-option"><i class="fas fa-eye"></i> 90 đến 120 tướng</a>
                    <a href="danhmuc?slug=${param.slug}&champions=70-90" class="filter-option"><i class="fas fa-eye"></i> 70 đến 90 tướng</a>
                    <a href="danhmuc?slug=${param.slug}&champions=50-70" class="filter-option"><i class="fas fa-eye"></i> 50 đến 70 tướng</a>
                    <a href="danhmuc?slug=${param.slug}&champions=0-50" class="filter-option"><i class="fas fa-eye"></i> Dưới 50 tướng</a>
                </div>
            </div>
            
            <!-- TÌM THEO NGỌC -->
            <div class="filter-section" style="margin-bottom: 25px;">
                <h4 style="font-size: 16px; font-weight: bold; color: #1a1a2e; margin-bottom: 15px;">TÌM THEO NGỌC</h4>
                <div class="filter-options">
                    <a href="danhmuc?slug=${param.slug}&runes=300" class="filter-option"><i class="fas fa-eye"></i> Full Ngọc (300+)</a>
                    <a href="danhmuc?slug=${param.slug}&runes=200-299" class="filter-option"><i class="fas fa-eye"></i> 200 đến 299v ngọc 3</a>
                    <a href="danhmuc?slug=${param.slug}&runes=100-200" class="filter-option"><i class="fas fa-eye"></i> 100 đến 200v ngọc 3</a>
                    <a href="danhmuc?slug=${param.slug}&runes=0-100" class="filter-option"><i class="fas fa-eye"></i> Dưới 100v ngọc 3</a>
                </div>
            </div>
            
            <!-- TÌM THEO RANK -->
            <div class="filter-section" style="margin-bottom: 25px;">
                <h4 style="font-size: 16px; font-weight: bold; color: #1a1a2e; margin-bottom: 15px;">TÌM THEO RANK</h4>
                <div class="filter-options">
                    <a href="danhmuc?slug=${param.slug}&rank=Chiến Thần" class="filter-option"><i class="fas fa-eye"></i> Rank chiến thần</a>
                    <a href="danhmuc?slug=${param.slug}&rank=Chiến Tướng" class="filter-option"><i class="fas fa-eye"></i> Rank chiến tướng</a>
                    <a href="danhmuc?slug=${param.slug}&rank=Cao Thủ" class="filter-option"><i class="fas fa-eye"></i> Rank cao thủ</a>
                    <a href="danhmuc?slug=${param.slug}&rank=Tinh Anh" class="filter-option"><i class="fas fa-eye"></i> Rank tinh anh</a>
                    <a href="danhmuc?slug=${param.slug}&rank=Kim Cương" class="filter-option"><i class="fas fa-eye"></i> Rank kim cương</a>
                    <a href="danhmuc?slug=${param.slug}&rank=Bạch Kim" class="filter-option"><i class="fas fa-eye"></i> Rank bạch kim</a>
                    <a href="danhmuc?slug=${param.slug}&rank=Vàng" class="filter-option"><i class="fas fa-eye"></i> Rank vàng</a>
                </div>
            </div>
            
            <!-- TÌM THEO GIÁ -->
            <div class="filter-section" style="margin-bottom: 25px;">
                <h4 style="font-size: 16px; font-weight: bold; color: #1a1a2e; margin-bottom: 15px;">TÌM THEO GIÁ</h4>
                <div class="filter-options" style="max-height: 400px; overflow-y: auto;">
                    <a href="danhmuc?slug=${param.slug}&max_price=100000" class="filter-option"><i class="fas fa-eye"></i> Giá dưới 100K</a>
                    <a href="danhmuc?slug=${param.slug}&min_price=50000&max_price=100000" class="filter-option"><i class="fas fa-eye"></i> Giá 50K đến 100K</a>
                    <a href="danhmuc?slug=${param.slug}&min_price=100000&max_price=200000" class="filter-option"><i class="fas fa-eye"></i> Giá 100K đến 200K</a>
                    <a href="danhmuc?slug=${param.slug}&min_price=200000&max_price=300000" class="filter-option"><i class="fas fa-eye"></i> Giá 200K đến 300K</a>
                    <a href="danhmuc?slug=${param.slug}&min_price=300000&max_price=400000" class="filter-option"><i class="fas fa-eye"></i> Giá 300K đến 400K</a>
                    <a href="danhmuc?slug=${param.slug}&min_price=400000&max_price=500000" class="filter-option"><i class="fas fa-eye"></i> Giá 400K đến 500K</a>
                    <a href="danhmuc?slug=${param.slug}&min_price=500000&max_price=600000" class="filter-option"><i class="fas fa-eye"></i> Giá 500K đến 600K</a>
                    <a href="danhmuc?slug=${param.slug}&min_price=600000&max_price=700000" class="filter-option"><i class="fas fa-eye"></i> Giá 600K đến 700K</a>
                    <a href="danhmuc?slug=${param.slug}&min_price=700000&max_price=800000" class="filter-option"><i class="fas fa-eye"></i> Giá 700K đến 800K</a>
                    <a href="danhmuc?slug=${param.slug}&min_price=800000&max_price=900000" class="filter-option"><i class="fas fa-eye"></i> Giá 800K đến 900K</a>
                    <a href="danhmuc?slug=${param.slug}&min_price=900000&max_price=1000000" class="filter-option"><i class="fas fa-eye"></i> Giá 900K đến 1000K(1tr)</a>
                    <a href="danhmuc?slug=${param.slug}&min_price=1000000&max_price=2000000" class="filter-option"><i class="fas fa-eye"></i> Giá 1000K(1tr) đến 2000K(2tr)</a>
                    <a href="danhmuc?slug=${param.slug}&min_price=2000000&max_price=3000000" class="filter-option"><i class="fas fa-eye"></i> Giá 2000K(2tr) đến 3000K(3tr)</a>
                    <a href="danhmuc?slug=${param.slug}&min_price=3000000&max_price=4000000" class="filter-option"><i class="fas fa-eye"></i> Giá 3000K(3tr) đến 4000K(4tr)</a>
                    <a href="danhmuc?slug=${param.slug}&min_price=4000000&max_price=5000000" class="filter-option"><i class="fas fa-eye"></i> Giá 4000K(4tr) đến 5000K(5tr)</a>
                    <a href="danhmuc?slug=${param.slug}&min_price=5000000&max_price=6000000" class="filter-option"><i class="fas fa-eye"></i> Giá 5000K(5tr) đến 6000K(6tr)</a>
                    <a href="danhmuc?slug=${param.slug}&min_price=6000000&max_price=7000000" class="filter-option"><i class="fas fa-eye"></i> Giá 6000K(6tr) đến 7000K(7tr)</a>
                    <a href="danhmuc?slug=${param.slug}&min_price=7000000&max_price=8000000" class="filter-option"><i class="fas fa-eye"></i> Giá 7000K(7tr) đến 8000K(8tr)</a>
                    <a href="danhmuc?slug=${param.slug}&min_price=8000000" class="filter-option"><i class="fas fa-eye"></i> Giá acc trên 8000K(8tr)</a>
                </div>
            </div>
            
            <!-- TÌM KIẾM KHÁC -->
            <div class="filter-section">
                <h4 style="font-size: 16px; font-weight: bold; color: #1a1a2e; margin-bottom: 15px;">TÌM KIẾM KHÁC</h4>
                <div class="filter-options">
                    <a href="danhmuc?slug=${param.slug}&type=cheap" class="filter-option"><i class="fas fa-eye"></i> Acc LQ Giá Rẻ</a>
                    <a href="danhmuc?slug=${param.slug}&type=hot" class="filter-option"><i class="fas fa-eye"></i> Acc LQ HOT Sale</a>
                    <a href="danhmuc?slug=${param.slug}&type=beautiful_skin" class="filter-option"><i class="fas fa-eye"></i> Acc LQ SKIN đẹp</a>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Main Content Area -->
    <div class="category-content" style="width: 100%;">
        <!-- Filter and Sort Section -->
        <div class="filter-sort-section" style="margin-bottom: 20px;">
            <div class="filter-sort-left">
                <button class="btn-filter" onclick="openFilterSidebar()" id="filterBtn">
                    <i class="fas fa-filter"></i> Bộ lọc
                    <span class="filter-badge">${totalCount != null ? totalCount : 0}</span>
                </button>
            </div>
            <div class="filter-sort-right">
                <button class="btn-sort ${param.sort == 'new' || param.sort == null ? 'active' : ''}" 
                        onclick="window.location.href='danhmuc?slug=${param.slug}&search=${param.search}&rank=${param.rank}&min_price=${param.min_price}&max_price=${param.max_price}&sort=new'">
                    <i class="fas fa-sort"></i> Mới nhất
                </button>
                <button class="btn-sort ${param.sort == 'price_asc' ? 'active' : ''}" 
                        onclick="window.location.href='danhmuc?slug=${param.slug}&search=${param.search}&rank=${param.rank}&min_price=${param.min_price}&max_price=${param.max_price}&sort=price_asc'">
                    <i class="fas fa-sort-amount-up"></i> Giá thấp đến cao
                </button>
                <button class="btn-sort ${param.sort == 'price_desc' ? 'active' : ''}" 
                        onclick="window.location.href='danhmuc?slug=${param.slug}&search=${param.search}&rank=${param.rank}&min_price=${param.min_price}&max_price=${param.max_price}&sort=price_desc'">
                    <i class="fas fa-sort-amount-down"></i> Giá cao xuống thấp
                </button>
            </div>
        </div>

<!-- Filter Modal -->
<div class="modal fade" id="filterModal" tabindex="-1" aria-labelledby="filterModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="filterModalLabel">
                    <i class="fas fa-filter"></i> Bộ lọc tìm kiếm
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <form method="get" action="danhmuc" id="filterForm">
                    <input type="hidden" name="slug" value="${param.slug}"/>
                    
                    <div class="filter-group">
                        <label class="filter-label">Tìm kiếm</label>
                        <input type="text" name="search" class="filter-input" 
                               value="${param.search}" placeholder="Tìm theo tên tài khoản..."/>
                    </div>
                    
                    <div class="filter-group">
                        <label class="filter-label">Rank</label>
                        <select name="rank" class="filter-select">
                            <option value="">Tất cả</option>
                            <option value="Thách Đấu" ${param.rank == 'Thách Đấu' ? 'selected' : ''}>Thách Đấu</option>
                            <option value="Chiến Thần" ${param.rank == 'Chiến Thần' ? 'selected' : ''}>Chiến Thần</option>
                            <option value="Chiến Tướng" ${param.rank == 'Chiến Tướng' ? 'selected' : ''}>Chiến Tướng</option>
                            <option value="Cao Thủ" ${param.rank == 'Cao Thủ' ? 'selected' : ''}>Cao Thủ</option>
                            <option value="Kim Cương" ${param.rank == 'Kim Cương' ? 'selected' : ''}>Kim Cương</option>
                            <option value="Bạch Kim" ${param.rank == 'Bạch Kim' ? 'selected' : ''}>Bạch Kim</option>
                            <option value="Vàng" ${param.rank == 'Vàng' ? 'selected' : ''}>Vàng</option>
                        </select>
                    </div>
                    
                    <div class="filter-group">
                        <label class="filter-label">Khoảng giá</label>
                        <div class="price-range">
                            <input type="number" name="min_price" class="filter-input" 
                                   value="${param.min_price}" placeholder="Từ (VNĐ)"/>
                            <span class="price-separator">-</span>
                            <input type="number" name="max_price" class="filter-input" 
                                   value="${param.max_price}" placeholder="Đến (VNĐ)"/>
                        </div>
                    </div>
                    
                    <div class="filter-actions">
                        <button type="submit" class="btn-apply-filter">
                            <i class="fas fa-check"></i> Áp dụng
                        </button>
                        <button type="button" class="btn-reset-filter" onclick="resetFilter()">
                            <i class="fas fa-redo"></i> Đặt lại
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

        <!-- Products Grid -->
        <c:if test="${listAccount != null && listAccount.size() > 0}">
            <div class="products-grid-skin">
            <c:forEach items="${listAccount}" var="account">
                <div class="product-card-skin">
                    <!-- Discount Badge -->
                    <c:if test="${account.discount > 0}">
                        <div class="product-discount-badge">Giảm ${account.discount}%</div>
                    </c:if>
                    
                    <!-- Product Image - Full Image -->
                    <div class="product-image-container" style="width: 100%; height: 200px; margin-bottom: 10px; border-radius: 8px; overflow: hidden; background: #f9f9f9;">
                        <img src="${account.image != null && account.image != '' ? baseURL.concat('/assets/images/').concat(account.image) : baseURL.concat('/assets/images/default-account.jpg')}" 
                             alt="${account.accountName}" 
                             style="width: 100%; height: 100%; object-fit: cover; cursor: pointer;"
                             onclick="window.location.href='chitiet?id=${account.id}'"
                             onerror="this.src='${baseURL}/assets/images/default-account.jpg'"/>
                    </div>
                    
                    <!-- Statistics -->
                    <div class="product-stats">
                        <div class="stat-item">
                            <span class="stat-label">Win:</span>
                            <span class="stat-value">${account.winRate != null ? account.winRate : 0}%</span>
                        </div>
                        <c:if test="${account.gold > 0}">
                            <div class="stat-item">
                                <span class="stat-label">Vàng:</span>
                                <span class="stat-value"><fmt:formatNumber value="${account.gold}" maxFractionDigits="0" type="number"/>K</span>
                            </div>
                        </c:if>
                        <c:if test="${account.nameCards > 0}">
                            <div class="stat-item">
                                <span class="stat-label">Thẻ đổi tên:</span>
                                <span class="stat-value">${account.nameCards}</span>
                            </div>
                        </c:if>
                        <div class="stat-item stat-matches">
                            <span class="stat-label">Số trận:</span>
                            <span class="stat-value"><fmt:formatNumber value="${account.totalMatches != null ? account.totalMatches : 0}" maxFractionDigits="0" type="number"/></span>
                        </div>
                    </div>
                    
                    <!-- Account Info -->
                    <div class="product-account-info">
                        <h3 class="product-account-id">
                            <c:choose>
                                <c:when test="${account.accountName != null && account.accountName != ''}">
                                    ${account.accountName}
                                </c:when>
                                <c:otherwise>
                                    LIÊN QUÂN C${account.id}
                                </c:otherwise>
                            </c:choose>
                        </h3>
                        <p class="product-account-rank">
                            » Rank hiện tại: <span class="rank-value">${account.rank != null ? account.rank : 'N/A'}</span>
                        </p>
                        <p class="product-account-details">
                            » Tướng: ${account.numChampions} » Skin: ${account.numSkins} » Ngọc III: ${account.runes != null ? account.runes : 0}v
                        </p>
                    </div>
                    
                    <!-- Pricing -->
                    <div class="product-pricing">
                        <c:if test="${account.originalPrice != null && account.originalPrice > account.price}">
                            <span class="product-original-price"><fmt:formatNumber value="${account.originalPrice}" maxFractionDigits="0" type="number"/>₫</span>
                        </c:if>
                        <span class="product-discount-price"><fmt:formatNumber value="${account.price}" maxFractionDigits="0" type="number"/>₫</span>
                    </div>
                    
                    <!-- Action Buttons -->
                    <div class="product-actions">
                        <button class="btn-add-to-cart" onclick="addToCart(${account.id})">
                            <i class="fas fa-shopping-cart"></i> Thêm vào giỏ
                        </button>
                        <button class="btn-view-details-skin" onclick="window.location.href='chitiet?id=${account.id}'">
                            XEM CHI TIẾT
                        </button>
                    </div>
                    
                </div>
                </c:forEach>
            </div>
        </c:if>
        
        <c:if test="${listAccount == null || listAccount.size() == 0}">
            <div class="empty-products-state">
                <i class="fas fa-search empty-icon"></i>
                <h3>Không tìm thấy tài khoản nào</h3>
                <p>Vui lòng thử lại với bộ lọc khác</p>
            </div>
        </c:if>
    </div>
</div>

<!-- Pagination -->
<c:if test="${totalPages != null && totalPages > 1}">
    <div class="container-fluid my-5">
        <nav aria-label="Page navigation">
            <ul class="pagination-custom">
                <li class="page-item ${currentPage == 1 ? 'disabled' : ''}">
                    <a class="page-link" href="danhmuc?slug=${param.slug}&page=${currentPage - 1}&sort=${param.sort}&search=${param.search}&rank=${param.rank}&min_price=${param.min_price}&max_price=${param.max_price}">Trước</a>
                </li>
                <c:forEach begin="1" end="${totalPages}" var="i">
                    <li class="page-item ${currentPage == i ? 'active' : ''}">
                        <a class="page-link" href="danhmuc?slug=${param.slug}&page=${i}&sort=${param.sort}&search=${param.search}&rank=${param.rank}&min_price=${param.min_price}&max_price=${param.max_price}">${i}</a>
                    </li>
                </c:forEach>
                <li class="page-item ${currentPage == totalPages ? 'disabled' : ''}">
                    <a class="page-link" href="danhmuc?slug=${param.slug}&page=${currentPage + 1}&sort=${param.sort}&search=${param.search}&rank=${param.rank}&min_price=${param.min_price}&max_price=${param.max_price}">Sau</a>
                </li>
                <li class="page-item ${currentPage == totalPages ? 'disabled' : ''}">
                    <a class="page-link" href="danhmuc?slug=${param.slug}&page=${totalPages}&sort=${param.sort}&search=${param.search}&rank=${param.rank}&min_price=${param.min_price}&max_price=${param.max_price}">Cuối</a>
                </li>
            </ul>
        </nav>
    </div>
</c:if>

<!-- Floating Buttons -->
<div class="floating-notification-btn">
    <i class="fas fa-bell"></i>
</div>

<div class="floating-scroll-top-btn" onclick="window.scrollTo({top: 0, behavior: 'smooth'})">
    <i class="fas fa-chevron-up"></i>
</div>

<!-- Import Footer -->
<c:import url="/inc/footer.jsp" />

<script>
function addToCart(accountId) {
    fetch('giohang?action=add&id=' + accountId, {
        method: 'POST',
        headers: {
            'Content-Type': 'application/x-www-form-urlencoded',
        }
    })
    .then(response => response.json())
    .then(data => {
        if (data.success) {
            // Update cart count
            const cartCount = document.getElementById('cartCount');
            if (cartCount) {
                const currentCount = parseInt(cartCount.textContent) || 0;
                cartCount.textContent = currentCount + 1;
            }
            
            // Show notification
            alert('Đã thêm vào giỏ hàng!');
        } else {
            alert(data.message || 'Có lỗi xảy ra khi thêm vào giỏ hàng');
        }
    })
    .catch(error => {
        console.error('Error:', error);
        alert('Có lỗi xảy ra khi thêm vào giỏ hàng');
    });
}

function resetFilter() {
    window.location.href = 'danhmuc?slug=${param.slug}';
}

function openFilterSidebar() {
    const sidebar = document.getElementById('categorySidebar');
    const overlay = document.getElementById('filterOverlay');
    sidebar.classList.add('active');
    overlay.classList.add('active');
    document.body.style.overflow = 'hidden';
}

function closeFilterSidebar() {
    const sidebar = document.getElementById('categorySidebar');
    const overlay = document.getElementById('filterOverlay');
    sidebar.classList.remove('active');
    overlay.classList.remove('active');
    document.body.style.overflow = '';
}
</script>
