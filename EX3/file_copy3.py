import os

source = destination = None

try:
    source = os.open("source.txt", os.O_RDONLY)
    destination = os.open(
        "destination.txt",
        os.O_WRONLY | os.O_CREAT | os.O_TRUNC,
        0o644,
    )

    while True:
        data = os.read(source, 1024)
        if not data:
            break
        while data:
            written = os.write(destination, data)
            data = data[written:]

    print("File data copied successfully")
except OSError as error:
    print("Error:", error)
finally:
    for fd in (source, destination):
        if fd is not None:
            try:
                os.close(fd)
            except OSError as error:
                print("Error closing file:", error)
