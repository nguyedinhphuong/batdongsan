package com.javaweb.batdongsan.repository;

import com.javaweb.batdongsan.entity.Property;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Repository
public interface PropertyRepository extends JpaRepository<Property,Long>, JpaSpecificationExecutor<Property> {
    boolean existsByAddress(String address);

    // Bất động sản hiện tại
    @Query("""
        SELECT COUNT(p) FROM Property p
        WHERE MONTH(p.createdDate) = MONTH(CURRENT_DATE)
          AND YEAR(p.createdDate) = YEAR(CURRENT_DATE)
    """)
    Long countPropertiesThisMonth();


    // Bất động sản tháng trước
    @Query(

            value = "select count(*) from property p "+
                    " where MONTH(p.createddate) = MONTH(DATE_SUB(CURRENT_DATE, INTERVAL 1 MONTH)) "+
                    "and YEAR(p.createddate) = YEAR(DATE_SUB(CURRENT_DATE, INTERVAL 1 MONTH))"
            ,

            nativeQuery = true
    )
    Long countPropertiesLastMonth();

    // Tổng bất động sản có trạng thái (active)
    @Query("select count(p) from Property p where p.status.name ='active'")
    Long countActiveProperties();

    // Tổng bất động sản có danh mụcCho thuê/bán
    @Query("SELECT COUNT(p) FROM Property p WHERE p.category.name = 'Cho thuê'")
    Long countForRentOrSaleProperties();

    @Query("SELECT p FROM Property p left join fetch p.images where p.id = :id")
    Optional<Property> findByIdWithImages(@Param("id") Long id);


// ====== Soft Delete Queries (Bypass @Where filter) ======

    /**
     * Lấy tất cả properties đã bị xóa mềm
     * Native query để bypass @Where(clause = "deleted = false")
     */
    @Query(value = "SELECT * FROM property WHERE deleted = true ORDER BY deleted_date DESC",
            nativeQuery = true)
    List<Property> findAllDeleted();

    /**
     * Tìm property bao gồm cả đã xóa
     * QUAN TRỌNG: Phải dùng native query để bypass @Where filter
     */
    @Query(value = "SELECT * FROM property WHERE id = :id",
            nativeQuery = true)
    Property findIncludingDeleted(@Param("id") Long id);

    /**
     * Hard delete - xóa vĩnh viễn khỏi database
     * Chỉ SUPERADMIN mới được dùng
     */
    @Modifying
    @Query(value = "DELETE FROM property WHERE id = :id",
            nativeQuery = true)
    void hardDelete(@Param("id") Long id);

    /**
     * Tự động xóa vĩnh viễn các properties đã ở thùng rác quá 30 ngày
     * Có thể schedule chạy định kỳ
     */
    @Modifying
    @Query(value = """
        DELETE FROM property 
        WHERE deleted = true 
          AND deleted_date < DATE_SUB(NOW(), INTERVAL 30 DAY)
        """, nativeQuery = true)
    int deleteExpiredProperties();

    /**
     * Đếm số properties trong thùng rác
     */
    @Query(value = "SELECT COUNT(*) FROM property WHERE deleted = true",
            nativeQuery = true)
    Long countDeletedProperties();


}
