# -*- coding: utf-8 -*-
"""Gera os JSONs do repertório de janeiro/2027 (Epifania e Batismo do Senhor).
Cifras copiadas das fontes reais abertas em 09/12/2026. Fixos copiados verbatim
de repertorio-2027/_fixos.json. Leituras copiadas verbatim dos arquivos _api.
"""
import json, os

BASE = os.path.expanduser("~/workspace/ministerio-sagrada-familia")
OUT = os.path.join(BASE, "repertorio-2027", "janeiro")
fixos = json.load(open(os.path.join(BASE, "repertorio-2027", "_fixos.json")))

PDF_EPIFANIA = "https://arquidiocesedegoiania.org.br/wp-content/uploads/2025/02/05-jan-2025-epifania-01847602.pdf"
PDF_BATISMO = "https://arquidiocesedegoiania.org.br/wp-content/uploads/2025/12/10_Batismo_do_Senhor_Ano_A_11-jan-2026.pdf"
PDF_16DTC = "https://arquidiocesedegoiania.org.br/wp-content/uploads/2025/06/38_16o_D.T.C._Ano_C_20-jul-2025.pdf"
FONTE_GOIANIA = "Arquidiocese de Goiânia — Cifras do Folheto"

def m(momento, titulo, autor, tom, youtube, fonte, fonte_url, conteudo):
    return {"momento": momento, "titulo": titulo, "autor": autor, "tom": tom,
            "youtube": youtube, "fonte": fonte, "fonte_url": fonte_url,
            "conteudo": conteudo}

# ============================ EPIFANIA — 2027-01-03 ============================

epi_entrada = [
m("entrada", "Levanta-te, Jerusalém!", "Fr. José Moacyr Cadenassi (letra) / Pe. Ney Brasil (música)", "D",
  "https://www.youtube.com/watch?v=Fljj_nlo71c", FONTE_GOIANIA, PDF_EPIFANIA,
"""Tom: D

[Refrão]
D            F#m
Levanta-te, Jerusalém,
Bm           Em        A     E7/G#  A
Eis que a tua luz chegou!
Em           D         Em        A
A glória do Senhor vem te cobrir
G            A7        D
E as trevas não se adensam mais em ti!

[Estrofe 1]
D            F#m       Bm        F#m
O teu clarão é o bem de todos os povos:
Bm           Em        Em7       A
Vê ao teu redor, levanta os teus olhos!

[Refrão]
D            F#m
Levanta-te, Jerusalém,
Bm           Em        A     E7/G#  A
Eis que a tua luz chegou!
Em           D         Em        A
A glória do Senhor vem te cobrir
G            A7        D
E as trevas não se adensam mais em ti!

[Estrofe 2]
D            F#m       Bm        F#m
Tuas mãos se alegrarão com tantos tesouros:
Bm           Em        Em7       A
De além-mar cobrir-te-ão com muito ouro!

[Refrão]
D            F#m
Levanta-te, Jerusalém,
Bm           Em        A     E7/G#  A
Eis que a tua luz chegou!
Em           D         Em        A
A glória do Senhor vem te cobrir
G            A7        D
E as trevas não se adensam mais em ti!

[Estrofe 3]
D            F#m       Bm        F#m
No incenso que se eleva, Deus é louvado;
Bm           Em        Em7       A
Na mirra, a certeza: Deus é humanado!

[Refrão]
D            F#m
Levanta-te, Jerusalém,
Bm           Em        A     E7/G#  A
Eis que a tua luz chegou!
Em           D         Em        A
A glória do Senhor vem te cobrir
G            A7        D
E as trevas não se adensam mais em ti!"""),

m("entrada", "Guiados pela Estrela", "Católica", "F",
  "https://www.youtube.com/watch?v=M5_dW0uKbOo", "Cantemos a Missa",
  "https://www.cantemosamissa.com/musica/1812-guiados-pela-estrela",
"""Tom: F
[Intro] F  Bb  C7  F

[Estrofe 1]
F              Gm         C7        F
Guiados pela estrela da nossa fé ardente
F              Gm         C7        F
Iremos ao altar ver Cristo que nasceu.

[Refrão]
F7             Bb         C7        F
Cristo nasceu para todos nós.

[Estrofe 2]
F              Gm         C7        F
Reis magos e pastores, governo e governados
F              Gm         C7        F
Conosco vinde ver o Cristo que nasceu.

[Refrão]
F7             Bb         C7        F
Cristo nasceu para todos nós.

[Estrofe 3]
F              Gm         C7        F
Conosco vinde ver o Cristo que nasceu,
F              Gm         C7        F
Patrões e operários, o Cristo que nasceu.

[Refrão]
F7             Bb         C7        F
Cristo nasceu para todos nós.

[Estrofe 4]
F              Gm         C7        F
Conosco vinde ver o Cristo que nasceu,
F              Gm         C7        F
Os grandes e pequenos, o Cristo que nasceu.

[Refrão]
F7             Bb         C7        F
Cristo nasceu para todos nós."""),

m("entrada", "Ouro, Incenso e Mirra", "Pe. Zezinho", "E",
  "https://www.youtube.com/watch?v=Z08FmJs-8bA", "Músicas para Missa",
  "https://local.musicasparamissa.com.br/musica/ouro-incenso-e-mirra/",
"""Tom: E
[Intro] E  B7  E

[Estrofe 1]
E              B7        E
São três reis que chegam lá do Oriente
E              B7        E
Para ver um rei que acaba de nascer.
E              B7        E
Dizem que um é branco, o outro, cor de jambo,
B7             E
O outro rei é negro e que vieram ver.
E              B7        E
O novo rei que nasceu, igual estrela no céu! (2x)

[Estrofe 2]
E              B7        E
Dizem que uma estrela muito diferente
E              B7        E
Lá no Oriente se podia ver.
E              B7        E
Falam de um cometa, ninguém sabe ao certo,
B7             E
Mas pelo deserto eles vieram ver.
E              B7        E
O novo rei que nasceu, igual estrela no céu! (2x)

[Refrão]
B              E         B         E
E trazem ouro, incenso e mirra
A              E
Pra festejar o novo rei
B7             E
Que tem poder e majestade,
Que vem do céu, que é de Deus,
Que vai sofrer, que vai morrer,
E que nos libertará. (bis)

[Estrofe 3]
E              B7        E
São milhões de vidas que no Ocidente,
E              B7        E
Que no Oriente sofrem de opressão.
E              B7        E
Têm todas as cores, todos os temores,
B7             E
Todos os rancores desta humilhação.
E              B7        E
Esperam libertação e olham todos pro céu (2x)

[Estrofe 4]
E              B7        E
Dizem que um futuro muito diferente,
E              B7        E
Essa pobre gente 'inda conhecerá.
E              B7        E
Dizem que é seguro, que o futuro é certo,
B7             E
Que anda muito perto, que começa já.
E              B7        E
Olham pro rei que nasceu igual estrela no céu (2x)

[Refrão]
B              E         B         E
E trazem ouro, incenso e mirra
A              E
Pra festejar o novo rei
B7             E
Que tem poder e majestade,
Que vem do céu, que é de Deus,
Que vai sofrer, que vai morrer,
E que nos libertará. (bis)"""),
]

