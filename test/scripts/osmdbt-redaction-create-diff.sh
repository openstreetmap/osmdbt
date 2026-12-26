#!/bin/bash
#
#  Test that redacted objects don't affect other objects in the diff
#

set -e
set -x

. "$SRCDIR/setup.sh"

# Load some test data
psql --quiet <"$SRCDIR/meta.sql"
psql --quiet <"$SRCDIR/testdata-redaction.sql"

../src/osmdbt-get-log --config="$CONFIG" --catchup

../src/osmdbt-create-diff --config="$CONFIG" --sequence-number=42 --dry-run

OSC="$TESTDIR/tmp/new-change.osc"
zcat "$OSC.gz" >"$OSC"

# Redacted objects are not in the diff
test $(grep --count 'secret' "$OSC") -eq 0

# All other objects are complete
test $(grep --count '<tag k="name" v="node 11"/>' "$OSC") -eq 1
test $(grep --count '<tag k="name" v="node 12"/>' "$OSC") -eq 1
test $(grep --count '<tag k="name" v="way 21"/>' "$OSC") -eq 1
test $(grep --count '<nd ref="1[12]"/>' "$OSC") -eq 2
test $(grep --count '<tag k="name" v="relation 31"/>' "$OSC") -eq 1
test $(grep --count '<member type="way" ref="21" role="outer"/>' "$OSC") -eq 1

