# ULA de 6 bits em VHDL

Unidade lógica e aritmética estrutural para o kit FPGA Altera DE-2. Desenvolvida por Lúcio Vagner (Engenharia de Computação, UFPel).

## Operações

Entradas e resultado são palavras de seis bits (complemento de dois: −32 a 31).

| Seletor (hex) | Operação |
|---|---|
| 0 / 1 | A+B / A−B |
| 2 / 3 | A OR B / A AND B |
| 4 / 5 | NOT A / NOT B |
| 6 / 7 | A deslocado à esquerda / direita aritmética |
| 8 / 9 | A / B |
| A / B | B deslocado à esquerda / direita aritmética |
| C / D | A+1 / A−1 |
| E / F | Zero (reservados) |

A saída é modular (6 bits). Overflow indica resultado aritmético ou deslocamento à esquerda fora do intervalo representável; zero e negativo descrevem o resultado, igualdade e grandeza comparam A e B com sinal. Displays ativos em nível baixo mostram a magnitude decimal; LEDs indicam os sinais das entradas.

## Estrutura e execução

- `src/components/`: somador completo, unidade aritmética ripple-carry, lógica, deslocamento, comparadores, multiplexador e displays.
- `src/rtl/ula_top.vhd`: interligação estrutural.
- `project/ula_6bits.qpf`: projeto Quartus II com atribuições da DE-2.
- `sim/`: formas de onda, imagens originais e testbench automatizado.

Com GHDL (VHDL-2008) e GNU Make, na raiz:

```sh
make test
```

O testbench cobre os 16 seletores para todos os 64 × 64 pares de operandos (65.536 vetores), com assertivas para resultado, flags e displays. A onda é gravada em `build/ula_top_tb.ghw`. Para síntese, abra o QPF em uma versão do Quartus compatível com Cyclone II. Simulação funcional não substitui verificação temporal ou teste físico na FPGA.
