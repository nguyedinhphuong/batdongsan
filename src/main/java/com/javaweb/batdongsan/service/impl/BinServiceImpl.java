package com.javaweb.batdongsan.service.impl;

import com.javaweb.batdongsan.converter.BinConverter;
import com.javaweb.batdongsan.entity.Property;
import com.javaweb.batdongsan.model.response.BinResponse;
import com.javaweb.batdongsan.repository.ImageRepository;
import com.javaweb.batdongsan.repository.PropertyRepository;
import com.javaweb.batdongsan.service.BinService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Slf4j
public class BinServiceImpl implements BinService {

    private final PropertyRepository propertyRepository;
    private final BinConverter binConverter;
    private final ImageRepository imageRepository;

    @Override
    @Transactional(readOnly = true)
    public List<BinResponse> getDeletedProperties() {
        return propertyRepository.findAllDeleted()
                .stream()
                .map(binConverter::toResponse)
                .collect(Collectors.toList());
    }

    @Override
    @Transactional
    public void restore(Long id) {
        // PHẢI dùng findIncludingDeleted vì @Where filter sẽ loại bỏ deleted records
        Property property = propertyRepository.findIncludingDeleted(id);

        if (property == null) {
            log.error("Property not found with ID: {}", id);
            throw new RuntimeException("Không tìm thấy bất động sản với ID: " + id);
        }

        if (Boolean.FALSE.equals(property.getDeleted())) {
            log.warn("Attempting to restore non-deleted property ID: {}", id);
            throw new RuntimeException("Bất động sản chưa bị xóa, không thể khôi phục ID: " + id);
        }

        property.setDeleted(false);
        property.setDeletedDate(null);
        property.setDeletedBy(null);
        property.setDeletionReason(null);
        propertyRepository.save(property);

        log.info("Successfully restored property ID: {}", id);
    }

    @Override
    @Transactional
    public void restoreMultiple(List<Long> ids) {
        if (ids == null || ids.isEmpty()) {
            log.warn("Restore multiple called with empty ID list");
            throw new RuntimeException("Danh sách ID không được để trống");
        }

        int successCount = 0;
        int failCount = 0;

        for (Long id : ids) {
            try {
                restore(id);
                successCount++;
            } catch (Exception e) {
                log.error("Failed to restore property ID: {}, error: {}", id, e.getMessage());
                failCount++;
            }
        }

        log.info("Restore multiple completed: {} success, {} failed out of {} total",
                successCount, failCount, ids.size());
    }

    @Override
    @Transactional
    public void permanentDelete(Long id) {
        Property property = propertyRepository.findIncludingDeleted(id);

        if (property == null) {
            log.error("Property not found for permanent deletion with ID: {}", id);
            throw new RuntimeException("Không tìm thấy bất động sản với ID: " + id);
        }

        int deletedImages = imageRepository.deleteByPropertyId(id);
        log.info("Deleted {} images for property ID: {}", deletedImages, id);

        //
        // if (property.getImages() != null && !property.getImages().isEmpty()) {
        //     imageRepository.deleteAll(property.getImages());
        //     entityManager.flush();  // QUAN TRỌNG: Flush ngay để commit xuống DB
        //     log.info("Deleted {} images for property ID: {}", property.getImages().size(), id);
        // }

        propertyRepository.hardDelete(id);

        log.info("Successfully permanent deleted property ID: {}", id);
    }

    @Override
    @Transactional
    public void permanentDeleteMultiple(List<Long> ids) {
        if (ids == null || ids.isEmpty()) {
            log.warn("Permanent delete multiple called with empty ID list");
            throw new RuntimeException("Danh sách ID không được để trống");
        }

        int successCount = 0;
        int failCount = 0;

        for (Long id : ids) {
            try {
                permanentDelete(id);
                successCount++;
            } catch (Exception e) {
                log.error("Failed to permanent delete property ID: {}, error: {}", id, e.getMessage());
                failCount++;
            }
        }

        log.info("Permanent delete multiple completed: {} success, {} failed out of {} total",
                successCount, failCount, ids.size());
    }
}