epi_oferendas = [
m("oferendas", "Daqui do Meu Lugar", "Pe. Zezinho", "Bb",
  "https://www.youtube.com/watch?v=XR6xa2zUjRU", "Cifra Club",
  "https://www.cifraclub.com.br/padre-zezinho/daqui-do-meu-lugar/imprimir.html",
"""Tom: Bb
[Intro] Bb  F/A  Gm / Eb  Bb/D  Cm / Eb  Bb/D  Cm  F

[Estrofe 1]
Bb             F/A       Gm
Daqui do meu lugar, eu olho teu altar
Eb             Bb/D      Cm
E fico a imaginar aquele pão aquela refeição
Eb             Bb/D      Cm        F
Partiste aquele pão e o deste aos teus irmãos
Bb             F/A       Gm
Criaste a religião do pão do céu, do pão que vem do céu
Eb             Bb/D      Cm        F
Somos a igreja do pão
Bb             Cm        F         Bb
Do pão repartido e do abraço e da paz (2x)

[Estrofe 2]
Bb             F/A       Gm
Daqui do meu lugar, eu olho o teu altar
Eb             Bb/D      Cm
E fico a imaginar aquela paz aquela comunhão
Eb             Bb/D      Cm        F
Viveste aquela paz, e a deste aos teus irmãos
Bb             F/A       Gm
Criaste a religião do pão da paz, da paz que vem do céu
Eb             Bb/D      Cm        F
Somos a igreja da paz
Bb             Cm        F         Bb
Da paz partilhada e do abraço e do pão (2x)"""),

m("oferendas", "Os Dons Que Trago Aqui", "Católica", "E",
  "https://www.youtube.com/watch?v=RHHUC9lzS0o", "Músicas para Missa",
  "https://musicasparamissa.com.br/musica/os-dons-que-trago-aqui/",
"""Tom: E

[Estrofe 1]
E              C#m
Os dons que trago aqui
A              B7
São o que fiz, o que vivi.
E              C#m
O pão que ofertarei,
A              B7
Pouco depois comungarei.
E7             A
Assim, tudo o que é meu,
Am             E
Sinto também que é de Deus.

[Refrão]
C#m            F#m       B7        E
Esforços, trabalhos e sonhos.
A              Am        E
O amor concreto e feliz desse dia.
C#m            F#m       B7        E
Por Cristo, com Cristo e em Cristo,
A              Am        E
Tudo ofertamos ao Pai na alegria.

[Estrofe 2]
E              C#m
Jesus nos quis chamar,
A              B7
Para seguir e ajudar
E              C#m
E aqui nos vai dizer,
A              B7
Como servir e oferecer
E7             A
Deus põe nas minhas mãos,
Am             E
Para eu partir com meus irmãos.

[Refrão]
C#m            F#m       B7        E
Esforços, trabalhos e sonhos.
A              Am        E
O amor concreto e feliz desse dia.
C#m            F#m       B7        E
Por Cristo, com Cristo e em Cristo,
A              Am        E
Tudo ofertamos ao Pai na alegria."""),

m("oferendas", "Um Coração para Amar", "Pe. Zezinho", "G",
  "https://www.youtube.com/watch?v=LadrZqwfq3A", "Cantemos a Missa",
  "https://www.cantemosamissa.com/musica/157-um-coracao-para-amar",
"""Tom: G

[Estrofe 1]
G              Am
Um coração para amar,
D7             C         G
Pra perdoar e sentir
G7             C
Para chorar e sorrir
D              E
Ao me criar tu me destes
Em             Am
Um coração pra sonhar,
D7             G
Inquieto e sempre a bater
G7             C
Ansioso por entender
D              E
As coisas que tu me deste

[Refrão]
Em             Am
Eis o que eu venho te dar.
D7             G
Eis o que eu ponho no altar
G7             C
Toma Senhor que ele é teu
D              E
Meu coração não é meu (bis)

[Estrofe 2]
G              Am
Quero que o meu coração,
D7             C         G
Seja tão cheio de paz
G7             C
Que não se sinta capaz,
D              E
De sentir ódio ou rancor
Em             Am
Quero que a minha oração,
D7             G
Possa me amadurecer
G7             C
Leve-me a compreender
D              E
As consequências do amor

[Refrão]
Em             Am
Eis o que eu venho te dar.
D7             G
Eis o que eu ponho no altar
G7             C
Toma Senhor que ele é teu
D              E
Meu coração não é meu (bis)"""),
]

