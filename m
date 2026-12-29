Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543727;
	b=uVUiH2hQSIlW8aUt2/uHJ9EPawBA7t6BohI3tf5uxYiYrldF4sUKcemd3RgC3HjGYvuM
	 vqLdegPB2KxWusyt8vp7eEBnTIapMvkFKPsNDYiAW94i7KGoddPS0D9u248DELNA6T1or
	 t7C019Q2ykiIWcu3vwG5zQy0SHuau7OeJoprDY70NZea9ikZIs01s/S+T7T2nK0Y4QRsD
	 zoli2lb7llHCtolyj/yM/3/g925J4ayroO2tVzdKi4YaNEts9b+plFnp/IqBBd9pJqY+0
	 GpLo4/RYwwC4JG3p7II7TVhIB0KvO5TThqZjTw5/K+vTHXWceAUT7xWhQ7M+hCXzPQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543727;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=YpDZAvBxkCAfgBxMkrsyflf7akACpNb9m3NHpJ4eu9c=;
	b=RrhyH8VMMIrlhl8ULfi5SeHYRfDraLDDRzBTo8QX+PDmBcQLZFX1im5ho93tGWoyGAD8
	 crawHd+hiojllic479IxO/fo2v7wsLEtm8DmesJq9d53FvKZxpwzdRjL7MminkKt78uaq
	 GpTH7i2d4ukZ7aut59KWllciLKeuKthSl5wwFoazbHlpHta3dAsxDkFTjW2ec7OeKJwjh
	 9dWG/5W61i1y8p8z7UXy/8GiIrQdtTv/L5kEToQfUVaVJyI/p0NPXN4ynS1+Je3M+COur
	 u+23vyIZMldKMnBoDv4fez9nX/8wAoupXetWQO/CDCHttecxrZqvMP3C4xBkcgB6bVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b="QWk/moLg";
	arc=none smtp.remote-ip=195.10.208.52
Received: from mout-b-203.mailbox.org (mout-b-203.mailbox.org [195.10.208.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BEE1606A31F;
	Tue, 29 Dec 2026 11:28:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BEE1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=QWk/moLg
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA512)
	(No client certificate requested)
	by mout-b-203.mailbox.org (Postfix) with ESMTPS id 4jz9v655LNzLlxh;
	Tue, 29 Dec 2026 12:28:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1798543714;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YpDZAvBxkCAfgBxMkrsyflf7akACpNb9m3NHpJ4eu9c=;
	b=QWk/moLg2n5t+06rQEbEiHEVyW4JWm8AlL1jSmpUNJLD5g+yEjKAC3So2/XmyHKq9CXzlQ
	yfv3IZVD1rcgMcVGq0Pg/ER4xZ05OAFJUPc4JiCeRRanAmUgMMKUP3l27c6qYDoG5jw5Pc
	A78YSmuRLAW7zVbw3NmYXZNba1hul2xXYaPnYLv4+4hDlXjeDjP+6jtjv2Cw5iel8lxUmo
	tzZcZXHgL3NdQWeFWxuow9kO8BTapnX//77PHOY1uq+r6yTXeC7uJ1KzK9MxiFnm1QkPXR
	rqGJ9obv3AeteMDMQnKu9FEVDHW6ZVtu6D29o5qZ4Y28WJUR3Dr1RKe6yiNElg==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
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
	bpf@vger.kernel.org
Subject: Re: [PATCH RFC net-next v3 1/5] net: update complete checksums in inet_proto_csum_replace*()
Date: Tue, 29 Dec 2026 12:28:23 +0100
Message-ID: <20261229112823.367052-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229091148.1522972-2-lvjunyu@cmss.chinamobile.com>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com> <20261229091148.1522972-2-lvjunyu@cmss.chinamobile.com>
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
X-Rspamd-Queue-Id: 4jz9v655LNzLlxh

On Tue, 29 Dec 2026 17:11:44 +0800, lvjunyu <lvjunyu@cmss.chinamobile.com> wrote:
> +/**
> + * skb_csum_is_seed - does @sum hold a pseudo-header checksum seed?
> + * @skb: the socket buffer
> + * @sum: checksum field within the packet data
> + *
> + * Under CHECKSUM_PARTIAL, the device folds the pseudo-header seed into the
> + * final checksum it computes.  Two kinds of checksum fields hold such a
> + * seed:
> + *
> + * - the offload target, the field at csum_start + csum_offset;
> + * - the outer UDP checksum of a GSO tunnel (SKB_GSO_UDP_TUNNEL_CSUM),
> + *   which lies before csum_start.  After a partial segmentation
> + *   (SKB_GSO_PARTIAL) it holds a complete checksum instead, and so does
> + *   a transport header at or after csum_start of a packet aggregated by
> + *   fraglist GRO, which carries the same GSO type.
> + *
> + * Any other checksum field of a CHECKSUM_PARTIAL packet holds a complete
> + * checksum: the LCO checksum of a locally generated encapsulated packet, a
> + * transport header aggregated by GRO, or a header embedded in an ICMP

nit: I think the kdoc body could be trimmed to this part only as the
rest (explaining inet_proto_csum_replace* chaining, udp_manip_pkt, and
UDP seed math) looks out of place here.

Clearly the "Return:" sentence remains.

> + * error.  The helpers update it in place, as on the non-CHECKSUM_PARTIAL
> + * path.  Zero is a valid complete checksum value, and a caller that chains
> + * updates relies on a zero intermediate result being updated by the next
> + * call.  A zero UDP checksum means that the checksum is disabled and cannot
> + * be told apart from a complete checksum of zero, so a caller that may
> + * rewrite a disabled UDP checksum has to test for zero itself, as
> + * udp_manip_pkt() and __udpv4_gso_segment_csum() already do.  A valid
> + * UDP seed is never zero: it is stored as the complement of the folded
> + * pseudo-header sum, which is never 0xffff for a non-zero pseudo-header.
> + *
> + * Return: true if @sum holds a pseudo-header seed, false otherwise.
> + */
> +static inline bool skb_csum_is_seed(const struct sk_buff *skb,
> +				    const __sum16 *sum)
> +{
> +	const unsigned char *start;
> +	const unsigned char *p = (const unsigned char *)sum;

nit: Please use RCT [1].

> +
> +	if (skb->ip_summed != CHECKSUM_PARTIAL)
> +		return false;
> +
> +	start = (const unsigned char *)skb_checksum_start(skb);

nit: I think this is a redundant cast because unsigned char * converts
to const unsigned char * implicitly.

> +	if (p == start + skb->csum_offset)
> +		return true;
> +
> +	if (p >= start)
> +		return false;
> +
> +	return (skb_shinfo(skb)->gso_type &
> +		(SKB_GSO_UDP_TUNNEL_CSUM | SKB_GSO_PARTIAL)) ==
> +		SKB_GSO_UDP_TUNNEL_CSUM;
> +}

Other than these nitpicks the code looks good.

[1] https://docs.kernel.org/process/maintainer-netdev.html#local-variable-ordering-reverse-xmas-tree-rcs

-- 
Ralf Lici
Mandelbit Srl
