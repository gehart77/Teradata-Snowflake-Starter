#!/usr/bin/env python3
"""Minimal staged load pattern: land files then COPY INTO Snowflake.

Usage:
  python scripts/move_data.py --stage @my_stage --table DB.SCHEMA.TABLE --path s3://bucket/prefix/

This script prints COPY commands; wire it to your storage and Snowflake connector.
"""
import argparse

def main():
    p = argparse.ArgumentParser()
    p.add_argument('--stage', required=True)
    p.add_argument('--table', required=True)
    p.add_argument('--path',  required=True, help='cloud path with files')
    args = p.parse_args()

    copy = f"""COPY INTO {args.table}
  FROM {args.stage}
  FILE_FORMAT = (TYPE=CSV FIELD_OPTIONALLY_ENCLOSED_BY='"' SKIP_HEADER=1)
  PATTERN='^{args.path.strip().split('/')[-1]}/.*'
  ON_ERROR=CONTINUE;
"""
    print("-- Stage your files under:", args.path)
    print(copy)

if __name__ == '__main__':
    main()
