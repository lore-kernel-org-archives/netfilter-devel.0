Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510832;
	b=ToEq5dB6ktU8piA3aEqihWNt3seHACk4Vw0xF5kIWDX2SUl13TIAuIpRVzxZAKSYuwCV
	 Xqyqx41nbTCCcMO2HOWfwpljbI1x8SPhcsG+Zi484V/OLqnS5236e3WzJ0ZpBpTKCbDaY
	 yOnQm+g8MF4doVjX6aAsh4h+XcVD4v7GJ2EiI2izctb0+rVcLUYSKs0oE/q/SLu4S4bGH
	 h1RtJSdRjOtuSVyJsZCF//3Jxodkcdlhint09UTX4/SJO735euFT1Wdavs9nRiGXKyqo/
	 m0ZyO3X7sxkKS5iM0zLyaotUdP/L7v3lDUyo7niTHCrrJKDu5UXf8035VJ/KAKIf2mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UXF4ElNfEVxaU/0fgETeGcSOpEuImLAD1IkJpO6HNpc=;
	b=CPeedwwmPQ78E8Empa6Z3kjDIXm7CvJVcEZh9B0lZw1CUthxnAaILdtOIUQQqLxplAcD
	 GVG9OywkE87MMyIx99qskvfFBeUFynkM5MGG6hccdPVkTnf1ICIogUoFHoXoLzPT/+vuT
	 mc8fDpgpqdzXm8NrrUkkhVZQKcDQUa2qGBSp3hJ9LpAlPzPv4BJfd5F6e8DncB/jy5tOy
	 aLoaGQJw0KQSHWT3wxSMyCxnDbiIrjhvXFIib8yQKl9t7vV9GqMgWSWdxzljNwBmti6nE
	 go65o2PouMz44e2qPZcqpW3xZTFpQdexj5zZaqU4wy20GKjoRi0rdDJC5rh+ekiLktA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n+FANZIK;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB3CB606A332
	for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 12:33:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB3CB606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n+FANZIK
Received: by mail-pj2-f10.google.com with SMTP id d9443c01a7336-2f53ed6114dso2525405ad.1
        for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 04:33:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797510831; x=1798115631; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UXF4ElNfEVxaU/0fgETeGcSOpEuImLAD1IkJpO6HNpc=;
        b=n+FANZIKW4uj6Di5sSY0NOAUvHXKfscimagEe9+QefzLTDdbpE+bKjhAf3xMsuajxm
         ovir56rd++BCxFfRtCIcr2O20yN8oKHBi0E5KWnl9yJ+acL0qZ/Pt2DB7Hrgr5JQWWJw
         sAbNhSCRqPNLa/a/nAWYrFmnJzMNgCn2rE+h0x95J/eP3Uy5y+lGrFjD486G/ZhUaZKE
         v/PKWogarcGBl6EzbVpEH2iw3qiW7AwHpRccYdlNy7ASTT6NQLWg1DRYr8k3cnRQUTL7
         82BM623SXvKAagTmvyBNqrTFFiT1JYDV043Yo+e4HE3jTYVd8GU0bJVRVSfinRwYZwu1
         +YZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510831; x=1798115631;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UXF4ElNfEVxaU/0fgETeGcSOpEuImLAD1IkJpO6HNpc=;
        b=gP1Nf6h9s/rm5VwiGb0RkGnib57OfqYdGeabd5e3Edkrm7JTUWsxE5/76Ppsjcx4jr
         hufoBnQZh6l1pz9cw8CVsEpAHvTFtOM5Fq6lYlU7QIcU+3h5s3JHvBNYx7WhdOJFtdoP
         SzAufxr3T/T8x3IzHuMZz6KFtPLXHGJ4cw3natD8d3zgQu78MFUY/7KxIqjGtNknwFiK
         +ZpAZEUEPD9S24/5Ar7gb+dfYK8BBU1wAInd4aD9GgSV47uSfyN57zcb54Gimt5BGWZH
         M35KbEdNuKpbFvsClvfgDLadpZb9Hb/MMA18MrrEYcutw/XzzYUbsArfybBIZyR2EwV0
         YGWw==
X-Gm-Message-State: AB4q+uFeV+k8ctSJuFowgZ/MP+3HfyA3P94Vapd1Xt5fu2lORDggB6j+
	zPAtFqzoE22u0OsxeDCk+UtmmyxukyNyN7mtsKZJFtRTLWEDeY5waiIt
