package br.edu.proo.movamais.vo;

import java.util.Objects;

public class ItemFicha {
  private Exercicio exercicio;
  private int seriesAlvo;
  private double repsAlvo;

  public ItemFicha() { }

  public ItemFicha(Exercicio exercicio, int seriesAlvo, double repsAlvo) {
    setExercicio(exercicio);
    setSeriesAlvo(seriesAlvo);
    setRepsAlvo(repsAlvo);
  }

  public Exercicio getExercicio() { return exercicio; }
  public void setExercicio(Exercicio exercicio) {
    if (exercicio == null) {
      throw new IllegalArgumentException("Exercício é obrigatório");
    }
    this.exercicio = exercicio;
  }

  public int getSeriesAlvo() { return seriesAlvo; }
  public void setSeriesAlvo(int seriesAlvo) {
    if (seriesAlvo < 1) {
      throw new IllegalArgumentException("Séries alvo deve ser maior ou igual a 1");
    }
    this.seriesAlvo = seriesAlvo;
  }

  public double getRepsAlvo() { return repsAlvo; }
  public void setRepsAlvo(double repsAlvo) {
    if (repsAlvo < 1) {
      throw new IllegalArgumentException("Repetições alvo deve ser maior ou igual a 1");
    }
    this.repsAlvo = repsAlvo;
  }

  @Override
  public boolean equals(Object o) {
      if (this == o) return true;
      if (!(o instanceof ItemFicha)) return false;
      return Objects.equals(exercicio, ((ItemFicha) o).exercicio);
  }

  @Override
  public int hashCode() { return Objects.hash(exercicio); }

  @Override
  public String toString() {
      return exercicio.getNome() + ": " + seriesAlvo + "x" + repsAlvo;
  }
}