"""POST /shorten — accepts {"url": "..."} and returns a short code."""
import json
import os
import secrets
import boto3

dynamodb = boto3.resource("dynamodb")
table = dynamodb.Table(os.environ["TABLE_NAME"])
BASE_URL = os.environ.get("BASE_URL", "")


def handler(event, context):
    try:
        body = json.loads(event.get("body") or "{}")
    except json.JSONDecodeError:
        return _resp(400, {"error": "invalid JSON body"})

    long_url = body.get("url", "").strip()
    if not long_url or not long_url.startswith(("http://", "https://")):
        return _resp(400, {"error": "url must start with http:// or https://"})

    code = secrets.token_urlsafe(5)[:6]
    table.put_item(Item={"code": code, "url": long_url})

    return _resp(201, {
        "short": f"{BASE_URL}/{code}" if BASE_URL else code,
        "code": code,
        "original": long_url,
    })


def _resp(status, body):
    return {
        "statusCode": status,
        "headers": {"Content-Type": "application/json"},
        "body": json.dumps(body),
    }
