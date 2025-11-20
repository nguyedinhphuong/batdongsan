$(document).ready(function() {
    loadDeletedProperties();

    // Chọn tất cả checkbox
    $("#selectAllCheckbox").on("change", function() {
        $(".item-checkbox").prop("checked", this.checked);
        updateSelectedCount();
    });
    $(document).on("change", ".item-checkbox", function() {
        updateSelectedCount();

        const total = $(".item-checkbox").length;
        const checked = $(".item-checkbox:checked").length;
        $("#selectAllCheckbox").prop("checked", total === checked && total > 0);
    });

    $("#btnRestoreSelected").on("click", function() {
        const selectedIds = getSelectedIds();
        if (selectedIds.length === 0) {
            alert("Vui lòng chọn ít nhất một mục!");
            return;
        }

        if (confirm(`Bạn có chắc muốn khôi phục ${selectedIds.length} mục đã chọn?`)) {
            restoreMultiple(selectedIds);
        }
    });

    // Xóa vĩnh viễn nhiều mục
    $("#btnDeleteSelected").on("click", function() {
        const selectedIds = getSelectedIds();
        if (selectedIds.length === 0) {
            alert("Vui lòng chọn ít nhất một mục!");
            return;
        }

        if (confirm(`⚠️ CẢNH BÁO: Bạn có chắc muốn xóa vĩnh viễn ${selectedIds.length} mục?\nHành động này KHÔNG THỂ hoàn tác!`)) {
            permanentDeleteMultiple(selectedIds);
        }
    });

    function updateSelectedCount() {
        const count = $(".item-checkbox:checked").length;
        $("#selectedCount").text(count);
        $("#btnRestoreSelected, #btnDeleteSelected").prop("disabled", count === 0);
    }

    function getSelectedIds() {
        const ids = [];
        $(".item-checkbox:checked").each(function() {
            ids.push(parseInt($(this).data("id")));
        });
        return ids;
    }
});

function loadDeletedProperties() {
    $.ajax({
        url: "http://localhost:8080/api/bin/lists",
        method: "GET",
        headers: {
            "Authorization": `Bearer ${localStorage.getItem("accessToken")}`
        },
        success: function(response) {
            console.log("API response:", response);
            const items = response.result;
            items.forEach(item => {
                console.log(`ID: ${item.id}, Title: ${item.title}, Days Remaining: ${item.daysRemaining}`)
            })
            if (!items || items.length === 0) {
                $("#deletedItemsTable").html("");
                $("#emptyState").show();
                $("#paginationSection").hide();
                return;
            }

            $("#emptyState").hide();
            $("#paginationSection").show();

            let rows = "";
            $.each(items, function(index, item) {
                const id = item.id;
                const thumb = item.thumbnailUrl || "https://via.placeholder.com/64";
                const category = item.categoryName || "—";
                const price = item.price ? item.price.toLocaleString("vi-VN") + " đ" : "—";
                const deletedDate = item.deletedDate ? new Date(item.deletedDate).toLocaleDateString("vi-VN") : "—";

                let chipClass = "chip";
                let chipText = "Không xác định";
                if (item.daysRemaining != null) {
                    chipText = `Còn ${item.daysRemaining} ngày`;
                    chipClass += item.daysRemaining <= 7 ? " danger" : " warning";
                }

                rows += `
                    <tr>
                        <td>
                            <input type="checkbox" class="checkbox-material item-checkbox" data-id="${id}">
                        </td>
                        <td>
                            <div class="property-info">
                                <img src="${thumb}" alt="${item.title}">
                                <div>
                                    <div class="property-title">${item.title}</div>
                                    <div class="property-id">#${id}</div>
                                </div>
                            </div>
                        </td>
                        <td>${category}</td>
                        <td>${item.district}, ${item.city}</td>
                        <td>${price}</td>
                        <td>${item.deletedBy || "—"}</td>
                        <td>${deletedDate}</td>
                        <td><span class="${chipClass}">${chipText}</span></td>
                        <td style="text-align: center;">
                            <button class="btn-icon success" onclick="restoreSingle(${id})" title="Khôi phục">
                                <i class="bi bi-arrow-counterclockwise"></i>
                            </button>
                            <button class="btn-icon danger" onclick="confirmPermanentDelete(${id})" title="Xóa vĩnh viễn">
                                <i class="bi bi-trash3"></i>
                            </button>
                        </td>
                    </tr>
                `;
            });

            $("#deletedItemsTable").html(rows);

            const total = items.length;
            $("#paginationInfo").html(`Hiển thị 1-${total} của ${total} mục`);
        },
        error: function(xhr) {
            console.error("Error loading bin:", xhr);
            if (xhr.status === 403) {
                alert("Bạn không có quyền truy cập thùng rác!");
            } else if (xhr.status === 401) {
                alert("Phiên đăng nhập đã hết hạn. Vui lòng đăng nhập lại!");
                window.location.href = "/login";
            } else {
                alert("Lỗi khi tải dữ liệu thùng rác!");
            }
        }
    });
}

