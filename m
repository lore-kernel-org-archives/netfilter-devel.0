Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392336;
	b=E0bOglBZkoKVZBupra2HwHsaXrzFn6wxJX35e2BHyfIeV8tR3IqKZtKMlOzsg6bCd2yZ
	 J+yO6TVu7oLBG+HuJQYG76EVRfzwyjC/UC+ZIwSiGxkgZvYOMyQGnG98Hr5Jkft6QVleD
	 Kq6pPGk/A0dkBMlbi3z9A7S/1zgyq9KLdBZxOEzPfcmhlwW1Q81wwSKL2mxSa03eBvHNk
	 y2yedzcfF8nCTAaiHev3ckdrkHEJZo5Pji8tajc1Xsg8h4FB9tVpt4D7J3mvixSjCotJy
	 wPr4w5JaqT8OpHqgp8e/EsMCOzCN9QwbJWRhsdFmYD+1wMlwKnECwj1pdZi9QxAYeVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=9OOJ8ioqXcNF5SDFg85ci+rcbl+3ri/RR2Ldmw3g5Sc=;
	b=cm6z4I7/sYBHh9YCXmnC6byUAjTBs8eQn59qs3Sj8shEo/FieRYBHV6srbqV+xYfntF/
	 d4l2f9xN23pYIa0yIwxR1mklZUrC+PKWSLFSx3q6zPEzOmI7VMNgy3yVdyhD4JZ+ecGaP
	 CBw5dwfImBjqYFCrbL6qjt2p7xJhO67bpWTrnH4kFFfXgUB2IocJ9mDkA99b/oLkdv5dS
	 gJGje5FBnjEMfvDidYgkkNQ0LsP2Hn/fwEpXP56Ts4do6B+3mPNPN9/c++QoU03Ay8y65
	 yVRSsAHZBZwU2aWdbwnK+r1PXokpfdeH/gKVPU4dRPQD+By41aFYwo00n4R6rcYyiJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UNMXigsm;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C51FA606A324
	for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 03:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C51FA606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UNMXigsm
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f3969a2a7so242225185a.2
        for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 19:38:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797392335; x=1797997135; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9OOJ8ioqXcNF5SDFg85ci+rcbl+3ri/RR2Ldmw3g5Sc=;
        b=UNMXigsmofWvVD6etHOW6HCtq3uBmWlutGuPA17y6Ojdr8wsgiaBrhpxt86FLqqu+1
         MIplmSlQdsQ8C581HgQ5frfowe2Vma/ddZGmnUgAuQUTdoidam9Rp+LQX5hCD7yXIXdo
         Oda8XjMXRfRkAUamXVmLYIjJ7ldAcTdvHG3m8jTReo482zVF+BHdEqDOwr2mrY+M7Ov8
         l8Omr0GnzewOTw9Q7I/zGcVfE2RulKKDZQyTIXfaqbiJmf5yaA/4PWxIF92rou4GH7ht
         HzRMbDawEjGKDomYS6SeGBv+boVu56gpldokrX50XWGQnNaNWb/KGTqjThjJcj4o6Af2
         btkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392335; x=1797997135;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9OOJ8ioqXcNF5SDFg85ci+rcbl+3ri/RR2Ldmw3g5Sc=;
        b=yhmacXhmIq7tEKWhqW2BS1ar14tehVRd8bYc5GfKKepktcepCFQt8zNeYQ7FlW6E5h
         IME7TAxS9Xfr/4UfeEK16dxL6VeVQidBrKdisrEon/qIFA/G0lxeAgWeR2Zvo6mnGiU/
         FginEPfiG+X6Z2mTa4qSCIQQ+chmsySvsF154e4SN7k2y9tQBAHvqJQFCNzl3V3sdXNi
         7OhsIT58DOgEtcuVFekpG0FQjjUi6D5kdGTSb17lLXepQHRlPaIjjoykBp7QfpVyNijO
         2IW7W8CSDxAOdroL9Azu2VrIq+Bm+bKKuD2/6mSoAIwXhqgYb2w+aougP57q8KLR4y9t
         U58w==
X-Forwarded-Encrypted: i=1; AL+hErFNYjUtpO6OCuQDzNzOsyqcTiHOKP0fPdetQ2WfsezDTcBUPtzch6MOEa+n6bCX0AIgazZyX12rjZb/nYpomgE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/uUTEXGitsUaqYSeULK4zIxSFCqds62cXy9hJD7Vhb66SQdMZ
	mAhxFjbF8TcratLc7kapyyFQJXV57iQ2sss1WnXeXoEYfzWPEMrf0DbtOJQXQPS2TN8zDZ8jq8d
	pJ9D/KMcXmA==
