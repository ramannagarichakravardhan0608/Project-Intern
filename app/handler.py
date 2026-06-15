import base64
import json
import uuid


def lambda_handler(event, context):
    request_id = str(uuid.uuid4())

    body = event.get("body") or ""
    if event.get("isBase64Encoded"):
        body = base64.b64decode(body).decode("utf-8")

    print(f"request_id={request_id} body={body}")

    return {
        "statusCode": 200,
        "headers": {
            "Content-Type": "application/json",
        },
        "body": json.dumps(
            {
                "status": "received",
                "request_id": request_id,
            }
        ),
    }
