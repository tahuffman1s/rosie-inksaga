#!/usr/bin/env python3
"""Builds data/sprites/mon_c.spr.  Run: python3 tools/art/mon_c.py"""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import mon_c_kit as kit
import importlib
for n in ("mon_c_1", "mon_c_2", "mon_c_3", "mon_c_4"):
    try:
        importlib.import_module(n)
    except ModuleNotFoundError as e:
        if n not in str(e):
            raise
root = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
kit.write(os.path.join(root, "data", "sprites", "mon_c.spr"))
print(len(kit.SPRITES), "sprites")