epi_comunhao = [
m("comunhao", "Vimos a Sua Estrela no Oriente", "Marcus Vinícius Lima", "F",
  "https://www.youtube.com/watch?v=DG_q0ciUYLU", "Músicas para Missa",
  "https://local.musicasparamissa.com.br/musica/vimos-a-sua-estrela--marcus-lima/",
"""Tom: F
[Intro] Bb  C7  Am / Gm7  C7  F

[Refrão]
F              Gm7       F/A       Bb        Am
Vimos a sua estrela no Oriente
Gm             C7        F
E viemos com presentes adorar o Senhor
Gm             F
E viemos com presentes adorar o Senhor
Bb             C7        F
E viemos com presentes adorar o Senhor
Gm             C         F
E viemos com presentes adorar o Senhor

[Verso 1]
F              C#º       Dm
Dai ao Rei vossos poderes, Senhor Deus,
Gm             C7        F
Vossa justiça ao descendente da realeza!

[Refrão]
F              Gm7       F/A       Bb        Am
Vimos a sua estrela no Oriente
Gm             C7        F
E viemos com presentes adorar o Senhor

[Verso 2]
F              C#º       Dm
Com justiça Ele governe o vosso povo,
Gm             C7        F
Com equidade Ele julgue os vossos pobres.

[Refrão]
F              Gm7       F/A       Bb        Am
Vimos a sua estrela no Oriente
Gm             C7        F
E viemos com presentes adorar o Senhor

[Verso 3]
F              C#º       Dm
Das montanhas venha a paz a todo o povo,
Gm             C7        F
E desça das colinas a justiça!

[Refrão]
F              Gm7       F/A       Bb        Am
Vimos a sua estrela no Oriente
Gm             C7        F
E viemos com presentes adorar o Senhor

[Verso 4]
F              C#º       Dm
Nos seus dias a justiça florirá
Gm             C7        F
E grande paz, até que a lua perca o brilho!

[Refrão]
F              Gm7       F/A       Bb        Am
Vimos a sua estrela no Oriente
Gm             C7        F
E viemos com presentes adorar o Senhor

[Verso 5]
F              C#º       Dm
De mar a mar estenderá o seu domínio,
Gm             C7        F
E desde o rio até os confins de toda a terra!

[Refrão]
F              Gm7       F/A       Bb        Am
Vimos a sua estrela no Oriente
Gm             C7        F
E viemos com presentes adorar o Senhor

[Verso 6]
F              C#º       Dm
Os reis de Társis e das ilhas hão de vir
Gm             C7        F
E oferecer-lhes seus presentes e seus dons;

[Refrão]
F              Gm7       F/A       Bb        Am
Vimos a sua estrela no Oriente
Gm             C7        F
E viemos com presentes adorar o Senhor

[Verso 7]
F              C#º       Dm
E também os reis de Seba e de Sabá
Gm             C7        F
Hão de trazer-lhe oferendas e tributos.

[Refrão]
F              Gm7       F/A       Bb        Am
Vimos a sua estrela no Oriente
Gm             C7        F
E viemos com presentes adorar o Senhor

[Verso 8]
F              C#º       Dm
Os reis de toda a terra hão de adorá-lo,
Gm             C7        F
E todas as nações hão de servi-lo.

[Refrão]
F              Gm7       F/A       Bb        Am
Vimos a sua estrela no Oriente
Gm             C7        F
E viemos com presentes adorar o Senhor

[Verso 9]
F              C#º       Dm
Libertará o indigente que suplica,
Gm             C7        F
E o pobre ao qual ninguém quer ajudar.

[Refrão]
F              Gm7       F/A       Bb        Am
Vimos a sua estrela no Oriente
Gm             C7        F
E viemos com presentes adorar o Senhor

[Verso 10]
F              C#º       Dm
Seja bendito o seu nome para sempre
Gm             C7        F
E que dure como o sol sua memória.

[Refrão]
F              Gm7       F/A       Bb        Am
Vimos a sua estrela no Oriente
Gm             C7        F
E viemos com presentes adorar o Senhor

[Verso 11]
F              C#º       Dm
Todos os povos serão nele abençoados,
Gm             C7        F
Todas as gentes cantarão o seu louvor.

[Refrão]
F              Gm7       F/A       Bb        Am
Vimos a sua estrela no Oriente
Gm             C7        F
E viemos com presentes adorar o Senhor
Gm             F
E viemos com presentes adorar o Senhor
Bb             C7        F
E viemos com presentes adorar o Senhor
Gm             C         F
E viemos com presentes adorar o Senhor"""),

m("comunhao", "O Senhor Se Manifestou", "Fr. José Moacyr Cadenassi (letra) / Pe. Ney Brasil (música)", "C#m",
  "https://www.youtube.com/watch?v=IiXRauRn5ww", FONTE_GOIANIA, PDF_EPIFANIA,
"""Tom: C#m

[Estrofe 1]
C#m            F#m       C#m
Horizontes em trevas clamaram
C#m            B7        E
Pelos raios de luz chamejantes,
F#m            C#m
E o Senhor, com seu braço estendido,
F#m            B         C#m
Retirou-lhes o véu dominante!

[Refrão]
C#m            B/D#      E         F#m       G#7       C#m
O Senhor se manifestou
A              G#m       C#m
E os povos iluminou!
B/D#           E         F#m       C#m
Na solene Epifania,
Do Senhor refulge o dia!

[Estrofe 2]
C#m            F#m       C#m
Eis que a porta do lado do Oriente
C#m            B7        E
Não se fecha, e a todos convida:
F#m            C#m
"Adentrai-vos, já está preparado
F#m            B         C#m
O festim da mais farta comida!"

[Refrão]
C#m            B/D#      E         F#m       G#7       C#m
O Senhor se manifestou
A              G#m       C#m
E os povos iluminou!
B/D#           E         F#m       C#m
Na solene Epifania,
Do Senhor refulge o dia!

[Estrofe 3]
C#m            F#m       C#m
Em Belém de Judá se encontram
C#m            B7        E
Mil caminhos e vidas abertas
F#m            C#m
Para a Ceia do Deus humanado:
F#m            B         C#m
Comunhão de culturas diversas!

[Refrão]
C#m            B/D#      E         F#m       G#7       C#m
O Senhor se manifestou
A              G#m       C#m
E os povos iluminou!
B/D#           E         F#m       C#m
Na solene Epifania,
Do Senhor refulge o dia!

[Estrofe 4]
C#m            F#m       C#m
Uma estrela dirige o caminho
C#m            B7        E
De quem busca o Astro nascente:
F#m            C#m
Mais que o céu revestido de noite,
F#m            B         C#m
Ver-se-á o esplendor para sempre!

[Refrão]
C#m            B/D#      E         F#m       G#7       C#m
O Senhor se manifestou
A              G#m       C#m
E os povos iluminou!
B/D#           E         F#m       C#m
Na solene Epifania,
Do Senhor refulge o dia!"""),

m("comunhao", "Eu Sou o Pão que Vem do Céu", "Pe. José Cândido da Silva", "Bm",
  "https://www.youtube.com/watch?v=1DuIcBxTSY0", "Cifra Club",
  "https://www.cifraclub.com.br/catolicas/eu-sou-o-pao-que-vem-do-ceu/",
"""Tom: Bm

[Refrão]
Bm             D         Bm        A         D
Eu sou o pão que vem do céu.
Bm             D         Bm        F#7       Bm
Quem crer em mim irá viver

[Estrofe 1]
F#7            Bm        A         D
Nós reconhecemos o Senhor, partindo o pão
C#7            F#m       D         Bm        F#7
Mistério de amor a nossa refeição

[Refrão]
Bm             D         Bm        A         D
Eu sou o pão que vem do céu.
Bm             D         Bm        F#7       Bm
Quem crer em mim irá viver

[Estrofe 2]
F#7            Bm        A         D
O Senhor Jesus no sacramento nos deixou
C#7            F#m       D         Bm        F#7
Memorial da cruz morte e ressurreição

[Refrão]
Bm             D         Bm        A         D
Eu sou o pão que vem do céu.
Bm             D         Bm        F#7       Bm
Quem crer em mim irá viver

[Estrofe 3]
F#7            Bm        A         D
Tão grande mistério adoramos, neste altar
C#7            F#m       D         Bm        F#7
Que nossa fé sustente o nosso caminhar

[Refrão]
Bm             D         Bm        A         D
Eu sou o pão que vem do céu.
Bm             D         Bm        F#7       Bm
Quem crer em mim irá viver

[Estrofe 4]
F#7            Bm        A         D
Ao povo de Deus lá no deserto, sem pão, sem lar
C#7            F#m       D         Bm        F#7
Deus fez cair do céu comida salutar

[Refrão]
Bm             D         Bm        A         D
Eu sou o pão que vem do céu.
Bm             D         Bm        F#7       Bm
Quem crer em mim irá viver

[Estrofe 5]
F#7            Bm        A         D
Todos se assentaram todos comeram, até fartar
C#7            F#m       D         Bm        F#7
Glória e louvor a Deus que vem nos saciar

[Refrão]
Bm             D         Bm        A         D
Eu sou o pão que vem do céu.
Bm             D         Bm        F#7       Bm
Quem crer em mim irá viver

[Estrofe 6]
F#7            Bm        A         D
Corpo do Senhor é o pão que temos no altar
C#7            F#m       D         Bm        F#7
E o vinho consagrado é o Sangue Redentor

[Refrão]
Bm             D         Bm        A         D
Eu sou o pão que vem do céu.
Bm             D         Bm        F#7       Bm
Quem crer em mim irá viver"""),
]

