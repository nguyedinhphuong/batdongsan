<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
  <title>Quản lý Phê duyệt Bài đăng BĐS</title>
  <%@ include file="layout/head.jsp"%>
  <style>
    .badge-pending   { background:#ffc107 !important; color:#000; }
    .badge-approved  { background:#198754 !important; }
    .badge-active    { background:#0d6efd !important; }
    .badge-rejected  { background:#dc3545 !important; }
    .badge-paused    { background:#6c757d !important; }
    .badge-completed { background:#17a2b8 !important; }
    .badge-expired   { background:#343a40 !important; }

    .img-thumb { width: 70px; height: 70px; object-fit: cover; border-radius: 6px; cursor: pointer; transition: all 0.2s; }
    .img-thumb:hover { transform: scale(1.1); box-shadow: 0 4px 15px rgba(0,0,0,0.2); }

    .quick-view-gallery { display: flex; flex-wrap: wrap; gap: 8px; margin-top: 10px; }
    .quick-view-gallery img { width: 100px; height: 100px; object-fit: cover; border-radius: 6px; cursor: zoom-in; }
  </style>
</head>
<body>
<%@ include file="layout/header.jsp" %>

<main id="main" class="main">
  <div class="pagetitle">
    <h1>Quản lý Phê duyệt Bài đăng Bất động sản</h1>
    <nav>
      <ol class="breadcrumb">
        <li class="breadcrumb-item"><a href="dashboard.jsp">Home</a></li>
        <li class="breadcrumb-item active">Phê duyệt bài đăng</li>
      </ol>
    </nav>
  </div>

  <section class="section">
    <div class="row">
      <div class="col-lg-12">

        <ul class="nav nav-tabs mb-4" id="statusTabs">
          <li class="nav-item"><a class="nav-link active" data-status="all" href="#">Tất cả <span class="badge bg-secondary ms-1" id="count-all">0</span></a></li>
          <li class="nav-item"><a class="nav-link" data-status="pending" href="#">Chờ duyệt <span class="badge bg-warning text-dark" id="count-pending">0</span></a></li>
          <li class="nav-item"><a class="nav-link" data-status="active" href="#">Đang hiển thị <span class="badge bg-primary" id="count-active">0</span></a></li>
          <li class="nav-item"><a class="nav-link" data-status="rejected" href="#">Bị từ chối <span class="badge bg-danger" id="count-rejected">0</span></a></li>
          <li class="nav-item"><a class="nav-link" data-status="paused" href="#">Tạm dừng <span class="badge bg-secondary" id="count-paused">0</span></a></li>
          <li class="nav-item"><a class="nav-link" data-status="completed" href="#">Hoàn thành <span class="badge bg-info" id="count-completed">0</span></a></li>
          <li class="nav-item"><a class="nav-link" data-status="expired" href="#">Hết hạn <span class="badge bg-dark" id="count-expired">0</span></a></li>
        </ul>

        <div class="card shadow-sm">
          <div class="card-body pt-3">
            <div class="table-responsive">
              <table class="table table-hover align-middle" id="approvalTable">
                <thead class="table-light">
                <tr>
                  <th width="4%">#</th>
                  <th width="22%">Tiêu đề & Thông tin nhanh</th>
                  <th width="8%">Ảnh</th>
                  <th width="9%">Giá</th>
                  <th width="7%">DT</th>
                  <th width="18%">Địa chỉ</th>
                  <th width="10%">Người đăng</th>
                  <th width="9%">Ngày đăng</th>
                  <th width="8%">Trạng thái</th>
                  <th width="15%">Hành động</th>
                </tr>
                </thead>
                <tbody id="tableBody"></tbody>
              </table>
            </div>
          </div>
        </div>
      </div>
    </div>
  </section>
</main>

<!-- Modal Xem nhanh -->
<div class="modal fade" id="quickViewModal" tabindex="-1">
  <div class="modal-dialog modal-lg">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title">Xem nhanh bài đăng #<span id="modalId"></span></h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <div class="row">
          <div class="col-md-6">
            <h6>Ảnh thực tế (<span id="imgCount">0</span> ảnh)</h6>
            <div class="quick-view-gallery" id="galleryContainer"></div>
          </div>
          <div class="col-md-6">
            <h6>Thông tin chính</h6>
            <div class="property-info" id="quickInfo"></div>
            <hr>
            <h6>Mô tả</h6>
            <p class="text-muted" id="quickDescription" style="max-height:200px; overflow-y:auto;"></p>
          </div>
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
        <a href="#" id="fullDetailLink" class="btn btn-primary">Xem chi tiết đầy đủ</a>
      </div>
    </div>
  </div>
</div>

<!-- Modal Từ chối -->
<div class="modal fade" id="rejectModal" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">
      <div class="modal-header bg-danger text-white">
        <h5 class="modal-title">Từ chối bài đăng</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <input type="hidden" id="rejectPropertyId">
        <div class="form-check mb-2"><input class="form-check-input" type="checkbox" id="r1"><label class="form-check-label" for="r1">Không đủ 3 ảnh thực tế rõ nét</label></div>
        <div class="form-check mb-2"><input class="form-check-input" type="checkbox" id="r2"><label class="form-check-label" for="r2">Tiêu đề chứa SĐT, email hoặc từ cấm</label></div>
        <div class="form-check mb-2"><input class="form-check-input" type="checkbox" id="r3"><label class="form-check-label" for="r3">Giá để 0đ hoặc không hợp lý</label></div>
        <div class="form-check mb-2"><input class="form-check-input" type="checkbox" id="r4"><label class="form-check-label" for="r4">Địa chỉ không cụ thể</label></div>
        <div class="form-check mb-2"><input class="form-check-input" type="checkbox" id="r5"><label class="form-check-label" for="r5">Nội dung mô tả quá ngắn hoặc copy</label></div>
        <div class="form-check mb-2"><input class="form-check-input" type="checkbox" id="r6"><label class="form-check-label" for="r6">Chứa link website/FB/Zalo bên ngoài</label></div>
        <div class="mt-3">
          <label class="form-label">Lý do chi tiết khác</label>
          <textarea class="form-control" id="customReason" rows="3"></textarea>
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
        <button type="button" class="btn btn-danger" onclick="confirmReject()">Xác nhận từ chối</button>
      </div>
    </div>
  </div>
</div>

<%@ include file="layout/footer.jsp"%>
<%@ include file="layout/script.jsp"%>

<script>
  // Dữ liệu mẫu (sẽ thay bằng AJAX sau)
  var properties = [
    {id:1001,title:"Bán căn hộ Vinhomes Ocean Park 3PN full nội thất",price:"3.2 tỷ",area:"85 m²",address:"Phường Vinhomes Ocean Park, Gia Lâm, Hà Nội",user:"Anh Tuấn",phone:"090xxxxxxx",date:"19/11/2025",status:"pending",images:["https://example.com/img1.jpg","https://example.com/img2.jpg","https://example.com/img3.jpg"],description:"Căn hộ mới 100%, view hồ đẹp..."},
    {id:1002,title:"Cho thuê nhà mặt phố Nguyễn Trãi 5x20m",price:"45 triệu/tháng",area:"100 m²",address:"Phường 3, Quận 5, TP.HCM",user:"Chị Lan",phone:"091xxxxxxx",date:"18/11/2025",status:"active",images:["https://example.com/img4.jpg"],description:"Phù hợp làm văn phòng, spa..."},
    {id:1003,title:"Bán đất nền giá rẻ nhất Hà Nội chỉ 1 tỷ",price:"0 đ",area:"60 m²",address:"Hà Nội",user:"Nam Spam",phone:"0123456789",date:"17/11/2025",status:"rejected",rejectReason:"Tiêu đề vi phạm, giá 0đ, không ảnh",images:[]}
  ];

  function renderTable(data) {
    var tbody = document.getElementById("tableBody");
    tbody.innerHTML = "";

    // Đếm số lượng cho tab
    var counts = {all:0, pending:0, active:0, rejected:0, paused:0, completed:0, expired:0};
    for(var i=0; i<data.length; i++){
      counts[data[i].status]++;
      counts.all++;
    }
    document.getElementById("count-all").textContent = counts.all;
    document.getElementById("count-pending").textContent = counts.pending;
    document.getElementById("count-active").textContent = counts.active;
    document.getElementById("count-rejected").textContent = counts.rejected;
    document.getElementById("count-paused").textContent = counts.paused;
    document.getElementById("count-completed").textContent = counts.completed;
    document.getElementById("count-expired").textContent = counts.expired;

    for(var i=0; i<data.length; i++){
      var p = data[i];
      var thumb = p.images.length > 0 ? p.images[0] : "/img/no-photo.png";
      var shortTitle = p.title.length > 60 ? p.title.substring(0,60)+"..." : p.title;

      var statusText = "";
      if(p.status == "pending") statusText = "Chờ duyệt";
      else if(p.status == "active") statusText = "Đang hiển thị";
      else if(p.status == "rejected") statusText = "Bị từ chối";
      else if(p.status == "paused") statusText = "Tạm dừng";
      else if(p.status == "completed") statusText = "Hoàn thành";
      else if(p.status == "expired") statusText = "Hết hạn";

      var actionHtml = "";
      if(p.status == "pending"){
        actionHtml = '<button class="btn btn-success btn-sm me-1" onclick="approve('+p.id+')">Duyệt</button>' +
                '<button class="btn btn-danger btn-sm" onclick="showRejectModal('+p.id+')">Từ chối</button>';
      } else if(p.status == "active"){
        actionHtml = '<button class="btn btn-warning btn-sm" onclick="pause('+p.id+')">Tạm dừng</button>';
      } else if(p.status == "paused"){
        actionHtml = '<button class="btn btn-success btn-sm" onclick="resume('+p.id+')">Kích hoạt lại</button>';
      } else if(p.status == "rejected"){
        actionHtml = '<button class="btn btn-info btn-sm text-white" onclick="showRejectReason(\''+(p.rejectReason || "Không có lý do")+'\')">Xem lý do</button>';
      } else {
        actionHtml = '<button class="btn btn-secondary btn-sm" onclick="quickView('+p.id+')">Xem</button>';
      }

      var tr = document.createElement("tr");
      tr.setAttribute("data-status", p.status);
      tr.innerHTML =
              "<td>" + p.id + "</td>" +
              "<td><strong><a href=\"javascript:void(0)\" onclick=\"quickView("+p.id+")\" class=\"text-primary\">" + shortTitle + "</a></strong>" +
              "<small class=\"text-muted d-block\">" + p.user + " - " + p.phone + "</small></td>" +
              "<td><img src=\"" + thumb + "\" class=\"img-thumb\" onclick=\"quickView("+p.id+")\" alt=\"thumb\"></td>" +
              "<td><strong class=\"text-danger\">" + p.price + "</strong></td>" +
              "<td>" + p.area + "</td>" +
              "<td><small>" + p.address + "</small></td>" +
              "<td><small>" + p.user + "</small></td>" +
              "<td>" + p.date + "</td>" +
              "<td><span class=\"badge badge-" + p.status + "\">" + statusText + "</span></td>" +
              "<td>" + actionHtml + "</td>";
      tbody.appendChild(tr);
    }
  }

  function quickView(id){
    var p = properties.find(function(x){ return x.id == id; });
    if(!p) return;

    document.getElementById("modalId").textContent = p.id;
    document.getElementById("fullDetailLink").href = "/admin/property/detail.jsp?id=" + p.id;

    var gallery = document.getElementById("galleryContainer");
    gallery.innerHTML = "";
    document.getElementById("imgCount").textContent = p.images.length;
    for(var i=0; i<p.images.length; i++){
      var img = document.createElement("img");
      img.src = p.images[i];
      img.onclick = (function(src){ return function(){ window.open(src, "_blank"); }; })(p.images[i]);
      gallery.appendChild(img);
    }

    document.getElementById("quickInfo").innerHTML =
            "<strong>Giá:</strong> " + p.price + "<br>" +
            "<strong>Diện tích:</strong> " + p.area + "<br>" +
            "<strong>Địa chỉ:</strong> " + p.address + "<br>" +
            "<strong>Liên hệ:</strong> " + p.user + " - " + p.phone;

    document.getElementById("quickDescription").textContent = p.description;

    new bootstrap.Modal(document.getElementById('quickViewModal')).show();
  }

  function approve(id){ if(confirm("Duyệt bài đăng #"+id+"?")){ alert("Đã duyệt và chuyển sang Active"); location.reload(); } }
  function pause(id){ if(confirm("Tạm dừng bài #"+id+"?")){ alert("Đã tạm dừng"); location.reload(); } }
  function resume(id){ if(confirm("Kích hoạt lại bài #"+id+"?")){ alert("Đã kích hoạt lại"); location.reload(); } }
  function showRejectModal(id){ document.getElementById("rejectPropertyId").value = id; new bootstrap.Modal(document.getElementById('rejectModal')).show(); }
  function showRejectReason(reason){ alert("Lý do từ chối:\n" + reason); }

  function confirmReject(){
    var id = document.getElementById("rejectPropertyId").value;
    var reason = "";
    var checkboxes = document.querySelectorAll('#rejectModal input[type=checkbox]:checked');
    for(var i=0; i<checkboxes.length; i++){
      reason += checkboxes[i].parentNode.textContent.trim() + "\n";
    }
    reason += document.getElementById("customReason").value;
    alert("Đã từ chối bài #"+id+"\nLý do sẽ gửi cho người đăng:\n"+ (reason || "Không có lý do"));
    bootstrap.Modal.getInstance(document.getElementById('rejectModal')).hide();
    location.reload();
  }

  // Lọc tab
  document.querySelectorAll("#statusTabs .nav-link").forEach(function(tab){
    tab.addEventListener("click", function(e){
      e.preventDefault();
      document.querySelectorAll("#statusTabs .nav-link").forEach(function(t){ t.classList.remove("active"); });
      this.classList.add("active");
      var status = this.getAttribute("data-status");
      document.querySelectorAll("#approvalTable tr").forEach(function(row){
        row.style.display = (status == "all" || row.getAttribute("data-status") == status) ? "" : "none";
      });
    });
  });

  // Khởi động
  document.addEventListener("DOMContentLoaded", function(){
    renderTable(properties);
  });

  if(!localStorage.getItem("accessToken")){
    window.location.href = "/auth/login.jsp";
  }
</script>
</body>
</html>