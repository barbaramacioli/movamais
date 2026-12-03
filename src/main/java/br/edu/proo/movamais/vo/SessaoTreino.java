package br.edu.proo.movamais.vo;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Objects;

public class SessaoTreino {
  private int id;
  private LocalDateTime dataHora;
  private boolean finalizada;
  private final List<Serie> series = new ArrayList<>();

  public SessaoTreino() { }

  public SessaoTreino(int id, LocalDateTime dataHora) {
    this.id = id;
    setDataHora(dataHora);
  }

  public int getId() { return id; }
  public void setId(int id) { this.id = id; }

  public LocalDateTime getDataHora() { return dataHora; }
  public void setDataHora(LocalDateTime dataHora) {
    if (dataHora == null) {
      throw new IllegalArgumentException("Data e hora são obrigatórias");
    }
    this.dataHora = dataHora;
  }

  public boolean isfinalizada() { return finalizada; }
  public void setFinalizada(boolean finalizada) { this.finalizada = finalizada; }

  public void finalizar() { this.finalizada = true; }

  public void adicionarSerie(Serie serie) {
    if (serie == null) {
      throw new IllegalArgumentException("Série é obrigatória");
    }
    if (series.contains(serie)) {
      throw new IllegalArgumentException("Serie já registrada nessa sessão");
    }
    series.add(serie);
  }

  public List<Serie> getSeries() {
    return Collections.unmodifiableList(series);
  }

  @Override
  public boolean equals(Object o) {
    if (this == o) return true;
    if (!(o instanceof SessaoTreino)) return false;
    return id == ((SessaoTreino) o).id;
  }

  @Override
  public int hashCode() { return Objects.hash(id); }

  @Override
  public String toString() {
     return "Sessão " + id + " em " + dataHora + (finalizada ? " (finalizada)" : "(em andamento)") + " - " + series.size() + " series";
    }
}