epi_pos = [
m("pos-comunhao", "O Nosso Olhar Se Dirige a Jesus", "Taizé", "Em",
  "https://www.youtube.com/watch?v=pZ-3DiLtUSc", FONTE_GOIANIA, PDF_EPIFANIA,
"""Tom: Em

Em             D         G         D         C         D         B7
O nosso olhar se dirige a Jesus,
Em             D         Em        D         Em        C         D         B7        Em
O nosso olhar se mantém no Senhor."""),

m("pos-comunhao", "Em Tudo Dai Graças", "Ministério Santo Sopro", "G",
  "", "Cifra Club",
  "https://www.cifraclub.com.br/ministerio-santo-sopro/em-tudo-dai-gracas/",
"""Tom: G
[Intro] G  D9  Em  C

[Primeira Parte]
G              D9
Senhor eu Te agradeço
Em
Pelo Teu amor por mim
C9
Por Teu favor sem fim
Em             D9
Por me fazer crescer
G              D9
Eu creio e vivo pela fé
Em
Deus se entregou por mim
C9
Justificado agora eu sou
G              D         Em        C9
Por Sua misericórdia
G              D
Em tudo daí graças
Em             C9
Daí graças!

G              D9
Senhor eu Te agradeço
Em
Pelo Teu amor por mim
C9
Por Teu favor sem fim
Em             D9
Por me fazer crescer
G              D9
Eu creio e vivo pela fé
Em
Deus se entregou por mim
C9
Justificado agora eu sou
G              D         Em        C9
Por Sua misericórdia

[Refrão]
G              D
Em tudo daí graças
Em             C9
Em tudo dai graças
G              D
Em tudo daí graças
Em             C9
Dai graças

[Segunda Parte]
G              D
Vou esperar com paciência
Em
E humilhar meu coração
C9
Vou aprender a sofrer
Em             D9
As demoras do Senhor
G              D
Sustenta a minha decisão
Em
Pois é na minha fraqueza
C9
Que Tua força manifesta
G              D         Em        C9
Em minha vida

[Refrão]
G              D
Em tudo daí graças
Em             C9
Em tudo dai graças
G              D
Em tudo daí graças
Em             C9
Dai graças

[Terceira Parte]
Em             D9        C9
Conheces as minhas vontades
Em             D9        C9
Sondas o meu interior
Em             D9        C9
Sei que sou quem mais preciso
Em             D9        C9
Permaneço em Teu amor

[Refrão]
G              D
Em tudo daí graças
Em             C9
Em tudo dai graças
G              D
Em tudo daí graças
Em             C9
Dai graças
G              D
Em tudo daí graças
Em             C9
Em tudo dai graças
G              D
Em tudo daí graças
Em             C9        E
Dai graças
A              E
Em tudo daí graças
F#m7           D9
Em tudo dai graças
A              E
Em tudo daí graças
F#m7           D9
Dai graças
A              E
Em tudo daí graças
F#m7           D9
Em tudo dai graças
A              E
Em tudo daí graças
F#m7           D9
Dai graças, dai graças

[Final] A  E  F#m7  D9"""),

m("pos-comunhao", "Oração de São Francisco", "Pe. Casimiro Irala, sj", "Am",
  "https://www.youtube.com/watch?v=7QVlNsODVkY", "Cifra Club",
  "https://www.cifraclub.com.br/cnbb/oracao-de-sao-francisco/imprimir.html",
"""Tom: Am

Am
Senhor
C              Dm              Am
Fazei-me um instrumento de vossa paz!
Dm             F         Am
Onde houver ódio, que eu leve o Amor
Dm             F         Am
Onde houver ofensas, que eu leve o perdão
C              G         Am
Onde houver discórdia, que eu leve a união
C              Dm        Am
Onde houver dúvidas, que eu leve a fé
Dm             F         Am
Onde houver erros, que eu leve a verdade
Dm             F         Am
Onde houver desespero, que eu leve esperança
C              G         Am
Onde houver tristeza, que eu leve alegria
C              Dm        E
Onde houver trevas, que eu leve a luz

Am
Ó Mestre
C              Am        Dm
Fazei que eu procure mais
Am             E         Am        A7
Consolar, que ser consolado
Dm             C         G
Compreender, que ser compreendido
C              Am
Amar, que ser Amado
E              Am        A7
Pois é dando, que se recebe
Dm             C         G
É perdoando, que se é perdoado
C              E         Am
E é morrendo que se vive
F              E7        Am
Para a vida eterna"""),
]

epi_final = [
m("final", "Ó Mãe do Redentor", "Pe. José Weber", "D",
  "https://www.youtube.com/watch?v=sOrGvvEhbeM", FONTE_GOIANIA, PDF_EPIFANIA,
"""Tom: D
[Intro] G  Bm  A9  D

D              G         D         Bm
Ó Mãe do Redentor, do céu, ó porta,
Em             Bm        A
Ao povo que caiu, socorre e exorta,
Bm7            D         F#m
Pois busca levantar-se, Virgem pura,
Em             Bm        A
Nascendo o Criador da criatura:
G              A         G         Bm        Em
Tem piedade de nós e ouve, suave,
G              Em        A7        D
O anjo te saudando com seu Ave!"""),

m("final", "Hoje É Tempo de Louvar a Deus", "Mons. Jonas Abib", "D",
  "https://www.youtube.com/watch?v=Eh7zSfGxvYI", "Cifra Club",
  "https://www.cifraclub.com.br/catolicas/hoje-tempo-de-louvar-deus/",
"""Tom: D
[Intro] D  G  A

D              G         A
Hoje é tempo de louvar a Deus
D              G         A
Em nós agora habita o Seu Espírito
D              G         A
Então é só cantar e a Cristo exaltar
D              G         A
E sua glória encherá este lugar
D              G         A
Vem louvar, vem louvar! (2x)

D              G         A
No meio dos louvores Deus habita
D              G         A
É seu prazer cumprir o que nos diz
D              G         A
Então é só cantar e a Cristo exaltar
D              G         A
E sua glória encherá este lugar
D              G         A
Vem louvar, vem louvar! (2x)
D              G         A
Vem louvar"""),

m("final", "Um Novo Caminho", "Adair Bertoni", "A",
  "https://www.youtube.com/watch?v=cCAByGND4Pg", "Cantemos a Missa",
  "https://www.cantemosamissa.com/musica/1593-um-novo-caminho",
"""Tom: A

E              A         E         A
Hoje o mundo oferece caminhos demais
E              A         C#m
Você chora, você ri.
C              D         E         A         E
Nem sempre é feliz, é feliz
E              A         E         A
O mundo não te satisfaz
E              A         C#m       C         D         E         A         E
Pois sua alma é grande demais. Só Deus pode enchê-la. Pode enchê-la.

[Refrão]
B              A         E
Hoje seus passos se perdem na estrada.
B              A         E
Nem sempre você tem chegada.
E              A         E         B
Entregue seu caminho a Deus
E              A         E
Entregue seu caminho a Deus
B              A         E         A         E         A
Laialalalalalah tirurirurirurirurah

[Refrão]
B              A         E
Hoje seus passos se perdem na estrada.
B              A         E
Nem sempre você tem chegada.
E              A         E         B
Entregue seu caminho a Deus
E              A         E
Entregue seu caminho a Deus
B              A         E         A         E         A
Laialalalalalalah tirurirurirurirurah

[Estrofe 2]
E              A         E         A
Pois Ele quer transformar sua vida
E              A         C#m       C         D         E         A         E
Alegria e paz encontrarás, quando nele se apoiar. Se apoiar.

[Refrão]
B              A         E
Hoje seus passos se perdem na estrada.
B              A         E
Nem sempre você tem chegada.
E              A         E         B
Entregue seu caminho a Deus
E              A         E
Entregue seu caminho a Deus
B              A         E         A         E         A
Laialalalalalalalah tirurirurirurirurah

[Refrão]
B              A         E
Hoje seus passos se perdem na estrada.
B              A         E
Nem sempre você tem chegada.
E              A         E         B
Entregue seu caminho a Deus
E              A         E
Entregue seu caminho a Deus
B              A         E         A         E         A
Laialalalalalalalah tirurirurirurirurah"""),
]

# ============================ BATISMO — 2027-01-10 ============================

