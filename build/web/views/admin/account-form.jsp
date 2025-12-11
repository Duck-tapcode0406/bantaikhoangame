<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<c:set var="baseURL" value="${pageContext.request.contextPath}" />

<c:import url="/inc/admin-header.jsp" />

<div class="form-container">
    <h2 class="form-title">
        ${account != null && account.id > 0 ? 'Chỉnh Sửa Tài Khoản' : 'Thêm Tài Khoản Mới'}
    </h2>
    
    <form method="POST" action="${baseURL}/admin/accounts" enctype="multipart/form-data">
        <input type="hidden" name="action" value="save"/>
        <c:if test="${account != null && account.id > 0}">
            <input type="hidden" name="id" value="${account.id}"/>
        </c:if>
        
        <div class="form-row">
            <div class="form-group">
                <label class="form-label">Danh Mục *</label>
                <select name="categoryId" class="form-select" required>
                    <option value="">Chọn danh mục</option>
                    <c:forEach items="${categories}" var="cat">
                        <option value="${cat.id}" ${account != null && account.categoryId == cat.id ? 'selected' : ''}>
                            ${cat.name}
                        </option>
                    </c:forEach>
                </select>
            </div>
            
            <div class="form-group">
                <label class="form-label">Tên Tài Khoản *</label>
                <input type="text" name="accountName" class="form-input" 
                       value="${account != null ? account.accountName : ''}" required/>
            </div>
        </div>
        
        <div class="form-row">
            <div class="form-group">
                <label class="form-label">Rank</label>
                <input type="text" name="rank" class="form-input" 
                       value="${account != null ? account.rank : ''}"/>
            </div>
            
            <div class="form-group">
                <label class="form-label">Level</label>
                <input type="number" name="level" class="form-input" 
                       value="${account != null ? account.level : 1}" min="1"/>
            </div>
        </div>
        
        <div class="form-row">
            <div class="form-group">
                <label class="form-label">Số Tướng</label>
                <input type="number" name="numChampions" class="form-input" 
                       value="${account != null ? account.numChampions : 0}" min="0"/>
            </div>
            
            <div class="form-group">
                <label class="form-label">Số Skin (Tổng)</label>
                <input type="number" name="numSkins" class="form-input" 
                       value="${account != null ? account.numSkins : 0}" min="0"/>
            </div>
        </div>
        
        <div class="form-row">
            <div class="form-group">
                <label class="form-label">Số Skin SS</label>
                <input type="number" name="numSkinsSS" class="form-input" 
                       value="${account != null ? account.numSkinsSS : 0}" min="0"/>
            </div>
            
            <div class="form-group">
                <label class="form-label">Số Skin SSS</label>
                <input type="number" name="numSkinsSSS" class="form-input" 
                       value="${account != null ? account.numSkinsSSS : 0}" min="0"/>
            </div>
        </div>
        
        <div class="form-row">
            <div class="form-group">
                <label class="form-label">Số Skin Limited</label>
                <input type="number" name="numSkinsLimited" class="form-input" 
                       value="${account != null ? account.numSkinsLimited : 0}" min="0"/>
            </div>
            
            <div class="form-group">
                <label class="form-label">Số Ngọc III</label>
                <input type="number" name="numRunes" class="form-input" 
                       value="${account != null ? account.numRunes : 0}" min="0"/>
            </div>
        </div>
        
        <div class="form-row">
            <div class="form-group">
                <label class="form-label">Vàng</label>
                <input type="number" name="gold" class="form-input" 
                       value="${account != null ? account.gold : 0}" min="0"/>
            </div>
            
            <div class="form-group">
                <label class="form-label">Voucher</label>
                <input type="number" name="vouchers" class="form-input" 
                       value="${account != null ? account.vouchers : 0}" min="0"/>
            </div>
        </div>
        
        <div class="form-row">
            <div class="form-group">
                <label class="form-label">Server</label>
                <input type="text" name="server" class="form-input" 
                       value="${account != null ? account.server : ''}"/>
            </div>
            
            <div class="form-group">
                <label class="form-label">Giá (VND) *</label>
                <input type="number" name="price" class="form-input" 
                       value="${account != null ? account.price : 0}" min="0" step="1000" required/>
            </div>
        </div>
        
        <div class="form-row">
            <div class="form-group">
                <label class="form-label">Giá Gốc</label>
                <input type="number" name="originalPrice" class="form-input" 
                       value="${account != null && account.originalPrice != null ? account.originalPrice : ''}" 
                       min="0" step="1000"/>
            </div>
            
            <div class="form-group">
                <label class="form-label">Giảm Giá (%)</label>
                <input type="number" name="discount" class="form-input" 
                       value="${account != null ? account.discount : 0}" min="0" max="100"/>
            </div>
        </div>
        
        <div class="form-group">
            <label class="form-label">Mô Tả</label>
            <textarea name="description" class="form-textarea" rows="4">${account != null ? account.description : ''}</textarea>
        </div>
        
        <div class="form-group">
            <label class="form-label">Ảnh (tên file)</label>
            <input type="text" name="image" class="form-input" 
                   value="${account != null ? account.image : ''}" 
                   placeholder="vd: account1.jpg"/>
        </div>
        
        <div class="form-group">
            <label class="form-label">Upload Ảnh Túi Đồ</label>
            <input type="file" name="bagImages" class="form-input" 
                   accept="image/*" multiple 
                   id="bagImagesInput"/>
            <small style="color: #a0a0b0; font-size: 12px; display: block; margin-top: 5px;">
                Chọn nhiều ảnh (mỗi ảnh sẽ hiển thị trên 1 dòng)
            </small>
            <div id="bagImagesPreview" style="margin-top: 15px; display: flex; flex-direction: column; gap: 10px;">
                <c:if test="${account != null && account.bagImages != null && fn:length(account.bagImages) > 0}">
                    <c:set var="bagImagesJson" value="${account.bagImages}" />
                    <c:set var="bagImagesCleaned" value="${fn:replace(fn:replace(fn:replace(bagImagesJson, '[', ''), ']', ''), '\"', '')}" />
                    <c:forEach items="${fn:split(bagImagesCleaned, ',')}" var="img">
                        <c:set var="imgTrimmed" value="${fn:trim(img)}" />
                        <c:if test="${fn:length(imgTrimmed) > 0}">
                            <div style="border: 1px solid rgba(139, 92, 246, 0.3); padding: 10px; border-radius: 8px;">
                                <img src="${baseURL}/assets/images/bag/${imgTrimmed}" 
                                     style="max-width: 200px; max-height: 150px; border-radius: 4px;"
                                     onerror="this.style.display='none'"/>
                                <span style="color: #a0a0b0; font-size: 12px; margin-left: 10px;">
                                    ${imgTrimmed}
                                </span>
                            </div>
                        </c:if>
                    </c:forEach>
                </c:if>
            </div>
        </div>
        
        <div class="form-group">
            <label class="form-label">Upload Ảnh Skin</label>
            <input type="file" name="skinImages" class="form-input" 
                   accept="image/*" multiple 
                   id="skinImagesInput"/>
            <small style="color: #a0a0b0; font-size: 12px; display: block; margin-top: 5px;">
                Chọn nhiều ảnh (mỗi ảnh sẽ hiển thị trên 1 dòng)
            </small>
            <div id="skinImagesPreview" style="margin-top: 15px; display: flex; flex-direction: column; gap: 10px;">
                <c:if test="${account != null && account.skinImages != null && fn:length(account.skinImages) > 0}">
                    <c:set var="skinImagesJson" value="${account.skinImages}" />
                    <c:set var="skinImagesCleaned" value="${fn:replace(fn:replace(fn:replace(skinImagesJson, '[', ''), ']', ''), '\"', '')}" />
                    <c:forEach items="${fn:split(skinImagesCleaned, ',')}" var="img">
                        <c:set var="imgTrimmed" value="${fn:trim(img)}" />
                        <c:if test="${fn:length(imgTrimmed) > 0}">
                            <div style="border: 1px solid rgba(139, 92, 246, 0.3); padding: 10px; border-radius: 8px;">
                                <img src="${baseURL}/assets/images/skin/${imgTrimmed}" 
                                     style="max-width: 200px; max-height: 150px; border-radius: 4px;"
                                     onerror="this.style.display='none'"/>
                                <span style="color: #a0a0b0; font-size: 12px; margin-left: 10px;">
                                    ${imgTrimmed}
                                </span>
                            </div>
                        </c:if>
                    </c:forEach>
                </c:if>
            </div>
        </div>
        
        <div class="form-group">
            <label class="form-label">Upload Ảnh Tướng</label>
            <input type="file" name="heroImages" class="form-input" 
                   accept="image/*" multiple 
                   id="heroImagesInput"/>
            <small style="color: #a0a0b0; font-size: 12px; display: block; margin-top: 5px;">
                Chọn nhiều ảnh (mỗi ảnh sẽ hiển thị trên 1 dòng)
            </small>
            <div id="heroImagesPreview" style="margin-top: 15px; display: flex; flex-direction: column; gap: 10px;">
                <c:if test="${account != null && account.heroImages != null && fn:length(account.heroImages) > 0}">
                    <c:set var="heroImagesJson" value="${account.heroImages}" />
                    <c:set var="heroImagesCleaned" value="${fn:replace(fn:replace(fn:replace(heroImagesJson, '[', ''), ']', ''), '\"', '')}" />
                    <c:forEach items="${fn:split(heroImagesCleaned, ',')}" var="img">
                        <c:set var="imgTrimmed" value="${fn:trim(img)}" />
                        <c:if test="${fn:length(imgTrimmed) > 0}">
                            <div style="border: 1px solid rgba(139, 92, 246, 0.3); padding: 10px; border-radius: 8px;">
                                <img src="${baseURL}/assets/images/hero/${imgTrimmed}" 
                                     style="max-width: 200px; max-height: 150px; border-radius: 4px;"
                                     onerror="this.style.display='none'"/>
                                <span style="color: #a0a0b0; font-size: 12px; margin-left: 10px;">
                                    ${imgTrimmed}
                                </span>
                            </div>
                        </c:if>
                    </c:forEach>
                </c:if>
            </div>
        </div>
        
        <div class="form-group">
            <label class="form-label">Upload Ảnh Ngọc</label>
            <input type="file" name="gemImages" class="form-input" 
                   accept="image/*" multiple 
                   id="gemImagesInput"/>
            <small style="color: #a0a0b0; font-size: 12px; display: block; margin-top: 5px;">
                Chọn nhiều ảnh (mỗi ảnh sẽ hiển thị trên 1 dòng)
            </small>
            <div id="gemImagesPreview" style="margin-top: 15px; display: flex; flex-direction: column; gap: 10px;">
                <c:if test="${account != null && account.gemImages != null && fn:length(account.gemImages) > 0}">
                    <c:set var="gemImagesJson" value="${account.gemImages}" />
                    <c:set var="gemImagesCleaned" value="${fn:replace(fn:replace(fn:replace(gemImagesJson, '[', ''), ']', ''), '\"', '')}" />
                    <c:forEach items="${fn:split(gemImagesCleaned, ',')}" var="img">
                        <c:set var="imgTrimmed" value="${fn:trim(img)}" />
                        <c:if test="${fn:length(imgTrimmed) > 0}">
                            <div style="border: 1px solid rgba(139, 92, 246, 0.3); padding: 10px; border-radius: 8px;">
                                <img src="${baseURL}/assets/images/gem/${imgTrimmed}" 
                                     style="max-width: 200px; max-height: 150px; border-radius: 4px;"
                                     onerror="this.style.display='none'"/>
                                <span style="color: #a0a0b0; font-size: 12px; margin-left: 10px;">
                                    ${imgTrimmed}
                                </span>
                            </div>
                        </c:if>
                    </c:forEach>
                </c:if>
            </div>
        </div>
        
        <div class="form-row">
            <div class="form-group">
                <label class="form-label">Tên Đăng Nhập</label>
                <input type="text" name="loginUsername" class="form-input" 
                       value="${account != null ? account.loginUsername : ''}"/>
            </div>
            
            <div class="form-group">
                <label class="form-label">Mật Khẩu</label>
                <input type="text" name="loginPassword" class="form-input" 
                       value="${account != null ? account.loginPassword : ''}"/>
            </div>
        </div>
        
        <div class="form-row">
            <div class="form-group">
                <label class="form-label">Rank Mùa Trước</label>
                <input type="text" name="previousRank" class="form-input" 
                       value="${account != null ? account.previousRank : ''}" 
                       placeholder="vd: Cao Thủ"/>
            </div>
            
            <div class="form-group">
                <label class="form-label">Tỉ Lệ Thắng (%)</label>
                <input type="number" name="winRate" class="form-input" 
                       value="${account != null ? account.winRate : ''}" min="0" max="100"/>
            </div>
        </div>
        
        <div class="form-row">
            <div class="form-group">
                <label class="form-label">Thẻ Đổi Tên</label>
                <input type="number" name="nameCards" class="form-input" 
                       value="${account != null ? account.nameCards : 0}" min="0"/>
            </div>
            
            <div class="form-group">
                <label class="form-label">Đá Quý</label>
                <input type="number" name="preciousStones" class="form-input" 
                       value="${account != null ? account.preciousStones : 0}" min="0"/>
            </div>
        </div>
        
        <div class="form-row">
            <div class="form-group">
                <label class="form-label">Tổng Số Trận</label>
                <input type="number" name="totalMatches" class="form-input" 
                       value="${account != null ? account.totalMatches : 0}" min="0"/>
            </div>
            
            <div class="form-group">
                <label class="form-label">Uy Tín</label>
                <input type="number" name="reputation" class="form-input" 
                       value="${account != null ? account.reputation : 0}" min="0"/>
            </div>
        </div>
        
        <div class="form-row">
            <div class="form-group">
                <label class="form-label">Huy Hiệu</label>
                <input type="text" name="badge" class="form-input" 
                       value="${account != null ? account.badge : ''}" 
                       placeholder="vd: Diamond, Platinum"/>
            </div>
            
            <div class="form-group">
                <label class="form-label">Công Trạng Quân Sự</label>
                <input type="number" name="militaryMerit" class="form-input" 
                       value="${account != null ? account.militaryMerit : 0}" min="0"/>
            </div>
        </div>
        
        <div class="form-row">
            <div class="form-group">
                <label style="display: flex; align-items: center; gap: 10px; cursor: pointer;">
                    <input type="checkbox" name="hasEmailBinding" 
                           ${account != null && account.hasEmailBinding ? 'checked' : ''}/>
                    <span>Đã liên kết Email</span>
                </label>
            </div>
            
            <div class="form-group">
                <label style="display: flex; align-items: center; gap: 10px; cursor: pointer;">
                    <input type="checkbox" name="hasPhoneBinding" 
                           ${account != null && account.hasPhoneBinding ? 'checked' : ''}/>
                    <span>Đã liên kết SĐT</span>
                </label>
            </div>
        </div>
        
        <div class="form-row">
            <div class="form-group">
                <label style="display: flex; align-items: center; gap: 10px; cursor: pointer;">
                    <input type="checkbox" name="hasPhoneNumber" 
                           ${account != null && account.hasPhoneNumber ? 'checked' : ''}/>
                    <span>Có số điện thoại</span>
                </label>
            </div>
            
            <div class="form-group">
                <label style="display: flex; align-items: center; gap: 10px; cursor: pointer;">
                    <input type="checkbox" name="status" 
                           ${account == null || account.status ? 'checked' : ''}/>
                    <span>Còn hàng</span>
                </label>
            </div>
        </div>
        
        <div class="form-actions">
            <button type="submit" class="btn-admin btn-primary">
                <i class="fas fa-save"></i> Lưu
            </button>
            <a href="${baseURL}/admin/accounts" class="btn-admin btn-cancel">
                <i class="fas fa-times"></i> Hủy
            </a>
        </div>
    </form>
