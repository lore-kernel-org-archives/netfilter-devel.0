Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442636;
	b=psamsZBrGjiXwtyLbeKiPJLYubuoyRNNRtBNu30/ga53ymC5PLio5G2F6DgMPu5TliwI
	 emYOs++FihgZBM/jYx33VCnNkmmhCyRtZN2vxIanq6hclrp4VIPcFYPcyhzfhKSLQ7i2/
	 CPV4NJhBpMWQ3GihyT1ukWJmZE74yano5DqwNRcBd3t5ztff/ve5wurPRJYecCKsPeBOW
	 2hTbdwpCaj/musf7lQ2tmv7fND2NU8F8jZIqFLVjsbhliRUDln1ieoX6NJ/gjAQvOxJ7G
	 v+9R553wDPTbzDSnIJ0Tlgm7kMasm7loDftgrKpvTl6XSrd91G6Vg7dvZXqrB7vNlIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442636;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=IJepi6GCRDqJmeT+sVyH8+dx4dGazr9DcYcs9VSyfsQ=;
	b=ySrjtTaEg7OTva3gZi1HscGfid4WMbNxbUC1x3HLcdAf4NvM3yqOIiwRZ0d7D5FSkDPq
	 WfzOf5JtX4rkutz6+NuSh6HbNEUrD6xkJdcAcAFrOpZDqSSbxSZ4k/4kF6tCev5VpXje2
	 KRtH3E2pLLfYfEiPp+snsU99YK8bhC5swWOuN2eFTZgvrgUpZWrt5T7OhpLH7TmDuUtol
	 akc4sZHet+jgooetWCze4mTrr+k3bqJsQ0C/1PWs4RLmoqSMqLVTzpDcHYDmWUMPPErnB
	 Ze8g3BHb62rhOQspF5c74jTK+3wPK1KRAAMrS1PhWfDR4mQ2wfiU/x16ml3lhF8bT0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=ePF3QCct;
	arc=none smtp.remote-ip=195.10.208.52
Received: from mout-b-203.mailbox.org (mout-b-203.mailbox.org [195.10.208.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FD97606A31D;
	Wed, 16 Dec 2026 17:37:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FD97606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=ePF3QCct
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA512)
	(No client certificate requested)
	by mout-b-203.mailbox.org (Postfix) with ESMTPS id 4jqLhK0Gt3zLlTn;
	Wed, 16 Dec 2026 18:37:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797442625;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IJepi6GCRDqJmeT+sVyH8+dx4dGazr9DcYcs9VSyfsQ=;
	b=ePF3QCctt47c5bIpiLTAXpvlEE/jFe4vlQ2iXjqE/p1EGFdKb36Z3nqJbqBTg5p9lEk7Oh
	yh+rEiaP7RMBdZSmXvOOA4/uxNqDRU4wTn6FPCP04LrV0TLV66SxKsSk3DQzuE/1LGJobU
	eAGyfzrRSSwWKDgWzgbY5CvYwikQxQYHdlwkm1oFVs4LTKz9rOPlPvEvkgwcHXwAiiVjjs
	1fUrC8nU9t2dbSJFwydNuSk50+c5EgZSmvOixCSPJE7josL5j72KVO4KZoPzBBmQV8EHLw
	6gG85MJwEn6FfvxQa1x++FIaiApBDLg48kzy7RakU23t6DUZoCb+SoMtl+810g==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: lvjunyu <lvjunyu@cmss.chinamobile.com>
Cc: pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	netfilter-devel@vger.kernel.org,
	netdev@vger.kernel.org,
	coreteam@netfilter.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v5 1/2] netfilter: nf_nat: Fix stale outer UDP checksum on VXLAN encapsulated packets
Date: Wed, 16 Dec 2026 18:36:53 +0100
Message-ID: <20261216173654.894971-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214110255.103097-2-lvjunyu@cmss.chinamobile.com>
References: <20261214110255.103097-1-lvjunyu@cmss.chinamobile.com> <20261214110255.103097-2-lvjunyu@cmss.chinamobile.com>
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
X-Rspamd-Queue-Id: 4jqLhK0Gt3zLlTn

Hi lvjunyu,

