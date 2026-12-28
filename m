Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469577;
	b=ctPvM+SNSisbT7Cpr/lEgic3zHaqLljOarcKKDw9tnSZ44pUcIJ2zoIKm80J9kjylT2V
	 Z2c8EmDvMpisUbLcTcN07wFRXHnEYt9nMeCLzpdrXZj3rIZfIuhl6PWE0BkpqnI2AkP19
	 fUWg+6cR3Km+XAp3ZuojeHApn6WZSHj8RoHpYD3XTZjHwKg54dxGEILCCUGjDosw73NCy
	 7Y6o/PyPty6yrdrHL3uA6KizHxiEZEqhHNPU+xFfxNj/qYXpW/MkSXmKRP1tdKs7/7BLp
	 K0KTmzh0GD5K/H2tv1V2gwfQiCwb4aWUV1tw8u1HMefyObmGRXJrpBv6/OUSAVWl/5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469577;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=IJDZ/fV0eWEnl/ZNtNyUCSy9h5XvU/hEcBmihLp3cRw=;
	b=qnFWyP79OKEP3LDmLmDepzNQUU1NYFfmhMFfEPHSEbyA18BaDocCP14P0oH+3jObrbck
	 nsjfJmpEG2sPbEtOjXyKrLcLUd/tsb85jE+UskeH4+mHF3rSj2+5Nelt/Tk+0Cgb7KLEF
	 dQWur4jOYUIRvApaBaE+54l2WwO8VvoRUsRfUzeVLm6E2+pKqDYWv1ET6JSzfgEsGrioW
	 wOUzwVddLW499kyhjH8BLva/QMIvSTYX3qDXPs0QN62dPHGTeidsNMYHNwLU8rn5bNQPa
	 uMoFXkkmVhNBo2gKROnsTx/Izw5sHbYaWu/2M2Sjha/cuxA8HdEiYS4nLpyiIn0J3pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=ejJz0+vD;
	arc=none smtp.remote-ip=195.10.208.55
