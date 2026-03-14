import json

def lambda_handler(event, context):

    print("Data received:", event)

    return {
        'statusCode': 200,
        'body': json.dumps('Data processed successfully')
    }