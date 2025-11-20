// BinResponse.java
package com.javaweb.batdongsan.model.response;

import lombok.*;
import lombok.experimental.FieldDefaults;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@FieldDefaults(level = AccessLevel.PRIVATE)
public class BinResponse {
    Long id;
    String title;
    String address;
    String city;
    String district;
    BigDecimal price;
    Float area;

    String categoryName;
    String typeName;
    String statusName;

    String thumbnailUrl;

    // Thông tin xóa
    String deletedBy;
    LocalDateTime deletedDate;
    String deletionReason;

    // Tính toán ngày hết hạn
    LocalDateTime expiryDate; // deletedDate + 30 ngày
    Integer daysRemaining; // Số ngày còn lại
    Boolean isExpiringSoon; // nhỏ 7 ngày
}