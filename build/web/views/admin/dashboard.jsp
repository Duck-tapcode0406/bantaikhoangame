<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:set var="baseURL" value="${pageContext.request.contextPath}" />

<c:import url="/inc/admin-header.jsp" />

<div class="stats-grid">
    <div class="stat-card">
        <div class="stat-icon"><i class="fas fa-gamepad"></i></div>
        <div class="stat-value">${totalAccounts != null ? totalAccounts : 0}</div>
        <div class="stat-label">Tài Khoản Game</div>
    </div>
    
    <div class="stat-card">
        <div class="stat-icon"><i class="fas fa-users"></i></div>
        <div class="stat-value">${totalUsers != null ? totalUsers : 0}</div>
        <div class="stat-label">Người Dùng</div>
    </div>
    
    <div class="stat-card">
        <div class="stat-icon"><i class="fas fa-shopping-cart"></i></div>
        <div class="stat-value">${totalOrders != null ? totalOrders : 0}</div>
        <div class="stat-label">Tổng Đơn Hàng</div>
    </div>
    
    <div class="stat-card">
        <div class="stat-icon"><i class="fas fa-dollar-sign"></i></div>
        <div class="stat-value">
            <fmt:formatNumber value="${totalRevenue != null ? totalRevenue : 0}" type="number" pattern="#,###" /> ₫
        </div>
        <div class="stat-label">Tổng Doanh Thu</div>
    </div>
</div>

<div class="recent-orders">
    <h3><i class="fas fa-clock"></i> Đơn Hàng Gần Đây</h3>
    
    <c:if test="${recentOrders != null && recentOrders.size() > 0}">
        <table class="orders-table">
            <thead>
                <tr>
                    <th>Mã Đơn</th>
                    <th>Khách Hàng</th>
                    <th>Tài Khoản</th>
                    <th>Tổng Tiền</th>
                    <th>Trạng Thái</th>
                    <th>Ngày Đặt</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${recentOrders}" var="order" end="9">
                    <tr>
                        <td>
                            <a href="${baseURL}/admin/orders?code=${order.orderCode}" style="color: #3b82f6; text-decoration: none;">
                                ${order.orderCode}
                            </a>
                        </td>
                        <td>
                            <c:if test="${order.user != null}">
                                ${order.user.name}
                            </c:if>
                        </td>
                        <td>
                            <c:if test="${order.account != null}">
                                ${order.account.accountName != null ? order.account.accountName : 'N/A'}
                            </c:if>
                        </td>
                        <td>
                            <fmt:formatNumber value="${order.totalPrice}" type="number" pattern="#,###" /> ₫
                        </td>
                        <td>
                            <span class="status-badge status-${order.status}">
                                <c:choose>
                                    <c:when test="${order.status == 'pending'}">Chờ xử lý</c:when>
                                    <c:when test="${order.status == 'completed'}">Hoàn thành</c:when>
                                    <c:otherwise>${order.status}</c:otherwise>
                                </c:choose>
                            </span>
                        </td>
                        <td>
                            <fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy HH:mm" />
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </c:if>
    
    <c:if test="${recentOrders == null || recentOrders.size() == 0}">
        <p class="text-center-no-data">Chưa có đơn hàng nào</p>
    </c:if>
</div>

<c:import url="/inc/admin-footer.jsp" />

