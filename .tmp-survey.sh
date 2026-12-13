#!/bin/sh
for d in \
  /home/iguo/repos/quanttide/domains/quanttide-docs/apps/qtcloud-docs \
  /home/iguo/repos/quanttide/domains/quanttide-agent/data/profile \
  /home/iguo/repos/quanttide/domains/quanttide-asset/apps/qtcloud-asset \
  /home/iguo/repos/quanttide/domains/quanttide-asset/docs/handbook \
  /home/iguo/repos/quanttide/domains/quanttide-strategy/apps/qtadmin \
  /home/iguo/repos/quanttide/domains/quanttide-course/data/brochure \
  /home/iguo/repos/quanttide/domains/quanttide-course/docs/bylaw \
  /home/iguo/repos/quanttide/domains/quanttide-course/docs/handbook \
  /home/iguo/repos/quanttide/domains/quanttide-connect/apps/qtcloud-connect \
  /home/iguo/repos/quanttide/domains/quanttide-meta/apps/qtcloud-meta \
  /home/iguo/repos/quanttide/domains/quanttide-meta/data/profile \
  /home/iguo/repos/quanttide/domains/quanttide-meta/data/report \
  /home/iguo/repos/quanttide/domains/quanttide-code/apps/qtcloud-code \
  /home/iguo/repos/quanttide/domains/quanttide-code/apps/qtcloud-meta \
  /home/iguo/repos/quanttide/domains/quanttide-code/data/intention \
  /home/iguo/repos/quanttide/defaults/quanttide-tech/apps/qtadmin \
  /home/iguo/repos/quanttide/defaults/quanttide-tech/apps/qtclass \
  /home/iguo/repos/quanttide/defaults/quanttide-tech/apps/qtcloud \
  /home/iguo/repos/quanttide/defaults/quanttide-tech/docs/essay \
  /home/iguo/repos/quanttide/defaults/quanttide-tech/docs/handbook \
  /home/iguo/repos/quanttide/defaults/quanttide-tech/docs/specification \
  /home/iguo/repos/quanttide/defaults/quanttide-founder/docs/bylaw \
  /home/iguo/repos/quanttide/defaults/quanttide-founder/docs/gallery \
  /home/iguo/repos/quanttide/defaults/quanttide-founder/docs/handbook \
  /home/iguo/repos/quanttide/adapters/quanttide-feishu/apps/qtadmin \
  /home/iguo/repos/quanttide/adapters/quanttide-feishu/apps/qtcloud-connect \
; do
  printf '== %s\n' "$d"
  git -C "$d" status -sb | head -1
  git -C "$d" remote get-url origin
done