X-Received: from qvac23-n2.prod.google.com ([2002:a05:6214:8217:20b0:921:d66a:57a8])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:a70c:b0:94c:aa4b:f247
 with SMTP id af79cd13be357-94d49eebec5mr213997385a.81.1797392334498; Tue, 15
 Dec 2026 19:38:54 -0800 (PST)
Date: Tue, 15 Dec 2026 22:38:53 -0500
In-Reply-To: <20261209203411.1103378-1-florian.fainelli@broadcom.com>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209203411.1103378-1-florian.fainelli@broadcom.com>
Message-ID: <willemb.36aab520ef9b7@google.com>
Subject: Re: [PATCH net-next v3 0/8] Add Northstar FA TCP/UDP NAT offload with
 per-flow bridge validation
From: Willem de Bruijn <willemb@google.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>, netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>, andrew+netdev@lunn.ch, andrew@lunn.ch, 
	bcm-kernel-feedback-list@broadcom.com, bridge@lists.linux.dev, 
	conor+dt@kernel.org, corbet@lwn.net, coreteam@netfilter.org, 
	davem@davemloft.net, devicetree@vger.kernel.org, edumazet@kernel.org, 
	fw@strlen.de, horms@kernel.org, idosch@nvidia.com, jonas.gorski@gmail.com, 
	krzk+dt@kernel.org, kuba@kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, netfilter-devel@vger.kernel.org, 
	olteanv@gmail.com, pabeni@redhat.com, pablo@netfilter.org, phil@nwl.cc, 
	rafal@milecki.pl, razor@blackwall.org, rdunlap@infradead.org, robh@kernel.org, 
	skhan@linuxfoundation.org
Content-Type: text/plain; charset="utf-8"