bat_entrada = [
m("entrada", "O Espírito do Senhor Repousa Sobre Mim", "Pe. José Weber", "D",
  "https://www.youtube.com/watch?v=_PNrgEpowf0", FONTE_GOIANIA, PDF_BATISMO,
"""Tom: D

[Refrão]
D              Bm
O Espírito do Senhor
G              Em
Repousa sobre mim
A              F#m
O Espírito do Senhor
A7             D
Me escolheu, me enviou.

[Estrofe 1]
D              G         A7        D
Para dilatar o seu Reino entre as nações,
Bm             Em        A7        D
Para anunciar a Boa-Nova a seus pobres,
D7             G         Em        F#m
Para proclamar a alegria e a paz:
Bm             Em        A7        D
Exulto de alegria em Deus meu Salvador.

[Refrão]
D              Bm
O Espírito do Senhor
G              Em
Repousa sobre mim
A              F#m
O Espírito do Senhor
A7             D
Me escolheu, me enviou.

[Estrofe 2]
D              G         A7        D
Para dilatar o seu reino entre as nações,
Bm             Em        A7        D
Consolar os corações esmagados pela dor;
D7             G         Em        F#m
Para proclamar sua graça e salvação
Bm             Em        A7        D
E acolher quem sofre e chora sem apoio, sem consolo.

[Refrão]
D              Bm
O Espírito do Senhor
G              Em
Repousa sobre mim
A              F#m
O Espírito do Senhor
A7             D
Me escolheu, me enviou.

[Estrofe 3]
D              G         A7        D
Para dilatar o seu Reino entre as nações,
Bm             Em        A7        D
Para anunciar libertação e salvação;
D7             G         Em        F#m
Para anunciar seu amor e seu perdão,
Bm             Em        A7        D
E para celebrar sua glória entre os povos.

[Refrão]
D              Bm
O Espírito do Senhor
G              Em
Repousa sobre mim
A              F#m
O Espírito do Senhor
A7             D
Me escolheu, me enviou."""),

m("entrada", "Banhados em Cristo", "Ione Buyst (letra) — arranjo: José Acácio Santana", "D",
  "https://www.youtube.com/watch?v=LhRl0bDnaWM", "Músicas para Missa",
  "https://local.musicasparamissa.com.br/musica/banhados-em-cristo/",
"""Tom: D
[Intro] D  F#m  G  D

D              G         D
Banhados em Cristo,
Bm             A7        D
Somos uma nova criatura.
Bm             F#m       G         D
As coisas antigas já se passaram,
Bm             A7        D
Somos nascidos de novo.

D              G         D         G         D         A         D
Aleluia, aleluia, aleluia.

D              G         D
Banhados em Cristo,
Bm             A7        D
Somos uma nova criatura.
Bm             F#m       G         D
As coisas antigas já se passaram,
Bm             A7        D
Somos nascidos de novo."""),

m("entrada", "Jesus Se Dirigiu para as Águas do Jordão", "Fr. José Moacyr Cadenassi (letra) / Pe. Ney Brasil (música)", "E",
  "https://www.youtube.com/watch?v=y7sPSK1DdRo", "Cifra Club",
  "https://www.cifraclub.com.br/catolicas/jesus-se-dirigiu-para-as-aguas-do-jordao/imprimir.html",
"""Tom: E

[Refrão]
E              F#m       B         C#m
Jesus se dirigiu para as águas do Jordão
A              C#m       F#m       C#m
A justiça é proclamada em seu batismo por João!
A              C#m       F#m       C#m
A justiça é proclamada em seu batismo por João!

[Primeira Parte]
E              F#m       C#m
O Senhor fez o céu e a terra
E              G#m       A         B
Seu poder no amor se encerra!

[Segunda Parte]
E              F#m       C#m
O Senhor reconhece o seu Filho
E              G#m       A         B
Alegrando as nações com seu brilho!

[Terceira Parte]
E              F#m       C#m
O Senhor é fiel a seu povo
E              G#m       A         B
Seu amor nos abriu mundo novo!

[Quarta Parte]
E              F#m       C#m
O Senhor o seu povo recria
E              G#m       A         B
Pelas águas lhe traz alegria!"""),
]

bat_oferendas = [
m("oferendas", "Sabes, Senhor", "Caminho de Fé", "D",
  "https://www.youtube.com/watch?v=E2LspKoSLhU", "Cifra Club",
  "https://www.cifraclub.com.br/caminho-de-fe/ofertorio-sabes-senhor/",
"""Tom: D

D              Em
Sabes, senhor
A7             D         A7
O que temos é tão pouco pra dar
D              G         A7
Mas esse pouco, nós queremos
D
Com os irmãos compartilhar
G              Em        A7        F#m
Queremos nesta hora, diante dos irmãos
B7             Em        A7        D         A7
Comprometer a vida, buscando a união

D              Em
Sabes, senhor
A              D         A7
O que temos é tão pouco pra dar
D              G         A7
Mas esse pouco, nós queremos
D
Com os irmãos compartilhar
G              Em        A7        F#m
Sabemos que é difícil, os bens compartilhar
Bm             Em        A7        D         A7
Mas com a tua graça, senhor, queremos dar

D              Em
Sabes, senhor
A7             D         A7
O que temos é tão pouco pra dar
D              G         A7
Mas esse pouco, nós queremos
D
Com os irmãos compartilhar
G              Em        A7        F#m
Olhando o teu exemplo, senhor, vamos seguir
Bm             Em        A7        D         A7
Fazendo o bem a todos, sem nada exigir

D              Em
Sabes, senhor
A7             D
O que temos é tão pouco pra dar
D              G         A7
Mas esse pouco, nós queremos
D
Com os irmãos compartilhar"""),

m("oferendas", "De Mãos Estendidas", "Coral Palestrina", "Dm",
  "https://www.youtube.com/watch?v=wwgrRppuuP0", "Universo Litúrgico",
  "https://www.universoliturgico.com.br/2010/10/de-maos-estendidas-liturgicas.html",
"""Tom: Dm
Forma de execução: Dm com capotraste na 1ª casa (soa Ebm)

[Refrão]
D7             Gm        A7        Dm        Gm        A7        Dm        D7
De mãos estendidas, ofertamos o que de graça recebemos
D7             Gm        A7        Dm        Gm        A7        Dm        D7
De mãos estendidas, ofertamos o que de graça recebemos

[Estrofe 1]
D7             Gm        C         F
A natureza tão bela, que é louvor, que é serviço
Bb             Gm        A7        Dm
O sol que ilumina as trevas, transformando-as em luz
D7             Gm        C         F
O dia que nos traz o pão e a noite que nos dá repouso
Bb             Gm        A         Dm
Ofertemos ao Senhor o louvor da criação

[Estrofe 2]
D7             Gm        C         F
Nossa vida toda inteira ofertamos ao Senhor
Bb             Gm        A         Dm
Como prova de amizade, como prova de amor
D7             Gm        C         F
Com o vinho e com o pão ofertemos ao Senhor
Bb             Gm        A         Dm
Nossa vida toda inteira, o louvor da criação"""),

m("oferendas", "A Mesa Santa", "Pe. Almir G. dos Reis (letra) / Fr. Valtair Francisco da Silva (música)", "A",
  "https://www.youtube.com/watch?v=uHYB5oQTco8", FONTE_GOIANIA, PDF_16DTC,
"""Tom: A
[Intro] D  E  F#m  C#m  D  E7  A

A              F#m       C#m       D         E         A
A mesa santa que preparamos, mãos que se elevam a ti, ó Senhor.
A              F#m       C#m       D         E         A
O pão e o vinho, frutos da terra, duro trabalho, carinho e amor:
A              F#m       C#m       D         E         A
Ô, ô, ô, recebe, Senhor!
A              F#m       C#m       D         E         A
Ô, ô, ô..., recebe, Senhor!

A              F#m       C#m       D         E         A
Flores, espinhos, dor e alegria, pais, mães e filhos diante do altar.
A              F#m       C#m       D         E         A
A nossa oferta em nova festa, a nossa dor vem, Senhor, transformar!
A              F#m       C#m       D         E         A
Ô, ô, ô, recebe, Senhor!
A              F#m       C#m       D         E         A
Ô, ô, ô..., recebe, Senhor!

A              F#m       C#m       D         E         A
A vida nova, nova família, que celebramos, aqui tem lugar.
A              F#m       C#m       D         E         A
Tua bondade vem com fartura; é só saber reunir, partilhar.
A              F#m       C#m       D         E         A
Ô, ô, ô, recebe, Senhor!
A              F#m       C#m       D         E         A
Ô, ô, ô..., recebe, Senhor!

A              F#m       C#m       D         E         A
E nós, unidos, participamos da construção de um mundo melhor,
A              F#m       C#m       D         E         A
Com os dons colhidos que apresentamos bendito seja Deus Pai criador.
A              F#m       C#m       D         E         A
Ô, ô, ô, recebe, Senhor!
A              F#m       C#m       D         E         A
Ô, ô, ô..., recebe, Senhor!"""),
]

