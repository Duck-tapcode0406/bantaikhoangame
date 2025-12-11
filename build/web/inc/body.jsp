<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:set var="baseURL" value="${pageContext.request.contextPath}" />

<!-- Accounts Grid đã được xóa - chỉ hiển thị VIP accounts ở trên -->

<!-- Floating Contact Button -->
<div class="floating-contact-btn" onclick="window.open('https://zalo.me/0123456789', '_blank')">
    <i class="fab fa-zalo"></i>
    <span>Liên hệ</span>
</div>

<script>
function addToCart(accountId) {
    fetch("giohang?action=add&id=" + accountId, {
        method: "POST",
        headers: {
            "Content-Type": "application/x-www-form-urlencoded",
        },
    })
    .then((response) => response.json())
    .then((data) => {
        if (data.success) {
            if (confirm("Đã thêm vào giỏ hàng! Bạn có muốn xem giỏ hàng không?")) {
                window.location.href = "giohang";
            }
        } else {
            alert(data.message || "Có lỗi xảy ra khi thêm vào giỏ hàng");
        }
    })
    .catch((error) => {
        console.error("Error:", error);
        alert("Có lỗi xảy ra khi thêm vào giỏ hàng");
    });
}
</script>
