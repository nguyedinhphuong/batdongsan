<%--
  Created by IntelliJ IDEA.
  User: DINH PHUONG
  Date: 10/15/2025
  Time: 2:19 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">

<head>
<%@include file ="../admin/layout/head.jsp"%>

  <!-- =======================================================
  * Template Name: NiceAdmin
  * Template URL: https://bootstrapmade.com/nice-admin-bootstrap-admin-html-template/
  * Updated: Apr 20 2024 with Bootstrap v5.3.3
  * Author: BootstrapMade.com
  * License: https://bootstrapmade.com/license/
  ======================================================== -->
</head>

<body>

<main>
  <div class="container">

    <section class="section register min-vh-100 d-flex flex-column align-items-center justify-content-center py-4">
      <div class="container">
        <div class="row justify-content-center">
          <div class="col-lg-4 col-md-6 d-flex flex-column align-items-center justify-content-center">

            <div class="d-flex justify-content-center py-4">
              <a href="index.html" class="logo d-flex align-items-center w-auto">
                <img src="assets/img/logo.png" alt="">
              </a>
            </div><!-- End Logo -->

            <div class="card mb-3">

              <div class="card-body">

                <div class="pt-4 pb-2">
                  <h5 class="card-title text-center pb-0 fs-4">Đăng ký tài khoản</h5>
                </div>

                  <div class="col-12">
                    <label for="name" class="form-label">Họ và tên</label>
                    <input type="text" name="name" class="form-control" id="name" required>
                    <div class="invalid-feedback">Vui lòng nhập họ và tên của bạn!</div>
                  </div>

                  <div class="col-12">
                    <label for="email" class="form-label">Email</label>
                    <span class="input-group-text" id="inputGroupPrepend">@</span>
                    <input type="email" name="email" class="form-control" id="email" required>
                    <div class="invalid-feedback">Vui lòng nhập email của bạn!</div>
                  </div>

                  <div class="col-12">
                    <label for="phone" class="form-label">Điện thoại</label>
                    <div class="input-group has-validation">
                      <input type="number" name="phone" class="form-control" id="phone" required>
                      <div class="invalid-feedback">Vui lòng nhập số điện thoại</div>
                    </div>
                  </div>

                  <div class="col-12">
                    <label for="password" class="form-label">Mật khẩu</label>
                    <input type="password" name="password" class="form-control" id="password" required>
                    <div class="invalid-feedback">Vui lòng nhập mật khẩu!</div>
                  </div>

                  <div class="col-12">
                    <div class="form-check">
                      <input class="form-check-input" name="terms" type="checkbox" value="" id="acceptTerms" required>
                      <label class="form-check-label" for="acceptTerms">Tôi đồng ý với <a href="#">điều khoản sử dụng</a></label>
                      <div class="invalid-feedback">Bạn phải đồng ý với điều khoản sử dụng.</div>
                    </div>
                  </div>
                  <div class="col-12">
                    <button class="btn btn-primary w-100" type="submit">Tạo tài khoản</button>
                  </div>
                  <div class="col-12">
                    <p class="small mb-0">Đã có tài khoản hãy ? <a href="/auth/login">Đăng nhập</a></p>
                  </div>
                </form>

              </div>
            </div>

            <div class="credits">
              <!-- All the links in the footer should remain intact. -->
              <!-- You can delete the links only if you purchased the pro version. -->
              <!-- Licensing information: https://bootstrapmade.com/license/ -->
              <!-- Purchase the pro version with working PHP/AJAX contact form: https://bootstrapmade.com/nice-admin-bootstrap-admin-html-template/ -->
              Designed by <a href="https://bootstrapmade.com/">BootstrapMade</a>
            </div>

          </div>
        </div>
      </div>

    </section>

  </div>
</main><!-- End #main -->

<a href="#" class="back-to-top d-flex align-items-center justify-content-center"><i class="bi bi-arrow-up-short"></i></a>

<%@ include file ="../admin/layout/script.jsp"%>

</body>

</html>