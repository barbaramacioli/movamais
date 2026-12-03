package br.edu.proo.movamais.vo;

import java.util.List;
import java.util.Objects;

public abstract class Exercicio {
  private int id;
  private String nome;
  private GrupoMuscular grupoMuscular;

  public Exercicio() { }

  public Exercicio(int id, String nome, GrupoMuscular grupoMuscular) {
    this.id = id;
    setNome(nome);
    setGrupoMuscular(grupoMuscular);
    }
  
  public int getId() { return id; }
  public void setId(int id) { this.id = id; }

  public String getNome() { return nome; }
  public void setNome(String nome) {
    if (nome == null || nome.isBlank()) {
      throw new IllegalArgumentException("Nome do exercício é obrigatório");
    }
    this.nome = nome;
  }

  public GrupoMuscular getGrupoMuscular() { return grupoMuscular; }
  public void setGrupoMuscular(GrupoMuscular grupoMuscular) {
    if (grupoMuscular == null) {
      throw new IllegalArgumentException("Grupo muscular é obrigatório");
    }
    this.grupoMuscular = grupoMuscular;
  }

  public abstract double calcularVolume(List<Serie> series);

  @Override
  public boolean equals(Object o) {
    if (this == o) return true;
    if (!(o instanceof Exercicio)) return false;
    return id == ((Exercicio) o).id;
  }

  @Override
  public int hashCode() { return Objects.hash(id); }

  @Override
  public String toString() { return nome + " (" + grupoMuscular + ")"; }
}