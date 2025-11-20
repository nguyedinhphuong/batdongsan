package com.javaweb.batdongsan.converter;

import com.javaweb.batdongsan.entity.Property;
import org.springframework.stereotype.Component;
import com.javaweb.batdongsan.model.response.BinResponse;

import java.time.LocalDateTime;
import java.time.temporal.ChronoUnit;

@Component
public class BinConverter {

    private static final int DAYS_UNTIL_PERMANENT_DELETE = 30;

    public BinResponse toResponse(Property p) {
        if (p == null) return null;

        LocalDateTime expiryDate = p.getDeletedDate() != null
                ? p.getDeletedDate().plusDays(DAYS_UNTIL_PERMANENT_DELETE)
                : null;

        Integer daysRemaining = null;
        Boolean isExpiringSoon = false;

        if (expiryDate != null) {
            daysRemaining = (int) java.time.temporal.ChronoUnit.DAYS.between(LocalDateTime.now(), expiryDate);
            isExpiringSoon = daysRemaining <= 7;
        }

        return BinResponse.builder()
                .id(p.getId())
                .title(p.getTitle())
                .address(p.getAddress())
                .city(p.getCity())
                .district(p.getDistrict())
                .price(p.getPrice())
                .area(p.getArea())

                .categoryName(p.getCategory() != null ? p.getCategory().getName() : null)
                .typeName(p.getType() != null ? p.getType().getName() : null)
                .statusName(p.getStatus() != null ? p.getStatus().getName() : null)

                .thumbnailUrl(
                        (p.getImages() != null && !p.getImages().isEmpty())
                                ? p.getImages().get(0).getImageUrl()
                                : null
                )

                .deletedBy(p.getDeletedBy())
                .deletedDate(p.getDeletedDate())
                .deletionReason(p.getDeletionReason())

                .expiryDate(expiryDate)
                .daysRemaining(daysRemaining)
                .isExpiringSoon(isExpiringSoon)
                .build();
    }
}

