Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.27.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030356;
	b=Eohz/yq/8RPD751BK+4G1VoW4psGVsps9RVhtI5wEK4zAWqb0lQfzGyYy3Ktlxj2VzX6
	 BIFsd7m6x9LxM3sLvN7oKqKfXfGYH2bEj1Z4XLkF5//bTLTUNvTCzkvgrAioByVlMbsaQ
	 GJYH9N5ndQ70DTpW3tzVYMEOTIiDZrnqac8RQ1BG/f3DWcBYD6bcyAnZ1LyM2SFDLo8am
	 CL4JLYuQYpsAQVh0pj/AGql0xDpGXBhreTCyBOOD7uy+c7VV3HdjSM4i75zS/mtD4D9tg
	 MrlffQB1f9XkpJbT1knxxsDDFpQGbzlle/Ue0lJXdq9MriMj9JE+mUkZRjJGn4vLupw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030356;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Subject:From:To:Cc:Date:
	 Mime-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:
	 References:X-Mailer:Thread-Index:Thread-Topic:X-Original-Mailer:
	 X-Wm-Sent-Timestamp:Message-ID:Feedback-ID:X-SES-Outgoing;
	bh=X6eA9PaD8munParj9w87HCT0H5qhBVhFREDZ6eGzquc=;
	b=c+t8/OBCJ/O8BuyoxA2q/vlhdxmLAWlp7IAJmWynxe8jFLi6cRQObHNtcsPalGGk+8/l
	 BV6BO/eSMbVkEmE49ayJzFFRQvDPwVQ32QkaYEzR8wZ7a+UQ6lEHFt+XxIt0JG69KJQ8b
	 Ql+vamlseRbrRI2akUchB4Ok3lZQc/hX0g1g/qPYMLd2Vs8tpnH2WNn6owcTh2pEQwreI
	 gPhK8rOGLSFykH+E9tSk2arjv/ha1iqXxocvKPKyVHWBweMV/LTWp4kPRvWwTWg/dYKn0
	 6hku3po+t8Zcbk2V0t4g9Uph7oaG1eG5TcLlWGJWgCoAuvdbLQnOLXbvZwYakKve5bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morkel.me;
	spf=pass smtp.mailfrom=mail.morkel.me;
	dkim=pass header.d=morkel.me header.i=@morkel.me header.a=rsa-sha256 header.s=7oifpgmfn7jta425joldfbiugvoaoocy header.b=FUqqS0zf;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b="Yfr/kxkY";
	arc=none smtp.remote-ip=54.240.27.32
Received: from a27-32.smtp-out.us-west-2.amazonses.com (a27-32.smtp-out.us-west-2.amazonses.com [54.240.27.32])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33148606A31A
	for <netfilter-devel@vger.kernel.org>; Wed, 23 Dec 2026 12:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33148606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=morkel.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.morkel.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=morkel.me header.i=@morkel.me header.a=rsa-sha256 header.s=7oifpgmfn7jta425joldfbiugvoaoocy header.b=FUqqS0zf;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=Yfr/kxkY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=7oifpgmfn7jta425joldfbiugvoaoocy; d=morkel.me; t=1798030355;
	h=Subject:From:To:Cc:Date:Mime-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References:Message-Id;
	bh=69us5UGi58xGFObbWQ2E8Vux95KbULlANk5MDVFEjaY=;
	b=FUqqS0zfbPHNYM0VXpIF/wD2wsqqAujVr6gN9ICU8Z8a0e8KZExl3k4TEw66cvcn
	cKVHqlytii0L8iFshe3+hpTxFmLv2bsF7U2q91VH9GpDOTzj9/fwzE1TG/J0z2QJ2X8
	2peqmJIae/moEhV0eSM//QcFFGlupyB3b9N8yuJc=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798030355;
	h=Subject:From:To:Cc:Date:Mime-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References:Message-Id:Feedback-ID;
	bh=69us5UGi58xGFObbWQ2E8Vux95KbULlANk5MDVFEjaY=;
	b=Yfr/kxkYBW5u19LzcRsACSaoc8LqsbLoy3hqYp7dKjk0s5grMi5RM+X3i2ZubK7c
	l1OvQ8E5g44iXt9WZzVtmH3NgDIAkj/phCEPDe5kPSL6Wt1Z3VAByDM5dZrdcVYzqCw
	PfgEAOMxOvuRUSpwVsyF4LAad5PBhamFPBm2QUiE=
