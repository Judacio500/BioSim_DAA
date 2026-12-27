# BioSim

An algorithmic epidemic simulator written in C. The program models a population as a graph of contacts across 19 cities, advances infections in discrete days, and exposes algorithms for analyzing the simulated population.

This is an academic data-structures and algorithms project, not a validated epidemiological model.

## Build

Requires a C compiler and Make. From the repository root:

```sh
make
./biosim
```

On Windows, use GCC and Make from an MSYS2 MinGW terminal. Run the executable from the repository root so it can find `Ciudades/*.txt` and `viruses.dat`.

The console menu is in Spanish. Select 1 to advance one simulated day, 2 for analysis, 3 to choose a city or sort criterion, and 4 to exit.

```sh
make smoke
```

The smoke test starts the program using the included city and virus fixtures, advances one day and exits. Simulation outcomes are randomized.

## Algorithms

- Graphs and hash tables represent cities, individuals and their contacts.
- Heap sort, quicksort and merge sort provide alternate ordering of the same population by selected criteria.
- Breadth-first search identifies connected infection clusters.
- Dijkstra's algorithm explores a risk-weighted path between individuals.
- A priority heap ranks candidates for simulated quarantine; recovery can release individuals.
- The interactive reports expose health-state and strain information.

## Source

| Path | Contents |
| --- | --- |
| [main.c](main.c) | Integrated simulation and console application |
| [libs/](libs/) | Graph, hash table, heap and list implementations |
| [funciones/](funciones/) | Development fragments organized by algorithm |
| [Ciudades/](Ciudades/) | Example population inputs |
| `viruses.dat` | Binary strain fixture used by the simulator |

The build uses the integrated `main.c` and the libraries. The files under `funciones/` are earlier implementation fragments, not separate compilation units.
