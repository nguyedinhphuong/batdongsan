<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Thùng rác - Quản lý Bất động sản</title>
    <%@ include file="layout/head.jsp" %>
    <style>

        :root {
            --primary-blue: #1a73e8;
            --hover-bg: #f8f9fa;
            --border-color: #dadce0;
            --text-primary: #202124;
            --text-secondary: #5f6368;
            --danger-red: #d93025;
            --success-green: #1e8e3e;
        }

        body {
            background: #f8f9fa;
        }

        .material-card {
            background: white;
            border: 1px solid var(--border-color);
            border-radius: 8px;
            transition: box-shadow 0.2s cubic-bezier(0.4, 0, 0.2, 1);
        }

        .material-card:hover {
            box-shadow: 0 1px 3px rgba(60, 64, 67, 0.3), 0 4px 8px rgba(60, 64, 67, 0.15);
        }

        .toolbar {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 16px 24px;
            background: white;
            border-bottom: 1px solid var(--border-color);
            margin-bottom: 0;
        }

        .btn-material {
            border: 1px solid var(--border-color);
            border-radius: 4px;
            padding: 8px 16px;
            font-size: 14px;
            font-weight: 500;
            background: white;
            color: var(--text-primary);
            transition: all 0.2s;
            cursor: pointer;
        }

        .btn-material:hover {
            background: var(--hover-bg);
            box-shadow: 0 1px 2px rgba(60, 64, 67, 0.3);
        }

        .btn-material.primary {
            background: var(--primary-blue);
            color: white;
            border-color: var(--primary-blue);
        }

        .btn-material.primary:hover {
            background: #1557b0;
            box-shadow: 0 1px 3px rgba(26, 115, 232, 0.5);
        }

        .btn-material.danger {
            color: var(--danger-red);
            border-color: var(--danger-red);
        }

        .btn-material.danger:hover {
            background: #fce8e6;
        }

        .btn-material.success {
            color: var(--success-green);
            border-color: var(--success-green);
        }

        .btn-material.success:hover {
            background: #e6f4ea;
        }

        .btn-material:disabled {
            opacity: 0.4;
            cursor: not-allowed;
        }

        .table-material {
            width: 100%;
            border-collapse: collapse;
        }

        .table-material thead th {
            padding: 16px;
            text-align: left;
            font-size: 12px;
            font-weight: 500;
            color: var(--text-secondary);
            text-transform: uppercase;
            letter-spacing: 0.5px;
            border-bottom: 1px solid var(--border-color);
            background: #fafafa;
        }

        .table-material tbody td {
            padding: 16px;
            border-bottom: 1px solid var(--border-color);
            font-size: 14px;
            color: var(--text-primary);
            vertical-align: middle;
        }

        .table-material tbody tr:hover {
            background: var(--hover-bg);
        }

        .property-info {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .property-info img {
            width: 64px;
            height: 64px;
            border-radius: 4px;
            object-fit: cover;
        }

        .property-title {
            font-weight: 500;
            color: var(--text-primary);
            margin-bottom: 4px;
        }

        .property-id {
            font-size: 12px;
            color: var(--text-secondary);
        }

        .chip {
            display: inline-flex;
            align-items: center;
            padding: 4px 12px;
            border-radius: 16px;
            font-size: 12px;
            font-weight: 500;
            background: #e8f0fe;
            color: var(--primary-blue);
        }

        .chip.warning {
            background: #fef7e0;
            color: #f9ab00;
        }

        .chip.danger {
            background: #fce8e6;
            color: var(--danger-red);
        }

        .btn-icon {
            width: 36px;
            height: 36px;
            border: none;
            border-radius: 50%;
            background: transparent;
            color: var(--text-secondary);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: all 0.2s;
            margin: 0 2px;
        }

        .btn-icon:hover {
            background: var(--hover-bg);
        }

        .btn-icon.success:hover {
            background: #e6f4ea;
            color: var(--success-green);
        }

        .btn-icon.danger:hover {
            background: #fce8e6;
            color: var(--danger-red);
        }

        .checkbox-material {
            width: 18px;
            height: 18px;
            cursor: pointer;
            accent-color: var(--primary-blue);
        }

        .empty-state {
            text-align: center;
            padding: 80px 24px;
        }

        .empty-state-icon {
            font-size: 64px;
            color: var(--text-secondary);
            opacity: 0.5;
        }

        .info-text {
            font-size: 13px;
            color: var(--text-secondary);
        }

        .page-header {
            padding: 24px;
            background: white;
            margin-bottom: 24px;
            border-radius: 8px;
        }

        .page-title {
            font-size: 22px;
            font-weight: 400;
            color: var(--text-primary);
            margin: 0;
        }
    </style>
</head>

<body>
<%@ include file="layout/header.jsp" %>

<main id="main" class="main">
    <div class="container-fluid">
        <!-- Page Header -->
        <div class="page-header">
            <h1 class="page-title">
                <i class="bi bi-trash3 me-2"></i>Thùng rác
            </h1>
        </div>

        <!-- Main Content -->
        <div class="material-card">
            <!-- Toolbar -->
            <div class="toolbar">
                <div class="d-flex align-items-center gap-3">
                    <input type="checkbox" class="checkbox-material" id="selectAllCheckbox">
                    <span class="info-text">
                        <span id="selectedCount">0</span> mục đã chọn
                    </span>

                    <button class="btn-material success" id="btnRestoreSelected" disabled>
                        <i class="bi bi-arrow-counterclockwise me-2"></i>Khôi phục
                    </button>

                    <button class="btn-material danger" id="btnDeleteSelected" disabled>
                        <i class="bi bi-trash3 me-2"></i>Xóa vĩnh viễn
                    </button>
                </div>

                <div class="d-flex align-items-center gap-2">
                    <button class="btn-material" onclick="loadDeletedProperties()">
                        <i class="bi bi-arrow-clockwise"></i>
                    </button>
                </div>
            </div>

            <!-- Table -->
            <div class="table-responsive">
                <table class="table-material">
                    <thead>
                    <tr>
                        <th style="width: 48px;"></th>
                        <th>Thông tin</th>
                        <th>Danh mục</th>
                        <th>Địa chỉ</th>
                        <th>Giá</th>
                        <th>Người xóa</th>
                        <th>Ngày xóa</th>
                        <th>Trạng thái</th>
                        <th style="width: 120px; text-align: center;">Thao tác</th>
                    </tr>
                    </thead>
                    <tbody id="deletedItemsTable">
                    </tbody>
                </table>
            </div>

            <!-- Empty State -->
            <div id="emptyState" class="empty-state" style="display: none;">
                <i class="bi bi-inbox empty-state-icon"></i>
                <h5 class="mt-3 mb-2" style="color: var(--text-primary);">Thùng rác trống</h5>
                <p class="info-text">Không có mục nào đã xóa</p>
            </div>

            <!-- Pagination -->
            <div class="d-flex justify-content-between align-items-center p-3 border-top" id="paginationSection">
                <span class="info-text" id="paginationInfo">Hiển thị 0-0 của 0 mục</span>
                <div class="d-flex gap-1">
                    <button class="btn-icon" disabled>
                        <i class="bi bi-chevron-left"></i>
                    </button>
                    <button class="btn-icon" disabled>
                        <i class="bi bi-chevron-right"></i>
                    </button>
                </div>
            </div>
        </div>
    </div>
</main>

<!-- Confirm Restore Modal -->
<div class="modal fade" id="confirmRestoreModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content border-0 shadow">
            <div class="modal-header border-0 pb-0">
                <h5 class="modal-title">Khôi phục mục này?</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <p class="info-text mb-0">Mục này sẽ được khôi phục về trạng thái ban đầu.</p>
            </div>
            <div class="modal-footer border-0 pt-0">
                <button type="button" class="btn-material" data-bs-dismiss="modal">Hủy</button>
                <button type="button" class="btn-material success" id="btnConfirmRestore">Khôi phục</button>
            </div>
        </div>
    </div>
</div>

<!-- Confirm Delete Modal -->
<div class="modal fade" id="confirmDeleteModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content border-0 shadow">
            <div class="modal-header border-0 pb-0">
                <h5 class="modal-title">Xóa vĩnh viễn?</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <div class="alert alert-danger d-flex align-items-start border-0" style="background: #fce8e6;">
                    <i class="bi bi-exclamation-triangle-fill me-2 mt-1" style="color: var(--danger-red);"></i>
                    <div>
                        <strong>Không thể hoàn tác</strong><br>
                        <small>Mục này sẽ bị xóa vĩnh viễn khỏi hệ thống.</small>
                    </div>
                </div>
            </div>
            <div class="modal-footer border-0 pt-0">
                <button type="button" class="btn-material" data-bs-dismiss="modal">Hủy</button>
                <button type="button" class="btn-material danger" id="btnConfirmDelete">Xóa vĩnh viễn</button>
            </div>
        </div>
    </div>
</div>

<%@ include file="layout/footer.jsp" %>

<a href="#" class="back-to-top d-flex align-items-center justify-content-center">
    <i class="bi bi-arrow-up-short"></i>
</a>

<%@ include file="layout/script.jsp" %>
<script src="../../../superadmin/assets/js/bin.js"></script>

</body>
</html>