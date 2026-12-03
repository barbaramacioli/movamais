package br.edu.proo.movamais.vo;

import java.util.Objects;

public class Serie {
  private int numeroSerie;
  private double carga;
  private int repeticoes;
  private Exercicio exercicio;

  public Serie() { }

  public Serie(int numeroSerie, double carga, int repeticoes, Exercicio exercicio) {
    setNumeroSerie(numeroSerie);
    setCarga(carga);
    setRepeticoes(repeticoes);
    setExercicio(exercicio);
  }

  public int getNumeroSerie() { return numeroSerie; }
  public void setNumeroSerie(int numeroSerie) {
    if (numeroSerie < 1) {
      throw new IllegalArgumentException("Número da série deve ser maior ou igual a 1");
    }
    this.numeroSerie = numeroSerie;
  }

  public double getCarga() { return carga; }
  public void setCarga(double carga) {
    if (carga < 0) {
      throw new IllegalArgumentException("Carga não pode ser negativa");
    }
    this.carga = carga;
  }

  public int getRepeticoes() { return repeticoes; }
  public void setRepeticoes(int repeticoes) {
    if (repeticoes < 1) {
      throw new IllegalArgumentException("Repetições deve ser maior ou igual a 1");
    }
    this.repeticoes = repeticoes;
  }

  public Exercicio getExercicio() { return exercicio; }
  public void setExercicio(Exercicio exercicio) {
    if (exercicio == null) {
      throw new IllegalArgumentException("Exercício é obrigatório");
    }
    this.exercicio = exercicio;
  }

  @Override
  public boolean equals(Object o) {
    if (this == o) return true;
    if (!(o instanceof Serie)) return false;
    Serie outra = (Serie) o;
    return numeroSerie == outra.numeroSerie && Objects.equals(exercicio, outra.exercicio);
  }

  @Override
  public int hashCode() { return Objects.hash(numeroSerie, exercicio); }

  @Override
  public String toString() {
      return "Série " + numeroSerie + ": " + exercicio.getNome()
              + " - " + repeticoes + " reps x " + carga + " kg";
  }
}