function restoreSingle(id) {
    if (!confirm("Bạn có chắc muốn khôi phục mục này?")) {
        return;
    }

    $.ajax({
        url: `http://localhost:8080/api/bin/restore/${id}`,
        method: "POST",
        headers: {
            "Authorization": `Bearer ${localStorage.getItem("accessToken")}`
        },
        success: function(response) {
            alert(response.message || "Khôi phục thành công!");
            loadDeletedProperties();
            $("#selectAllCheckbox").prop("checked", false);
        },
        error: function(xhr) {
            console.error("Error restoring item:", xhr);
            if (xhr.status === 403) {
                alert("Bạn không có quyền khôi phục mục này!");
            } else {
                alert("Lỗi khi khôi phục mục!");
            }
        }
    });
}

// Khôi phục nhiều mục
function restoreMultiple(ids) {
    $.ajax({
        url: "http://localhost:8080/api/bin/restore-multiple",
        method: "POST",
        headers: {
            "Authorization": `Bearer ${localStorage.getItem("accessToken")}`,
            "Content-Type": "application/json"
        },
        data: JSON.stringify(ids),
        success: function(response) {
            alert(response.message || "Khôi phục thành công!");
            loadDeletedProperties();
            $("#selectAllCheckbox").prop("checked", false);
        },
        error: function(xhr) {
            console.error("Error restoring multiple items:", xhr);
            if (xhr.status === 403) {
                alert("Bạn không có quyền khôi phục các mục này!");
            } else {
                alert("Lỗi khi khôi phục các mục đã chọn!");
            }
        }
    });
}

function confirmPermanentDelete(id) {
    if (!confirm(` CẢNH BÁO: Bạn có chắc muốn xóa vĩnh viễn mục này?\nHành động này KHÔNG THỂ hoàn tác!`)) {
        return;
    }
    permanentDeleteSingle(id);
}

function permanentDeleteSingle(id) {
    $.ajax({
        url: `http://localhost:8080/api/bin/permanent-delete/${id}`,
        method: "POST",
        headers: {
            "Authorization": `Bearer ${localStorage.getItem("accessToken")}`
        },
        success: function(response) {
            alert(response.message || "Xóa vĩnh viễn thành công!");
            loadDeletedProperties();
            $("#selectAllCheckbox").prop("checked", false);
        },
        error: function(xhr) {
            console.error("Error deleting item:", xhr);
            if (xhr.status === 403) {
                alert("Bạn không có quyền xóa mục này!");
            } else {
                alert("Lỗi khi xóa mục!");
            }
        }
    });
}

// Xóa vĩnh viễn nhiều mục
function permanentDeleteMultiple(ids) {
    $.ajax({
        url: "http://localhost:8080/api/bin/permanent-delete-multiple",
        method: "POST",
        headers: {
            "Authorization": `Bearer ${localStorage.getItem("accessToken")}`,
            "Content-Type": "application/json"
        },
        data: JSON.stringify(ids),
        success: function(response) {
            alert(response.message || "Xóa vĩnh viễn thành công!");
            loadDeletedProperties();
            $("#selectAllCheckbox").prop("checked", false);
        },
        error: function(xhr) {
            console.error("Error deleting multiple items:", xhr);
            if (xhr.status === 403) {
                alert("Bạn không có quyền xóa các mục này!");
            } else {
                alert("Lỗi khi xóa các mục đã chọn!");
            }
        }
    });
}