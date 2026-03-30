package com.todoapp.service;

import com.todoapp.dto.TodoDTO;
import com.todoapp.entity.Todo;
import com.todoapp.repository.TodoRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class TodoService {

    @Autowired
    private TodoRepository todoRepository;

    /**
     * Get all todos
     */
    public List<TodoDTO> getAllTodos() {
        return todoRepository.findAll()
                .stream()
                .map(this::convertToDTO)
                .collect(Collectors.toList());
    }

    /**
     * Get a todo by ID
     */
    public TodoDTO getTodoById(Integer id) {
        Todo todo = todoRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Todo not found with id: " + id));
        return convertToDTO(todo);
    }

    /**
     * Create a new todo
     */
    public TodoDTO createTodo(TodoDTO todoDTO) {
        Todo todo = convertToEntity(todoDTO);
        Todo savedTodo = todoRepository.save(todo);
        return convertToDTO(savedTodo);
    }

    /**
     * Update an existing todo
     */
    public TodoDTO updateTodo(Integer id, TodoDTO todoDTO) {
        Todo todo = todoRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Todo not found with id: " + id));

        if (todoDTO.getTitle() != null && !todoDTO.getTitle().isBlank()) {
            todo.setTitle(todoDTO.getTitle());
        }
        if (todoDTO.getDescription() != null) {
            todo.setDescription(todoDTO.getDescription());
        }
        if (todoDTO.getStatus() != null) {
            todo.setStatus(todoDTO.getStatus());
        }

        Todo updatedTodo = todoRepository.save(todo);
        return convertToDTO(updatedTodo);
    }

    /**
     * Delete a todo
     */
    public void deleteTodo(Integer id) {
        if (!todoRepository.existsById(id)) {
            throw new RuntimeException("Todo not found with id: " + id);
        }
        todoRepository.deleteById(id);
    }

    /**
     * Convert Todo entity to DTO
     */
    private TodoDTO convertToDTO(Todo todo) {
        return new TodoDTO(
                todo.getId(),
                todo.getTitle(),
                todo.getDescription(),
                todo.getStatus()
        );
    }

    /**
     * Convert DTO to Todo entity
     */
    private Todo convertToEntity(TodoDTO todoDTO) {
        return new Todo(
                todoDTO.getId(),
                todoDTO.getTitle(),
                todoDTO.getDescription(),
                todoDTO.getStatus() != null ? todoDTO.getStatus() : false
        );
    }

}
