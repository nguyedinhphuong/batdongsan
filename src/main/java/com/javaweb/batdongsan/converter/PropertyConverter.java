package com.javaweb.batdongsan.converter;

import com.javaweb.batdongsan.entity.*;
import com.javaweb.batdongsan.model.request.property.PropertyRequest;
import com.javaweb.batdongsan.model.response.property.PropertyResponse;
import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.List;
import java.util.Objects;
import java.util.stream.Collectors;

@Component
public class PropertyConverter {

    public Property toEntity(PropertyRequest request,
                             PropertyCategory category,
                             PropertyType type,
                             PropertyStatus status,
                             Project project,
                             User user,
                             City city,
                             District district
                             ) {
        Property property = new Property();
// ====== THÔNG TIN CƠ BẢN  ======
        property.setTitle(request.getTitle());
        property.setDescription(request.getDescription());
        property.setPrice(request.getPrice());
        property.setArea(request.getArea());
        property.setAddress(request.getAddress());
        property.setCity(city != null ? city.getName() : request.getCity());
        property.setDistrict(district != null ? district.getName() : request.getDistrict());

// ====== THÔNG TIN CHI TIẾT CƠ BẢN ======
        property.setRoom(request.getRoom());
        property.setBathroom(request.getBathroom());
        property.setDirection(request.getDirection());

// ====== THÔNG TIN CHI TIẾT BỔ SUNG (MỚI) ======
        property.setFloorCount(request.getFloorCount()); // Số tầng
        property.setBalconyDirection(request.getBalconyDirection()); // Hướng ban công
        property.setRoadWidth(request.getRoadWidth()); // Đường vào
        property.setFrontWidth(request.getFrontWidth()); // Mặt tiền

// ====== GIÁ DỊCH VỤ (MỚI) ======
        property.setElectricPrice(request.getElectricPrice()); // Giá điện
        property.setWaterPrice(request.getWaterPrice()); // Giá nước
        property.setInternetPrice(request.getInternetPrice()); // Giá internet
        property.setFurniture(request.getFurniture());
// ====== THÔNG TIN LIÊN HỆ (MỚI) ======
        property.setContactName(request.getContactName()); // Tên liên hệ
        property.setContactPhone(request.getContactPhone()); // SĐT liên hệ
        property.setContactEmail(request.getContactEmail()); // Email liên hệ

// ====== QUAN HỆ VỚI CÁC ENTITY KHÁC (CŨ - GIỮ NGUYÊN) ======
        property.setCategory(category);
        property.setType(type);
        property.setStatus(status);
        property.setProject(project);
        property.setUser(user);

// ====== AUDIT FIELDS (CŨ - GIỮ NGUYÊN) ======
        property.setCreatedBy(user.getName());
        property.setCreatedDate(user.getCreatedDate());
        return property;
    }

    public PropertyResponse toResponse(Property property){
        PropertyResponse response = new PropertyResponse();

// ====== ID ======
        response.setId(property.getId());

// ====== THÔNG TIN CƠ BẢN (CŨ - GIỮ NGUYÊN) ======
        response.setTitle(property.getTitle());
        response.setDescription(property.getDescription());
        response.setPrice(property.getPrice());
        response.setArea(property.getArea());
        response.setAddress(property.getAddress());
        response.setCity(property.getCity());
        response.setDistrict(property.getDistrict());

// ====== THÔNG TIN CHI TIẾT CƠ BẢN (CŨ - GIỮ NGUYÊN) ======
        response.setRoom(property.getRoom());
        response.setBathroom(property.getBathroom());
        response.setDirection(property.getDirection());

// ====== THÔNG TIN CHI TIẾT BỔ SUNG (MỚI) ======
        response.setFloorCount(property.getFloorCount()); // Số tầng
        response.setBalconyDirection(property.getBalconyDirection()); // Hướng ban công
        response.setRoadWidth(property.getRoadWidth()); // Đường vào
        response.setFrontWidth(property.getFrontWidth()); // Mặt tiền

// ====== GIÁ DỊCH VỤ (MỚI) ======
        response.setElectricPrice(property.getElectricPrice()); // Giá điện
        response.setWaterPrice(property.getWaterPrice()); // Giá nước
        response.setInternetPrice(property.getInternetPrice()); // Giá internet

// ====== THÔNG TIN LIÊN HỆ (MỚI) ======
        response.setContactName(property.getContactName()); // Tên liên hệ
        response.setContactPhone(property.getContactPhone()); // SĐT liên hệ
        response.setContactEmail(property.getContactEmail()); // Email liên hệ

// ====== NỘI THẤT (MỚI) ======
        response.setFurniture(property.getFurniture());
        if(property.getFurniture()!=null){
            response.setFurnitureLabel(property.getFurniture().getLabel());
        }
// ====== AUDIT FIELDS (CŨ - GIỮ NGUYÊN) ======
        response.setCreatedBy(property.getCreatedBy());
        response.setCreatedDate(property.getCreatedDate());
        response.setModifiedBy(property.getModifiedBy());
        response.setModifiedDate(property.getModifiedDate());

        // Thiếu dòng này:
        if (property.getUser() != null) {
            response.setUserId(property.getUser().getId());
            response.setUserName(property.getUser().getName());
        }

        if(property.getCategory() != null){
            response.setCategoryName(property.getCategory().getName());
        }
        if(property.getType() != null){
            response.setTypeName(property.getType().getName());
        }
        if (property.getStatus() != null)
            response.setStatusName(property.getStatus().getName());
        if (property.getProject() != null)
            response.setProjectName(property.getProject().getName());

        if (property.getImages() != null && !property.getImages().isEmpty()) {
            List<String> imageUrls = property.getImages().stream()
                    .map(Image::getImageUrl)
                    .filter(Objects::nonNull)
                    .collect(Collectors.toList());
            response.setImageUrls(imageUrls);
        } else {
            response.setImageUrls(new ArrayList<>());
        }
        return response;
    }
}
