module finch-core

// We update this Go version to the latest patch release of n-1.
// This is because when running setup-go, we use the Go version file
// to determine the Go version. When the patch version wasn't specified,
// it would download the latest patch version, however now that it is,
// (because some dependency bump that we did required a lower Go version)
// it would download that specific version, which would fail when a
// submodule (e.g. Lima) needed a higher Go version.
// We could probably just manually override the Go version, but then
// we need to keep updating it in multiple places, and since no one
// should be consuming our integration tests, this is probably the
// less intrusive solution (though as I type this I question if it's worth
// all the effort...)

// TODO: Wait for this commit to be in a tagged release:
// https://github.com/actions/setup-go/commit/0deca8dec13c85d17fc3190e558d6fae36bc3523
// Once it is, do the following steps:
// - Consume above release (probably from Dependabot) and merge
// - Merge https://github.com/runfinch/finch-core/pull/1038
// - Put Go version to major.minor & run 'go mod tidy' to get
//   the min go version from deps, then merge changes
go 1.26.12

require (
	github.com/onsi/ginkgo/v2 v2.40.0
	github.com/onsi/gomega v1.47.2
	github.com/runfinch/common-tests v0.10.1
)

require (
	github.com/Masterminds/semver/v3 v3.5.0 // indirect
	github.com/go-logr/logr v1.4.4 // indirect
	github.com/go-task/slim-sprig/v3 v3.0.0 // indirect
	github.com/google/go-cmp v0.7.0 // indirect
	github.com/google/pprof v0.0.0-20261213200306-ca7c90aa472b // indirect
	go.yaml.in/yaml/v3 v3.0.6 // indirect
	golang.org/x/mod v0.44.0 // indirect
	golang.org/x/net v0.65.0 // indirect
	golang.org/x/sync v0.25.0 // indirect
	golang.org/x/sys v0.51.0 // indirect
	golang.org/x/text v0.45.0 // indirect
	golang.org/x/tools v0.54.0 // indirect
)
