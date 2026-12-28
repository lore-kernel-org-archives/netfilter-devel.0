Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798471930;
	b=kBnWjiFR/1eKkY0FeahZWuRX1cZQN6LHrTQWZdlOwGKptjabbqfvGsx165kJGhz/IN4j
	 1nPiOXUJVUyC3s8NrskAkZyLSPxwlGwDh7mg1xJNAkYHy0kkXRtddWQ7N1BztKpacSJu9
	 Camax9Z0IvK5luxRyQZv92DgupT9eb5gqTzcaJDBzNjO0571HscknW+8kE74DsJx3UqXX
	 WgN6zAypyQLsTrI/d0a1vEzqpqq4j228PbsNEBpBn5/d5BzAp1OSTuGkIAx2g7kXai8bR
	 sxr3PFf/PECeEe3sO6LaRRFhX5F+ubJjaXMVSrI08TB7hnrs8OyHgkKJO4ROK0suwDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798471930;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=/SYHw4Uvwf98Xpq3Lfvy7P+D4i39PrNUz7JHqQNB2iI=;
	b=gFo5Motb+E5JtvfbezrbBnCv7Mn/uQxvMeXHs9ZubhcNkYRL+ESsRZaiRfOE3CEvNGt9
	 hVXSX6ETcf6DK7hOHRrIGWEHgn3LWIFE7iHD6+F6XJgJDxY+MRllzNVJvjPQXe0CKzNDX
	 byjT0Gnmr4K6SBo3zwADPgclg1cNXdVw5tQmNEF4VGh9BMv9y2X1FJOQo5vRIVx5aAD5n
	 QlpV/kz9hJfco6oWuPdcrFrmp/Fvuei5x9X0INptaOZF5u2W33zOvNjGKqbe7cczOYKNZ
	 BFz9k10+1PicBdG7xx0dTfu2McB1VQsamQ7uIeyMDzVd+sbXdRF7B1PtOQ/SnFfCUKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=oCiE5qj9;
	arc=none smtp.remote-ip=195.10.208.51
Received: from mout-b-206.mailbox.org (mout-b-206.mailbox.org [195.10.208.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A4C5606A31F;
	Mon, 28 Dec 2026 15:32:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A4C5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=oCiE5qj9
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-206.mailbox.org (Postfix) with ESMTPS id 4jygLQ4R97znq;
	Mon, 28 Dec 2026 16:31:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1798471918;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/SYHw4Uvwf98Xpq3Lfvy7P+D4i39PrNUz7JHqQNB2iI=;
	b=oCiE5qj9LxiqLYrQmM6pC8ed3cYD95SWL+vWFyCRfg30ehoIVD9LXrK8gSyIbuwIlcltzI
	A+1z/pQvuErdbDe7h3NLjOTduUwbEpe/X/8SI9jkMJ+5iUARu4WRf4fpAEISSRutfeeAVC
	jtAseGxpdqO9pdFECpVgQQGXmAzzgOspmF2pYJVByTwXJeVpXRv4VJ2S6+nVC32Z6i0VZo
	McJFTsjKOoHLu/v26KodAJu/h+nqxip1QmVzyze2FRwjyL1qUkqIcnSInmKO9U44ToDNew
	yA65OQF0x9/kRu1XvMF75NOIvzORgN59wau89/V615VrwsOTeU9P+hgfyqtcxg==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: lvjunyu <lvjunyu@cmss.chinamobile.com>
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	horms@kernel.org,
	pablo@netfilter.org,
	netfilter-devel@vger.kernel.org,
	bpf@vger.kernel.org,
	Aaron Conole <aconole@redhat.com>,
	Eelco Chaudron <echaudro@redhat.com>,
	Ilya Maximets <i.maximets@ovn.org>,
	Florian Westphal <fw@strlen.de>
Subject: Re: [PATCH RFC net-next v2 3/5] net: leave a disabled UDP checksum alone under CHECKSUM_PARTIAL
Date: Mon, 28 Dec 2026 16:31:47 +0100
Message-ID: <20261228153148.708591-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228024749.1312869-4-lvjunyu@cmss.chinamobile.com>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com> <20261228024749.1312869-4-lvjunyu@cmss.chinamobile.com>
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
X-Rspamd-Queue-Id: 4jygLQ4R97znq

On Mon, 28 Dec 2026 10:47:47 +0800, lvjunyu <lvjunyu@cmss.chinamobile.com> wrote:
> Several callers rewrite the UDP checksum under CHECKSUM_PARTIAL even
> when the checksum field is zero, and turn the zero into CSUM_MANGLED_0:
>
> 	if (uh->check || skb->ip_summed == CHECKSUM_PARTIAL) {
> 		inet_proto_csum_replace*(&uh->check, ...);
> 		if (!uh->check)
> 			uh->check = CSUM_MANGLED_0;
> 	}
>
> A zero UDP checksum means that the checksum is disabled
> (udp_set_csum() with nocheck).  When such a packet is CHECKSUM_PARTIAL,
> its offload target is the inner transport header and the outer field
> stays zero.  0xffff is a valid checksum value, not
> the "no checksum" marker, so the peer verifies a checksum that does not
> match and drops the packet.  Before the previous patch the update
> itself was skipped for a zero field and only the 0xffff remained; now
> the delta is written into the field.
>
> Keep the update for a zero field only when the field holds a
> pseudo-header seed, where zero is a legitimate value that has to follow

But is zero really a legitimate value for the pseudo-header seed? I
don't think a valid UDP CHECKSUM_PARTIAL seed can ever be 0x0000 (proto
= 17 and len >= 8 guarantee a non-zero 1's-complement sum, which always
folds to [0x0001, 0xffff]), as Sashiko also pointed out in [1]. More on
this below...

> pseudo-header changes: the offload target, or the outer UDP checksum of
> a GSO tunnel.  skb_csum_is_seed() identifies both.  A disabled checksum
> is not updated at all.
[...]
> diff --git a/net/ipv6/ila/ila_common.c b/net/ipv6/ila/ila_common.c
> index b78179bfc4c7..435b692cd419 100644
> --- a/net/ipv6/ila/ila_common.c
> +++ b/net/ipv6/ila/ila_common.c
> @@ -96,7 +96,7 @@ static void ila_csum_adjust_transport(struct sk_buff *skb,
>  			struct udphdr *uh = (struct udphdr *)
>  					(skb_network_header(skb) + nhoff);
>  
> -			if (uh->check || skb->ip_summed == CHECKSUM_PARTIAL) {
> +			if (uh->check || skb_csum_is_seed(&uh->check, skb)) {

So the skb_csum_is_seed check here (and at the other sites in this
patch) looks unnecessary for UDP.

Additionally all the call sites handled here (and
udp_partial_csum_update in patch 5) still unconditionally run
if (!uh->check) uh->check = CSUM_MANGLED_0 right afterward, directly
contradicting patch 4's comment that "A seed may legitimately be zero
and must not be mangled."

Finally, on default IPv4 VXLAN/Geneve (nocheck, uh->check == 0, inner
CHECKSUM_PARTIAL), if (uh->check || skb_csum_is_seed(...)) enters
skb_csum_is_seed, misses sum == target, and loads
skb_shinfo(skb)->gso_type on every single packet.

I'd suggest simply using if (uh->check) which matches udp_manip_pkt and
__udpv4_gso_segment_csum and is a single check with zero skb_shinfo
touch.

[1] https://sashiko.dev/#/patchset/20261222092050.523576-1-lvjunyu%40cmss.chinamobile.com?part=1

-- 
Ralf Lici
Mandelbit Srl
