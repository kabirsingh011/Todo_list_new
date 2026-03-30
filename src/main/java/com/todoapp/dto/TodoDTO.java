package com.todoapp.dto;

import jakarta.validation.constraints.NotBlank;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class TodoDTO {

    private Integer id;

    @NotBlank(message = "Title cannot be blank")
    private String title;

    private String description;

    private Boolean status;

}
