Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543948;
	b=sTCUIMfif5AkS5+oxz7sFSalBCrq6swkq2tY2pOz5hy0/qC/dKVZP9pUCoXJ8SVHu3tJ
	 0QPJSmnOuIoaP19kZBgCnevL+ihjafodNVxbnVSjFztwERBQmbpU54oKsGwxf91IMKXRd
	 SGglrPX6sgZgAM5o/u5K94fdf7rydAynvLZrUjTp9QSxTQ7lSx4bUwJg0sfu4J6HFcFSO
	 OUYTJjn2qckcs4OtQQrMXY92R22o1sq9ZR/aZv8JbSLfNQj27H2ZErtQLjrkFm8TyvoAl
	 xIt/mU+3vN66kq/9Sb9SdpqodqZAG3tGIGKQpBBKPG8DCpfNb0Ik7pQmweSWT4NYjIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543948;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=/3EMM4qgg71pzKP/q1ikqeS49sGb3UdBw4CNmKtejOI=;
	b=j1PaTefVO7Ng6HdQ+Day2DDoqU026k0nasFzj7cUXkqe1hEeN1oGONiKD/pn3tndlNOJ
	 +wruwH86AgwvD106cvwYsWWlKORcoIsaoeeKqzyZ6fQloVeT7A5YegVlj+6fKmV/jjdnS
	 6pjoLiB76RSkJt0RQmhnbVam8X7jJcS7j+t5Uj750F+ryuwjlVfyyr0fR6CJ268uV+LgO
	 jHsD0Md7Zciygu5DIrudTQQLwEDpWPMS8V79oM7t6FNziScYGIFsunUuuYTHtnlpBta1s
	 vo2J/Xi6iBDBSFwYzpFB55m1i1CirnHbdMrIlBkr2QW3JOGyeRH7H7+kOY/ePgN+vSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=kLs0Ak9e;
	arc=none smtp.remote-ip=195.10.208.50
Received: from mout-b-105.mailbox.org (mout-b-105.mailbox.org [195.10.208.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1A85606A31F;
	Tue, 29 Dec 2026 11:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1A85606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=kLs0Ak9e
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-105.mailbox.org (Postfix) with ESMTPS id 4jz9zX1lyvz9smx;
	Tue, 29 Dec 2026 12:32:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1798543944;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/3EMM4qgg71pzKP/q1ikqeS49sGb3UdBw4CNmKtejOI=;
	b=kLs0Ak9eW20YC9NIu4sgHPtxZXAwZTs92hdXzt1HIdkqo13Dlj62tfEPieZJkhUBYA0UHc
	WYVmtnHL4ePsABLzq1EbCbya5yuWD/HKkCVD7jnakqfM+BM0iWvrNu2vr58pKkiCmg+3yh
	GZAx/Wisr/G3WRc/OXUv3Zxck6tIHqYptq5HS12eNNL/nxf2/R/MVCwmpG5koiLXGB/bX6
	bXNutF5/M6G1U5A45MWhdog4adu1lp3eSqYl+wxA+lxtY+Afzg36znVMMHFPm7KrUMzUDK
	gRclGMlXZQgBQ07RTexJbXdTXNnUUhwWtyDw49A3oJ+FGEFrFt5OYsqIUZYAPQ==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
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
Subject: Re: [PATCH RFC net-next v3 2/5] docs: checksum-offloads: add a short note on LCO checksum rewriting helpers
Date: Tue, 29 Dec 2026 12:32:13 +0100
Message-ID: <20261229113214.374068-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229091148.1522972-3-lvjunyu@cmss.chinamobile.com>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com> <20261229091148.1522972-3-lvjunyu@cmss.chinamobile.com>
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
X-Rspamd-Queue-Id: 4jz9zX1lyvz9smx

On Tue, 29 Dec 2026 17:11:45 +0800, lvjunyu <lvjunyu@cmss.chinamobile.com> wrote:
> Point to skb_csum_is_seed() from the LCO section, where the helpers tell
> a complete outer UDP checksum apart from a pseudo-header seed and update
> it in place.  The seed rule and the caller contract on zero checksums
> live in the kernel-doc of skb_csum_is_seed().
>
> Cc: Ralf Lici <ralf@mandelbit.com>
> Signed-off-by: lvjunyu <lvjunyu@cmss.chinamobile.com>
> ---
>  Documentation/networking/checksum-offloads.rst | 8 ++++++++
>  1 file changed, 8 insertions(+)
>
> diff --git a/Documentation/networking/checksum-offloads.rst b/Documentation/networking/checksum-offloads.rst
> index d4ded890011b..2411606abc70 100644
> --- a/Documentation/networking/checksum-offloads.rst
> +++ b/Documentation/networking/checksum-offloads.rst
> @@ -116,6 +116,14 @@ This does mean that the 'middle' header will get summed multiple times, but
>  there doesn't seem to be a way to avoid that without incurring bigger costs
>  (e.g. in SKB bloat).
>  
> +LCO and checksum rewriting helpers
> +----------------------------------
> +
> +For locally generated encapsulated packets carrying a complete outer
> +UDP checksum (LCO), inet_proto_csum_replace*() uses skb_csum_is_seed()
> +to tell that checksum apart from a pseudo-header seed and updates it in
> +place.  See the kernel-doc of skb_csum_is_seed() for the seed rule and
> +the caller contract on zero UDP checksums.

No strong opinion on whether this needs its own note, looks fine to me
(just update the last sentence if you trim the zero-checksum part from
skb_csum_is_seed's kdoc in 1/5).

Reviewed-by: Ralf Lici <ralf@mandelbit.com>

-- 
Ralf Lici
Mandelbit Srl
