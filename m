Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795909931;
	b=VWoyv/JH/gbnRcXIs4f4+vIcch2tnd6nQ7733wU++s3x64oi7cOIUCtrdoWt0m8PF2sB
	 KBxMO0w2+/opqhLbPKMB6zg3N5cBHdvGhVUVcayDfnFjPK9ycJG9P4Fl0fs0dKAQAAVWb
	 pC208i6xDGPXEk7T2WSiJHjrW7a1iMKK7iSDwyT/BCCPKAzZAqIrmPEDx4hk6CXhmxHwJ
	 YerM8/nnfVO6anbF0cAJBZD8hcw2yb7OPKQ+bmVJoxqFa+y+WciBGFwGZEzT4PDkkEk81
	 S10TOT4hyorYwgiQDLcbanCdtTDmmAEfFoZLnlYhuoNQMs7JXs2usXWKZOk0eyB0I5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795909931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=ut3O/y8JJ/PiPL8+R70q0DtmbYa9nihQIa82NYIeZGg=;
	b=O3+9m2/IyIu+6mHXj7rGrPo3Yc3D8XCf6e2nmAr421tkCUa4PscJFaR0IvbDG2G58sHp
	 eGnhuIub3PxReLO0XfTQLbSZEbn+3zhxtKPaGmvyGxMkYjfLdkjdLyHKUPgIdUiDen1Yg
	 aPNGHsZC8LUACU+I3ZG/xSPD72e4wyYuBk4D/b0WEWRMjOmDpKOwsIi+HhlJP8HSmVm+R
	 KJqgXfWudAJf+hsJLoIJ3Nm9VTx9SZHFJHK3wDUuYuWJGTla/cJHUNfrsD/n4T+oQV5mI
	 yECksXDU39dyCZU3PGmDv41oYFFvo73AnXsIbl6+gVWeOF/x6EdLsP1Hswn2JJ3MIyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=reaWCEdm;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17D35606A31C
	for <netfilter-devel@vger.kernel.org>; Sat, 28 Nov 2026 23:52:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17D35606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=reaWCEdm
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c4cb6834eaaso625924666b.2
        for <netfilter-devel@vger.kernel.org>; Sat, 28 Nov 2026 15:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795909929; x=1796514729; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ut3O/y8JJ/PiPL8+R70q0DtmbYa9nihQIa82NYIeZGg=;
        b=reaWCEdmJeYNU3RncxuzPxYukpkk6JNy76ZPHQhWhCVMtawd+jRQZ+RuFTLc+fSnU7
         /PXAicnf/ANoWfpgpWKQz3gj6jqgDDb0KcjJYcjT4I3YgxSwovw9p5j5qFZ9hLKm0dlY
         VuR/Xh1YXsohHzu+pIXbNZ14SKbtm1sC/KDCVGTe0TA3GlPnHYh1icEqrfinHb548Elo
         nY+b552eHIG2dBwuwzJfye1CT8Gx02O4S+OlsDxiGo4F9ZL0h63heR6mTjIck2mj2dCD
         LhbJPjpePWLxvtsHaY5bBUqrmVqej1Yy+ivHZvJl6ud5P+6Sll25U4au5YGLWIDE+UvT
         rcHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795909929; x=1796514729;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ut3O/y8JJ/PiPL8+R70q0DtmbYa9nihQIa82NYIeZGg=;
        b=M/6rr0MOEmqp4V5STp3Mkt9oCEpI9IqGFB6uqWjmf6Ln04DRXbkCKKB4Igq8t296k+
         tc5Cp1QyWYgMfTCanTyeYLKKDBUpXYMcfaJABCjoqDzpdPUBNVQVJSsrAM6x8RL0NXMw
         +bN2dbZ+9PaMcRLDCWM3qSeUURye2I+iFlnug7cxdlgFY9TAbQ3tFiPNOXSpBYwg3xrO
         VvEyXbzx/7lSQM9J8PUZ3Z1Vn5sJgvLVJonFezxgvvhDfgFy3ahTDBpvQaVU/0vCJxZj
         vkpEi90GwClSUQYkqtiKewvSPFQR4GutlsUxbhSO4CRVcCgo92p21jDc3NZBVkXaPWiC
         tt9w==
