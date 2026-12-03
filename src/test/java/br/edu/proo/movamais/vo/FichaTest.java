package br.edu.proo.movamais.vo;

import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

class FichaTest {
  private Ficha ficha;
  private Exercicio bulgaro;
  private Exercicio flexao;

  private Exercicio criarExercicio(int id, String nome) {
    return new Exercicio(id, nome, GrupoMuscular.PERNAS) {
      @Override
      public double calcularVolume(List<Serie> series) {
        return 0;
      }
    };
  }

  @BeforeEach
  void preparar() {
    ficha = new Ficha(1, "Treino A");
    bulgaro = criarExercicio(1, "Bulgaro");
    flexao = criarExercicio(2, "Flexão");
  }

  @Test
  void adicionarItemDeveGuardarOItem() {
    ficha.adicionarItem(new ItemFicha(bulgaro, 3, 15));

    assertEquals(1, ficha.getItens().size());
  }

  @Test
  void getItensDeveSerSoLeitura() {
    UnsupportedOperationException excecao;
      excecao = assertThrows(
              UnsupportedOperationException.class,
              () -> ficha.getItens().add(new ItemFicha(bulgaro, 3, 15))
      );
    assertNotNull(excecao);
  }

  @Test
  void adicionarMesmoExercicioDuasVezesDeveLancarExcecao() {
    ficha.adicionarItem(new ItemFicha(bulgaro, 3, 15));

    IllegalArgumentException excecao;
      excecao = assertThrows(
              IllegalArgumentException.class,
              () -> ficha.adicionarItem(new ItemFicha(bulgaro, 4, 10)));
    assertNotNull(excecao);
  }

  @Test
  void removerItemDeveInformarFeedback() {
    ItemFicha item = new ItemFicha(flexao, 3, 10);
    ficha.adicionarItem(item);

    assertTrue(ficha.removerItem(item));
    assertFalse(ficha.removerItem(item));
    assertTrue(ficha.getItens().isEmpty());
  }

  @Test
  void nomeEmBrancoDeveLancarExcecao() {
    IllegalArgumentException excecao;
      excecao = assertThrows(
              IllegalArgumentException.class,
              () -> ficha.setNome("  "));
    assertNotNull(excecao);
  }
}