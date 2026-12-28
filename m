Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798470352;
	b=zTrxMjaj7LChBWLtRCYcpiWk7sE6xG0X0s3HLSRg2ysRbRf7/VF/qjX+PXHZiZJI5//M
	 HjVRXBxdvu7j0e3w2PGMZmBgzRn9tSfK7SXNmI8o/vHd3DSyP+KnuPkiaHI+syKpPUYph
	 jQlPLYSYefINJMdZuhNf+dxQ5KkY+eicnxXQkv5/gUxh3eS6BwTyPI84Ld/6NAHSFyh5t
	 QEeQ9FQUk41zATtLs6WjhQXjCc+mI3rI8+/QK2PjbrA1j6fjhqRUH8LOvhVyq/6BtCEuX
	 9uDeJXWtzDQ+nFZ8JCratlLouT+MWUPPHYpdRlGmIGnluI2KOHoZbKleo6lq1+MOB+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798470352;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=+lCo/97DIO4RlA1YDwjJRx59OvNaXDrZdxKK0/zvzDg=;
	b=2S66wAKZ6tkP3t1pNEF3GXcUAnAnB3aOWhBas8huv+wpuaknNGRPboKr27sUMaaHG8b8
	 vnttNkZ03NghJnWQHynxJOgUUtAXoEMtdmNVagHacAnJQC7VVM7sQTrzY4p3dEya/K49/
	 1AlLLHTWElbm/L3qjBwLHzwlNeudbMN8ZXdsH8O+yUpq4LHt0jTwW1qR50JvGPF+fqYx4
	 gW/Ddci0hH831eNNU2vNzr8WjKLx4Wzi8PMA2fjlDHjCpevt1ZOvM5FIG8FMeUzI++sig
	 Ffc9kcYzmNq0Q6hnmwJe1U1caKr8kelVMgDZMaxq9dSRY8jbJjnfNmH1uGxvTUQsqqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=dBvAGqbk;
	arc=none smtp.remote-ip=195.10.208.50
Received: from mout-b-105.mailbox.org (mout-b-105.mailbox.org [195.10.208.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93B24606A31F;
	Mon, 28 Dec 2026 15:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93B24606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=dBvAGqbk
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-105.mailbox.org (Postfix) with ESMTPS id 4jyfm61nxTz9v1g;
	Mon, 28 Dec 2026 16:05:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1798470342;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+lCo/97DIO4RlA1YDwjJRx59OvNaXDrZdxKK0/zvzDg=;
	b=dBvAGqbkXEYbi1qvWjCpLGGDXrwpvd7CseWbzIeSc7k8MNC0t6Sp0ojhCxYpSPzztyfwui
	8nAKnf82Tp6yT8aT+Ux1TAMKeQ9gPnxhz+InVnEHWXzGyANgjx0O5FlruRVRvSiJCDmJoQ
	QUKQ4xwneN8ge9p+o332RLTjy2nE3hXJNPzV1FDOivub6p+N7cGwExiGcmELg8Pv1Jtv2Y
	d+klR3cLzK6w9OiytyMW2pelFn6nAIH06DMxHS7JPfLdR8772D0uqfgVWqoZSO4yGT77Rc
	3lSugRk3NNBMP+TejA9f+lgIP+Ei54ZGaC8n8IYitgwhQi55cMuWjKZIHuOujw==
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
Subject: Re: [PATCH RFC net-next v2 2/5] docs: checksum-offloads: describe inet_proto_csum_replace*() behaviour
Date: Mon, 28 Dec 2026 16:05:28 +0100
Message-ID: <20261228150529.678032-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228024749.1312869-3-lvjunyu@cmss.chinamobile.com>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com> <20261228024749.1312869-3-lvjunyu@cmss.chinamobile.com>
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
X-Rspamd-Queue-Id: 4jyfm61nxTz9v1g

On Mon, 28 Dec 2026 10:47:46 +0800, lvjunyu <lvjunyu@cmss.chinamobile.com> wrote:
> Describe how the checksum rewriting helpers tell a pseudo-header seed
> from a complete checksum under CHECKSUM_PARTIAL, and that the helpers
> do not treat a zero checksum field specially, so callers that may
> rewrite a disabled UDP checksum have to test for it themselves.
>
> Suggested-by: Ralf Lici <ralf@mandelbit.com>

Erm... not that I remember actually :)

[...]
> +LCO and checksum rewriting helpers
> +----------------------------------
> +
> +When a header rewrite changes fields that are covered by a checksum field,
> +inet_proto_csum_replace4(), inet_proto_csum_replace16() and
> +inet_proto_csum_replace_by_diff() update that field.
> +
> +Under CHECKSUM_PARTIAL, two kinds of checksum fields hold the
> +pseudo-header seed that the device combines with the checksum it
> +computes, and both are updated as seeds:
> +
> +  - the offload target, the field at csum_start + csum_offset;
> +  - the outer UDP checksum of a GSO tunnel (SKB_GSO_UDP_TUNNEL_CSUM),
> +    which lies before csum_start.  After a GSO partial segmentation
> +    (SKB_GSO_PARTIAL) it holds a complete checksum instead.
> +
> +skb_csum_is_seed() identifies these fields.
> +
> +Any other checksum field in the packet holds a complete checksum, for
> +instance the LCO checksum of a locally generated encapsulated packet, a
> +transport header aggregated by GRO, or a transport header embedded in an
> +ICMP error.  It is updated in place, in the same way as when ip_summed is
> +not CHECKSUM_PARTIAL.
> +
> +The helpers do not treat a zero checksum field specially when they
> +update a complete checksum: zero is a valid checksum value, and a caller
> +that chains several updates on the same field relies on a zero
> +intermediate result being updated by the next call.  A UDP checksum of
> +zero means that the checksum is disabled and cannot be told apart from a
> +complete checksum of zero, so a caller that rewrites a UDP checksum under
> +CHECKSUM_PARTIAL leaves a zero field alone unless skb_csum_is_seed()
> +reports it, as it already does for the other ip_summed values.

This sits under the LCO section, yet much of it describes non-LCO cases
(offload target, GSO tunnel seed, GRO, ICMP errors) and the last
paragraph reads like caller-contract instructions for
inet_proto_csum_replace*.

Keeping a short 3-4 line note under LCO pointing to skb_csum_is_seed
(and moving any remaining detail into kernel-doc on
inet_proto_csum_replace4/skb_csum_is_seed) would fit much better IMHO
(and you could probably merge this into the previous patch).

-- 
Ralf Lici
Mandelbit Srl