X-Gm-Message-State: APuU4Z/vhwFZd686BDVH5DAScZdYViKyi4LNa0Gt2MKvXOqpNTJhrjRU
	TyI8/xlI1btB8LKE5za7y+RgNqq+kJ48ggwh7dxhsr5LlEVdqflSJMV4kEhASLN0iIGqJdAeFaP
	tUTBvpTAD
X-Gm-Gg: AZFdTZdTr8N21CUvX0kjCMO8uwh768a5Gk0G6pOIT3eDjyMsYN4SXhGYDdhsKWaSt6m
	7Fkgt0+w5vgiHdn+jrvQTz68RjROzS+jlPOVRaW6rDhlP7bha5wKfsBUH7+O2rjYY+44LsMoaQZ
	39EqST9M5qXfGufJq0SsvILBjHTzJw5hRK4OmFNmWz1vSGx4D4WMwpGq7QCWtNN4CNW2x8gGtBd
	LXxxsUurtDNzLeLZev23gE2uAx6yT8dRLldxuy/plYEY8pLsy9a0Gw64ujkRQuLMS4UvzIXeq1A
	KXNlDGG116iOcZVZmqRKVhM5OXpri9gvDj2I2qsl+3BnyDC8zGVKtS82qGq/mMU2JYke8IACaC1
	5rvWXS7Kegob303GSNrchSbuewbcuYdjy9eo299oMYdWxLMx5LUl3WQWKIXQgwdpupT3qOBYt3q
	blpREEoXb7iWKcSqlBFHjRTUkH+ovv/2fsVdNRlBPt/JLhH4fi9Cqh0+UXZhJmc7JS5VXTV4IuC
	N6zsbI46w6sldW2+2Qp5sWlb1pNNEikHYAAC/Ww3vu2A1ogCLeqNHlBtAiGTjDh6GeVkn/4+JJr
	XNVh2hfA3y0u/fOJnJSVQmQXl7GzBMgv0djRajMxKn8fU6EbNzQ+jnrWH/uYuJCExeo7cDNzW8m
	T5qYe5Uhmdq4KeA3VSLST7VQJWbOu8xL3C2oEg897eUgvfsQLCvpA/QbQjhnQrgZuBopjC5z0ch
	htC3Gaz7iUKRWn7e8ulRabgM1i9eogoUPOaRHigEqLeRaL59XL4jmWpRBnONalQTVd3//ll2OfP
	V4fdF53KPq84IkP8MNI96mdXb1qn+hrPhT1lcmmg1ZBZQWUwVzqvsk/5Rhdx5g1H/g2aFFcO7Dv
	Qlc/iyP3NV6MLA==
X-Received: by 2002:a17:906:4546:b0:c41:5a0e:3356 with SMTP id a640c23a62f3a-c513aad0fc8mr1662290166b.41.1795909929468;
        Sat, 28 Nov 2026 15:52:09 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea31e4sm1017875366b.39.2026.11.28.15.52.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:52:08 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: pablo@netfilter.org
Cc: netfilter-devel@vger.kernel.org
Subject: Re: [PATCH nf,v9 2/3] netfilter: flowtable: cache destination hw address for XMIT_NEIGH type
Date: Sun, 29 Nov 2026 00:52:11 +0100
Message-ID: <20261128235211.2331175-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261122001140.3768172-2-pablo@netfilter.org>
References: <20261122001140.3768172-1-pablo@netfilter.org> <20261122001140.3768172-2-pablo@netfilter.org>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Sun, Nov 22, 2026 at 01:11:39AM +0100, Pablo Neira Ayuso wrote:
> +	n = dst_neigh_lookup(dst, &fl6.daddr);
> +	if (!n) {
>  		dst_release(dst);
> +		return -ENOENT;
> +	}
> +
> +	if (READ_ONCE(n->nud_state) & NUD_VALID) {
> +		neigh_release(n);
> +		dst_release(dst);
> +		return -ENOENT;
> +	}

This test is inverted. ip6_tnl_fill_forward_path() now returns -ENOENT
for a resolved neighbour, so an IP6IP6 flow is never offloaded. The
ipip hunk in this patch has the "!":

	if (!(READ_ONCE(n->nud_state) & NUD_VALID)) {

With this series and my nf-next flowtable patches on top,
nft_flowtable.sh fails its IP6IP6 checks in 3 of 3 runs. They pass on
nf-next alone, and with the test inverted all checks pass in 3 runs.

Julius
