package br.edu.proo.movamais.vo;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Objects;

public class Ficha {
  private int id;
  private String nome;
  private final List<ItemFicha> itens = new ArrayList<>();

  public Ficha() { }

  public Ficha(int id, String nome) {
    this.id = id;
    setNome(nome);
  }

  public int getId() { return id; }
  public void setId(int id) { this.id = id; }

  public String getNome() { return nome; }
  public void setNome(String nome) {
    if (nome == null || nome.isBlank()) {
      throw new IllegalArgumentException("Nome da ficha é obrigatório");
    }
    this.nome = nome;
  }

  public void adicionarItem(ItemFicha item) {
    if (item == null) {
      throw new IllegalArgumentException("Item é obrigatório");
    }
    if (itens.contains(item)) {
      throw new IllegalArgumentException("Exercício já está registrado na ficha");
    }
    itens.add(item);
  }

  public boolean removerItem(ItemFicha item) { 
    return itens.remove(item);
  }

  public List<ItemFicha> getItens() {
    return Collections.unmodifiableList(itens);
  }

  @Override
  public boolean equals(Object o) {
    if (this == o) return true;
    if (!(o instanceof Ficha)) return false;
    return id == ((Ficha) o).id;
  }

  @Override
  public int hashCode() { return Objects.hash(id); }

  @Override
  public String toString() {
     return nome + "(" + itens.size() + " exercicios)";
  }
}