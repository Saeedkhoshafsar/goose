// Package protocol defines shared wire constants used by both carrier (client)
// and exit (server) so they can never silently diverge.
package protocol

const (
	// MaxFrameBytes caps the payload bytes per frame. Both carrier and exit
	// must use this value; a mismatch causes the server to reject oversized
	// frames. Named MaxFrameBytes (not MaxFramePayload) to avoid shadowing the
	// MaxFramePayload field on VersionInfo in the same package.
	MaxFrameBytes = 256 * 1024

	// UpstreamReadBuf is the read-buffer size for upstream net.Conn reads.
	// Matches MaxFrameBytes so one TCP read fills exactly one max-sized frame,
	// halving frames-per-MB vs 128 KB and cutting Unmarshal overhead.
	UpstreamReadBuf = MaxFrameBytes
)
