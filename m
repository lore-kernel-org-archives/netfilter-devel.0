Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798473125;
	b=bSN8kZVE4FspM9Mj8JkdGcT4PUbrz0r0WIdwSPhZDJi44NbFU9MZkxi37IYHt7jH/Gsc
	 R2kE0WAXovliSkZLVKGj4dqKlcnq3CrGARwcZhOfBRvdgkZHAb4k51HRxdSUj0ZKyB6RJ
	 d/gM+ExSmRcM970WtbE5Qk8Pr5l/fdaOhU/R7nXIhJPmqQVMkDEGr5Kn5K0lGGqVfMZgX
	 cWDmncTNrGT5bUSikpe84rWImExIJbQnkqgQVLTpbS0PL9FdO+j+kcDphmgqn0s2966GI
	 kvW3vXgsaNfrkwpwF/1/GbVjTtA4pyol54VDMN1vReuk4Faq463rXaXUFpAwfJ5Fnhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798473125;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=ebezGkBJHKjIDuVQM4C1mtuWD0T7RfAWkNfxZm4bgTc=;
	b=Ct3xoPfiSb3WyH/5+vMcEIB/FIsDMzIoDomWS14SNRH2GuJZZPzf88mQ7fAZWWTa2Ge1
	 EzEImW058J7lvLCmO1IHzrmHyPlETWHOqQVMPUSa+UJDsQFLVpfQlooahlTVItm52dzSS
	 w2gkIng9bI8E2WE6C4diY8MlaGf6f/3KCj90gb3gB9vtI0LAHCJ9oMpjMIOIDVKCO7hWq
	 pv/qeOg9Hq5JXYAhPExNHx2eeYMqr0iK7/jkfP54ZuHFZxpTpwkDa6cO7Hp4jP1BhRWsI
	 1U7UukkswK4bR7a9AETK6ZZw6T8AqjfAqJS166r+chxNms5zF9WEpqztknxSBtMG8Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=0C0dvmCR;
	arc=none smtp.remote-ip=195.10.208.47
Received: from mout-b-107.mailbox.org (mout-b-107.mailbox.org [195.10.208.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D731A606A31F;
	Mon, 28 Dec 2026 15:52:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D731A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=0C0dvmCR
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-107.mailbox.org (Postfix) with ESMTPS id 4jygnS0tpkz3ys3;
	Mon, 28 Dec 2026 16:51:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1798473116;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ebezGkBJHKjIDuVQM4C1mtuWD0T7RfAWkNfxZm4bgTc=;
	b=0C0dvmCR78KDG1Pj6M2B/ETV/2oj09PZxfY81dvU1IgnRW+lPHjLTvlRlvGTMLQDYFz/Rh
	tDKJLJEM94xO0jxl16xhEimu7aXjGuMui255F2YXVa3nAKt2BWWX8wF3OUlg77yQnzchyq
	5mxNs2B3Y27fzBO1crA6hSUrCl+nCmFEmi6tmATjcQMvGMXkAyupjoDriGmCD+S6CosPCI
	MF0sS6P6PvUK8IDYmhDtkir7mJw6CZQKxlkCklNt9Zc7rdpdtnIARtzKGXCpMTa6u1qpvw
	l3jazydLGO4LQTy5qOIJ6nCJnY/3biIQ/YIrKdOxutBEVkBJ1tKVQj7dS98xgw==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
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
	Florian Westphal <fw@strlen.de>
Subject: Re: [PATCH RFC net-next v2 4/5] netfilter: nft_payload: fix L4 csum update for CHECKSUM_PARTIAL
Date: Mon, 28 Dec 2026 16:51:45 +0100
Message-ID: <20261228155146.742835-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228024749.1312869-5-lvjunyu@cmss.chinamobile.com>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com> <20261228024749.1312869-5-lvjunyu@cmss.chinamobile.com>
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
X-Rspamd-Queue-Id: 4jygnS0tpkz3ys3

Just a couple of nits.

On Mon, 28 Dec 2026 10:47:48 +0800, lvjunyu <lvjunyu@cmss.chinamobile.com> wrote:
> diff --git a/net/netfilter/nft_payload.c b/net/netfilter/nft_payload.c
> index 5b76af68b704..310b425785fb 100644
> --- a/net/netfilter/nft_payload.c
> +++ b/net/netfilter/nft_payload.c
> @@ -742,8 +742,32 @@ static int nft_payload_l4csum_update(const struct nft_pktinfo *pkt,
>  					      tsum);
>  		}
>  	} else {
> -		sum = ~csum_fold(csum_add(csum_sub(csum_unfold(sum), fsum),
> -					  tsum));
> +		__sum16 *csump;
> +
> +		/* Under CHECKSUM_PARTIAL this is only reached for a network
> +		 * header rewrite, i.e. a pseudo-header change.  Let the
> +		 * helper tell the seed at the offload target apart from a
> +		 * complete checksum (LCO, fraglist GRO).  It writes the
> +		 * field in place, so make it writable first;
> +		 * skb_ensure_writable() may move skb->data.
> +		 */
> +		if (skb_ensure_writable(skb, l4csum_offset + sizeof(sum)))
> +			return -1;
> +
> +		csump = (__sum16 *)(skb->data + l4csum_offset);
> +		inet_proto_csum_replace_by_diff(csump, skb,
> +						csum_sub(tsum, fsum),
> +						true,
> +						pkt->state->pf == NFPROTO_IPV6);

nit: Rather than accessing the pf like that, what about using
nft_pf(pkt) for consistency with the other functions around here?

> +		/* A complete checksum that folds to zero must be stored as
> +		 * CSUM_MANGLED_0: for IPv6 UDP and UDP-Lite zero is not a
> +		 * valid checksum, and for IPv4 UDP it would turn a
> +		 * checksummed packet into a nocheck one.  A seed may
> +		 * legitimately be zero and must not be mangled.
> +		 */
> +		if (*csump == 0 && !skb_csum_is_seed(csump, skb))
> +			*csump = CSUM_MANGLED_0;
> +		return 0;
>  	}
>  
>  	if (skb_ensure_writable(skb, l4csum_offset + sizeof(sum)) ||

nit: Since skb_ensure_writable is already called here for the
non-CHECKSUM_PARTIAL case, what do you think about pulling it up and
reshaping the function like below (comments omitted for brevity)? That
also avoids the unused skb_copy_bits on the CHECKSUM_PARTIAL path and
drops skb_store_bits altogether:

static int nft_payload_l4csum_update(const struct nft_pktinfo *pkt,
				     struct sk_buff *skb, __wsum fsum,
				     __wsum tsum)
{
	unsigned int l4csum_offset;
	__sum16 *sum;

	if (nft_payload_l4csum_offset(pkt, skb, &l4csum_offset) < 0)
		return 0;

	if (skb_ensure_writable(skb, l4csum_offset + sizeof(*sum)))
		return -1;

	sum = (__sum16 *)(skb->data + l4csum_offset);

	if (skb->ip_summed != CHECKSUM_PARTIAL) {
		nft_csum_replace(sum, fsum, tsum);
		if (skb->ip_summed == CHECKSUM_COMPLETE) {
			skb->csum = ~csum_add(csum_sub(~(skb->csum), fsum),
					      tsum);
		}
		return 0;
	}

	inet_proto_csum_replace_by_diff(sum, skb, csum_sub(tsum, fsum), true,
					nft_pf(pkt) == NFPROTO_IPV6);
	if (*sum == 0 && !skb_csum_is_seed(sum, skb))
		*sum = CSUM_MANGLED_0;
	return 0;
}

-- 
Ralf Lici
Mandelbit Srl
