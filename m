Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798377094;
	b=21O76FEHBkamNivw1IsAltxdGN883DXuxF0pLkqB5qlnv1JyBSiRAKPabWdDBmZOntGz
	 CU0wMAaHIbeIxJ/9MSxaHdyvH4vQ35k+Mq+8YrNAQayZz1wdK3q8r6BsNOYZdxTcxB0I0
	 HXzTGTQ5Taszc3xAlGCt2yxrMLcomGz+Whmp67rqMoz199gp2TakaQzhMcWUuPs6O14Lb
	 4PWDoLGRO2JBTR51EFGrfvzwJmJAjrzzyOqmtOcJ8kZxoFPIOjTPdu6O/P7yh1mLCw3vv
	 nURij6+pNGRGOqx+uQtnhDihuQ64v4oYAVEzuu2gpcHHOme4wqq8vFRr7J15tztCDBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798377094;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=yrvET3G/ulDQLMnuKtrWDV2t2GiFyFsygIL7QG7Cmyw=;
	b=hSO2lhDr3i+JVSO4468I6KEWCxIO//FvQPRUoKKZBOzOMX9D8Bi3iGgm6Y3TVSN//YsB
	 sUUOokibnZ8QtbXWrBAbV7dzJ6UngOakxHKUQufIwrKLdQ26rr4hFII18YmvqexNXPW/v
	 uow0MjzzUWgs0W1mKwXr/uCRbyQEyoK0hW9n4m8yNN/Rbn2SZzsJ6xbKD69PA+mBSKOgn
	 WTEODOHwOfa9OLwK2DvQxmJ0Eco40Z6GK3EprDVqvgevr3YAqg9nCvhMqursHWu8wTOnw
	 N45o0gwKSNJVqNHJEEHybuXXzQ1fVJRqYgLIPhe9EjxbXcaNA0Shh+04vQhYLzwSQFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=gawnpVKJ;
	arc=none smtp.remote-ip=195.10.208.46
