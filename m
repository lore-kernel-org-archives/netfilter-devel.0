Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636024;
	b=dPRMCh1afyvC5hy7w+Sb45qnSaCkQwlCvGLpzykEMn5pf5Tw0R/I/uvI8PCBfRd0iOqE
	 08HKc9xVrugkCrvzRRyyKD0PEzk8PxJNqOMZEtE6RuFFTRtuWGZCNFqKO08NSUv0FoALb
	 if1yp70TUTu+tquj6Xc0KF58cPJf1BG+DHL0RD3ilHKl+GCXVZ3HTJnjnRQsQAnHS2O/r
	 nISlTDbn0skKXeRaY3OquJCEOY7k3lNBR619AC6GotOlqZgPZVUgQ5XGSeuEc9I71QgjX
	 IwukBfizAA5vty+8nrza9gSRH9X0a8FAi0pJYK5tJbvzC4cWHTck/SaHldUfQikJIDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636024;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=XHmaY6frO6Yop6wqt5goUFj6uAXyUPn1pgagGNG4t78=;
	b=bxcDkZjGOZc29bZ2MkDpbeR8sT24ua1g9e+kx0EdPFZkh6m9SHRLTEUg1oXEB9EAzhsh
	 g3kKeGw1NslYYLu8Sno5r/cvAuenAz+Xv2rm8bH4+Nc7ML9WP4kHwo2SzaC7naSTAajll
	 NTxPWvukLI7vxGVsYXolVZdeNfOEHosWI+cQ0OfJlL1Phg103oDgqgl1aP7ATXaj078UZ
	 o8PSvX7CHswLzRQo6QNCzOve+ir2Rc8cQ0Qhl8YEqlJHeTdnbnEi5yIdXFsLmf1+o6m54
	 AtqIWX5YMQz7XmTYFTAmPp/RCEaUg17dDOiUoWNU8xdLtyLA0JNkxMt3QUNAji5k2mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=XufljrNj;
	arc=none smtp.remote-ip=195.10.208.50