Florian Fainelli wrote:
> Add nftables flowtable offload for the original flow accelerator in
> BCM4708/BCM5301X. The eight patches provide bindings, B53/DSA metadata
> and exception paths, cached-owner validation, per-flow bridge cache
> revalidation, an RCU-safe STP accessor, the bgmac backend, KUnit tests
> and a qualification guide.
> 
> Support a standalone WAN opposite an untagged LAN bridge with wired
> ports and software members such as a PCIe WLAN device. Wired IPv4 TCP
> and UDP SNAT/DNAT can use FA; software members keep software forwarding.
> Two standalone DSA router ports remain supported. Require distinct
> LAN/WAN router MACs, MTU 1500 and one hardware flowtable in the initial
> network namespace. Include only physical wired DSA ports in that table.
> 
> GMAC2 and switch CPU port 8 (IMP0) carry the inline data path. GMAC0
> and switch CPU port 5 (IMP1) carry TCP control, TTL, MTU and ingress
> exceptions outside FA. Both protocols require the auxiliary connection.
> Shared source-MAC guards force continued tuples arriving on another
> physical port through Linux learning. Resource exhaustion preserves
> software forwarding. Existing device trees must explicitly opt in.
> 
> Changes in v3:
>   - Address Rob Herring's review with a complete BCMA GMAC schema,
>     referencing common Ethernet and MDIO schemas and rejecting unknown
>     properties. Remove the hard-coded unit-address constraint, use
>     plain descriptions and add a complete GMAC example.
>   - Address Nikolay Aleksandrov's bridge review by removing the global
>     FDB netevent and namespace-wide generation. Bridge learning and
>     FDB publication/deletion are unchanged; no static key is needed.
>   - Reuse the cached bridge-path resolver during flowtable GC and
>     admission. Retain validation-only routes for software bridge
>     caches, including hardware-capacity fallback owners. An unrelated
>     MAC or bridge no longer retires the connection. Add no packet-path
>     FDB lookup. Preserve unsupported-path and non-bridge semantics.
>   - Recover asynchronously through GC and queued hardware deletion.
>     Full OFFLOAD-owner release can take another GC pass. Do not claim
>     immediate convergence or zero transient loss during a client move.
>   - Split v2 patch 3 into the generic cached-owner API, per-flow bridge
>     revalidation, and independent bridge STP accessor preparation.
>   - Pair the accessor's READ_ONCE() with WRITE_ONCE() in br_set_state().
>     Place the bridge preparation immediately before its new RCU caller.
>   - Remove the driver's global FDB-event handler. Per-flow destruction
>     retires NAT rows and shared source guards. Keep other topology and
>     policy notifications.
>   - Add focused GC/reference/ownership tests, update queued hardware
>     admission tests and document the new convergence policy. Repeat
>     targeted board qualification of the driver and flowtable code.
> 
> Changes in v2 (retained features):
>   - Support the usual bridged-LAN router layout and software members,
>     with shared source guards and ordinary LAN switching preserved.
>   - Validate the owner's cached routes and neighbours without creating
>     entries; obtain the authoritative reverse peer for ingress guards.
>   - Strengthen TCP control, route-policy, next-hop, low-MTU, exception
>     guard and notifier lifetime handling. Reject uncertain hardware.
>   - Correct the register-window binding and auxiliary CPU-port naming,
>     expand tests and document bridge and fallback qualification.
>   - The v2 global FDB generation is superseded by the v3 GC approach.
> 
> v1: https://lore.kernel.org/all/20261116222519.1416501-1-florian.fainelli@broadcom.com/
> 
> Dependencies:
> The base-commit and prerequisite-patch-id trailers identify the tested
> net-next snapshot and the same five independent fixes supplied with v2:
> 
>   net: ethernet: bgmac: validate RX length against the DMA packet capacity
>   netfilter: flowtable: do not forward frames not addressed to the host
>   netfilter: flowtable: retain offload ownership until deletion completes
>   net: dsa: tag_brcm: fix link-local detection with a prepended tag
>   net: ethernet: bgmac: update netdev MTU after changing the MAC
> 
> Validation of v3:
>   - December 9: binding meta-schema, YAML lint/style, both compiled
>     examples and 193 validation cases pass. These include all 176
>     GMAC nodes from 44 existing Northstar boards and eight malformed
>     nodes rejected by the revised schema.
>   - The driver and flowtable qualification below ran on December 2
>     on BCM953012ER / BCM53012. The only source change since that run
>     is the GMAC schema; runtime code, tests and board DTs are identical.
>   - ARM W=1 built-in and full module link/modpost, plus targeted objects
>     with FA disabled and BRIDGE=n. No new warnings in changed files;
>     the full build retains warnings in unrelated existing code.
>   - 38/38 combined QEMU KUnit cases. Intermediate generic-only and
>     bridge-cache stages pass 3/3 and 6/6 standalone flowtable cases.
>   - Classic, software-flowtable and hardware TCP/UDP SNAT/DNAT controls,
>     with advancing FA direction counters, raw keys, payload integrity,
>     correct checksums and one TTL decrement.
>   - 160 unrelated FDB add/delete operations across software and hardware
>     controls, both on the active bridge and another bridge. Existing
>     owners remain cached; hardware direction counters keep advancing.
>   - Continued-tuple movement from a software member to wired ingress
>     and back. Measured full owner release was 903 ms in the software
>     case and 1440 ms in the hardware-to-software case. Hardware rows
>     and source guards retire without global FA invalidation; strict
>     delivery checks pass after convergence.
>   - Simultaneous wired hardware NAT and software-member NAT, plus
>     wrong-ingress source-guard trapping. No payload failures or new
>     runtime kernel/FA faults; the board remains untainted.
>   - All eight feature patches pass checkpatch.pl --strict without
>     suppressions. Mail replay reproduces each intermediate tree and
>     the final source, whose only hardware-tested-tree delta is the binding.
> 
> A software bridge member was emulated with veth; no actual WLAN radio
> was tested. A fresh 24-hour soak of the GC implementation has not run.
> The completed v2 soak does not qualify this changed implementation.
> BCM4708/BCM53011 hardware, every physical LAN port, FA2/FA+, PPPoE and
> maximum throughput remain outside this validation. Register access
> still depends on the bootloader's GMAC3 state as documented.
> 
> OpenAI Codex assistance covered implementation, tests, documentation,
> lab orchestration, changelogs and this unsent submission draft, using
> kernel sources, prior work and the supplied review feedback.
> 
> Florian Fainelli (8):
>   dt-bindings: net: describe the Northstar flow accelerator
>   net: dsa: add Broadcom FA metadata and IPv4 exception paths
>   net: flow_offload: allow drivers to validate and invalidate cached
>     paths
>   netfilter: flowtable: revalidate cached bridge destinations during GC
>   net: bridge: allow RCU readers of the port STP state
>   net: bgmac: add Northstar IPv4 TCP/UDP NAT flowtable offload
>   net: add KUnit coverage for FA and flowtable path validation
>   docs: net: document Northstar FA setup and NAT qualification
> 
>  .../bindings/net/brcm,bcm4708-fa.yaml         |   52 +
>  .../bindings/net/brcm,bcm5301x-gmac.yaml      |   55 +
>  .../ethernet/broadcom/bcm-ns-fa.rst           |  648 +++++
>  .../device_drivers/ethernet/index.rst         |    1 +
>  MAINTAINERS                                   |    7 +
>  drivers/net/dsa/b53/Kconfig                   |   12 +
>  drivers/net/dsa/b53/b53_common.c              |  520 +++-
>  drivers/net/dsa/b53/b53_fa_test.c             |  124 +
>  drivers/net/dsa/b53/b53_priv.h                |   16 +
>  drivers/net/dsa/b53/b53_regs.h                |   39 +
>  drivers/net/ethernet/broadcom/.kunitconfig    |   24 +
>  drivers/net/ethernet/broadcom/Kconfig         |   39 +
>  drivers/net/ethernet/broadcom/Makefile        |    1 +
>  .../net/ethernet/broadcom/bcm-ns-fa-test.c    |  795 ++++++
>  drivers/net/ethernet/broadcom/bcm-ns-fa.c     | 2209 +++++++++++++++++
>  drivers/net/ethernet/broadcom/bcm-ns-fa.h     |   30 +
>  drivers/net/ethernet/broadcom/bgmac-bcma.c    |    5 +
>  drivers/net/ethernet/broadcom/bgmac.c         |   30 +
>  drivers/net/ethernet/broadcom/bgmac.h         |    2 +
>  include/linux/dsa/brcm.h                      |   34 +
>  include/net/dsa.h                             |    2 +
>  include/net/flow_offload.h                    |   14 +
>  include/net/netfilter/nf_flow_table.h         |   11 +-
>  net/bridge/br_stp.c                           |    9 +-
>  net/dsa/Kconfig                               |   23 +
>  net/dsa/tag_brcm.c                            |  166 +-
>  net/dsa/tag_brcm_test.c                       |  200 ++
>  net/netfilter/Kconfig                         |   15 +-
>  net/netfilter/nf_flow_table_core.c            |   22 +-
>  net/netfilter/nf_flow_table_core_test.c       |  274 ++
>  net/netfilter/nf_flow_table_offload.c         |  174 ++
>  net/netfilter/nf_flow_table_offload_test.c    |  243 ++
>  net/netfilter/nf_flow_table_path.c            |    3 +
>  net/netfilter/nft_flow_offload.c              |    6 +-
>  34 files changed, 5771 insertions(+), 34 deletions(-)
>  create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm4708-fa.yaml
>  create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm5301x-gmac.yaml
>  create mode 100644 Documentation/networking/device_drivers/ethernet/broadcom/bcm-ns-fa.rst
>  create mode 100644 drivers/net/dsa/b53/b53_fa_test.c
>  create mode 100644 drivers/net/ethernet/broadcom/.kunitconfig
>  create mode 100644 drivers/net/ethernet/broadcom/bcm-ns-fa-test.c
>  create mode 100644 drivers/net/ethernet/broadcom/bcm-ns-fa.c
>  create mode 100644 drivers/net/ethernet/broadcom/bcm-ns-fa.h
>  create mode 100644 net/dsa/tag_brcm_test.c
>  create mode 100644 net/netfilter/nf_flow_table_offload_test.c
> 
> 
> base-commit: d1f4b7c6b997c29de67ad7178ababac2328cb1b4
> prerequisite-patch-id: cc5740b3c0df34f00a185bc49b48af0de0b4f246
> prerequisite-patch-id: 4a2aa7a8f7a1670091364bf8856b1286bdd4e371
> prerequisite-patch-id: 4dac987af9eb210ace8e99bf06ce4273995692bb
> prerequisite-patch-id: d322079467996d4b88d7f928251d11869862b32a
> prerequisite-patch-id: bfc2b85226ebd6baac17d44e5909873c908e821c

This series fails to apply cleanly to net-next, so CI checks could not
run. Please rebase onto current net-next and repost v4

