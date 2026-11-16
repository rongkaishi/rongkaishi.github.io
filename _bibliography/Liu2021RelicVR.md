---
kind: cv_publication
id: Liu2021RelicVR
category: other
year: 2021
include: false
sets:
  - game
  - novel_game
title: "RelicVR: A Virtual Reality Game for Active Exploration of Archaeological Relics"
authors:
  - Yilin Liu
  - Yiming Lin
  - Rongkai Shi
  - Yiming Luo
  - Hai-Ning Liang
venue: chi-play-ea
scholar_date: 2021/10/15
publisher_url: https://dl.acm.org/doi/abs/10.1145/3450337.3483507
doi: 10.1145/3450337.3483507
website_selected: false
website_thumbnail: Liu2021RelicVR.jpg
website_pdf: Liu2021RelicVR.pdf
---

## English

`$= await dv.view("Publications/Views/bibtex-citation")` 

## Chinese

`$= await dv.view("Publications/Views/bibtex-citation")` 

## BibTex

```bibtex
@inproceedings{Liu2021RelicVR,
author = {Liu, Yilin and Lin, Yiming and Shi, Rongkai and Luo, Yiming and Liang, Hai-Ning},
title = {RelicVR: A Virtual Reality Game for Active Exploration of Archaeological Relics},
year = {2021},
isbn = {9781450383561},
publisher = {Association for Computing Machinery},
address = {New York, NY, USA},
url = {https://doi.org/10.1145/3450337.3483507},
doi = {10.1145/3450337.3483507},
abstract = {Digitalization is changing how people visit museums and explore the artifacts they house. Museums, as important educational venues outside classrooms, need to actively explore the application of digital interactive media, including games that can balance entertainment and knowledge acquisition. In this paper, we introduce RelicVR, a virtual reality (VR) game that encourages players to discover artifacts through physical interaction in a game-based approach. Players need to unearth artifacts hidden in a clod enclosure by using available tools and physical movements. The game relies on the dynamic voxel deformation technique to allow players to chip away earth covering the artifacts. We added uncertainty in the exploration process to bring it closer to how archaeological discovery happens in real life. Players do not know the shape or features of the hidden artifact and have to take away the earth gradually but strategically without hitting the artifact itself. From playtesting sessions with eight participants, we found that the uncertainty elements are conducive to their engagement and exploration experience. Overall, RelicVR is an innovative game that can improve players’ learning motivation and outcomes of ancient artifacts.},
booktitle = {Extended Abstracts of the 2021 Annual Symposium on Computer-Human Interaction in Play},
pages = {326–332},
numpages = {7},
keywords = {Archaeology, Exercising, Games, Uncertainty, Virtual Reality},
location = {Virtual Event, Austria},
series = {CHI PLAY '21}
}

```


## Maintenance notes

`$= await dv.view("Publications/Views/bibtex-citation")` `$= await dv.view("Publications/Views/venue-ranking", { venue: dv.current().venue_id ?? dv.current().venue })`