Received: from mout-b-105.mailbox.org (mout-b-105.mailbox.org [195.10.208.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB0E5606A31D;
	Mon,  7 Dec 2026 09:33:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB0E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=XufljrNj
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-105.mailbox.org (Postfix) with ESMTPS id 4jjcNX0z8lz9sSv;
	Mon, 07 Dec 2026 10:33:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796636012;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=XHmaY6frO6Yop6wqt5goUFj6uAXyUPn1pgagGNG4t78=;
	b=XufljrNjdM1A0ZB3KUbEshV85C85SZSbLJjP9lDwl7pj4dgm0wA0ZzWvzQxN/2LITVOkls
	Pa5FUXCpsdvWhX/nRCIIxHUPkbpNSawyhRL3Ec1F27pNQqeANsRH6mikKKrIIvHl6f5LOE
	auRJ3CxQU0WY4ilvUbkl0c0uQ2vqL276oh73CCetoHczGiE8q7Y7fX5v0BI6UBKkiXZFe4
	orezYDvIJO1X03PaFn221dyUqha/YgV8JWzWh3fnnC4W6VcRKIakcdx1LDSoakxcITCQqr
	dMcfv9Lq1EK7p7XfD4n/OB7mCALFsmU0Bd3hxR3pKj8cSKh0CHudbuxtNFMdkQ==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: netdev@vger.kernel.org,
	netfilter-devel@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	coreteam@netfilter.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@kernel.org>,
	Beniamino Galvani <bgalvani@redhat.com>,
	=?UTF-8?q?Daniel=20Gr=C3=B6ber?= <dxld@darkboxed.org>,
	Antonio Quartulli <antonio@mandelbit.com>,
	Xavier Hsinyuan <XavierHsinyuan@outlook.com>,
	=?UTF-8?q?David=20H=C3=A4rdeman?= <david@hardeman.nu>,
	Alberto Leiva Popper <ydahhrk@gmail.com>,
	=?UTF-8?q?Maciej=20=C5=BBenczykowski?= <maze@google.com>,
	ipv6@lists.monostack.org,
	jool-list@nic.mx,
	Lorenzo Colitti <lorenzo@google.com>
Subject: [RFC net-next v3 00/15] net: introduce ipxlat stateless IPv4/IPv6 translation
Date: Mon,  7 Dec 2026 10:33:06 +0100
Message-ID: <cover.1796635693.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jjcNX0z8lz9sSv

Hi all!

This RFC continues ipxlat, an in-kernel engine for stateless IPv4/IPv6
and ICMP translation. v3 keeps the engine from v2 but replaces its
lightweight-tunnel attachment with an nf_tables object.

ipxlat implements the SIIT algorithm from RFC 7915, RFC 6052 address
embedding, RFC 7757 Explicit Address Mappings, transport checksum and
GSO handling, and ICMP translation including quoted packets and RFC 4884
extensions. It is intended as a common building block for CLAT,
stateful NAT64, 464XLAT and SIIT border translators, which today rely on
out-of-tree modules such as Jool, userspace translators such as TAYGA,
or BPF programs.

NetworkManager currently provides CLAT with BPF [1], and
systemd-networkd is developing a similar implementation [2]. Those
implementations cannot cover some paths which need facilities outside
the BPF program, including fragmentation, fragmented ICMP, and complete
checksum generation for zero-checksum UDPv4. A reusable native
translator lets network managers share those mechanisms rather than each
maintaining another partial implementation.

The series has 15 patches now:
- 1-3 are networking-core prerequisites: receive-injection helpers for
  translated packets, and reuse of an existing IPv6 Fragment Header by
  output fragmentation and across conntrack reassembly;
- 4-12 build the engine under net/ipxlat bottom up, so its first user
  is the nf_tables object in patch 13;
- 14 and 15 add selftests and documentation.

See Documentation/networking/ipxlat.rst for the full configuration and
operational model. The selftest in
tools/testing/selftests/net/netfilter/nft_ipxlat.sh covers the engine
through the object as well as complete SIIT, CLAT and PLAT deployments.

The code is also available at [3], and the libnftnl and nftables changes
needed to use it at [4] and [5] respectively, on their default ipxlat
branch (build and install libnftnl first). Those will be posted once the
kernel side leaves RFC.


== Why the attachment changed ==

In v2 an ipxlat route terminated original-family processing but review
(thanks Xavier) showed an intrinsic cost with this approach. The
original family's conntrack entries were created but never confirmed, so
a conventional stateful firewall dropped the replies, and no NAT could
run in the original family before translation. That rules out NAT44 in
front of a CLAT and building a stateful NAT64 from NAPT66 plus SIIT.

I considered two ways to fix this within LWT, though neither was
entirely satisfactory. The nf_hooks_lwtunnel sysctl runs the original
family's exit hook for LWT routes, but it is global, off by default and
cannot be switched off again, so the default configuration would keep
the problem. Moving translation to the LWT xmit stage lets the original
family complete POST_ROUTING and its NAT first, but a forwarded packet
is then forwarded once in each family, so the extra TTL or Hop Limit
decrement has to be undone. Additionally the configuration still lives
on selecting routes which a bidirectional setup must repeat and keep in
sync.

An nf_tables object avoids both aforementioned issues. One object serves
both directions, rules decide which traffic it translates and where in
each family, and translation composes with conntrack, NAT and filtering
like any other nftables statement. nftables is also where someone
building NAT46 or NAT64 already looks, as Toke suggested in v1's review.


== Implementation ==

An ipxlat object holds one translation domain, an optional RFC 6052
prefix and up to 48 EAMs, and is applied through objref from filter
chains at prerouting or postrouting. The hook decides how much of the
original family runs: at prerouting the translated packet is received by
the other family, while at postrouting the original family has already
routed and NATed it and the translated packet originates in the other
family with a fresh route lookup. Either way the original family's
conntrack entry is confirmed as the packet leaves. The documentation
describes both placements in detail.

Only packets whose source and destination are both mapped are
translated. Anything else, such as Neighbor Discovery, continues
unchanged, while packets of the domain that cannot be translated are
dropped with the ICMP error RFC 7915 prescribes. Each object counts the
packets it translates and drops.


== Known limits ==

- RFC 7915 suggests fragmenting DF-clear IPv4 packets to 1280 bytes by
  default. That ceiling is not implemented so the translated route's MTU
  applies, and an MTU metric on it is the documented workaround (which
  also clamps DF-set traffic).

- There is no RFC 6791 pool. ICMPv6 errors from routers without a
  mapping use the dummy source 192.0.0.8 when no local IPv4 source is
  selected (at prerouting, or when output routing cannot pick one),
  which some IPv4 networks filter as a bogon.

- RFC 7757 hairpinning is not implemented.

- Packets translated at postrouting lose their socket, so TCP Small
  Queues, pacing and cgroup egress policy no longer apply to them.

- Conntrack helpers do not run for translated flows, and flows offloaded
  to a flowtable bypass translation.


== Points for discussion ==

- Is an nf_tables object the right first harness for cross-family
  translation, with the translated packet stolen from the hook and
  continued in the other family as described above?

- EAMs are stored inline in the object and capped at 48, so that an
  object fits in the single netlink message that object notifications
  and single-object requests use. Should larger tables grow the object
  (which needs those messages sized to the object) or live in sets?

- The statistics follow counter semantics, one packet per skb. Would
  counting the segments of an aggregate be preferred for a translator?

- Is reusing an existing IPv6 Fragment Header in output fragmentation
  and across conntrack reassembly a suitable general mechanism?


== Acknowledgements ==

The ipxlat translation engine is derived from Jool so it can benefit
from the project's accumulated implementation experience and
golden-packet tests. Thanks to Jool's principal author, Alberto Leiva
Popper, for maintaining that work and for writing the original joolif
prototype from which ipxlat started.

Thanks to Xavier Hsinyuan for the v2 review that led to this
attachment, to David Härdeman for reporting and fixing the missing
receive state of injected IPv6 packets, and to Toke Høiland-Jørgensen,
Beniamino Galvani and Jonathan Corbet for their earlier review and
deployment input.

Thanks to NLnet's NGI0 Core Fund for supporting ipxlat development.


Thanks for your review,

Ralf Lici
Mandelbit SRL

[1] https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/blob/1.57.2-dev/src/core/bpf/clat.bpf.c
[2] https://github.com/systemd/systemd/pull/41412
[3] https://codeberg.org/IPv6-Monostack/ipxlat-net-next/src/branch/ipxlat
[4] https://codeberg.org/IPv6-Monostack/libnftnl/src/branch/ipxlat
[5] https://codeberg.org/IPv6-Monostack/nftables/src/branch/ipxlat

---
Changes since RFC v2 https://lore.kernel.org/netdev/20261024092532.172005-1-ralf@mandelbit.com/
- Replace the LWT attachment with an nf_tables ipxlat object applied
  through objref at prerouting or postrouting. The original family's
  conntrack entry is confirmed and its NAT can run before translation.
  (Xavier)
- Drop the lwtunnel dispatch patch. The receive-injection helpers now
  also set the IPv6 next-header offset and apply ip6_rcv_core's RFC 4291
  address checks. (David)
- Allow up to 48 EAMs per object with longest-prefix match, and in-place
  object updates under RCU.
- Packets with an unmapped address now continue unchanged even when they
  are untranslatable. Translated addresses are never loopback,
  unspecified, multicast or broadcast. Postrouting refuses local and
  non-unicast routes.
- Add in-hook segmentation of GSO aggregates without a cross-family GSO
  mapping, and per-object statistics.
- Move the selftests to the netfilter directory and extend them with
  CLAT and PLAT deployments behind stateful firewalls.
- Merge helper-only patches into their users: 18 patches down to 15.

Changes since RFC v1 https://lore.kernel.org/netdev/20260319151230.655687-1-ralf@mandelbit.com/
- See the RFC v2 cover letter.

Ralf Lici (15):
  ipv4/ipv6: add helpers to inject packets into receive processing
  ipv6: allow output fragmentation to reuse a Fragment Header
  netfilter: preserve IPv6 refragmentation state across reassembly
  net: ipxlat: add configuration model and address translation
  net: ipxlat: add packet metadata and header helpers
  net: ipxlat: add IPv4 packet validation
  net: ipxlat: add IPv6 packet validation
  net: ipxlat: add IPv4/IPv6 header and transport translation
  net: ipxlat: add translation preparation and dispatch
  net: ipxlat: add ICMP informational translation
  net: ipxlat: add ICMP error and quoted-packet translation
  net: ipxlat: add translated-packet continuations
  netfilter: nf_tables: add ipxlat object
  selftests: netfilter: add ipxlat object coverage
  docs: networking: add ipxlat guide

 Documentation/networking/index.rst            |    1 +
 Documentation/networking/ipxlat.rst           |  502 ++++++
 include/linux/ipv6.h                          |    1 +
 include/net/ip.h                              |    1 +
 include/net/ipv6.h                            |    2 +
 include/net/ipv6_frag.h                       |    2 +
 include/net/ipxlat.h                          |  265 ++++
 include/uapi/linux/netfilter/nf_tables.h      |   87 +-
 net/Kconfig                                   |    1 +
 net/Makefile                                  |    1 +
 net/ipv4/ip_input.c                           |   37 +
 net/ipv6/ip6_input.c                          |  150 +-
 net/ipv6/ip6_output.c                         |   63 +-
 net/ipv6/netfilter/nf_conntrack_reasm.c       |   12 +-
 net/ipxlat/Kconfig                            |   12 +
 net/ipxlat/Makefile                           |   16 +
 net/ipxlat/address.c                          |  335 ++++
 net/ipxlat/address.h                          |   98 ++
 net/ipxlat/config.c                           |  145 ++
 net/ipxlat/core.c                             |  461 ++++++
 net/ipxlat/icmp.h                             |   76 +
 net/ipxlat/icmp_46.c                          |  590 +++++++
 net/ipxlat/icmp_64.c                          |  601 +++++++
 net/ipxlat/packet.h                           |  198 +++
 net/ipxlat/packet4.c                          |  406 +++++
 net/ipxlat/packet6.c                          |  466 ++++++
 net/ipxlat/translate_46.c                     |  214 +++
 net/ipxlat/translate_46.h                     |   76 +
 net/ipxlat/translate_64.c                     |  232 +++
 net/ipxlat/translate_64.h                     |  103 ++
 net/ipxlat/transport.c                        |  195 +++
 net/ipxlat/transport.h                        |  165 ++
 net/netfilter/Kconfig                         |   14 +
 net/netfilter/Makefile                        |    1 +
 net/netfilter/nft_ipxlat.c                    |  762 +++++++++
 net/netfilter/nft_objref.c                    |   17 +
 .../testing/selftests/net/netfilter/Makefile  |    1 +
 tools/testing/selftests/net/netfilter/config  |    1 +
 .../selftests/net/netfilter/nft_ipxlat.sh     | 1382 +++++++++++++++++
 39 files changed, 7646 insertions(+), 46 deletions(-)
 create mode 100644 Documentation/networking/ipxlat.rst
 create mode 100644 include/net/ipxlat.h
 create mode 100644 net/ipxlat/Kconfig
 create mode 100644 net/ipxlat/Makefile
 create mode 100644 net/ipxlat/address.c
 create mode 100644 net/ipxlat/address.h
 create mode 100644 net/ipxlat/config.c
 create mode 100644 net/ipxlat/core.c
 create mode 100644 net/ipxlat/icmp.h
 create mode 100644 net/ipxlat/icmp_46.c
 create mode 100644 net/ipxlat/icmp_64.c
 create mode 100644 net/ipxlat/packet.h
 create mode 100644 net/ipxlat/packet4.c
 create mode 100644 net/ipxlat/packet6.c
 create mode 100644 net/ipxlat/translate_46.c
 create mode 100644 net/ipxlat/translate_46.h
 create mode 100644 net/ipxlat/translate_64.c
 create mode 100644 net/ipxlat/translate_64.h
 create mode 100644 net/ipxlat/transport.c
 create mode 100644 net/ipxlat/transport.h
 create mode 100644 net/netfilter/nft_ipxlat.c
 create mode 100755 tools/testing/selftests/net/netfilter/nft_ipxlat.sh


base-commit: a16891a6c2f7d76bc491eacfe35e9e6408d7e4b5
-- 
2.56.1