Received: from mout-b-110.mailbox.org (mout-b-110.mailbox.org [195.10.208.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2F45606A31F;
	Mon, 28 Dec 2026 14:52:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2F45606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=ejJz0+vD
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-110.mailbox.org (Postfix) with ESMTPS id 4jyfT852kmzNm0b;
	Mon, 28 Dec 2026 15:52:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1798469564;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IJDZ/fV0eWEnl/ZNtNyUCSy9h5XvU/hEcBmihLp3cRw=;
	b=ejJz0+vDy0dinZNQb41cC9q80QozUrsF0IDjACm3szUIL2yTYyKgQc/vtpqcubNgbu2mg/
	tl6jDdaGQZgY61e7uQsl3sHp+mcsHOg2Bhm5qU5mzkjH1n6oM1yq+ZVzQ11LjfauWI4QBs
	eAJ5wRjuN8CslXfdMHiZ9fb15BzQe0Bo+ksSWpJ0UpW2wUXthQxVNvYr3u9OK2CGi/Kj+P
	xCvP05MIPpn4rTIaEBmw/nrVcSG0Lm1Yr59M4XM3f1yicJ3h8YTObdj2Maq8kivVLIKDtj
	+tSy46ucx4GTFjcMlxETtQ2oNwNPZON3ZPTD96tqIBsaKJn/j3Posl3PQqlpXw==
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
	bpf@vger.kernel.org
Subject: Re: [PATCH RFC net-next v2 1/5] net: update complete checksums in inet_proto_csum_replace*()
Date: Mon, 28 Dec 2026 15:52:30 +0100
Message-ID: <20261228145236.661743-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228024749.1312869-2-lvjunyu@cmss.chinamobile.com>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com> <20261228024749.1312869-2-lvjunyu@cmss.chinamobile.com>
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
X-Rspamd-Queue-Id: 4jyfT852kmzNm0b

Hi Lvjunyu,

Thanks for addressing this with a core fix.

On Mon, 28 Dec 2026 10:47:45 +0800, lvjunyu <lvjunyu@cmss.chinamobile.com> wrote:
> +static inline bool skb_csum_is_seed(const __sum16 *sum,
> +				    const struct sk_buff *skb)

Every skb_* helper in this file takes skb as the first argument so I
think (skb, sum) would be more idiomatic.

> +{
> +	unsigned char *target = skb_checksum_start(skb) + skb->csum_offset;

This reads skb->csum_start/skb->csum_offset even when ip_summed !=
CHECKSUM_PARTIAL (when that union holds skb->csum instead). For
instance, if skb->csum is 0xffff8000 it forms a pointer well past the
end of skb->head (formally UB even without dereferencing). If instead
skb->csum isn't set (for CHECKSUM_NONE) it may cause an uninitialized
read under KMSAN.

> +	unsigned int gso_type = skb_shinfo(skb)->gso_type;

Maybe the compiler optimizes this away (although it's not guaranteed)
but, as discussed in the former series, I don't see a good reason for
potentially loading the shinfo cold cache line even on the
non-CHECKSUM_PARTIAL and common non-encapsulated paths.

Since gso_type is needed only once, inlining its access in the return
statement would make this both clearer and safer.

> +
> +	if (skb->ip_summed != CHECKSUM_PARTIAL)
> +		return false;
> +
> +	if (sum == (const __sum16 *)target)
> +		return true;

Nit: this cast (unsigned char * -> const __sum16 *) and similarly below,
increases alignment from 1 to 2 bytes and converting a pointer to a type
with stricter alignment when the address isn't aligned for that type is
UB, even without dereferencing it. Most likely on x86/arm64 the
generated instruction is identical, so it's mostly a C hygiene /
-Wcast-align / UBSan-alignment point, but reversing the cast (that is,
casting sum to const unsigned char *) is well-defined and costs nothing.

> +
> +	return (gso_type & (SKB_GSO_UDP_TUNNEL_CSUM | SKB_GSO_PARTIAL)) ==
> +		SKB_GSO_UDP_TUNNEL_CSUM &&
> +	       sum < (const __sum16 *)skb_checksum_start(skb);
> +}
> +
>  static inline int skb_transport_offset(const struct sk_buff *skb)
>  {
>  	return skb_transport_header(skb) - skb->data;
> diff --git a/net/core/utils.c b/net/core/utils.c
> index dd86913988f4..8593b6012d6d 100644
> --- a/net/core/utils.c
> +++ b/net/core/utils.c
> @@ -432,10 +432,30 @@ void inet_proto_csum_replace4(__sum16 *sum, struct sk_buff *skb,
>  			skb->csum = ~csum_add(csum_sub(~(skb->csum),
>  						       (__force __wsum)from),
>  					      (__force __wsum)to);
> -	} else if (pseudohdr)
> -		*sum = ~csum_fold(csum_add(csum_sub(csum_unfold(*sum),
> -						    (__force __wsum)from),
> -					   (__force __wsum)to));
> +	} else if (skb_csum_is_seed(sum, skb)) {
> +		/* A pseudo-header seed: update it as such for the fields
> +		 * it covers; other fields lie within the range that is
> +		 * checksummed, which needs no update.
> +		 */
> +		if (pseudohdr)
> +			*sum = ~csum_fold(csum_add(csum_sub(csum_unfold(*sum),
> +							    (__force __wsum)from),
> +						   (__force __wsum)to));
> +	} else {
> +		/* A complete checksum: the LCO checksum of a locally
> +		 * generated encapsulated packet, or a transport header
> +		 * aggregated by GRO or embedded in an ICMP error.  Update
> +		 * it in place, as on the non-CHECKSUM_PARTIAL path.
> +		 *
> +		 * Zero is a valid checksum value here, and a chained update
> +		 * must not lose a zero intermediate result, so the field is
> +		 * not skipped.  A UDP checksum of zero means that the
> +		 * checksum is disabled and cannot be told apart from a
> +		 * complete checksum of zero; callers that may rewrite a
> +		 * disabled UDP checksum test for it before calling.
> +		 */
> +		csum_replace4(sum, from, to);
> +	}

Instead of adding this else statement, you could handle the complete
checksum case directly inside the pre-existing if (skb->ip_summed !=
CHECKSUM_PARTIAL) branch by simply changing the condition to if
(!skb_csum_is_seed(skb, sum)). That collapses both branches into one
(since skb->ip_summed == CHECKSUM_COMPLETE is false under
CHECKSUM_PARTIAL, skb->csum is still untouched for LCO), turns replace16
and replace_by_diff into 1-line diffs, and automatically gets rid of all
the redundant comments, whose rationale now lives in the
skb_csum_is_seed kdoc.

The same idea applies to the other 2 helpers.

-- 
Ralf Lici
Mandelbit Srl
