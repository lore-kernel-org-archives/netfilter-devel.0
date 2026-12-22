Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.164
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968901;
	b=w6dgmIf2vwDSWY3ZpAR6wtB4dO7zVuMiotOCkOO4MJYRsFVduBGmPomO4fmUZFULHRJ/
	 Ba0avXiecmK+cwPYO/wzroKltzSIptLNIFdSaDYnsdR0veUK9VRrjEnYFS3/yF2BzPUGl
	 By1pEjGOpjKQe6aYlJRrYNv9t7Lqc9G/vTqxTPN4c4l0axK4NCorPDwiYI8zxY+RWJrpW
	 GpeJGYbwqAhDIVbeBZ63Z654Weh9iS72Rrdf6CelUCyJBa0QaeLKlxz0xUkBgho9dDxAF
	 ryXiKhzx3Erps/TBi4BWtkM0zuLmJrRlpevM/ycJN714dTwtTnRkBSsdXWVLUcBQ7Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968901;
	h=DMARC-Filter:Received:Received:Received:Received-SPF:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-PPP-Message-ID:X-Rspamd-Queue-Id:X-Rspamd-Server:X-Rspamd-Action:
	 X-NC-CID:X-MORS-Enabled:X-MORS-DOMAIN:X-MORS-HOSTING:X-MORS-USER;
	bh=rafBIpfsoTX4cquEtQ9zb4FC+C0SzEHND5rDJk6Dhdc=;
	b=o6IUdgSiCtKeo+RzmmXIeLgh5D8M2Uc07yDvHRU3Xw/SJd/JknAFs5N+TGQlkIzmeTVb
	 3/3KJH09SHv6QupCCbBTw7WOP6Lx6blYxsi83ayGp97ltozqvudTZ7GvBVaTW3txA/Zjn
	 LxN34RO0v5c59/RP/DW3JJ/ORuLslij3gEKP+TktZGyC0cevsicix+vzgqyzXn81O/oQU
	 rnFhERFfkOYrP0Eywn0sjwG0Q03wgYFemR6Kfc17Nxh6BEWSjFpEaLlAbMU23p3LiofQK
	 Y2CTeEhr9bFiH20U3KeOji0tASm9TNPeQL//+t33v5Dl1tTcg8Rnjv4kmpam7awR/Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goerisch.eu;
	spf=pass smtp.mailfrom=goerisch.eu;
	arc=none smtp.remote-ip=188.68.63.164
Received: from mors-relay-8202.netcup.net (relay.yourmailgateway.de [188.68.63.164])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F1F606A31A;
	Tue, 22 Dec 2026 19:48:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1F1F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=goerisch.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goerisch.eu
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jv5Js4LTVz4PFd;
	Tue, 22 Dec 2026 20:48:13 +0100 (CET)
Received: from mxe80c.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jv5Jq5dw3z8sjR;
	Tue, 22 Dec 2026 20:48:11 +0100 (CET)
Received: from [IPV6:2a02:908:c211:cd18:eeea:fbc1:69b7:1f6e] (unknown [IPv6:2a02:908:c211:cd18:eeea:fbc1:69b7:1f6e])
	by mxe80c.netcup.net (Postfix) with ESMTPSA id 57BA81C1539;
	Tue, 22 Dec 2026 20:48:10 +0100 (CET)
Authentication-Results: mxe80c;
        spf=pass (sender IP is 2a02:908:c211:cd18:eeea:fbc1:69b7:1f6e) smtp.mailfrom=goetz@goerisch.eu smtp.helo=[IPV6:2a02:908:c211:cd18:eeea:fbc1:69b7:1f6e]
Received-SPF: pass (mxe80c: connection is authenticated)
Message-ID: <31c3a87e-d061-4ea6-bf7e-f2b510dc0d11@goerisch.eu>
Date: Tue, 22 Dec 2026 20:48:09 +0100
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC net-next v3 15/15] docs: networking: add ipxlat guide
To: Ralf Lici <ralf@mandelbit.com>, netdev@vger.kernel.org,
 netfilter-devel@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
 Willem de Bruijn <willemb@google.com>,
 Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>,
 Phil Sutter <phil@nwl.cc>, coreteam@netfilter.org,
 linux-kernel@vger.kernel.org, =?UTF-8?Q?Toke_H=C3=B8iland-J=C3=B8rgensen?=
 <toke@kernel.org>, Beniamino Galvani <bgalvani@redhat.com>,
 =?UTF-8?Q?Daniel_Gr=C3=B6ber?= <dxld@darkboxed.org>,
 Antonio Quartulli <antonio@mandelbit.com>,
 Xavier Hsinyuan <XavierHsinyuan@outlook.com>,
 =?UTF-8?Q?David_H=C3=A4rdeman?= <david@hardeman.nu>,
 Alberto Leiva Popper <ydahhrk@gmail.com>,
 =?UTF-8?Q?Maciej_=C5=BBenczykowski?= <maze@google.com>,
 ipv6@lists.monostack.org