Received: from mout-b-106.mailbox.org (mout-b-106.mailbox.org [195.10.208.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F23606A31A;
	Sun, 27 Dec 2026 13:11:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41F23606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=gawnpVKJ
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-106.mailbox.org (Postfix) with ESMTPS id 4jy0Gg1dPJzNnW2;
	Sun, 27 Dec 2026 14:11:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1798377083;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yrvET3G/ulDQLMnuKtrWDV2t2GiFyFsygIL7QG7Cmyw=;
	b=gawnpVKJq7547xnfEK9fQKufGyuOfENz63VDaupFROFhP+o/bojMvEjU0/pkrstgEvsNzX
	x5DbEbT0hoymFLVX540ahmTOUoFbad7LhzHwHAXfn3FK19uvEVDE39Rf6Ag+hZuf5YECO2
	vUbde97omaLNmS5GUW8i5Jg42zRf0ZgqdbLHj9HK4uqMhLh6GzZ2smhPgtg3tnC8wipus8
	ie8+lc8d44hIyxNAe1Ov07iPCESFQjQnvHRz0ppW6NOiKjPChffxoty7zvu+XIO7ykXqKl
	Axiv8F3w/1YkEKCfhqDJM6lrs58GHTrp0trlXbLCDYNXnt/DvczjxHfSGRno/w==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: Goetz Goerisch <goetz@goerisch.eu>
Cc: netdev@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	"David S. Miller" <davem@davemloft.net>,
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
	ipv6@lists.monostack.org
Subject: Re: [RFC net-next v3 15/15] docs: networking: add ipxlat guide
Date: Sun, 27 Dec 2026 14:11:12 +0100
Message-ID: <20261227131114.296414-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <31c3a87e-d061-4ea6-bf7e-f2b510dc0d11@goerisch.eu>
References: <cover.1796635693.git.ralf@mandelbit.com> <023c678a7edc75fc3fbea2fb253f193e1b99e11f.1796635693.git.ralf@mandelbit.com> <31c3a87e-d061-4ea6-bf7e-f2b510dc0d11@goerisch.eu>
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
X-Rspamd-Queue-Id: 4jy0Gg1dPJzNnW2

Hi Goetz,

On Tue, 22 Dec 2026 20:48:09 +0100, Goetz Goerisch <goetz@goerisch.eu> wrote:
> Hi Ralf, Antonio, and Daniel,
>
> Thanks for the thorough documentation.
>
> I reviewed the guide against two active IETF v6ops 
> drafts—draft-ietf-v6ops-claton-16 [1] and 
> draft-ietf-v6ops-nat64-wkp-1918-14 [2]
> and have a few inline suggestions regarding WKP behavior, checksum 
> neutrality, and host-side CLAT usage.
> Both drafts are already in the RFC editor queue.

Thanks for the heads up and the review.

> ...
>
> > +RFC 6052 prefix
> > +---------------
> > +
> > +``pref64`` embeds the 32 bits of an IPv4 address into an IPv6 prefix, the
> > +prefix NAT64 deployments advertise as Pref64. With a /96 prefix the IPv4
> > +address forms the last 32 bits::
> > +
> > +    pref64 2001:db8:64::/96
> > +    192.0.2.33 <-> 2001:db8:64::c000:221
> > +
> > +The prefix must have length /32, /40, /48, /56, /64 or /96 and no host bits
> > +set. Shorter prefixes place the IPv4 address around bits 64 to 71, the
> > +reserved "u" octet, which a /96 prefix must leave zero.
> > +
> > +RFC 6052 restricts the Well-Known Prefix ``64:ff9b::/96`` to global IPv4
> > +addresses. ipxlat drops a packet whose translation would use the Well-Known
> > +Prefix for a non-global IPv4 address, such as a private or a documentation
> > +address, and reports it with an administratively prohibited ICMP error.
> > +Local-use deployments can use ``64:ff9b:1::/48`` or a more-specific prefix as
> > +described by RFC 8215, or a network-specific prefix. The examples below use a
> > +network-specific prefix since their documentation addresses are not global.
> > +
>
> draft-ietf-v6ops-nat64-wkp-1918-14 updates RFC 6052 Section 3.1 to lift 
> this restriction so non-globally reachable IPv4 addresses are reachable 
> using 64:ff9b::/96 (and public DNS64).
> Specifically, the draft mandates that CLATs translate non-globally 
> reachable IPv4 addresses under the WKP by default, while PLATs must 
> provide a configuration toggle to allow or drop them.
>
> Before freezing the netlink UAPI, consider making this behavior 
> configurable on the ipxlat object (e.g., via an optional flag to allow 
> non-global IPv4 addresses under 64:ff9b::/96) rather than hardcoding the 
> drop in the kernel.

Good to know that this limitation is being lifted as it makes ipxlat
carry less arbitrary-looking policy, so I'm happy to get rid of this
filter in the next revision. What I'm less convinced about, at least for
now, is making this configurable through an ipxlat-specific UAPI option.

I see [2] mandates it for PLAT, but the knob can also be synthesized
through facilities Linux already exposes, namely nftables rules that
reproduce the drop. That is clunkier than a flag, since it needs a set
of about 15 non-global IPv4 prefixes but a PLAT is likely filtering
bogons already, and RFC 6052 section 5.3 asks that packets to or from
IPv4-embedded addresses get the same filtering as those to or from the
embedded IPv4 addresses, so the drop becomes part of a filter the PLAT
should have anyway. It also keeps ipxlat agnostic of (unsettled) policy
and its UAPI smaller, without ruling out such an option later if needed.

This would of course come with documentation, maybe a "Filtering"
section showing where translated packets meet the IPv4 filters. With the
placement of the PLAT example (6->4 at postrouting, 4->6 at prerouting),
6->4 packets enter IPv4 at LOCAL_OUT rather than FORWARD, so the filter
belongs in an IPv4 output or postrouting chain, while 4->6 replies leave
IPv4 at prerouting before routing, so they need an IPv4 prerouting
filter with a priority before the translation rule's.

Would this work for you?

> > +CLAT
> > +----
> > +
> > +An RFC 6877 CLAT gives IPv4 clients on ``lan0`` connectivity over the
> > +IPv6-only uplink ``wan0``. The LAN is NATed to the CLAT address ``192.0.0.2``,
> > +which an EAM maps to a dedicated IPv6 address, and every remote IPv4 address
> > +is embedded in the PLAT's prefix ``2001:db8:64::/96``::
> > +
> > +    # dedicated, for example one more SLAAC address
> > +    ip -6 addr add 2001:db8:1::c1a7/128 dev wan0 preferred_lft 0
> > +    ip route add default dev wan0
> > +    sysctl -w net.ipv4.ip_forward=1
> > +
> > +    nft -f - <<'EOF'
> > +    table inet clat {
> > +        ipxlat clat0 {
> > +            pref64 2001:db8:64::/96
> > +            eam 192.0.0.2/32 : 2001:db8:1::c1a7/128
> > +        }
>
> Per Section 6.2.1 of draft-ietf-v6ops-claton-16, when acquiring a 
> dedicated CLAT IPv6 address via SLAAC, the node SHOULD choose an 
> Interface ID that is checksum-neutral with the local CLAT IPv4 address 
> (per RFC 6052 Section 4.1).
> Mentioning this here , or under "Control plane", would help userspace 
> implementers avoid checksum recalculation overhead and allow 
> checksum-agnostic protocols to work out of the box.

Sure, I'll both mention it in the control plane section and add a
comment here clarifying that this example's address is not
checksum-neutral (or compute and use an idiomatic one).

> > +
> > +        chain nat44 {
> > +            type nat hook postrouting priority srcnat; policy accept;
> > +            oifname "wan0" ip saddr 192.168.1.0/24 snat ip to 192.0.0.2
> > +        }
>
> Since draft-ietf-v6ops-claton-16 heavily targets end-hosts 
> (desktops/laptops) running CLAT without downstream LAN clients, and 
> given existing eBPF host CLAT implementations for NetworkManager and 
> Android, that ipxlat can eventually replace,
> it might be worth adding a brief note that single-host setups can assign 
> 192.0.0.2/32 (with a 255.255.255.255 netmask per Section 6.1 of the 
> draft) directly to a local interface and omit the nat44 chain altogether.

Yes, will document and add a test for this setup.

Host CLATs may eventually be better served by a different harness of the
same engine, e.g. a device, but that's outside this series.

> > +        chain xlat46 {
> > +            type filter hook postrouting priority srcnat + 10; policy accept;
> > +            oifname "wan0" meta nfproto ipv4 ipxlat name "clat0" drop
> > +        }
> > +
> > +        chain xlat64 {
> > +            type filter hook prerouting priority dstnat + 10; policy accept;
> > +            ip6 daddr 2001:db8:1::c1a7 ipxlat name "clat0"
> > +        }
> > +    }
> > +    EOF
> ...
> > +Overhead and MTU
> > +----------------
> > +
> > +The IPv6 header is 20 bytes larger than an IPv4 header without options, and
> > +28 bytes larger when the translated packet needs a Fragment Header, so an IPv4
> > +packet that fits its path may not fit after translation. A packet with DF set
> > +then gets Packet Too Big feedback, which ipxlat translates into Fragmentation
> > +Needed with the MTU reduced accordingly, while a packet with DF clear is
> > +fragmented by IPv6 output at the translated route's MTU. RFC 7915 suggests
> > +fragmenting such packets to a configurable size, 1280 bytes by default, since
> > +their sender expects no feedback. ipxlat does not implement that size; an MTU
> > +metric on the route, described below, is a coarser workaround, since it also
> > +applies to packets with DF set and to native IPv6 traffic using the route.
> > +
> > +If Packet Too Big feedback is lost on a known path, configure an MTU metric on
> > +the translated-family route. It acts as an administrative ceiling while still
> > +allowing Path MTU Discovery to learn a smaller value::
> > +
> > +    ip -6 route replace 2001:db8:64::/96 via 2001:db8:1::1 dev wan0 mtu 1280
> > +
> > +A CLAT can also advertise a smaller IPv4 MTU to its clients, for example with
> > +the DHCP interface-MTU option, and TCP MSS clamping is another workaround.
>
> Section 8 of draft-ietf-v6ops-claton-16 recommends presenting IPv4 
> applications with an MTU 28 bytes smaller than the IPv6 uplink MTU.
> Mentioning MTU directly on the local IPv4 default route here would cover 
> the end-host CLAT case alongside DHCP for downstream clients.

Good idea, will do.

> > +UDP without checksum
> > +--------------------
> > +
> > +IPv4 permits a UDP checksum of zero while IPv6 does not. ipxlat computes the
> > +missing checksum of an unfragmented datagram. A fragmented one cannot be
> > +completed: its first fragment is dropped with an administratively prohibited
> > +error, and the remaining fragments never reassemble. To drop all checksum-less
> > +UDP instead, as RFC 7915 allows, add a rule ahead of the translation rule::
> > +
> > +    meta nfproto ipv4 udp checksum 0 drop
>
> RFC 7915 Section 4.5 specifies computing the checksum for unfragmented 
> packets as the default behavior while allowing translators to offer a 
> configuration option to drop them instead.
> Clarifying that ipxlat's default matches the RFC 7915 default, and that 
> the nftables rule serves as that optional drop policy, makes the 
> compliance framing even clearer.
>   It is also worth noting that recalculating rather than dropping 
> zero-checksum UDP packets is important in practice, as dropping them can 
> break services like Wi-Fi Calling ([3] draft-ietf-v6ops-6mops-16, 
> Section 7.4.6).

Agreed, I'll note that computing the checksum is the default RFC 7915
describes and that the rule is how to get its optional drop (I'd still
present it in the doc as a consequence of keeping policy out of the
translator rather than as RFC compliance, for the same reason as the WKP
point above). The Wi-Fi Calling case is a good concrete example and I'll
mention it.

> Thanks again for the great work on this series!
>
> Goetz
>
>
> [1] https://datatracker.ietf.org/doc/draft-ietf-v6ops-claton/
> [2] https://datatracker.ietf.org/doc/draft-ietf-v6ops-nat64-wkp-1918/
> [3] https://datatracker.ietf.org/doc/draft-ietf-v6ops-6mops/
>
>

Thank you for your interest in ipxlat!

-- 
Ralf Lici
Mandelbit Srl