X-Gm-Gg: AZFdTZf3KrbZCPFMMKXgtFzLoF9ods64/sZiFyTbkX4o//1lgDyvf4wV0xoIdnQUR5Q
	pJy6WtQnSovJ2i5tmbIvpbiRKF/Psm1MPLS1dg/yOEn7b9nSYuYl3hYH7Q3Bm7Wk0mvvnYNoL+k
	KjLPIllXWHeD7B/HlpfO1QoLm60jaZOivNQzYZ0HwE/eo5epB3EOPd9abdFN20Lo5R0v5a9ywYv
	q1fuQxjrLr9NSlAlnK6XTqhjVo78IO1bNGYYowmXMpfPA/tKbjJqFlHRLdoZWWyPBgo9db8F5B2
	IxMlpfujUH4L1Y2ngB6mPmtF9L29+c/a/B5hn8G4wovS/GrihmBRhAitRsYCs0r5ms/6VR+pnbh
	ThX2B0H+k55pyBxdHeK8HcnqeZac/2VtkCwD7chh0YibyL1327KmcyJPTVFd+GPGW6nmLzVz0j+
	cT9xVOoLGrawYiCGd8WqDhdy466pwOuq0y1W4/v5/Rw8JgTZitxd3ZcsCAeRlVnyy0GOM053efa
	wcaxCgnwY6ZeUOKs33GGnXa1hOdGJLD/thVgd8IRjj5LbkIqE1rahXooThb6pLOe5aeZ4HUeeJf
	gDCeqr6aYsdNliaydbP4LtPOP62vC8jTkqZV7fFk+P01vuQgQQwZG0VSlICAOdsYNToa+EcMpdv
	/WZp/Wkhagog/YOTYQZkE/8nHnQ==
X-Received: by 2002:a17:902:ecc2:b0:2f4:b888:ba42 with SMTP id d9443c01a7336-2f548c67f17mr17324985ad.51.1797510830970;
        Thu, 17 Dec 2026 04:33:50 -0800 (PST)
Received: from RAN-995X3D.localdomain ([2400:4050:9980:e00:6c1a:5093:e87e:2cdd])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc6895sm73717125ad.64.2026.12.17.04.33.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:33:50 -0800 (PST)
From: JohnsonRan <johnsonrano@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: netfilter-devel@vger.kernel.org, Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>, Lorenzo Bianconi <lorenzo@kernel.org>
Subject: Re: [PATCH nf-next,v15 3/4] netfilter: flowtable: cache destination hw address for XMIT_NEIGH type
In-Reply-To: <20261217004214.3393410-3-pablo@netfilter.org>
References: <20261217004214.3393410-1-pablo@netfilter.org> <20261217004214.3393410-3-pablo@netfilter.org>
Date: Thu, 17 Dec 2026 21:33:37 +0900
Message-ID: <179751081706.6107.14132563313416466562@gmail.com>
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

Hi Pablo,

On Thu, Dec 17, 2026 at 01:42:13AM +0100, Pablo Neira Ayuso wrote:
> @@ -195,6 +204,11 @@ static int nft_dev_path_info(struct net_device_path_stack *stack,
>  	    nft_is_valid_ether_device(info->dev))
>  		info->xmit_type = FLOW_OFFLOAD_XMIT_DIRECT;

A related problem in the line just above this hunk, which is in nf and
nf-next today.

With NF_FLOWTABLE_HW_OFFLOAD set, a flow routed through an IPIP or
IP6IP6 tunnel is switched to FLOW_OFFLOAD_XMIT_DIRECT, because after the
DEV_PATH_TUN step info->dev is the Ethernet underlay. In the current
trees nothing fills info->h_dest for that path: the route device is the
tunnel, so nft_dev_fill_forward_path() zeroes ha. The fast path then
sends the encapsulated packets with destination MAC 00:00:00:00:00:00.

I hit this on an MT7981 router (OpenWrt, mtk_eth PPE, flowtable with
"flags offload") with a MAP-E (ip6tnl, IPv4-in-IPv6) uplink, on a 6.18
backport of the tunnel offload plus Lorenzo's 4in6 series: TCP over the
tunnel stalled right after the handshake, and a capture on the uplink
showed the zero destination MAC. Tunnel flows are not offloaded to
hardware, so what I run is:

-	if (nf_flowtable_hw_offload(&ft->data) &&
+	if (nf_flowtable_hw_offload(&ft->data) && !info->num_tuns &&
 	    nft_is_valid_ether_device(info->dev))
 		info->xmit_type = FLOW_OFFLOAD_XMIT_DIRECT;

which keeps tunnel flows on XMIT_NEIGH, as they are without the offload
flag.

With this patch, ipip_fill_forward_path() and ip6_tnl_fill_forward_path()
put the outer next hop's address in ctx->daddr, so I expect the zero MAC
to go away. But the same tunnel flow then gets XMIT_DIRECT or XMIT_NEIGH
depending only on the offload flag, and nf_flow_dst_check_gc() returns
true for XMIT_DIRECT, so with the flag set the cached outer MAC is never
checked against the neighbour table again. Would you rather keep tunnel
flows on XMIT_NEIGH here, so that they get the new stale check either
way? And for nf and stable, which do not have this series, should I send
the hunk above as a separate [PATCH nf]?

What I have not done: I tested the change above only on the 6.18
backport, on the router. I have not run nf or nf-next on hardware with
flowtable offload, and I have not tested this series.

I found this, and wrote the change and this mail, with the help of an
AI coding assistant (Claude Code, using Claude Opus 5.5), working
from packet captures and counters on the router and from the kernel
sources.

Thanks,
JohnsonRan
