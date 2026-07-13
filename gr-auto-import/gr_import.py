#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""리코 GR 카메라 사진 자동 가져오기 도구.

GR II / GR III / GR IIIx (그리고 동일 API를 쓰는 GR IV) 카메라는
Wi-Fi를 켜면 http://192.168.0.1 에 HTTP API를 열어줍니다.
이 스크립트는 그 API로 카메라 안의 사진 목록을 읽어서,
아직 안 받은 사진만 골라 자동으로 컴퓨터에 저장합니다.

사용법:
    1. 카메라에서 Wi-Fi를 켠다 (GR III: 십자키 위 길게 / 메뉴에서 무선 LAN ON)
    2. 컴퓨터를 카메라 Wi-Fi (GR_XXXXXX / RICOH_XXXX)에 연결한다
    3. python3 gr_import.py 실행

    한 번 받은 사진은 기록해두고 다시 받지 않으므로,
    --watch 모드로 켜두면 카메라가 연결될 때마다 새 사진만 자동으로 가져옵니다.

외부 라이브러리 없이 파이썬 표준 라이브러리만 사용합니다 (Python 3.8+).
"""

import argparse
import json
import os
import sys
import time
import urllib.error
import urllib.request

DEFAULT_BASE_URL = "http://192.168.0.1"
STATE_FILENAME = ".gr_import_state.json"
CONNECT_TIMEOUT = 5  # 카메라 존재 확인용 짧은 타임아웃 (초)
DOWNLOAD_TIMEOUT = 120  # 파일 하나 다운로드 타임아웃 (초)

RAW_EXTENSIONS = (".DNG", ".RAW")


def fetch_json(url, timeout=CONNECT_TIMEOUT):
    """URL에서 JSON을 받아 파싱한다."""
    with urllib.request.urlopen(url, timeout=timeout) as resp:
        return json.loads(resp.read().decode("utf-8"))


def camera_info(base_url):
    """카메라 정보를 가져온다. 연결 안 되어 있으면 None."""
    try:
        return fetch_json(base_url + "/v1/props")
    except (urllib.error.URLError, OSError, ValueError):
        return None


def list_photos(base_url):
    """카메라의 [(디렉토리, 파일명)] 목록을 반환한다."""
    data = fetch_json(base_url + "/v1/photos", timeout=30)
    photos = []
    for d in data.get("dirs", []):
        dirname = d.get("name", "")
        for filename in d.get("files", []):
            photos.append((dirname, filename))
    return photos


def load_state(dest):
    """이미 받은 파일 목록을 불러온다."""
    path = os.path.join(dest, STATE_FILENAME)
    try:
        with open(path, "r", encoding="utf-8") as f:
            return set(json.load(f).get("downloaded", []))
    except (OSError, ValueError):
        return set()


def save_state(dest, downloaded):
    path = os.path.join(dest, STATE_FILENAME)
    tmp = path + ".tmp"
    with open(tmp, "w", encoding="utf-8") as f:
        json.dump({"downloaded": sorted(downloaded)}, f, indent=1)
    os.replace(tmp, path)


def download_photo(base_url, dirname, filename, dest, size="full"):
    """사진 한 장을 내려받아 dest/디렉토리/파일명 에 저장한다."""
    url = "{}/v1/photos/{}/{}".format(base_url, dirname, filename)
    if size != "full":
        url += "?size=" + size  # view: 리사이즈 JPG, thumb: 썸네일
    target_dir = os.path.join(dest, dirname)
    os.makedirs(target_dir, exist_ok=True)
    target = os.path.join(target_dir, filename)
    tmp = target + ".part"
    with urllib.request.urlopen(url, timeout=DOWNLOAD_TIMEOUT) as resp, \
            open(tmp, "wb") as out:
        while True:
            chunk = resp.read(1024 * 256)
            if not chunk:
                break
            out.write(chunk)
    os.replace(tmp, target)
    return target


def power_off(base_url):
    """카메라 전원을 끈다 (전송 완료 후 배터리 절약용)."""
    req = urllib.request.Request(
        base_url + "/v1/device/finish", data=b"", method="POST")
    try:
        urllib.request.urlopen(req, timeout=CONNECT_TIMEOUT)
        return True
    except (urllib.error.URLError, OSError):
        return False


def sync_once(base_url, dest, include_raw=False, size="full"):
    """새 사진을 전부 내려받는다. (받은 개수, 실패 개수)를 반환."""
    photos = list_photos(base_url)
    downloaded = load_state(dest)
    new_count = 0
    fail_count = 0

    todo = []
    for dirname, filename in photos:
        key = dirname + "/" + filename
        if key in downloaded:
            continue
        if not include_raw and filename.upper().endswith(RAW_EXTENSIONS):
            continue
        todo.append((dirname, filename, key))

    if not todo:
        print("새로 받을 사진 없음 (카메라에 {}장 있음)".format(len(photos)))
        return 0, 0

    print("새 사진 {}장 발견, 다운로드 시작...".format(len(todo)))
    for i, (dirname, filename, key) in enumerate(todo, 1):
        try:
            target = download_photo(base_url, dirname, filename, dest, size)
            downloaded.add(key)
            new_count += 1
            print("  [{}/{}] {} -> {}".format(i, len(todo), key, target))
            # 한 장 받을 때마다 상태 저장 (중간에 끊겨도 이어받기 가능)
            save_state(dest, downloaded)
        except (urllib.error.URLError, OSError) as e:
            fail_count += 1
            print("  [{}/{}] {} 실패: {}".format(i, len(todo), key, e))

    print("완료: {}장 수신, {}장 실패".format(new_count, fail_count))
    return new_count, fail_count


def main(argv=None):
    parser = argparse.ArgumentParser(
        description="리코 GR 카메라에서 새 사진을 자동으로 가져옵니다.")
    parser.add_argument(
        "dest", nargs="?",
        default=os.path.join(os.path.expanduser("~"), "Pictures", "GR"),
        help="저장 폴더 (기본: ~/Pictures/GR)")
    parser.add_argument(
        "--base-url", default=DEFAULT_BASE_URL,
        help="카메라 주소 (기본: %(default)s)")
    parser.add_argument(
        "--raw", action="store_true",
        help="RAW(DNG) 파일도 함께 받기 (기본은 JPG만)")
    parser.add_argument(
        "--size", choices=["full", "view", "thumb"], default="full",
        help="full=원본, view=리사이즈 JPG(빠름), thumb=썸네일")
    parser.add_argument(
        "--watch", action="store_true",
        help="종료하지 않고 카메라가 연결될 때마다 자동으로 가져오기")
    parser.add_argument(
        "--interval", type=int, default=10,
        help="--watch 모드에서 카메라 확인 주기(초, 기본 10)")
    parser.add_argument(
        "--power-off", action="store_true",
        help="전송이 끝나면 카메라 전원 자동 끄기")
    args = parser.parse_args(argv)

    os.makedirs(args.dest, exist_ok=True)

    def run_sync():
        info = camera_info(args.base_url)
        if info is None:
            return None
        model = info.get("model", "GR")
        print("카메라 연결됨: {} (배터리 {}%)".format(
            model, info.get("battery", "?")))
        new, fail = sync_once(args.base_url, args.dest,
                              include_raw=args.raw, size=args.size)
        if args.power_off and fail == 0:
            if power_off(args.base_url):
                print("카메라 전원을 껐습니다.")
        return new

    if not args.watch:
        if camera_info(args.base_url) is None:
            print("카메라를 찾을 수 없습니다 ({}).".format(args.base_url))
            print("카메라 Wi-Fi를 켜고, 이 기기를 카메라 Wi-Fi(GR_XXXXXX)에 "
                  "연결한 뒤 다시 실행하세요.")
            return 1
        run_sync()
        return 0

    print("감시 모드 시작 — 카메라가 연결되면 자동으로 가져옵니다. "
          "(Ctrl+C로 종료)")
    was_connected = False
    try:
        while True:
            info = camera_info(args.base_url)
            if info is not None:
                if not was_connected:
                    run_sync()
                    was_connected = True
                else:
                    # 연결 유지 중에도 새로 찍은 사진이 있는지 확인
                    sync_once(args.base_url, args.dest,
                              include_raw=args.raw, size=args.size)
            else:
                if was_connected:
                    print("카메라 연결 끊김. 다시 연결되기를 기다립니다...")
                was_connected = False
            time.sleep(args.interval)
    except KeyboardInterrupt:
        print("\n종료합니다.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