bat_comunhao = [
m("comunhao", "Nas Águas do Jordão", "Série Povo de Deus", "Gm",
  "https://www.youtube.com/watch?v=je5oVLkb18M", FONTE_GOIANIA, PDF_BATISMO,
"""Tom: Gm

[Refrão]
Gm             D7        Gm
Nas águas do Jordão mergulhados
D              Cm        D7        Gm
Fomos batizados no Espírito Santo!

[Estrofe 1]
Gm             F         Gm
Filhos de Deus, tributai ao Senhor,
D7             Cm        Gm
Tributai-lhe a glória e o poder!
Gm             F         Gm
Dai-lhe a glória devida ao seu nome;
D7             Cm        Gm
Adorai-o com santo ornamento!

[Refrão]
Gm             D7        Gm
Nas águas do Jordão mergulhados
D              Cm        D7        Gm
Fomos batizados no Espírito Santo!

[Estrofe 2]
Gm             F         Gm
Eis a voz do Senhor sobre as águas!
D7             Cm        Gm
Eis a voz do Senhor com poder!
Gm             F         Gm
Eis a voz do Senhor majestosa.
D7             Cm        Gm
Sua voz no trovão reboando.

[Refrão]
Gm             D7        Gm
Nas águas do Jordão mergulhados
D              Cm        D7        Gm
Fomos batizados no Espírito Santo!

[Estrofe 3]
Gm             F         Gm
Voz de Deus que contorce os carvalhos.
D7             Cm        Gm
No seu templo os fiéis bradam: "Glória!"
Gm             F         Gm
É o Senhor que domina os dilúvios,
D7             Cm        Gm
O Senhor reinará para sempre!

[Refrão]
Gm             D7        Gm
Nas águas do Jordão mergulhados
D              Cm        D7        Gm
Fomos batizados no Espírito Santo!"""),

m("comunhao", "Eu Sou o Pão Vivo Descido do Céu", "Carlos Silva", "F",
  "https://www.youtube.com/watch?v=fT-qf_Z2h6c", FONTE_GOIANIA, PDF_16DTC,
"""Tom: F

[Refrão]
F              Dm        Bb        C         F
Eu sou o Pão vivo descido do Céu;
C              Dm        Gm        C         Bb        C7        F
Quem dele comer viverá eternamente:
Tomai e comei.

[Estrofe 1]
F              C         Dm
O Pão de Deus é o que desceu do Céu,
Bb             Dm        F         C
Para dar a vida ao mundo.

[Refrão]
F              Dm        Bb        C         F
Eu sou o Pão vivo descido do Céu;
C              Dm        Gm        C         Bb        C7        F
Quem dele comer viverá eternamente:
Tomai e comei.

[Estrofe 2]
F              C         Dm
Isto é o meu corpo entregue por vós.
Bb             Dm        F         C
Este é o cálice da Nova Aliança.

[Refrão]
F              Dm        Bb        C         F
Eu sou o Pão vivo descido do Céu;
C              Dm        Gm        C         Bb        C7        F
Quem dele comer viverá eternamente:
Tomai e comei.

[Estrofe 3]
F              C         Dm
Se não comerdes a carne do Filho do Homem,
Bb             Dm        F         C
Não tereis a vida em vós.

[Refrão]
F              Dm        Bb        C         F
Eu sou o Pão vivo descido do Céu;
C              Dm        Gm        C         Bb        C7        F
Quem dele comer viverá eternamente:
Tomai e comei.

[Estrofe 4]
F              C         Dm
A minha carne é verdadeira comida,
Bb             Dm        F         C
O meu sangue é verdadeira bebida.

[Refrão]
F              Dm        Bb        C         F
Eu sou o Pão vivo descido do Céu;
C              Dm        Gm        C         Bb        C7        F
Quem dele comer viverá eternamente:
Tomai e comei.

[Estrofe 5]
F              C         Dm
Quem come a minha carne e bebe o meu sangue,
Bb             Dm        F         C
Permanece em Mim e Eu nele.

[Refrão]
F              Dm        Bb        C         F
Eu sou o Pão vivo descido do Céu;
C              Dm        Gm        C         Bb        C7        F
Quem dele comer viverá eternamente:
Tomai e comei.

[Estrofe 6]
F              C         Dm
Meu Pai é quem vos dá o Pão do Céu.
Bb             Dm        F         C
Só eu posso dar a vida ao mundo.

[Refrão]
F              Dm        Bb        C         F
Eu sou o Pão vivo descido do Céu;
C              Dm        Gm        C         Bb        C7        F
Quem dele comer viverá eternamente:
Tomai e comei."""),

m("comunhao", "Vem Comigo à Minha Mesa", "J. Thomaz Filho (letra) / Ir. Míria T. Kolling (música)", "F",
  "https://www.youtube.com/watch?v=QXtW6jmIi8A", "Músicas para Missa",
  "https://musicasparamissa.com.br/musica/vem-comigo-a-minha-mesa/",
"""Tom: F

F              C7        F
1 - Vem comigo à minha mesa,
D7             Gm
Vem nutrir toda esperança
Bbm            F         Dm
Dar as mãos é descobrir
G7             C7
Que o meu Pai tudo anima e não cansa!
Am             Dm7       Gm
Sim, eu vou, Senhor da vida
C7             F
Vou juntar-me aos meus irmãos!
Aº             D7        Gm        Bbm
Vai florir um mundo novo
F              C7        F         C
Semeado por tuas mãos!

F              C7        F
2 - Vem comigo à minha mesa,
D7             Gm
Vem provar toda a alegria
Bbm            F
De manter a vigilância
Dm             G7        C7
Há surpresa que a vida nos cria!
Am             Dm7       Gm
Sim, eu vou, Senhor da vida
C7             F
Vou juntar-me aos meus irmãos!
Aº             D7        Gm        Bbm
Vai florir um mundo novo
F              C7        F         C
Semeado por tuas mãos!

F              C7        F
3 - Vem comigo à minha mesa,
D7             Gm
Sustentar a persistência
Bbm            F         Dm
Pois não basta dizer sim
G7             C7
E depois não tirar consequência.
Am             Dm7       Gm
Sim, eu vou, Senhor da vida
C7             F
Vou juntar-me aos meus irmãos!
Aº             D7        Gm        Bbm
Vai florir um mundo novo
F              C7        F         C
Semeado por tuas mãos!

F              C7        F
4 - Vem comigo à minha mesa,
D7             Gm
Vem, aprende a ser pequeno
Bbm            F         Dm
Que o meu Reino é de quem serve,
G7             C7
Mãos à obra! Que fértil terreno!
Am             Dm7       Gm
Sim, eu vou, Senhor da vida
C7             F
Vou juntar-me aos meus irmãos!
Aº             D7        Gm        Bbm
Vai florir um mundo novo
F              C7        F         C
Semeado por tuas mãos!

F              C7        F
5 - Vem comigo à minha mesa,
D7             Gm
Vem buscar força e coragem
Bbm            F         Dm
E acolher e perdoar que o
G7             C7
Meu Pai sabe ouvir tal linguagem!
Am             Dm7       Gm
Sim, eu vou, Senhor da vida
C7             F
Vou juntar-me aos meus irmãos!
Aº             D7        Gm        Bbm
Vai florir um mundo novo
F              C7        F         C
Semeado por tuas mãos!"""),
]

