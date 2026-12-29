Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544609;
	b=kUiFdWjru1978MqosIDFlAhiFIS/nAtA883S5otJkBepf33kn014EG4m46/hYeOWnIta
	 dbzv0LRFM1VSnoca9ccV6hwmqd4yN/zPGUcn4DvymO9mRJOuppIj0Fwr2qwCpnADewmhJ
	 DAsFpUrJQJeUV8HEJdZt2nMDyp1bCVb7y9Rh8TLa9fyMkUvuvvhH6IzrufucGR87GR/FI
	 h0wOC09MFQtYAjEJrstlgHkYIcmKNDgOzB9Xa1MYPSkVTdaskjZ4Tzl7KkvWFZsCAZHMQ
	 jYY75zeJz3GEn7Onbig0HCF2JuWC6ouxRkx0xeDIYcUybm96ekGUC9RmJwoYCGE+7Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544609;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=EyDxQ+byk4DHgvnsF271V/KzkdOsE90+dHKfAAPvoI8=;
	b=jW8Dqiy4Y3eroKLMx/unSDGVj7vFFm5CmcopeJrCdC0frh6GE/Yz871NtFdmRlasAg93
	 AkmGDawt6iAPnbsYMXb6f3eI6vJyLwkapygmRkLLfA83SNMT6/tUHZT5ht0mRaKGkbgIy
	 nS9sNjma4CrAcfSqyDoeTLlzETh/GSofc++09wyFEgKwJTMLsGYcoQn/sI4KD3MSqOpVJ
	 Zp6k1zNXJvHhP7Cv5lBUOpojs+r8qjaB6Xpkijtodb8zPZLFn7zA7+QLkuNtggiV+MdeR
	 gcBNAY0VF/+YAYm074G1Xho4SDhy1a+K35pkT7NmUyoaLu/qfn9fkJXBY4HFGNwa+gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=PhpynCav;
	arc=none smtp.remote-ip=195.10.208.40
Received: from mout-b-210.mailbox.org (mout-b-210.mailbox.org [195.10.208.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F2B1606A31F;
	Tue, 29 Dec 2026 11:43:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F2B1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=PhpynCav
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-210.mailbox.org (Postfix) with ESMTPS id 4jzBDF03BfzFqct;
	Tue, 29 Dec 2026 12:43:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1798544605;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EyDxQ+byk4DHgvnsF271V/KzkdOsE90+dHKfAAPvoI8=;
	b=PhpynCav2h0vXzs2lxrCy9vNqbViOympmYenVH3WVJbpCjIFkxyPV1gT9Amp78pCYx6jIF
	GMtoWOxyLz/gCgEVo05qb+0fvy/od+zecYqSW2JuB6ZBQyJHuPvsBnqa99G5Y7J1QR+ARM
	CNq4Z+oa5phCZ72XP3G5syVKEZvCxd5nxKg4pskJKnBhXzScWZ4/P002Dpn5oJzWqEd/RK
	pmONZ+P8Fq+Em/8p23d6yInMJ09/iCl7f8sVGiQTadoFeRN8k+2SlCi3aBoSGAImgTcrDI
	i8UAnqPn3prNopBT7hPbd2Dk8TDFUNVSUfenvdzzWKYB1mUyzJK/kXUY6nSoFA==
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
	bpf@vger.kernel.org,
	Florian Westphal <fw@strlen.de>
Subject: Re: [PATCH RFC net-next v3 4/5] netfilter: nft_payload: fix L4 csum update for CHECKSUM_PARTIAL
Date: Tue, 29 Dec 2026 12:43:15 +0100
Message-ID: <20261229114315.391842-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229091148.1522972-5-lvjunyu@cmss.chinamobile.com>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com> <20261229091148.1522972-5-lvjunyu@cmss.chinamobile.com>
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
X-Rspamd-Queue-Id: 4jzBDF03BfzFqct

Code looks good aside from the two comment nits:

On Tue, 29 Dec 2026 17:11:47 +0800, lvjunyu <lvjunyu@cmss.chinamobile.com> wrote:
> +	/* Only reached for a network header rewrite, i.e. a pseudo-header
> +	 * change.  The helper updates the seed at the offload target as
> +	 * a seed and any other field (LCO, fraglist GRO) as a complete
> +	 * checksum, which the open-coded update did not.
> +	 */

Comparing to the previous implementation is out of place in a comment
and the commit message explains it in detail, so I'd drop "which the
open-coded update did not".

> +	inet_proto_csum_replace_by_diff(sum, skb, csum_sub(tsum, fsum), true,
> +					nft_pf(pkt) == NFPROTO_IPV6);
>  
> +	/* A complete checksum that folds to zero is stored as
> +	 * CSUM_MANGLED_0, as nft_csum_replace() does on the other path.
> +	 */
> +	if (*sum == 0 && !skb_csum_is_seed(skb, sum))
> +		*sum = CSUM_MANGLED_0;
>  	return 0;
>  }

nit: Similarly to v2 5/5, this code is self-explanatory.

-- 
Ralf Lici
Mandelbit Srl
