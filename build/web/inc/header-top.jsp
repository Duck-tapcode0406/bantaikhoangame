<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:set var="baseURL" value="${pageContext.request.contextPath}" />
<!-- Top Header với Logo, Search Bar, và Login -->
<div class="top-header-modern">
    <div class="container-fluid">
        <div class="top-header-content">
            <!-- Logo Section -->
            <div class="logo-section">
                <a href="${baseURL}/trangchu" class="logo-link-modern">
                    <div class="logo-main">
                        <span class="logo-text">DatArena</span>
                    </div>
                    <div class="logo-subtitle">KOLS Garena Liên Quân Mobile</div>
                </a>
            </div>
            
            <!-- Search Bar Section -->
            <div class="search-section">
                <form method="get" action="danhmuc" class="search-form-modern">
                    <div class="search-wrapper-modern">
                        <i class="fas fa-search search-icon"></i>
                        <input type="text" 
                               name="search" 
                               class="search-input-modern" 
                               placeholder="Tìm nhanh theo gợi ý hoặc tên tướng skin mong muốn..." 
                               value="${param.search}"
                               autocomplete="off"/>
                        <button type="submit" class="search-btn-modern">
                            <i class="fas fa-arrow-right"></i>
                        </button>
                    </div>
                </form>
            </div>
            
            <!-- Cart Icon -->
            <div class="cart-icon-wrapper">
                <a href="giohang" class="cart-icon-link">
                    <i class="fas fa-shopping-cart"></i>
                    <span class="cart-count" id="cartCount">
                        <c:if test="${sessionScope.cartItems != null}">
                            ${sessionScope.cartItems.size()}
                        </c:if>
                        <c:if test="${sessionScope.cartItems == null}">0</c:if>
                    </span>
                </a>
            </div>
            
            <!-- Balance Display (for logged in users, not admin) -->
            <c:if test="${user != null && user.role != 'admin'}">
                <div class="balance-display">
                    <a href="naptien" class="balance-link" title="Nạp tiền">
                        <i class="fas fa-wallet"></i>
                        <span class="balance-amount">
                            <fmt:formatNumber value="${user.balance}" type="number" pattern="#,###" /> đ
                        </span>
                    </a>
                </div>
            </c:if>
            
            <!-- User Section -->
            <div class="user-section">
                <c:if test="${user == null}">
                    <div class="login-dropdown-wrapper">
                        <button class="btn-login-modern" type="button">
                            <i class="fas fa-sign-in-alt"></i>
                            <span>Đăng nhập</span>
                            <i class="fas fa-chevron-down btn-arrow"></i>
                        </button>
                        <div class="login-dropdown-menu">
                            <a href="dangnhap" class="login-dropdown-item login-item">
                                <i class="fas fa-sign-in-alt"></i>
                                <span>Đăng nhập</span>
                            </a>
                            <a href="dangky" class="login-dropdown-item register-item">
                                <i class="fas fa-user-plus"></i>
                                <span>Đăng ký</span>
                            </a>
                        </div>
                    </div>
                </c:if>
                <c:if test="${user != null}">
                    <div class="user-info-logged dropdown">
                        <div class="user-avatar">
                            <i class="fas fa-user"></i>
                        </div>
                        <div class="user-details">
                            <div class="user-name">${user.name}</div>
                            <div class="user-status">Đã đăng nhập</div>
                        </div>
                        <button class="user-dropdown-toggle" type="button" data-bs-toggle="dropdown" aria-expanded="false">
                            <i class="fas fa-chevron-down"></i>
                        </button>
                        <ul class="dropdown-menu user-dropdown-menu dropdown-menu-end">
                            <c:if test="${user != null && user.role == 'admin'}">
                                <li>
                                    <a class="dropdown-item" href="${baseURL}/admin" style="color: #8b5cf6; font-weight: bold;">
                                        <i class="fas fa-shield-alt"></i>
                                        <span>Trang Quản Trị</span>
                                    </a>
                                </li>
                                <li><hr class="dropdown-divider"></li>
                            </c:if>
                            <li>
                                <a class="dropdown-item" href="lichsudonhang">
                                    <i class="fas fa-history"></i>
                                    <span>Lịch Sử Đơn Hàng</span>
                                </a>
                            </li>
                            <li>
                                <a class="dropdown-item" href="thongtintaikhoan">
                                    <i class="fas fa-user-circle"></i>
                                    <span>Thông Tin Tài Khoản</span>
                                </a>
                            </li>
                            <li><hr class="dropdown-divider"></li>
                            <li>
                                <a class="dropdown-item logout-item" href="dangxuat">
                                    <i class="fas fa-sign-out-alt"></i>
                                    <span>Đăng Xuất</span>
                                </a>
                            </li>
                        </ul>
                    </div>
                </c:if>
            </div>
        </div>
    </div>
</div>

