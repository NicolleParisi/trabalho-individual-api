package org.serratec.trabalhoindividualapi.exception;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.FieldError;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;

@ControllerAdvice
public class ControllerExceptionHandler {

    @ExceptionHandler(MethodArgumentNotValidException.class)
    public ResponseEntity<ErroResposta> handleValidationExceptions(MethodArgumentNotValidException ex) {
        List<String> erros = new ArrayList<>();
        
        for (FieldError error : ex.getBindingResult().getFieldErrors()) {
            erros.add(error.getField() + ": " + error.getDefaultMessage());
        }

        ErroResposta erroResposta = new ErroResposta(
            HttpStatus.BAD_REQUEST.value(),
            "Erro de validação",
            LocalDateTime.now(),
            erros
        );

        return new ResponseEntity<>(erroResposta, HttpStatus.BAD_REQUEST);
    }

    @ExceptionHandler(Exception.class)
    public ResponseEntity<ErroResposta> handleAllExceptions(Exception ex) {
        List<String> erros = new ArrayList<>();
        erros.add(ex.getMessage());

        ErroResposta erroResposta = new ErroResposta(
            HttpStatus.INTERNAL_SERVER_ERROR.value(),
            "Erro na aplicação",
            LocalDateTime.now(),
            erros
        );

        return new ResponseEntity<>(erroResposta, HttpStatus.INTERNAL_SERVER_ERROR);
    }
}