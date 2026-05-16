# Examples

## Basic Dry Run

`ash
oneshotbackup --source ./data --dest ./backups --encrypt --dry-run
`

## Help And Version

`ash
oneshotbackup --help
oneshotbackup --version
`

## With Config

`ash
cp config/config.example.env config/config.env
oneshotbackup --config config/config.env --dry-run
`

Use disposable test paths while learning the tool. Avoid pointing early test runs at important production data.
