package masque

import (
	"context"
	"errors"
	"fmt"
	"net"
	"strings"
	"time"

	"ir.pnifox/pnifox-core/internal/antidpi"
	"ir.pnifox/pnifox-core/internal/identity"
)

const (
	// DefaultMiMMTU leaves clean encapsulation headroom inside the outer 1280-byte MASQUE tunnel.
	DefaultMiMMTU = 1200
)

// DefaultMiMIdentityPath derives a separate inner identity file path from the outer identity path
// so the inner MASQUE-in-MASQUE hop has its own independent Cloudflare device/keypair.
func DefaultMiMIdentityPath(outerIdentityPath string) string {
	p := strings.TrimSpace(outerIdentityPath)
	if p == "" {
		return "pnifox-identity-mim.json"
	}
	if strings.HasSuffix(strings.ToLower(p), ".json") {
		return p[:len(p)-5] + "-mim.json"
	}
	return p + "-mim.json"
}

// DefaultMiMConfig builds a native MASQUE HTTP/2 configuration that dials through outer.DialContext.
func DefaultMiMConfig(innerID *identity.Identity, outer *ManagedTunnel, endpoint, sni string, logf func(string, ...any)) Config {
	if strings.TrimSpace(sni) == "" {
		sni = identity.DefaultMasqueSNI
	}
	if strings.TrimSpace(endpoint) == "" {
		endpoint = "162.159.199.2:443"
	}
	var dialFn func(ctx context.Context, network, addr string) (net.Conn, error)
	if outer != nil {
		dialFn = outer.DialContext
	}
	return Config{
		Identity:       innerID,
		Endpoint:       endpoint,
		SNI:            sni,
		Transport:      "h2",
		MTU:            DefaultMiMMTU,
		DNSServers:     []string{"1.1.1.1", "1.0.0.1"},
		STUNPreamble:   antidpi.STUNPreambleConfig{Enabled: false},
		FragConfig:     antidpi.FragmentConfig{Enabled: false},
		ConnectTimeout: 12 * time.Second,
		CustomTCPDial:  dialFn,
		Logf:           logf,
	}
}

// ConnectMiM enrolls (or loads) an independent inner Cloudflare MASQUE identity through the outer
// MASQUE tunnel and establishes a self-healing inner MASQUE HTTP/2 tunnel for clean foreign-IP egress.
func ConnectMiM(ctx context.Context, outer *ManagedTunnel, innerIdentityPath, zeroTrustJWT, endpoint, sni string, logf func(string, ...any)) (*ManagedTunnel, error) {
	if outer == nil {
		return nil, errors.New("masque/mim: nil outer tunnel")
	}
	if logf == nil {
		logf = func(string, ...any) {}
	}
	if strings.TrimSpace(innerIdentityPath) == "" {
		innerIdentityPath = DefaultMiMIdentityPath("")
	}
	logf("[masque/mim] ensuring inner MASQUE identity at %s (via outer tunnel)...", innerIdentityPath)
	innerID, err := identity.EnsureMasqueEnrolledViaDialer(ctx, innerIdentityPath, zeroTrustJWT, outer.DialContext)
	if err != nil {
		return nil, fmt.Errorf("masque/mim: inner enrollment failed: %w", err)
	}
	cfg := DefaultMiMConfig(innerID, outer, endpoint, sni, logf)
	mt, err := NewManagedTunnel(ctx, cfg)
	if err != nil {
		return nil, fmt.Errorf("masque/mim: inner tunnel connect failed: %w", err)
	}
	return mt, nil
}
