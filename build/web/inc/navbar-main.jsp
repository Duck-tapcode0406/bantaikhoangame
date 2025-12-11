<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="baseURL" value="${pageContext.request.contextPath}" />

<!-- Main Navigation Bar -->
<nav class="main-navbar">
    <div class="container-fluid">
        <ul class="main-nav-list">
            <li class="nav-main-item">
                <a href="${baseURL}/trangchu" class="nav-main-link ${pageContext.request.requestURI.endsWith('/trangchu') || pageContext.request.requestURI.endsWith('/BanTaiKhoan/trangchu') ? 'active' : ''}">
                    TRANG CHỦ
                </a>
            </li>
            <li class="nav-main-item">
                <a href="danhmuc?slug=skin-hot" class="nav-main-link">
                    SKIN HOT
                </a>
            </li>
            <li class="nav-main-item">
                <a href="danhmuc?slug=acc-vip" class="nav-main-link">
                    ACC VIP
                </a>
            </li>
            <li class="nav-main-item">
                <a href="danhmuc?slug=acc-can-vip" class="nav-main-link">
                    ACC CẬN VIP
                </a>
            </li>
            <li class="nav-main-item">
                <a href="danhmuc?slug=acc-gia-trung" class="nav-main-link">
                    ACC GIÁ TRUNG
                </a>
            </li>
            <li class="nav-main-item">
                <a href="danhmuc?slug=acc-gia-re" class="nav-main-link">
                    ACC GIÁ RẺ
                </a>
            </li>
            
            <!-- ACC THEO GIÁ Dropdown -->
            <li class="nav-main-item dropdown">
                <a href="#" class="nav-main-link dropdown-toggle" data-bs-toggle="dropdown" aria-expanded="false">
                    ACC THEO GIÁ <i class="fas fa-chevron-down nav-main-icon"></i>
                </a>
                <div class="dropdown-menu nav-price-dropdown">
                    <div class="dropdown-content-wrapper">
                        <div class="dropdown-column">
                            <h4 class="dropdown-column-title">GIÁ HỌC SINH</h4>
                            <ul class="dropdown-column-list">
                                <li><a href="danhmuc?min_price=0&max_price=100000" class="dropdown-column-item">Giá dưới 100K</a></li>
                                <li><a href="danhmuc?min_price=100000&max_price=200000" class="dropdown-column-item">Giá 100K đến 200K</a></li>
                                <li><a href="danhmuc?min_price=200000&max_price=300000" class="dropdown-column-item">Giá 200K đến 300K</a></li>
                                <li><a href="danhmuc?min_price=300000&max_price=400000" class="dropdown-column-item">Giá 300K đến 400K</a></li>
                                <li><a href="danhmuc?min_price=400000&max_price=500000" class="dropdown-column-item">Giá 400K đến 500K</a></li>
                                <li><a href="danhmuc?min_price=500000&max_price=600000" class="dropdown-column-item">Giá 500K đến 600K</a></li>
                            </ul>
                        </div>
                        <div class="dropdown-column">
                            <h4 class="dropdown-column-title">GIÁ SINH VIÊN</h4>
                            <ul class="dropdown-column-list">
                                <li><a href="danhmuc?min_price=600000&max_price=700000" class="dropdown-column-item">Giá 600K đến 700K</a></li>
                                <li><a href="danhmuc?min_price=700000&max_price=800000" class="dropdown-column-item">Giá 700K đến 800K</a></li>
                                <li><a href="danhmuc?min_price=800000&max_price=900000" class="dropdown-column-item">Giá 800K đến 900K</a></li>
                                <li><a href="danhmuc?min_price=900000&max_price=1000000" class="dropdown-column-item">Giá 900K đến 1000K(1tr)</a></li>
                                <li><a href="danhmuc?min_price=1000000&max_price=2000000" class="dropdown-column-item">Giá 1000K(1tr) đến 2000K(2tr)</a></li>
                                <li><a href="danhmuc?min_price=2000000&max_price=3000000" class="dropdown-column-item">Giá 2000K(2tr) đến 3000K(3tr)</a></li>
                            </ul>
                        </div>
                        <div class="dropdown-column">
                            <h4 class="dropdown-column-title">GIÁ ACC VIP</h4>
                            <ul class="dropdown-column-list">
                                <li><a href="danhmuc?min_price=3000000&max_price=4000000" class="dropdown-column-item">Giá 3000K(3tr) đến 4000K(4tr)</a></li>
                                <li><a href="danhmuc?min_price=4000000&max_price=5000000" class="dropdown-column-item">Giá 4000K(4tr) đến 5000K(5tr)</a></li>
                                <li><a href="danhmuc?min_price=5000000&max_price=6000000" class="dropdown-column-item">Giá 5000K(5tr) đến 6000K(6tr)</a></li>
                                <li><a href="danhmuc?min_price=6000000&max_price=7000000" class="dropdown-column-item">Giá 6000K(6tr) đến 7000K(7tr)</a></li>
                                <li><a href="danhmuc?min_price=7000000&max_price=8000000" class="dropdown-column-item">Giá 7000K(7tr) đến 8000K(8tr)</a></li>
                                <li><a href="danhmuc?min_price=8000000" class="dropdown-column-item">Giá acc trên 8000K(8tr)</a></li>
                            </ul>
                        </div>
                    </div>
                </div>
            </li>
            
            <!-- ACC THEO RANK Dropdown -->
            <li class="nav-main-item dropdown">
                <a href="#" class="nav-main-link dropdown-toggle" data-bs-toggle="dropdown" aria-expanded="false">
                    ACC THEO RANK <i class="fas fa-chevron-down nav-main-icon"></i>
                </a>
                <ul class="dropdown-menu nav-rank-dropdown">
                    <li class="dropdown-item-with-submenu">
                        <a href="danhmuc?rank=Thách Đấu" class="dropdown-item has-submenu">
                            <span>Thách Đấu</span>
                            <i class="fas fa-chevron-right"></i>
                        </a>
                            <ul class="submenu-dropdown">
                            <li><a href="danhmuc?rank=Thách Đấu&type=rank" class="submenu-item">Rank Thách Đấu</a></li>
                            <li><a href="danhmuc?badge=Thách Đấu" class="submenu-item">Mác Thách Đấu</a></li>
                        </ul>
                    </li>
                    <li class="dropdown-item-with-submenu">
                        <a href="danhmuc?rank=Chiến Thần" class="dropdown-item has-submenu">
                            <span>Chiến Thần</span>
                            <i class="fas fa-chevron-right"></i>
                        </a>
                        <ul class="submenu-dropdown">
                            <li><a href="danhmuc?rank=Chiến Thần&type=rank" class="submenu-item">Rank Chiến Thần</a></li>
                            <li><a href="danhmuc?badge=Chiến Thần" class="submenu-item">Mác Chiến Thần</a></li>
                        </ul>
                    </li>
                    <li class="dropdown-item-with-submenu">
                        <a href="danhmuc?rank=Chiến Tướng" class="dropdown-item has-submenu">
                            <span>Chiến Tướng</span>
                            <i class="fas fa-chevron-right"></i>
                        </a>
                        <ul class="submenu-dropdown">
                            <li><a href="danhmuc?rank=Chiến Tướng&type=rank" class="submenu-item">Rank Chiến Tướng</a></li>
                            <li><a href="danhmuc?badge=Chiến Tướng" class="submenu-item">Mác Chiến Tướng</a></li>
                        </ul>
                    </li>
                    <li><hr class="dropdown-divider"></li>
                    <li><a href="danhmuc?rank=Cao Thủ" class="dropdown-item">Rank Cao Thủ</a></li>
                    <li><a href="danhmuc?rank=Tinh Anh" class="dropdown-item">Rank Tinh Anh</a></li>
                    <li><a href="danhmuc?rank=Kim Cương" class="dropdown-item">Rank Kim Cương</a></li>
                    <li><a href="danhmuc?rank=Bạch Kim" class="dropdown-item">Rank Bạch Kim</a></li>
                    <li><a href="danhmuc?rank=Vàng" class="dropdown-item">Rank Vàng</a></li>
                    <li><a href="danhmuc?rank=Bạc" class="dropdown-item">Rank Bạc</a></li>
                    <li><a href="danhmuc?rank=Đồng" class="dropdown-item">Rank Đồng</a></li>
                </ul>
            </li>
            
            <!-- NẠP TIỀN Dropdown (chỉ hiển thị cho user thường, không phải admin) -->
            <c:if test="${user == null || user.role != 'admin'}">
                <li class="nav-main-item dropdown">
                    <a href="#" class="nav-main-link dropdown-toggle" data-bs-toggle="dropdown" aria-expanded="false">
                        NẠP TIỀN <i class="fas fa-chevron-down nav-main-icon"></i>
                    </a>
                    <ul class="dropdown-menu nav-recharge-dropdown">
                        <li><a href="naptien" class="dropdown-item">
                            <i class="fas fa-credit-card"></i>
                            <span>Nạp tiền qua VNPay</span>
                        </a></li>
                    </ul>
                </li>
            </c:if>
            
            <c:if test="${listCategory != null && listCategory.size() > 0}">
                <li class="nav-main-item dropdown">
                    <a href="#" class="nav-main-link dropdown-toggle" data-bs-toggle="dropdown" aria-expanded="false">
                        DANH MỤC <i class="fas fa-chevron-down nav-main-icon"></i>
                    </a>
                    <ul class="dropdown-menu nav-main-dropdown-menu">
                        <c:forEach items="${listCategory}" var="c">
                            <li><a class="dropdown-item" href="danhmuc?slug=${c.slug}">${c.name}</a></li>
                        </c:forEach>
                    </ul>
                </li>
            </c:if>
        </ul>
    </div>
</nav>

