bucket = "remote-file-state-prod"
key    = "prod-file"  # key is with this filename state should be stored
region = "us-east-1"
encrypt = true # if somebody  try to access the aws state then it would be encrypted
use_lockfile = true #native locking