package filter;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.FilterConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.User;
import java.io.IOException;

/**
 * Authentication Filter
 * Protects pages that require login
 * @author DatArena
 */
@WebFilter(filterName = "AuthFilter", urlPatterns = {"/muahang", "/purchase", "/lichsudonhang", "/chitietdonhang"})
public class AuthFilter implements Filter {
    
    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // Initialization code if needed
    }
    
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);
        
        boolean isLoggedIn = (session != null && session.getAttribute("user") != null);
        
        if (!isLoggedIn) {
            // Redirect to login page
            String returnUrl = httpRequest.getRequestURI();
            if (httpRequest.getQueryString() != null) {
                returnUrl += "?" + httpRequest.getQueryString();
            }
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/dangnhap?returnUrl=" + 
                java.net.URLEncoder.encode(returnUrl, "UTF-8"));
            return;
        }
        
        // Check if user is banned
        User user = (User) session.getAttribute("user");
        if (user != null && user.isBanned()) {
            // Clear session and redirect to login
            session.invalidate();
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/dangnhap?error=banned");
            return;
        }
        
        // User is logged in (including admin), continue with the request
        // Admin can access user pages without restriction
        chain.doFilter(request, response);
    }
    
    @Override
    public void destroy() {
        // Cleanup code if needed
    }
}