bat_pos = [
m("pos-comunhao", "Olhem para o Senhor", "Frei Telles Ramon", "Em",
  "https://www.youtube.com/watch?v=V8GSR9hYukM", FONTE_GOIANIA, PDF_BATISMO,
"""Tom: Em

Em             D#º       Em        Am        D7
Olhem para o Senhor,
G              C         B7
E ficarão felizes!
E7             Am        D#º       Em
Feliz quem prova sua bondade e seu amor,
Am             B7        Em
Sua bondade e seu amor!"""),

m("pos-comunhao", "Salmo 102 (103) – O Senhor É Indulgente e Favorável", "Marcela Buback", "C",
  "https://www.youtube.com/watch?v=LNtLXZ64f7w", "Cantemos a Missa",
  "https://www.cantemosamissa.com/musica/2008-salmo-102-103-o-senhor-e-indulgente-e-favoravel-pocket-terco-marcela-buback",
"""Tom: C
[Intro] C  F  Gm  C  Am / Dm  Gm  C

[Refrão]
F              Gm        C         F         C
O Senhor é indulgente e favorável
F              Gm        C         F
O Senhor é indulgente e favorável.

[Estrofe 1]
Am             Dm
Bendize, ó minha alma, ao Senhor,
Gm             C
E todo o meu ser, seu santo nome!
Am             Dm
Bendize, ó minha alma, ao Senhor,
Gm             C
Não te esqueças de nenhum de seus favores!

[Refrão]
F              Gm        C         F         C
O Senhor é indulgente e favorável

[Estrofe 2]
Am             Dm
Pois Ele te perdoa toda culpa,
Gm             C
E cura toda a tua enfermidade;
Am             Dm
Da sepultura Ele salva a tua vida
Gm             C
E te cerca de ternura e compaixão.

[Refrão]
F              Gm        C         F         C
O Senhor é indulgente e favorável

[Estrofe 3]
Am             Dm
Não fica sempre repetindo as suas queixas
Gm             C
Nem guarda eternamente o seu rancor
Am             Dm
Não nos trata como exigem nossas faltas
Gm             C
Nem nos pune em proporções às nossas culpas.

[Refrão]
F              Gm        C         F         C
O Senhor é indulgente e favorável

[Estrofe 4]
Am             Dm
Quanto os céus por sobre a terra se elevam,
Gm             C
Tanto é grande o seu amor aos que o temem
Am             Dm
Quanto dista o nascente do poente
Gm             C
Tanto afasta para longe nossos crimes.

[Refrão]
F              Gm        C         F         C
O Senhor é indulgente e favorável
F              Gm        C         F
O Senhor é indulgente e favorável."""),

m("pos-comunhao", "Cantai ao Senhor um Cântico Novo", "Pe. Jonas Abib", "Gm",
  "https://www.youtube.com/watch?v=R1_smH9qX7o", "Cantemos a Missa",
  "https://cantemosamissa.com/musica/1560-cantai-ao-senhor-um-cantico-novo-pe-jonas-abib",
"""Tom: Gm
[Intro] Gm  Dm  A7  Dm

[Estrofe 1]
Dm             A7
Cantai ao Senhor um cântico novo
Dm
Cantai ao Senhor um cântico novo
D7             Gm
Cantai ao Senhor um cântico novo
Dm             A7        Dm
Cantai ao Senhor! Cantai ao Senhor!

[Estrofe 2]
Dm             A7
Porque Ele fez, Ele faz maravilhas
Dm
Porque Ele fez, Ele faz maravilhas
D7             Gm
Porque Ele fez, Ele faz maravilhas
Dm             A7        Dm
Cantai ao Senhor! Cantai ao Senhor!

[Solo] Gm  Dm  A7  Dm

[Estrofe 3]
Dm             A7
É Ele quem dá o Espírito Santo!
Dm
É Ele quem dá o Espírito Santo!
D7             Gm
É Ele quem dá o Espírito Santo!
Dm             A7        Dm
Cantai ao Senhor! Cantai ao Senhor!

[Estrofe 4]
Dm             A7
Jesus é o Senhor! Amém Aleluia!
Dm
Jesus é o Senhor! Amém Aleluia!
D7             Gm
Jesus é o Senhor! Amém Aleluia!
Dm             A7        Dm
Cantai ao Senhor! Cantai ao Senhor!

[Solo] Gm  Dm  A7  Dm

[Estrofe 5]
Dm             A7
Louvai o Senhor! Amém Aleluia!
Dm
Louvai o Senhor! Amém Aleluia!
D7             Gm
Louvai o Senhor! Amém Aleluia!
Dm             A7        Dm
Louvai o Senhor! Louvai o Senhor!
Dm             A7        Dm        A7        Dm
Louvai o Senhor! Louvai o Senhor!"""),
]

bat_final = [
m("final", "Quando Jesus Passar", "Pe. Zezinho", "D",
  "https://www.youtube.com/watch?v=IKt4cNZ_Yl4", "Cifra Club",
  "https://www.cifraclub.com.br/padre-zezinho/quando-jesus-passar/",
"""Tom: D

D              A         A7        D
Quando Jesus passar, quando Jesus passar,
D7             G         Gm        D         A7        D
Quando Jesus passar, eu quero estar no meu lugar.
D              A7        D         A7        D
No meu telônio ou jogando a rede, sob a figueira ou a caminhar,
D              A7        D         D7        Em        A7        D
Buscando água pra minha sede. Querendo ver meu Senhor passar.

D              A         A7        D
Quando Jesus passar, quando Jesus passar,
D7             G         Gm        D         A7        D
Quando Jesus passar, eu quero estar no meu lugar.
D              A7        D         A7        D
No meu trabalho e na minha casa, no meu estudo e no meu lazer,
A7             D         D7        Em        A7        D
No compromisso e no meu descanso, no meu direito e no meu dever.

D              A         A7        D
Quando Jesus passar, quando Jesus passar,
D7             G         Gm        D         A7        D
Quando Jesus passar, eu quero estar no meu lugar.
D              A7        D         A7        D
Nos meus projetos olhando em frente, no meu sucesso e na decepção
A7             D         D7        Em        A7        D
No sofrimento que fere a gente, sonhando o sonho de um mundo irmão.

D              A         A7        D
Quando Jesus passar, quando Jesus passar,
D7             G         Gm        D         A7        D
Quando Jesus passar, eu quero estar no meu lugar.
D              A7        D         A7        D
Com meus amigos, com minha gente, com quem da vida já se cansou.
A7             D         D7        Em        A7        D
A semear e a espalhar sementes, na terra onde meu Deus andou."""),

m("final", "Vem, Vem Louvar", "Arlene Hosea / Karter / Pe. Joãozinho, scj", "C",
  "", "Cantemos a Missa",
  "https://www.cantemosamissa.com/musica/1579-vem-vem-louvar",
"""Tom: C

[Refrão]
C              G         F         G         C
Vem, vem louvar, encher esse lugar de glória,
F              G         C         F         G
Encher esse lugar de glória, com a glória do Senhor
C              G         F         G         C
Vem, vem louvar, encher esse lugar de glória,
F              G         C         F         G         C         F         G
Encher esse lugar de glória, com a glória do Senhor

[Estrofe 1]
C              C7        F
Quando Deus envia o seu Espírito
Fm             G         C         F         G
Nos conduz à fé e nos faz cantar o seu louvor.
C              C7        F
Seu amor em cada coração.
Fm             G         C         F         G         C
Nos garante a paz e nos faz cantar o seu louvor.
F              G
(Cante forte ao Senhor)

[Refrão]
C              G         F         G         C
Vem, vem louvar, encher esse lugar de glória,
F              G         C         F         G
Encher esse lugar de glória, com a glória do Senhor
C              G         F         G         C
Vem, vem louvar, encher esse lugar de glória,
F              G         C         F         G         C         F         G
Encher esse lugar de glória, com a glória do Senhor

[Estrofe 2]
C              C7        F
É tão bom estar neste lugar
Fm             G         C         F         G
De alegria e paz que nos faz cantar o seu louvor.
C              C7        F
Eu também sou templo do Senhor
Fm             G         C         F         G         C
E o meu coração vai cantar pra sempre o seu louvor.
F              G
(Cante a glória do Senhor)

[Refrão]
C              G         F         G         C
Vem, vem louvar, encher esse lugar de glória,
F              G         C         F         G
Encher esse lugar de glória, com a glória do Senhor
C              G         F         G         C
Vem, vem louvar, encher esse lugar de glória,
F              G         C         F         G         C         F         G
Encher esse lugar de glória, com a glória do Senhor"""),

m("final", "Irmão Sol com Irmã Luz", "Waldeci Farias", "Em",
  "https://www.youtube.com/watch?v=Cl2HGMpRWRQ", "Cifra Club",
  "https://www.cifraclub.com.br/waldeci-farias/irmao-sol/imprimir.html",
"""Tom: Em

Em             C         Am        B7
Irmão sol com irmã luz, trazendo o dia pela mão
Em             C         Am        B7        E         C#m       F#m       B7
Irmão céu de intenso azul a invadir o coração, Aleluia!

[Refrão]
E              A         E         A
Irmãos, minhas irmãs, vamos cantar nesta manhã
E              F#m       B7        E         C#m       F#m       B7
Pois, renasceu mais uma vez, a criação das mãos de Deus
E              A         E         A         E         C#m
Irmãos, minhas irmãs, vamos cantar, aleluia, aleluia
F#m            B7        E         Am        B7
Alelu......uu...uia!

Em             C         Am        B7
Minha irmã, terra que ao pé dá segurança de chegar
Em             C         Am        B7        E         C#m
Minha irmã, planta que está suavemente a respirar, aleluia!

F#m            B7
[Refrão]
E              A         E         A
Irmãos, minhas irmãs, vamos cantar nesta manhã
E              F#m       B7        E         C#m       F#m       B7
Pois, renasceu mais uma vez, a criação das mãos de Deus
E              A         E         A         E         C#m
Irmãos, minhas irmãs, vamos cantar, aleluia, aleluia
F#m            B7        E         Am        B7
Alelu......uu...uia!

Em             C         Am        B7
Irmã flor que mal se abriu fala do amor que não tem fim
Em             C         Am        B7        E         C#m
Água irmã que nos refaz e sai do chão cantando assim: Aleluia!

F#m            B7
[Refrão]
E              A         E         A
Irmãos, minhas irmãs, vamos cantar nesta manhã
E              F#m       B7        E         C#m       F#m       B7
Pois, renasceu mais uma vez, a criação das mãos de Deus
E              A         E         A         E         C#m
Irmãos, minhas irmãs, vamos cantar, aleluia, aleluia
F#m            B7        E         Am        B7
Alelu......uu...uia!

Em             C         Am        B7
Passarinhos, meus irmãos, com mil canções a ir e vir
Em             C         Am        B7        E
Homens, todos, meus irmãos, que nossa voz se faça ouvir: Aleluia

C#m            F#m       B7
[Refrão]
E              A         E         A
Irmãos, minhas irmãs, vamos cantar nesta manhã
E              F#m       B7        E         C#m       F#m       B7
Pois, renasceu mais uma vez, a criação das mãos de Deus
E              A         E         A         E         C#m
Irmãos, minhas irmãs, vamos cantar, aleluia, aleluia
F#m            B7        E         Am        B7
Alelu......uu...uia!"""),
]

