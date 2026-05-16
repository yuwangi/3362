package com.longmao.flowers.controller;

import com.longmao.flowers.entity.Flower;
import com.longmao.flowers.repository.FlowerRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/flowers")
public class FlowerController {

    @Autowired
    private FlowerRepository flowerRepository;

    @GetMapping
    public List<Flower> getAllFlowers() {
        return flowerRepository.findAll();
    }

    @GetMapping("/{id}")
    public ResponseEntity<Flower> getFlowerById(@PathVariable Long id) {
        return flowerRepository.findById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public Flower createFlower(@RequestBody Flower flower) {
        return flowerRepository.save(flower);
    }

    @PutMapping("/{id}")
    public ResponseEntity<Flower> updateFlower(@PathVariable Long id, @RequestBody Flower flowerDetails) {
        return flowerRepository.findById(id)
                .map(flower -> {
                    flower.setName(flowerDetails.getName());
                    flower.setPrice(flowerDetails.getPrice());
                    flower.setStock(flowerDetails.getStock());
                    flower.setDescription(flowerDetails.getDescription());
                    // 实际业务中应处理类别等其他属性
                    flower.setCategory(flowerDetails.getCategory());
                    flower.setActive(flowerDetails.getActive());
                    Flower updatedFlower = flowerRepository.save(flower);
                    return ResponseEntity.ok(updatedFlower);
                })
                .orElse(ResponseEntity.notFound().build());
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<?> deleteFlower(@PathVariable Long id) {
        return flowerRepository.findById(id)
                .map(flower -> {
                    flowerRepository.delete(flower);
                    return ResponseEntity.ok().build();
                })
                .orElse(ResponseEntity.notFound().build());
    }
}
