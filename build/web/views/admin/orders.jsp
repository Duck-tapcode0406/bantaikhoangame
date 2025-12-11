<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:set var="baseURL" value="${pageContext.request.contextPath}" />

<c:import url="/inc/admin-header.jsp" />

<c:if test="${param.success != null}">
    <div class="alert alert-success">
        <i class="fas fa-check-circle"></i> Cập nhật trạng thái thành công!
    </div>
</c:if>

<div class="page-actions">
    <h2 class="page-title-admin">Quản Lý Đơn Hàng</h2>
</div>

<div class="orders-table">
    <table>
        <thead>
            <tr>
                <th>Mã Đơn</th>
                <th>Khách Hàng</th>
                <th>Tài Khoản</th>
                <th>Tổng Tiền</th>
                <th>Phương Thức</th>
                <th>Trạng Thái</th>
                <th>Ngày Đặt</th>
                <th>Thao Tác</th>
            </tr>
        </thead>
        <tbody>
            <c:if test="${orders != null && orders.size() > 0}">
                <c:forEach items="${orders}" var="order">
                    <tr>
                        <td>
                            <a href="${baseURL}/chitietdonhang?code=${order.orderCode}" style="color: #3b82f6; text-decoration: none;">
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
                        <td>${order.paymentMethod != null ? order.paymentMethod : 'N/A'}</td>
                        <td>
                            <form method="POST" action="${baseURL}/admin/orders" style="display: inline;">
                                <input type="hidden" name="action" value="updateStatus"/>
                                <input type="hidden" name="id" value="${order.id}"/>
                                <select name="status" class="status-select" onchange="this.form.submit()">
                                    <option value="pending" ${order.status == 'pending' ? 'selected' : ''}>Chờ xử lý</option>
                                    <option value="completed" ${order.status == 'completed' ? 'selected' : ''}>Hoàn thành</option>
                                    <option value="cancelled" ${order.status == 'cancelled' ? 'selected' : ''}>Đã hủy</option>
                                </select>
                            </form>
                        </td>
                        <td>
                            <fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy HH:mm" />
                        </td>
                        <td>
                            <a href="${baseURL}/chitietdonhang?code=${order.orderCode}" class="btn-action btn-edit">
                                <i class="fas fa-eye"></i> Xem
                            </a>
                        </td>
                    </tr>
                </c:forEach>
            </c:if>
            <c:if test="${orders == null || orders.size() == 0}">
                <tr>
                    <td colspan="8" class="text-center-no-data">
                        Chưa có đơn hàng nào
                    </td>
                </tr>
            </c:if>
        </tbody>
    </table>
</div>

<c:import url="/inc/admin-footer.jsp" />

