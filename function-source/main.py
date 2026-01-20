import functions_framework

@functions_framework.cloud_event
def gcs_file_upload(cloud_event):
    data = cloud_event.data

    file_name = data.get("name", "unknown")
    bucket_name = data.get("bucket", "unknown")

    if "." in file_name:
        file_type = file_name.split(".")[-1]
    else:
        file_type = "no extension"

    print(f"Bucket: {bucket_name}")
    print(f"File Name: {file_name}")
    print(f"File Type: {file_type}")