On Mon, 14 Dec 2026 19:02:54 +0800, lvjunyu <lvjunyu@cmss.chinamobile.com> wrote:
> diff --git a/net/netfilter/nf_nat_proto.c b/net/netfilter/nf_nat_proto.c
> index 64b9bac228ea..7a766e9ecc67 100644
> --- a/net/netfilter/nf_nat_proto.c
> +++ b/net/netfilter/nf_nat_proto.c
> @@ -54,9 +54,39 @@ __udp_manip_pkt(struct sk_buff *skb,
>  		portptr = &hdr->dest;
>  	}
>  	if (do_csum) {
> +		/*
> +		 * If this check field is not the CHECKSUM_PARTIAL offload
> +		 * target, it holds a complete checksum.  Locally generated
> +		 * encapsulated packets (non-GSO) reach this state through
> +		 * the LCO branch of udp_set_csum(): uh->check carries the
> +		 * complete outer UDP checksum while csum_start points at
> +		 * the inner transport header.  A UDP header embedded in an
> +		 * ICMP error sees it too when ip_summed refers to the
> +		 * outer (ICMP) header.  In this state:
> +		 *   - nf_csum_update() -> inet_proto_csum_replace4(pseudohdr=true)
> +		 *     takes the pseudo-header branch and applies the address
> +		 *     delta with the wrong sign (to an uncomplemented seed).
> +		 *   - inet_proto_csum_replace2(pseudohdr=false) is a no-op:
> +		 *     neither branch is taken for CHECKSUM_PARTIAL when
> +		 *     pseudohdr is false.
> +		 * Temporarily flip ip_summed so both use the csum_replace*()
> +		 * path that correctly updates the complete checksum.
> +		 */

nit: This comment is quite verbose (and, to a certain degree, those in
2/2 too) and it reads like (and duplicates) the commit message. Given
that additional context can be easily retrieved from git history, if you
end up pursuing the current approach, what about something shorter along
the lines of "LCO skbs carry a complete checksum despite
CHECKSUM_PARTIAL; temporarily flip it to CHECKSUM_NONE so the helpers
update the complete checksum"?

> +		bool lco = skb->ip_summed == CHECKSUM_PARTIAL &&
> +			   !skb_is_gso(skb) &&
> +			   skb_checksum_start(skb) + skb->csum_offset !=
> +			   (unsigned char *)&hdr->check;
> +
> +		if (lco)
> +			skb->ip_summed = CHECKSUM_NONE;
> +
>  		nf_csum_update(skb, iphdroff, &hdr->check, tuple, maniptype);
>  		inet_proto_csum_replace2(&hdr->check, skb, *portptr, newport,
>  					 false);
> +
> +		if (lco)
> +			skb->ip_summed = CHECKSUM_PARTIAL;
> +
>  		if (!hdr->check)
>  			hdr->check = CSUM_MANGLED_0;
>  	}

As pointed out by Sashiko in one of the earlier reviews, I don't think
this is the right approach. Temporarily flipping ip_summed feels like a
hacky workaround that points to a problem in the checksum helpers rather
than in the netfilter code.

The real issue is that the inet_proto_csum_replace*() functions rely on
the broken assumption that CHECKSUM_PARTIAL implies *sum is the
offloaded partial seed, which is not true for LCO (or embedded headers
in ICMP errors). Addressing this directly in net/core/utils.c would fix
this class of bugs for all users at once.

For example, a helper like this (untested):

static bool skb_csum_is_partial(const struct sk_buff *skb, const __sum16 *sum)
{
	if (skb->ip_summed != CHECKSUM_PARTIAL)
		return false;
	if (skb_checksum_start(skb) + skb->csum_offset == (const unsigned char *)sum)
		return true;
	return skb_is_gso(skb);
}

could be used as if (!skb_csum_is_partial(skb, sum)) instead of the
current if (skb->ip_summed != CHECKSUM_PARTIAL) check, and AFAICT it
would fix the core issue without changing behavior for any non-LCO /
non-embedded packets.

Note that checking the offload target before skb_is_gso also has the
minor benefit of avoiding touching another cacheline (skb_shinfo) in the
common non-encapsulated case.

Regards,

-- 
Ralf Lici
Mandelbit Srl
