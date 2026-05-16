package com.longmao.flowers.repository;

import com.longmao.flowers.entity.Flower;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

public interface FlowerRepository extends JpaRepository<Flower, Long> {
    @Query("""
            SELECT f FROM Flower f 
            WHERE (:q IS NULL OR f.name LIKE CONCAT('%', :q, '%')) 
              AND (:active IS NULL OR f.active = :active)
    """)
    Page<Flower> search(@Param("q") String q, @Param("active") Boolean active, Pageable pageable);
}