</div>

<script>
// Preview images before upload
function setupImagePreview(inputId, previewId) {
    const input = document.getElementById(inputId);
    if (input) {
        input.addEventListener('change', function(e) {
            const preview = document.getElementById(previewId);
            preview.innerHTML = '';
            
            const files = e.target.files;
            for (let i = 0; i < files.length; i++) {
                const file = files[i];
                if (file.type.startsWith('image/')) {
                    const reader = new FileReader();
                    reader.onload = function(e) {
                        const div = document.createElement('div');
                        div.style.cssText = 'border: 1px solid rgba(139, 92, 246, 0.3); padding: 10px; border-radius: 8px; margin-bottom: 10px;';
                        const img = document.createElement('img');
                        img.src = e.target.result;
                        img.style.cssText = 'max-width: 200px; max-height: 150px; border-radius: 4px; display: block; margin-bottom: 5px;';
                        const span = document.createElement('span');
                        span.style.cssText = 'color: #a0a0b0; font-size: 12px;';
                        span.textContent = file.name;
                        div.appendChild(img);
                        div.appendChild(span);
                        preview.appendChild(div);
                    };
                    reader.readAsDataURL(file);
                }
            }
        });
    }
}

// Setup previews for all image types
setupImagePreview('bagImagesInput', 'bagImagesPreview');
setupImagePreview('skinImagesInput', 'skinImagesPreview');
setupImagePreview('heroImagesInput', 'heroImagesPreview');
setupImagePreview('gemImagesInput', 'gemImagesPreview');
</script>

<c:import url="/inc/admin-footer.jsp" />

