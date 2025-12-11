package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import payment.VNPayConfig;
import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.*;

/**
 * VNPay Payment Servlet
 * @author DatArena
 */
@WebServlet(name = "VNPayPaymentServlet", urlPatterns = {"/vnpay-payment"})
public class VNPayPaymentServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String vnp_Version = "2.1.0";
            String vnp_Command = "pay";
            String vnp_TmnCode = VNPayConfig.vnp_TmnCode;
            
            // Get parameters from request
            String amount = request.getParameter("amount");
            String orderCode = request.getParameter("orderCode");
            String orderInfo = request.getParameter("orderInfo");
            
            if (amount == null || orderCode == null) {
                request.setAttribute("error", "Thiếu thông tin thanh toán");
                request.getRequestDispatcher("/views/checkout.jsp").forward(request, response);
                return;
            }
            
            String vnp_Amount = amount;
            String vnp_CurrCode = "VND";
            String vnp_TxnRef = orderCode; // Use order code as transaction reference
            String vnp_OrderInfo = orderInfo != null ? orderInfo : "Thanh toan don hang " + orderCode;
            String vnp_OrderType = "other";
            String vnp_Locale = "vn";
            String vnp_ReturnUrl = VNPayConfig.vnp_ReturnUrl;
            String vnp_IpAddr = VNPayConfig.getIpAddress(request);
            String vnp_CreateDate = new SimpleDateFormat("yyyyMMddHHmmss").format(new Date());
            
            String vnp_BankCode = request.getParameter("bankCode");
            if (vnp_BankCode != null && !vnp_BankCode.isEmpty()) {
                // User selected specific bank
            }

            Map<String, String> vnp_Params = new HashMap<>();
            vnp_Params.put("vnp_Version", vnp_Version);
            vnp_Params.put("vnp_Command", vnp_Command);
            vnp_Params.put("vnp_TmnCode", vnp_TmnCode);
            vnp_Params.put("vnp_Amount", String.valueOf(Long.parseLong(vnp_Amount) * 100));
            vnp_Params.put("vnp_CurrCode", vnp_CurrCode);
            vnp_Params.put("vnp_TxnRef", vnp_TxnRef);
            vnp_Params.put("vnp_OrderInfo", vnp_OrderInfo);
            vnp_Params.put("vnp_OrderType", vnp_OrderType);
            vnp_Params.put("vnp_Locale", vnp_Locale);
            vnp_Params.put("vnp_ReturnUrl", vnp_ReturnUrl);
            vnp_Params.put("vnp_IpAddr", vnp_IpAddr);
            vnp_Params.put("vnp_CreateDate", vnp_CreateDate);
            
            if (vnp_BankCode != null && !vnp_BankCode.isEmpty()) {
                vnp_Params.put("vnp_BankCode", vnp_BankCode);
            }

            List fieldNames = new ArrayList(vnp_Params.keySet());
            Collections.sort(fieldNames);
            StringBuilder hashData = new StringBuilder();
            StringBuilder query = new StringBuilder();
            Iterator itr = fieldNames.iterator();
            while (itr.hasNext()) {
                String fieldName = (String) itr.next();
                String fieldValue = (String) vnp_Params.get(fieldName);
                if ((fieldValue != null) && (fieldValue.length() > 0)) {
                    //Build hash data
                    hashData.append(fieldName);
                    hashData.append('=');
                    hashData.append(URLEncoder.encode(fieldValue, StandardCharsets.US_ASCII.toString()));
                    //Build query
                    query.append(URLEncoder.encode(fieldName, StandardCharsets.US_ASCII.toString()));
                    query.append('=');
                    query.append(URLEncoder.encode(fieldValue, StandardCharsets.US_ASCII.toString()));
                    if (itr.hasNext()) {
                        query.append('&');
                        hashData.append('&');
                    }
                }
            }
            String vnp_SecureHash = VNPayConfig.hmacSHA512(VNPayConfig.secretKey, hashData.toString());
            query.append("&vnp_SecureHash=").append(vnp_SecureHash);
            String paymentUrl = VNPayConfig.vnp_PayUrl + "?" + query.toString();
            
            response.sendRedirect(paymentUrl);
            
        } catch (Exception ex) {
            request.setAttribute("error", "Có lỗi xảy ra khi tạo thanh toán: " + ex.getMessage());
            request.getRequestDispatcher("/views/checkout.jsp").forward(request, response);
        }
    }
}

