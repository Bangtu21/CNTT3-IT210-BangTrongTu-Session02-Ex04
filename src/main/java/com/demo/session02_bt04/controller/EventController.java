package com.demo.session02_bt04.controller;

import com.demo.session02_bt04.modal.entity.Event;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

@Controller
public class EventController {
    @GetMapping("/events/search")
    public String search(@RequestParam("keyword") String keyword,
                         Model model) {
        // Dữ liệu giả — đại diện cho kết quả tìm kiếm từ database
        List<Event> results = new ArrayList<>();
        results.add(new Event(1, "Hội thảo Spring Framework 2026",
                "2026-06-15", 250000.0, 50));
        results.add(new Event(2, "Workshop <script>alert('xss')</script>",
                "2026-07-20", 0.0, 0));   // ← Dữ liệu "bẩn" trong DB
        results.add(new Event(3, "Tech Summit Hà Nội",
                "2026-08-10", 1500000.0, 200));

        // Lọc theo keyword (giả lập)
        List<Event> filtered = results.stream()
                .filter(e -> e.getName().toLowerCase().contains(keyword.toLowerCase()))
                .collect(Collectors.toList());

        model.addAttribute("events", filtered);
        model.addAttribute("keyword", keyword);
        model.addAttribute("totalFound", filtered.size());
        return "search";
    }

}
