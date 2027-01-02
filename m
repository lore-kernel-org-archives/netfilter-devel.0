Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798880613;
	b=W2hqan4O3bVEHyLTwKkTE4SIatm1bEjVs6KcceH1bAz6gS24EMmXMsikoujUXKuUdaja
	 EiB85frf+6qod84+7Tj3E/Vkg57ynfWdZOAKJ1rOuTyXBL1NNZpwJcqZ+qDjrp+62+091
	 jkGMMAU/+Oe65h5mhHTy0BdUJMpTC9km6C7MQvkttsboM+GkfkdaQ1rY0MmSrzEcvW+Gs
	 4vtJEd3s4xGnecqo16nSPlLthxnFnh1hP6ETbnfi91xjtQTyHWgCeKkF3GLJCHCNgMkcJ
	 Gea+aPmw/O0V4HZtLQemlTZHAEg9hfuc5Fza6NKVPB5SK1zBnxyQ8aSlpT52a6Zce1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798880613;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=uKaofqE0ZdnFKncarzp9u1TCX2d7iErE2gBMfsestZ8=;
	b=WVScgglsg+rDS2Ydd3CAZiHamvWuI6hBmdS85S0wFrYlciKNQFOd3HmgIRI7Dgl07T+A
	 TZRs0QBDBdcQCL9I90fBoGhCWbLUG8Y9Hga4b8IsT9JL6UptmmeP040Qvy5Nph7kfFhEd
	 Q238+j4yEn7as1kpxw+n2AYxaJcCVqhw7Bmd5OebczZUO+O52LUuazO+zdLIpbE3MOjHm
	 cOhVA3ZLljthLpRA0IQGsOgHr8KMoqc0bfzYaIvWMN6E9682Ebk4LrPWruMBgJJpS2IEu
	 X7b3jcmwRyCH2q4Ydz8PJe3plj9SdlWYtwO4QK0KY8hbt/M5JRGc7B/R/KdG36Wbskw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b="xkSIy/Xf";
	arc=none smtp.remote-ip=195.10.208.61