# ============================ LEITURAS (verbatim da API) ============================

def norm_ref(ref):
    import re
    ref = re.sub(r",\s+", ",", ref)
    ref = re.sub(r"\s*\([^)]*\)\s*$", "", ref)  # tira "(Jesus batizado por João)" / "(R. 11b)"
    return ref

def norm_titulo(t):
    t = t.replace(" ✠ ", " ")
    t = t.replace("Leitura do Livro do Profeta Isaías", "Leitura do livro do profeta Isaías")
    t = t.replace("Leitura da Carta de São Paulo aos Efésios", "Leitura da carta de São Paulo aos Efésios")
    return t

def leituras_completas(api_path):
    api = json.load(open(api_path))
    l = api["leituras"]
    pl, sl, sl2, ev = l["primeiraLeitura"][0], l["salmo"][0], l["segundaLeitura"][0], l["evangelho"][0]
    return {
        "primeira_leitura": {
            "referencia": norm_ref(pl["referencia"]),
            "titulo": norm_titulo(pl["titulo"]),
            "texto": pl["texto"],
        },
        "salmo": {
            "referencia": norm_ref(sl["referencia"]),
            "refrao": sl["refrao"],
            "texto": sl["texto"].replace("— ", "– "),
        },
        "segunda_leitura": {
            "referencia": norm_ref(sl2["referencia"]),
            "titulo": norm_titulo(sl2["titulo"]),
            "texto": sl2["texto"],
        },
        "evangelho": {
            "referencia": norm_ref(ev["referencia"]),
            "titulo": norm_titulo(ev["titulo"]),
            "texto": ev["texto"],
        },
    }

def montar(data, titulo, cor, resumo, api_path, variaveis):
    lc = leituras_completas(api_path)
    musicas = (variaveis["entrada"] + [fixos["ato-penitencial"], fixos["gloria"]]
               + variaveis["oferendas"] + [fixos["santo"]]
               + variaveis["comunhao"] + variaveis["pos"] + [fixos["cordeiro"]]
               + variaveis["final"])
    return {
        "data": data,
        "titulo": titulo,
        "cor": cor,
        "horario": "19:00",
        "leituras": resumo,
        "leituras_completas": lc,
        "musicas": musicas,
    }

epi = montar(
    "2027-01-03", "Epifania do Senhor", "Branco",
    "1ª Leitura: Is 60,1-6 · Salmo: Sl 71 — refrão: As nações de toda a terra hão de adorar-vos, ó Senhor! · 2ª Leitura: Ef 3,2-3a.5-6 · Evangelho: Mt 2,1-12",
    os.path.join(BASE, "repertorio-2027", "_api", "2027-01-03.json"),
    {"entrada": epi_entrada, "oferendas": epi_oferendas, "comunhao": epi_comunhao,
     "pos": epi_pos, "final": epi_final},
)

bat = montar(
    "2027-01-10", "Batismo do Senhor", "Branco",
    "1ª Leitura: Is 42,1-4.6-7 · Salmo: Sl 28 — refrão: Que o Senhor abençoe, com a paz, o seu povo! · 2ª Leitura: At 10,34-38 · Evangelho: Mc 1,7-11",
    os.path.join(BASE, "repertorio-2027", "_api", "2027-01-10.json"),
    {"entrada": bat_entrada, "oferendas": bat_oferendas, "comunhao": bat_comunhao,
     "pos": bat_pos, "final": bat_final},
)

for nome, doc in (("2027-01-03.json", epi), ("2027-01-10.json", bat)):
    path = os.path.join(OUT, nome)
    with open(path, "w", encoding="utf-8") as f:
        json.dump(doc, f, ensure_ascii=False, indent=2)
        f.write("\n")
    print("escrito:", path)

# ============================ VALIDAÇÃO ============================
import collections
for nome in ("2027-01-03.json", "2027-01-10.json"):
    d = json.load(open(os.path.join(OUT, nome)))
    assert d["horario"] == "19:00"
    assert len(d["musicas"]) == 19, (nome, len(d["musicas"]))
    c = collections.Counter(x["momento"] for x in d["musicas"])
    assert c == {"entrada": 3, "ato-penitencial": 1, "gloria": 1, "oferendas": 3,
                 "santo": 1, "comunhao": 3, "pos-comunhao": 3, "cordeiro": 1, "final": 3}, (nome, c)
    titulos = [x["titulo"].lower() for x in d["musicas"]]
    assert len(set(titulos)) == 19, ("repetição em", nome)
    for x in d["musicas"]:
        assert set(x) == {"momento", "titulo", "autor", "tom", "youtube", "fonte", "fonte_url", "conteudo"}, x
        assert x["conteudo"].startswith("Tom: "), (nome, x["titulo"])
        assert x["fonte"] and x["fonte_url"], (nome, x["titulo"])
    sem_yt = [x["titulo"] for x in d["musicas"] if not x["youtube"]]
    print(nome, "OK — 19 músicas, sem repetição, sem YouTube:", sem_yt)
    # fixos verbatim?
    for chave in ("ato-penitencial", "gloria", "santo", "cordeiro"):
        got = next(x for x in d["musicas"] if x["momento"] == chave)
        assert got == fixos[chave], ("fixo divergente", nome, chave)
    print(nome, "fixos verbatim OK")
print("TUDO OK")
