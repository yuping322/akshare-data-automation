#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Analyze patterns in stock_board_concept_info_ths/output.

Outputs:
- Coverage stats (concepts, dates)
- Per-concept date coverage and gaps
- Weekday distribution
- Report window length distribution
- Simple frequency tables for anomaly types (from report text)

Usage:
  python3 /Users/yuping/Downloads/ossdata/analyze_output_concepts.py \
    --output-dir /Users/yuping/Downloads/ossdata/stock_board_concept_info_ths/output
"""

from __future__ import annotations

import argparse
import collections
import datetime as dt
import os
import re
from pathlib import Path


REPORT_RE = re.compile(r"(.+)_([0-9]{8})_report\.txt$")
CHART_RE = re.compile(r"(.+)_([0-9]{8})_chart\.jpg$")
WINDOW_RE = re.compile(r"观察窗口:\s*(\d{4}-\d{2}-\d{2})\s*至\s*(\d{4}-\d{2}-\d{2})")
ANOMALY_RE = re.compile(r"异常类型:\s*(.+)$")


def parse_args() -> argparse.Namespace:
    p = argparse.ArgumentParser()
    p.add_argument("--output-dir", required=True, help="output/ directory")
    return p.parse_args()


def main() -> None:
    args = parse_args()
    out_dir = Path(args.output_dir)
    if not out_dir.exists():
        raise SystemExit(f"Not found: {out_dir}")

    report_files = []
    chart_files = []
    for f in out_dir.iterdir():
        if f.is_file():
            if REPORT_RE.match(f.name):
                report_files.append(f)
            elif CHART_RE.match(f.name):
                chart_files.append(f)

    # Parse concepts and dates
    concept_dates = collections.defaultdict(set)  # concept -> set[date]
    date_concepts = collections.defaultdict(set)  # date -> set[concept]
    for f in report_files:
        m = REPORT_RE.match(f.name)
        if not m:
            continue
        concept, date = m.groups()
        concept_dates[concept].add(date)
        date_concepts[date].add(concept)

    concepts = sorted(concept_dates)
    dates = sorted(date_concepts)

    print("== Coverage ==")
    print(f"reports: {len(report_files)}")
    print(f"charts:  {len(chart_files)}")
    print(f"concepts: {len(concepts)}")
    if dates:
        print(f"date range: {dates[0]} .. {dates[-1]} (unique dates: {len(dates)})")

    # Per-concept coverage stats
    coverage_counts = [len(concept_dates[c]) for c in concepts]
    if coverage_counts:
        print("\n== Per-concept date coverage ==")
        print(f"min/median/mean/max: {min(coverage_counts)} / "
              f"{median(coverage_counts)} / {mean(coverage_counts):.2f} / {max(coverage_counts)}")

    # Concepts with highest/lowest coverage
    top_coverage = sorted(concept_dates.items(), key=lambda x: len(x[1]), reverse=True)[:10]
    low_coverage = sorted(concept_dates.items(), key=lambda x: len(x[1]))[:10]
    print("\nTop 10 concepts by coverage (dates count):")
    for c, ds in top_coverage:
        print(f"  {c}\t{len(ds)}")
    print("\nBottom 10 concepts by coverage (dates count):")
    for c, ds in low_coverage:
        print(f"  {c}\t{len(ds)}")

    # Date-level coverage
    date_counts = [len(date_concepts[d]) for d in dates]
    if date_counts:
        print("\n== Per-date concept coverage ==")
        print(f"min/median/mean/max: {min(date_counts)} / "
              f"{median(date_counts)} / {mean(date_counts):.2f} / {max(date_counts)}")
        top_dates = sorted(date_concepts.items(), key=lambda x: len(x[1]), reverse=True)[:10]
        print("Top 10 dates by concept count:")
        for d, cs in top_dates:
            print(f"  {d}\t{len(cs)}")

    # Weekday distribution
    print("\n== Weekday distribution (unique dates) ==")
    weekday_counts = collections.Counter()
    for d in dates:
        dd = dt.datetime.strptime(d, "%Y%m%d").date()
        weekday_counts[dd.weekday()] += 1
    names = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"]
    for i in range(7):
        print(f"  {names[i]}: {weekday_counts.get(i,0)}")

    # Gaps per concept
    print("\n== Gaps per concept (missing dates inside coverage range) ==")
    date_index = {d: i for i, d in enumerate(dates)}
    gap_counts = []
    for c, ds in concept_dates.items():
        idxs = sorted(date_index[d] for d in ds)
        gaps = 0
        for a, b in zip(idxs, idxs[1:]):
            if b - a > 1:
                gaps += (b - a - 1)
        gap_counts.append(gaps)
    if gap_counts:
        print(f"min/median/mean/max: {min(gap_counts)} / "
              f"{median(gap_counts)} / {mean(gap_counts):.2f} / {max(gap_counts)}")

    # Report window length and anomaly types
    print("\n== Report window length & anomaly types ==")
    window_len_counts = collections.Counter()
    anomaly_counts = collections.Counter()

    for f in report_files:
        try:
            text = f.read_text(encoding="utf-8", errors="ignore")
        except Exception:
            continue
        m = WINDOW_RE.search(text)
        if m:
            start, end = m.groups()
            s = dt.date.fromisoformat(start)
            e = dt.date.fromisoformat(end)
            window_len_counts[(e - s).days + 1] += 1
        for line in text.splitlines():
            m2 = ANOMALY_RE.search(line)
            if m2:
                # e.g. "成交量异常(1.43倍均值), 突破基准期最高价(5814.81)"
                for item in m2.group(1).split(","):
                    anomaly_counts[item.strip()] += 1

    if window_len_counts:
        print("Window length distribution (days):")
        for k, v in sorted(window_len_counts.items()):
            print(f"  {k}: {v}")
    if anomaly_counts:
        print("\nTop anomaly types:")
        for k, v in anomaly_counts.most_common(15):
            print(f"  {k}: {v}")


def mean(values):
    return sum(values) / len(values) if values else 0.0


def median(values):
    if not values:
        return 0
    values = sorted(values)
    n = len(values)
    mid = n // 2
    if n % 2 == 1:
        return values[mid]
    return (values[mid - 1] + values[mid]) / 2


if __name__ == "__main__":
    main()