References: <cover.1796635693.git.ralf@mandelbit.com>
 <023c678a7edc75fc3fbea2fb253f193e1b99e11f.1796635693.git.ralf@mandelbit.com>
Content-Language: en-US, de-DE, en-GB
From: Goetz Goerisch <goetz@goerisch.eu>
In-Reply-To: 
 <023c678a7edc75fc3fbea2fb253f193e1b99e11f.1796635693.git.ralf@mandelbit.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-PPP-Message-ID: <179796889123.510537.12266690545874355579@mxe80c.netcup.net>
X-Rspamd-Queue-Id: 57BA81C1539
X-Rspamd-Server: rspamd-worker-8403
X-Rspamd-Action: no action
X-NC-CID: PiPdZvNNNpG3ky1/tH5IUI/ad9V5HW35XMsQxCsAp0js
X-MORS-Enabled: yes
X-MORS-DOMAIN: goerisch.eu
X-MORS-HOSTING: hosting158205
X-MORS-USER: hosting158205

Hi Ralf, Antonio, and Daniel,

Thanks for the thorough documentation.

I reviewed the guide against two active IETF v6ops 
drafts—draft-ietf-v6ops-claton-16 [1] and 
draft-ietf-v6ops-nat64-wkp-1918-14 [2]
and have a few inline suggestions regarding WKP behavior, checksum 
neutrality, and host-side CLAT usage.
Both drafts are already in the RFC editor queue.


...

> +RFC 6052 prefix
> +---------------
> +
> +``pref64`` embeds the 32 bits of an IPv4 address into an IPv6 prefix, the
> +prefix NAT64 deployments advertise as Pref64. With a /96 prefix the IPv4
> +address forms the last 32 bits::
> +
> +    pref64 2001:db8:64::/96
> +    192.0.2.33 <-> 2001:db8:64::c000:221
> +
> +The prefix must have length /32, /40, /48, /56, /64 or /96 and no host bits
> +set. Shorter prefixes place the IPv4 address around bits 64 to 71, the
> +reserved "u" octet, which a /96 prefix must leave zero.
> +
> +RFC 6052 restricts the Well-Known Prefix ``64:ff9b::/96`` to global IPv4
> +addresses. ipxlat drops a packet whose translation would use the Well-Known
> +Prefix for a non-global IPv4 address, such as a private or a documentation
> +address, and reports it with an administratively prohibited ICMP error.
> +Local-use deployments can use ``64:ff9b:1::/48`` or a more-specific prefix as
> +described by RFC 8215, or a network-specific prefix. The examples below use a
> +network-specific prefix since their documentation addresses are not global.
> +

draft-ietf-v6ops-nat64-wkp-1918-14 updates RFC 6052 Section 3.1 to lift 
this restriction so non-globally reachable IPv4 addresses are reachable 
using 64:ff9b::/96 (and public DNS64).
Specifically, the draft mandates that CLATs translate non-globally 
reachable IPv4 addresses under the WKP by default, while PLATs must 
provide a configuration toggle to allow or drop them.

Before freezing the netlink UAPI, consider making this behavior 
configurable on the ipxlat object (e.g., via an optional flag to allow 
non-global IPv4 addresses under 64:ff9b::/96) rather than hardcoding the 
drop in the kernel.

...

