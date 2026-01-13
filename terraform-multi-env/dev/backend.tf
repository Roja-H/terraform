bucket = "remote-statefile-dev" # now terraform says dont save state in local save itin this s3 bucket
key    = "dev-file"  # key is with this filename state should be stored
region = "us-east-1"
encrypt = true # if somebody  try to access the aws state then it would be encrypted
use_lockfile = true #native locking