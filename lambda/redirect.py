"""GET /{code} — looks up the code and returns a 302 redirect."""
import os
import boto3

dynamodb = boto3.resource("dynamodb")
table = dynamodb.Table(os.environ["TABLE_NAME"])


def handler(event, context):
    code = event.get("pathParameters", {}).get("code", "")
    if not code:
        return {"statusCode": 400, "body": "code required"}

    resp = table.get_item(Key={"code": code})
    item = resp.get("Item")
    if not item:
        return {"statusCode": 404, "body": "not found"}

    return {
        "statusCode": 302,
        "headers": {"Location": item["url"]},
        "body": "",
    }