> +CLAT
> +----
> +
> +An RFC 6877 CLAT gives IPv4 clients on ``lan0`` connectivity over the
> +IPv6-only uplink ``wan0``. The LAN is NATed to the CLAT address ``192.0.0.2``,
> +which an EAM maps to a dedicated IPv6 address, and every remote IPv4 address
> +is embedded in the PLAT's prefix ``2001:db8:64::/96``::
> +
> +    # dedicated, for example one more SLAAC address
> +    ip -6 addr add 2001:db8:1::c1a7/128 dev wan0 preferred_lft 0
> +    ip route add default dev wan0
> +    sysctl -w net.ipv4.ip_forward=1
> +
> +    nft -f - <<'EOF'
> +    table inet clat {
> +        ipxlat clat0 {
> +            pref64 2001:db8:64::/96
> +            eam 192.0.0.2/32 : 2001:db8:1::c1a7/128
> +        }

Per Section 6.2.1 of draft-ietf-v6ops-claton-16, when acquiring a 
dedicated CLAT IPv6 address via SLAAC, the node SHOULD choose an 
Interface ID that is checksum-neutral with the local CLAT IPv4 address 
(per RFC 6052 Section 4.1).
Mentioning this here , or under "Control plane", would help userspace 
implementers avoid checksum recalculation overhead and allow 
checksum-agnostic protocols to work out of the box.


> +
> +        chain nat44 {
> +            type nat hook postrouting priority srcnat; policy accept;
> +            oifname "wan0" ip saddr 192.168.1.0/24 snat ip to 192.0.0.2
> +        }

Since draft-ietf-v6ops-claton-16 heavily targets end-hosts 
(desktops/laptops) running CLAT without downstream LAN clients, and 
given existing eBPF host CLAT implementations for NetworkManager and 
Android, that ipxlat can eventually replace,
it might be worth adding a brief note that single-host setups can assign 
192.0.0.2/32 (with a 255.255.255.255 netmask per Section 6.1 of the 
draft) directly to a local interface and omit the nat44 chain altogether.

> +        chain xlat46 {
> +            type filter hook postrouting priority srcnat + 10; policy accept;
> +            oifname "wan0" meta nfproto ipv4 ipxlat name "clat0" drop
> +        }
> +
> +        chain xlat64 {
> +            type filter hook prerouting priority dstnat + 10; policy accept;
> +            ip6 daddr 2001:db8:1::c1a7 ipxlat name "clat0"
> +        }
> +    }
> +    EOF
...
> +Overhead and MTU
> +----------------
> +
> +The IPv6 header is 20 bytes larger than an IPv4 header without options, and
> +28 bytes larger when the translated packet needs a Fragment Header, so an IPv4
> +packet that fits its path may not fit after translation. A packet with DF set
> +then gets Packet Too Big feedback, which ipxlat translates into Fragmentation
> +Needed with the MTU reduced accordingly, while a packet with DF clear is
> +fragmented by IPv6 output at the translated route's MTU. RFC 7915 suggests
> +fragmenting such packets to a configurable size, 1280 bytes by default, since
> +their sender expects no feedback. ipxlat does not implement that size; an MTU
> +metric on the route, described below, is a coarser workaround, since it also
> +applies to packets with DF set and to native IPv6 traffic using the route.
> +
> +If Packet Too Big feedback is lost on a known path, configure an MTU metric on
> +the translated-family route. It acts as an administrative ceiling while still
> +allowing Path MTU Discovery to learn a smaller value::
> +
> +    ip -6 route replace 2001:db8:64::/96 via 2001:db8:1::1 dev wan0 mtu 1280
> +
> +A CLAT can also advertise a smaller IPv4 MTU to its clients, for example with
> +the DHCP interface-MTU option, and TCP MSS clamping is another workaround.

Section 8 of draft-ietf-v6ops-claton-16 recommends presenting IPv4 
applications with an MTU 28 bytes smaller than the IPv6 uplink MTU.
Mentioning MTU directly on the local IPv4 default route here would cover 
the end-host CLAT case alongside DHCP for downstream clients.
...

> +UDP without checksum
> +--------------------
> +
> +IPv4 permits a UDP checksum of zero while IPv6 does not. ipxlat computes the
> +missing checksum of an unfragmented datagram. A fragmented one cannot be
> +completed: its first fragment is dropped with an administratively prohibited
> +error, and the remaining fragments never reassemble. To drop all checksum-less
> +UDP instead, as RFC 7915 allows, add a rule ahead of the translation rule::
> +
> +    meta nfproto ipv4 udp checksum 0 drop

RFC 7915 Section 4.5 specifies computing the checksum for unfragmented 
packets as the default behavior while allowing translators to offer a 
configuration option to drop them instead.
Clarifying that ipxlat's default matches the RFC 7915 default, and that 
the nftables rule serves as that optional drop policy, makes the 
compliance framing even clearer.
  It is also worth noting that recalculating rather than dropping 
zero-checksum UDP packets is important in practice, as dropping them can 
break services like Wi-Fi Calling ([3] draft-ietf-v6ops-6mops-16, 
Section 7.4.6).

Thanks again for the great work on this series!

Goetz


[1] https://datatracker.ietf.org/doc/draft-ietf-v6ops-claton/
[2] https://datatracker.ietf.org/doc/draft-ietf-v6ops-nat64-wkp-1918/
[3] https://datatracker.ietf.org/doc/draft-ietf-v6ops-6mops/

