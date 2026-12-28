# notas-verdes-repo

Repositorio raíz de los ramos que dicto. Cada ramo vive en sus propios
repositorios, agregados aquí como submódulos. El tooling compartido (compilar
presentaciones) vive aquí.

## Clonar

```bash
git clone --recurse-submodules git@github.com:Awerito/notas-verdes-repo.git
```

## Agregar un ramo

Carpeta en este repo: nombre completo del ramo. Los repos en GitHub siguen la
convención existente: `<nombre-completo>-apuntes` y `<sigla>-ejemplos`.

```bash
git submodule add git@github.com:Awerito/<nombre-completo>-apuntes.git <nombre-completo>/apuntes
git submodule add git@github.com:Awerito/<sigla>-ejemplos.git          <nombre-completo>/ejercicios
```

## Compilar presentaciones

Dependencias (Arch / CachyOS):

```bash
sudo pacman -S pandoc texlive-basic texlive-fontsrecommended texlive-latexextra texlive-langspanish texlive-binextra texlive-xetex
```

Una clase (actualiza `date:` a hoy y compila):

```bash
scripts/build_class.sh programacion/apuntes/11-punteros
```

Todas las clases de un ramo (mantiene cada `date:`):

```bash
scripts/build_pdfs.sh programacion/apuntes
```

Cada ramo tiene su color en `scripts/colores/<carpeta-del-ramo>.tex`. Un ramo
nuevo necesita su archivo de color o la compilación falla.

`PANDOC_COMMAND` y `PDF_ENGINE` reemplazan los valores por defecto (`pandoc`,
`xelatex`).