Received: from mout-b-201.mailbox.org (mout-b-201.mailbox.org [195.10.208.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3B3B606A683;
	Sat,  2 Jan 2027 09:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3B3B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=xkSIy/Xf
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-201.mailbox.org (Postfix) with ESMTPS id 4k1ZTj73h4zLmNc;
	Sat, 02 Jan 2027 10:03:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1798880602;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uKaofqE0ZdnFKncarzp9u1TCX2d7iErE2gBMfsestZ8=;
	b=xkSIy/Xf023+e98h7BszC/3CSigc3mw7tNYe27AVULSyoAmHqrvx6O/NEslJ0sqKAY0JnU
	F8Usjyw/2HK9Yz0wyGD/S7YjV414fbjVdhp/1Ap3YEpZJ+mhtBUHfyG+7wo7IiuSHm6S+v
	E2SUvo0UILt1j+D8XNO419u/87qaaZmCsMn2w3elhStKP0Xg6wGjdCZzUaQBqQZSD/O/aY
	9WwnBwo91yGydCF9nCIn/MEPByy4rHHsCzSIwuBypCEzbjFNUhwx4692abj4wncXrhJf5/
	AWeYmgAGHXGBnaYIEBBumcfCRjsmtERc+ahb0GGcpMGiYy3cvqpU7Nyy4AeFGQ==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: Cooper Lees <me@cooperlees.com>
Cc: XavierHsinyuan@outlook.com,
	antonio@mandelbit.com,
	bgalvani@redhat.com,
	coreteam@netfilter.org,
	davem@davemloft.net,
	david@hardeman.nu,
	dsahern@kernel.org,
	dxld@darkboxed.org,
	edumazet@kernel.org,
	fw@strlen.de,
	horms@kernel.org,
	idosch@nvidia.com,
	ipv6@lists.monostack.org,
	jool-list@nic.mx,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	lorenzo@google.com,
	maze@google.com,
	netdev@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	pabeni@redhat.com,
	pablo@netfilter.org,
	phil@nwl.cc,
	toke@kernel.org,
	willemb@google.com,
	ydahhrk@gmail.com,
	Goetz Goerisch <goetz@goerisch.eu>
Subject: Re: [RFC net-next v3 00/15] net: introduce ipxlat stateless IPv4/IPv6 translation
Date: Sat,  2 Jan 2027 10:03:12 +0100
Message-ID: <20270102090313.90460-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <1005DBBD-F3BE-4025-8700-3C3D367A627B@cooperlees.com>
References: <cover.1796635693.git.ralf@mandelbit.com> <1005DBBD-F3BE-4025-8700-3C3D367A627B@cooperlees.com>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4k1ZTj73h4zLmNc

Hi Cooper,

On Thu, 31 Dec 2026 22:19:59 -0600, Cooper Lees <me@cooperlees.com> wrote:
> Thanks for this work. I run stateful NAT64 on two home routers with Jool,
>   built through DKMS for every kernel, and would very much like to replace it
>   with something in-tree. An nf_tables object fits well: the rest of the
>   router's NAT and firewall already lives there.
>
> I tested v3 (applied to a16891a6c2f7, with the ipxlat branches of libnftnl
>   and nftables) in VMs only, not yet on real routers.
>
> nft_ipxlat.sh passes completely (23/23) on a kernel with KASAN and
>   PROVE_LOCKING, with no reports in dmesg.

Thanks a lot for taking the time to test this so thoroughly and for
publishing the test scripts.

> I then tested a PLAT whose public IPv4 address is dynamic, which the guide
>   does not cover. The EAM maps an internal IPv6 address to an internal IPv4
>   address, and ordinary IPv4 masquerade does the rest:
>
>       table inet nat {
>           chain postrouting {
>               type nat hook postrouting priority srcnat; policy accept;
>               ip6 daddr 64:ff9b::/96 snat ip6 to fd00:64::64
>               ip saddr 10.0.0.0/8 oifname { "wan0", "wan1" } masquerade
>           }
>       }
>       table inet nat64 {
>           ipxlat home {
>               pref64 64:ff9b::/96
>               eam 10.64.64.64/32 : fd00:64::64/128
>           }
>           chain out {
>               type filter hook postrouting priority srcnat + 10; policy accept;
>               ip6 daddr 64:ff9b::/96 ipxlat name "home" drop
>           }
>           chain in {
>               type filter hook prerouting priority dstnat + 10; policy accept;
>               ip daddr 10.64.64.64 ipxlat name "home"
>           }
>       }
>
> This worked for everything I tried, behind a drop-by-default stateful
>   forward chain:
>
>    - TCP, UDP and ping, with checksummed 20 MB transfers
>    - connections from the router itself, which my Jool setup cannot do
>    - traceroute, fragmented UDP and ICMP, and a smaller path MTU
>    - zero-checksum UDP replies
>    - new flows after the WAN address changed, and after moving to a second WAN
>    - about 65k concurrent UDP flows to one server port, after which new flows
>      were dropped, as expected with one internal address

That is a very neat composition, and great to hear that WAN address
changes, failover, and router-originated flows all worked out of the
box.

For a standalone example in the guide we'd probably narrow the
masquerade match to "ip saddr 10.64.64.64", and in v4 the hardcoded WKP
non-global check is going away (following Goetz's review), so the same
setup can also reach non-global IPv4 destinations through 64:ff9b::/96.

>   One thing that may deserve a line in the guide: with the pref64 route on the
>   uplink device, as in the PLAT example, the route disappears when that link
>   goes down, and NAT64 stays broken after failing over to another uplink. A
>   route on a device that stays up avoids it.

Right, that's definitely worth calling out in the guide. Putting the
pref64 route on a dummy interface (which stays up across link failover)
looks like the cleanest recommendation for multi-WAN setups, as the
route only steers packets to postrouting, and IPv4 picks the actual
uplink after translation.

> Single-stream TCP over veth in a 4 vCPU VM, median of three 2 second runs in Gbit/s (non-debug kernel, conntrack active in all cases):
>
>                                            offloads on   offloads off
>       routed IPv6                   42.5             10.2
>       NAT44 masquerade      53.1             10.4
>       ipxlat (above)                27.2              6.4
>       Jool 4.1.15                    31.9              6.3
>
> These are rough numbers from a shared machine, but ipxlat is in the same
>   range as Jool even with a NAT stage in each family.

Encouraging to see it in the same ballpark even with two NAT/conntrack
stages. Two seconds is probably too short for steady-state TCP
throughput, so longer runs, a static-pool comparison with a single NAT
stage, and small-packet pps measurements will be interesting to look at
once the design settles, but I must admit I haven't focused on
benchmarks and profiling yet.

> I would like to help this get merged. Would any of these be useful, and is
>   anyone already working on them?
>
>    - JSON support, tests and man page text for the object in nftables
>    - a selftest and guide example for the dynamic address setup above
>    - retesting v4 when it is out

Nobody is working on those yet, and help is very welcome:

- For nftables JSON, tests, and man page: definitely needed before the
  userspace side can be merged, though I'd hold off until the netfilter
  maintainers weigh in on the nf_tables object direction and UAPI so you
  don't end up having to rework it.
- For the dynamic-WAN PLAT guide example and selftest: yes, that would
  fit nicely. I'm updating the PLAT and filtering sections for v4 based
  on Goetz's feedback first, so we can either coordinate on top of v4 or
  you can send a patch once it's posted.
- Retesting v4 (and eventually on a real router if you get the chance)
  would be hugely helpful.

> Later on, and not for this series, it would be nice if the common stateful
>   case were closer to a single masquerade-like statement.

Indeed, that'd be cool, and flowtable offload support would be another
interesting piece of (non-trivial) follow-up work.

Thanks again for the testing and feedback!

-- 
Ralf Lici
Mandelbit Srl