Subject: Re: [PATCH nf-next,v15 3/4] netfilter: flowtable: cache destination
 hw address for XMIT_NEIGH type
From: =?UTF-8?Q?John_Morkel?= <john@morkel.me>
To: =?UTF-8?Q?Pablo_Neira_Ayuso?= <pablo@netfilter.org>
Cc: =?UTF-8?Q?JohnsonRan?= <johnsonrano@gmail.com>, 
	=?UTF-8?Q?Lorenzo_Bian?= =?UTF-8?Q?coni?= <lorenzo@kernel.org>, 
	=?UTF-8?Q?Florian_Westphal?= <fw@strlen.de>, 
	=?UTF-8?Q?Phil_Sutter?= <phil@nwl.cc>, 
	=?UTF-8?Q?John?= <shffr@protonmail.com>, 
	=?UTF-8?Q?netfilter-devel=40vger?= =?UTF-8?Q?=2Ekernel=2Eorg?= <netfilter-devel@vger.kernel.org>
Date: Wed, 23 Dec 2026 12:52:35 +0000
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
In-Reply-To: <20261217004214.3393410-3-pablo@netfilter.org>
References: <20261217004214.3393410-1-pablo@netfilter.org> 
 <20261217004214.3393410-3-pablo@netfilter.org> 
 <20261223125155.72707-1-john@morkel.me>
X-Mailer: Amazon WorkMail
Thread-Index: AQHdktx6lksLOrqBQdSL/rWt1mftzg==
Thread-Topic: [PATCH nf-next,v15 3/4] netfilter: flowtable: cache destination
 hw address for XMIT_NEIGH type
X-Original-Mailer: git-send-email 2.54.0
X-Wm-Sent-Timestamp: 1798030354
Message-ID: <010101a2a2f5ec50-67c0cf15-bb06-4b6d-8e03-3340fc990e1e-000000@us-west-2.amazonses.com>
Feedback-ID: ::1.us-west-2.An468LAV0jCjQDrDLvlZjeAthld7qrhZr+vow8irkvU=:AmazonSES
X-SES-Outgoing: 2026.12.23-54.240.27.32

Hi Pablo,

Thanks for this series. I'm working on tunnel offload for the Airoha
AN7581, which builds on this code, so I ran v15 on nf-next 515197fb5cf9
in QEMU (arm64, KASAN and lockdep). IPIP and IP6IP6 flows no longer
stall when the next hop's neighbour entry is removed, and they now work
with "flags offload". nft_flowtable.sh passes, and there was no splat.

I did run into two regressions though.

1) GRE devices lose the software fast path.

> +	if (info->xmit_type == FLOW_OFFLOAD_XMIT_NEIGH &&
> +	    info->dev->header_ops != &ip_tunnel_header_ops &&
> +	    !nft_is_valid_ether_device(info->dev))
> +		goto err_out;

GRE does not use ip_tunnel_header_ops: with a fixed remote its
header_ops is NULL, without one it is ipgre_header_ops. So both are
refused, where nf-next offloads them.

A NULL header_ops means the device needs no h_dest. Allowing it here and
in both checks in nf_flow_dst_check_neigh() keeps GRE with a fixed
remote offloaded. The same change also brings back raw IP WWAN netdevs,
which the changelog seems to exclude on purpose. It doesn't help GRE
without a remote, which needs the neighbour's address. Shall I send it
as a patch, or should WWAN stay out?

2) Without "flags offload", after the next hop changes its MAC address,
a flow keeps sending to the old one until the next 30 s check.

> +	if (nf_flow_timeout_delta(tuple->out.stale) > 0)
> +		return true;

This can happen on router failover. In my test, IPv4, IPIP and IP6IP6
flows lost packets for 20 s after the change, even though the router's
neighbour entry was updated at once. nf-next lost none.

Comparing the address on every gc run, as v13 did, and throttling only
the probe cuts that to 0.3 s. I haven't measured the cost of the extra
lookups with a large flowtable. Would you be OK with that?

Your Dec 17 patch with JohnsonRan's h_source change on top also works
here. With both, "flags offload" flows pick up a new MAC at the 30 s
check; with v15 alone they didn't before my test ended. nft_flowtable.sh
passes.

Disclaimer: An AI coding assistant wrote and ran the tests and helped
with drafting this mail, but I reviewed all the output.

Thanks
John
