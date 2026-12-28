Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.247.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466633;
	b=jIjpp6mylK9CKSxijs1MNqzEv1XUcDaOUG/sypcjxcyEIoU4hBIM2VYR1kKrQrkoKIHf
	 y5wQ2biwOJoSOfAezejk12u8gZt371jyfJnEbtx19yBjX1z06f5KLb8KiWo4ArMILNy8C
	 gICCLIjK4K9/hn6JWQbaBmrcwNYBwpSLFEuq14wAFiVkiXi99T2tD2IbAC8WRPmIp9mdl
	 wE4kf7Ty+LHL8Mg9OUNAJFbDomP3WsxBrNmza2zmfzlZV7gkH68x9B3b2G8Vv3LtLQ9/B
	 34AV7QFCI41brH8nm/Auq0zzPuHg09AKyyl8UFuqEmhUCdFIWT5J0e7yBCneENshEzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466633;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-Virus-Scanned:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Queue-Id:
	 X-Rspamd-Action:X-Rspamd-Server:X-NC-CID;
	bh=+X9g0clbUrSFB9Wz4DcfjD7dP2Y+pCe0dfRVK5jDGVE=;
	b=AExrYigCHmq2Rct+y3mQ8pcq9OL3dRp4N96cFWj9/MuMzo19ySlAC3uANjHhVA0wbmjC
	 aJIItdbRj5nMcDlomtDeGiBoCrTXxouOLry5EVr6EDJyq83Mg8ZgmvYYsmMPAZsmsVZMj
	 +BsfYUxPeqY4Oq08akEBXa5L1tUHLDgcksicnrZ3PCaU/vsowAsXHr0jW6Y4Ygt4jlGfj
	 givnjYEUVpDBkJ40z0xbAsD5Fwc7A5ZVVc1uDbEDIqowiFpi259EPr2uvDRFUaAibqoIT
	 7kap4rUv41CQmFxBDUg2l2mgElg69n+n6OCB82wd+I3o9qR57aiWlbGuUlT+uWPHKug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goerisch.eu;
	spf=pass smtp.mailfrom=goerisch.eu;
	dkim=pass header.d=goerisch.eu header.i=@goerisch.eu header.a=rsa-sha256 header.s=key2 header.b=hN7HajQg;
	arc=none smtp.remote-ip=46.38.247.119
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [46.38.247.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85DBF606A31F;
	Mon, 28 Dec 2026 14:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85DBF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=goerisch.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goerisch.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=goerisch.eu header.i=@goerisch.eu header.a=rsa-sha256 header.s=key2 header.b=hN7HajQg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=goerisch.eu; s=key2;
	t=1798466547; bh=CIPTxKScgubZWhg6OWRbsmjxYirGSIASVPsrKa3gFnQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=hN7HajQg1cHsIoT4DF98yU4pBsXsDEFKrZy+xfO6fU/yxpnnQ4/0FlU06iDCL90gm
	 SnTfjV1wwFOqu6LrSQoFmbiXiomaIkGrC6ImQ22W8PJ+DDQ/T+2ldu7Os35fFoEICh
	 8vxGStlLj7d46+s3HaSUYpdCIfo+DlWdDrDPW3GkIdr0YwuNeKg/EVVIqr5UnHa3Wd
	 1qdqHnXz2ce4C5oYKtnlEtGen+bcXrrnrj6J4SShbe0MNMoBheQK65tbIAeUnQTK8u
	 0NTsK04ZE0PKUmZVE3rQK28L+IhVGCqA5jT1OpLoYxCcf49d/racYWk52MxKhLTRlq
	 a9SN/vRu4BWuA==
Received: from mors-relay-8404.netcup.net (localhost [127.0.0.1])
	by mors-relay-8404.netcup.net (Postfix) with ESMTPS id 4jydM75dTbz8J9b;
	Mon, 28 Dec 2026 15:02:27 +0100 (CET)
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8404.netcup.net (Postfix) with ESMTPS id 4jydLN6wSQz4vyh;
	Mon, 28 Dec 2026 15:01:48 +0100 (CET)
X-Virus-Scanned: Debian amavis at policy01-mors.netcup.net
X-Spam-Flag: NO
X-Spam-Score: -2.9
X-Spam-Level: 
Received: from mxe80c.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jydLT6VHHz8tQ0;
	Mon, 28 Dec 2026 15:01:53 +0100 (CET)
Received: from [IPV6:2a02:908:c211:cd18:b34:1c79:af58:76d4] (unknown [IPv6:2a02:908:c211:cd18:b34:1c79:af58:76d4])
	by mxe80c.netcup.net (Postfix) with ESMTPSA id C39A21C438C;
	Mon, 28 Dec 2026 15:01:52 +0100 (CET)
Authentication-Results: mxe80c;
        spf=pass (sender IP is 2a02:908:c211:cd18:b34:1c79:af58:76d4) smtp.mailfrom=goetz@goerisch.eu smtp.helo=[IPV6:2a02:908:c211:cd18:b34:1c79:af58:76d4]
Received-SPF: pass (mxe80c: connection is authenticated)
Message-ID: <5db2e431-4f63-4aeb-ab00-3d7d16010a29@goerisch.eu>
Date: Mon, 28 Dec 2026 15:01:51 +0100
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
To: Ralf Lici <ralf@mandelbit.com>
Cc: netdev@vger.kernel.org, netfilter-devel@vger.kernel.org,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, David Ahern <dsahern@kernel.org>,
 Ido Schimmel <idosch@nvidia.com>, Willem de Bruijn <willemb@google.com>,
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
 <31c3a87e-d061-4ea6-bf7e-f2b510dc0d11@goerisch.eu>
 <20261227131114.296414-1-ralf@mandelbit.com>
Content-Language: en-US, de-DE, en-GB
From: Goetz Goerisch <goetz@goerisch.eu>
In-Reply-To: <20261227131114.296414-1-ralf@mandelbit.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: <179846651333.1953505.3308861878302717531@mxe80c.netcup.net>
X-Rspamd-Queue-Id: C39A21C438C
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd-worker-8402
X-NC-CID: EE23vDwlLSy7M06j4CDHsy1rrcCTS/Kcm6DfycXQpCoX

Hi Ralf,
Thank you for your feedback.

>> draft-ietf-v6ops-nat64-wkp-1918-14 updates RFC 6052 Section 3.1 to lift
>> this restriction so non-globally reachable IPv4 addresses are reachable
>> using 64:ff9b::/96 (and public DNS64).
>> Specifically, the draft mandates that CLATs translate non-globally
>> reachable IPv4 addresses under the WKP by default, while PLATs must
>> provide a configuration toggle to allow or drop them.
>>
>> Before freezing the netlink UAPI, consider making this behavior
>> configurable on the ipxlat object (e.g., via an optional flag to allow
>> non-global IPv4 addresses under 64:ff9b::/96) rather than hardcoding the
>> drop in the kernel.
> 
> Good to know that this limitation is being lifted as it makes ipxlat
> carry less arbitrary-looking policy, so I'm happy to get rid of this
> filter in the next revision. What I'm less convinced about, at least for
> now, is making this configurable through an ipxlat-specific UAPI option.
> 
> I see [2] mandates it for PLAT, but the knob can also be synthesized
> through facilities Linux already exposes, namely nftables rules that
> reproduce the drop. That is clunkier than a flag, since it needs a set
> of about 15 non-global IPv4 prefixes but a PLAT is likely filtering
> bogons already, and RFC 6052 section 5.3 asks that packets to or from
> IPv4-embedded addresses get the same filtering as those to or from the
> embedded IPv4 addresses, so the drop becomes part of a filter the PLAT
> should have anyway. It also keeps ipxlat agnostic of (unsettled) policy
> and its UAPI smaller, without ruling out such an option later if needed.
> 
> This would of course come with documentation, maybe a "Filtering"
> section showing where translated packets meet the IPv4 filters. With the
> placement of the PLAT example (6->4 at postrouting, 4->6 at prerouting),
> 6->4 packets enter IPv4 at LOCAL_OUT rather than FORWARD, so the filter
> belongs in an IPv4 output or postrouting chain, while 4->6 replies leave
> IPv4 at prerouting before routing, so they need an IPv4 prerouting
> filter with a priority before the translation rule's.
> 
> Would this work for you?

[2] updates WKP prefix handling to:

- CLAT MUST translate non-global IPv4 addresses using WKP unless there 
is a configuration option.

- PLAT MUST translate unless disabled by configuration option.

Having the filtering separate from ipxlat for PLAT use case, is fine for 
me, as long as for the CLAT use case it is always translated.

Thank you for considering.

> Host CLATs may eventually be better served by a different harness of the
> same engine, e.g. a device, but that's outside this series.

Possibly.
Currently we have 3 eBPF implementations for CLAT and two out of tree 
kernel modules. With ipxlat being available they could be potentially 
replaced.

> Agreed, I'll note that computing the checksum is the default RFC 7915
> describes and that the rule is how to get its optional drop (I'd still
> present it in the doc as a consequence of keeping policy out of the
> translator rather than as RFC compliance, for the same reason as the WKP
> point above). The Wi-Fi Calling case is a good concrete example and I'll
> mention it.

Please note that an update [4] to RFC7915 is also underway.

>> [1] https://datatracker.ietf.org/doc/draft-ietf-v6ops-claton/
>> [2] https://datatracker.ietf.org/doc/draft-ietf-v6ops-nat64-wkp-1918/
>> [3] https://datatracker.ietf.org/doc/draft-ietf-v6ops-6mops/
[4] https://datatracker.ietf.org/doc/draft-ietf-v6ops-rfc7915-bis/

> Thank you for your interest in ipxlat!

Looking forward ipxlat being available.

Best regards,
Goetz
