Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.227.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797585674;
	b=mtF0ovbt0jWN/5accwTtf8BreTV+VaGdNG/rJdskKX6j3WhoSUCG4Z4LCy2azF7R2Eni
	 OXr0N+MibFna23TM/QnUFaMwg0OEjK5OrK+wuj8qWpeiSArWyrvjIjwkwOkWdwWa5WVXE
	 Ypr7k2G7sddxtc3cfabWoj1OWMSTuJO/NshUwbZFc3maZO+OsZMAczIMAwUdVIG6YWZzK
	 tCgzQe+KGcmo0va4rfBhAnXECKGtmbrOTCxhz9M7zdjcyngWC1EHJVL4WxYCsHBWyO3zE
	 kYmQwotNqiSr7+9WzcMRLEIvtjCIiYy6WTmFPhqHskEOcnh0hi08s1B95qoLB4LW4Zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=wsfIHWPxlPJw1YW6XV94q4n78zffbnjp+RdtDrdmnZE=;
	b=Iej6/snKyj4ZFuF+vxOP28Ff850U/hObQoDndB4lasXobfaP5+UEPGv0tbhuaLZrXM0z
	 kAG34+iHWmHqITws+ZETmgqaupkR2HZJ1uUqYcOYDVIIVTMft2dXknVRqpZ68SBTkfSfR
	 I7D1MenUtllTHotYshUBAuBpnd4ZLKr03S9gxUXi4s3y1gvE/OMt0UsP4oZy1aFMVNph+
	 uiX9WFi8qdOHHpwD5+8plY52/HjIr0drJ1afvBgE00rriY18Rd95PL5fGzSeObg718KWf
	 gKOJr8e0dTACUA7zc+Zxlc1mebEcdhao9INbLK3gl/rs5Y3J66em/vFPxqgryc8yf/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OcXJaxUG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.227.7
Received: from mail-vs2-f7.google.com (mail-vs2-f7.google.com [74.125.227.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3933E606A32D
	for <netfilter-devel@vger.kernel.org>; Fri, 18 Dec 2026 09:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3933E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OcXJaxUG
Received: by mail-vs2-f7.google.com with SMTP id ada2fe7eead31-7dd76479f37so214561137.0
        for <netfilter-devel@vger.kernel.org>; Fri, 18 Dec 2026 01:21:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797585673; cv=none;
        d=google.com; s=arc-20260327;
        b=NoDQeZlddHEsySEh7/5zfwi1iM92d0IBIyCvmVpUYUUJliLpOGoSj5cUJooxfGWiN5
         qLcO2RJqlSloZFGf2RhDRkmuut+ysHMtfol6fbvdOP3+MAZp31beyaAz35A5SmDzEzk2
         uKyCgKV5e8Dw2gJiHUlswRYRgrYnnlPyQvyNUg0gZzLzbXM/WaPXAK56ov0T2a2yHex3
         k7TE+XSqnWqqaMMSsuLYr3hOBd2rEVPy812GO8z8qYaz80Z3Qd3N6LZdHaxi9SNXslur
         0J6AJks/IbzeXN7xqCpIZiHibuAiWEm7AMEo2/NWF6P97v6JHwqybKTZVnMS4MDSU+xr
         bERw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=wsfIHWPxlPJw1YW6XV94q4n78zffbnjp+RdtDrdmnZE=;
        fh=JKT71z0+OuLqC1WVh5DPQ6MzMo3B4Ez2DHUuH/CtXXc=;
        b=fOylMFqvuijgFeuwUD1t7aozHEV/cUStlLO9Y3z/EjGtNEkY+9ucthkd4Za8H+2k6M
         YOXUnW+Cu1+6DI9pTyLXPvJwpBKKcLYlkRMoF5H2cW3f7s2kFB0r+Q9YlbqmADgoCodD
         qDb3Cg/HJC8K5wWvkbx70myKL0pha5zl7nm+ciZX2LQw+SsMtZyxqiGuUElBePabIvhZ
         HT6iUGHUj8W9WGDZyA2sRIZ7N93ZwchzSwhL2wq8fqAcq84+LMjzXFa9gsX6YyD0lQi+
         ndSTV2d2z9JuyKqo3sOQvxFqsQ1oadTwWfFySvI6gu6fdZghKoKtx0ElMBfXcfnmD4he
         gu6w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797585673; x=1798190473; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wsfIHWPxlPJw1YW6XV94q4n78zffbnjp+RdtDrdmnZE=;
        b=OcXJaxUGIypq5X9f9Qf/g/B99vK/ELYtg0QCMRyF51WDN/c3Os75Vgs7QHFpbhbja/
         NwkNInCGHFOqCe6UurOuwCfppUB1V5cDBUyvA2pInYV9ZsOdpqu+u/TEJiH7yABdk08T
         TtukwUNGvYVJ89Usn2nvsxpeiqFRVTxw4cWzawO79zRQTQL3427jVx/MWsQiU/70JmZm
         wgsv8w5C70CcKQOUU5Yxc47hvn4F0RI7TN33CB6Z5p3Fy57phVx4P18ESFeiS+R0X6E/
         Z1eHXLpT5Mw8FKGdY9yUDpGMUsVpn+W/d1kvnqfFSumgesftiRPqOrINATvxZ4PAt8TX
         QB4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585673; x=1798190473;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wsfIHWPxlPJw1YW6XV94q4n78zffbnjp+RdtDrdmnZE=;
        b=hTNHr7Kl4xWq6xZah+qZ8XueiYREkzNVspQ4MfQVSAGNMLIhxNDaDeD+aE31Byw69u
         GpsvrpOrjK+AmOrOafG7c6u2PxQN0wFaofc5UDQe3ZHdtumUG5ngyRbua65RfpofePms
         4akrCa+S4LyEgFcl4NQLa5kwozC/lvD8KWe/M+CYWVzSDVvHWXpr2dMOJkebp/dRe7VM
         ak046LABNWB82tvMv+3uxhFxgr6bR+658DRnRoMZO1eXPYlr72lrEbfVx+9w7V9Ah5+V
         j1yq9hDH5imQqrjiftfUHt6fdGOg/Q1kVR7AQOpxgTowjuQmj3fSXGWuHTnp8jy2/HWo
         pZUA==
X-Gm-Message-State: AB4q+uERaLiuRvzLKR7JiSbo1izgyOERXoGdylN4PTDWSpNvoLIMRnoV
	/aBDJ45zDA0pTrFdKao/6G93BEiCe+TwBZFmjBtq7Uo2Pub5s2YqfGA9MX5CRlV/hVy3rnFGK7o
	SCG1ncuN9YIafCBa7cNCsb549WqfcoTg=
X-Gm-Gg: AZFdTZeGWhteGxKnxJMPGjBvkZsiHR/RsZnELzGYJkzfvyiVaURCGKpnbqdp4v7VTbv
	EVk6ZGnAmImurSv1v0lvz4b/BqBt2SPRnTvK2yCiiC5tc2VQ37Zjxo36gKICGA9fsljAMraoOqp
	dv1sn3DEofVNRkU936Tl+kp1V4rO5wDrXf0B8BxpWIeb077Ov/KGCfdytmaivGsULieTwZCyZDp
	zQZW7S3oq9dqhvsByvYrJCZCHVc5FNX2/qoEkJtNd5M9e6/lJd9YPgyl5+uJmOPm2khL/mJEnQg
	21m5jDWaIEJuM/Z4ym1YYI2P15jNCr9mYM46/yiaGszsoftKNcRffj/6QtyccxGwvHNkbK4M15B
	txUB7BsSCa3wA00zFcz7fnJ0ziKiCoLDfrr1yubur/7IpeWj5COWIdzbEYF94dtvv3q8FsGHkig
	hGwIM3fZlVb1UmXKzxwYUskCFacLcV/D1czE4E/blDEV+6pn1c+cTkt7so0DKALDY/hGtjeGYQi
	d7gQwog246G60A2/d2Lc6OPo4SYiN4=
X-Received: by 2002:a05:6122:181e:b0:5f1:a1b2:7b90 with SMTP id
 71dfb90a1353d-5f1bfaaed40mr2181297e0c.2.1797585673146; Fri, 18 Dec 2026
 01:21:13 -0800 (PST)
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217004214.3393410-1-pablo@netfilter.org> <20261217004214.3393410-3-pablo@netfilter.org>
 <179751081706.6107.14132563313416466562@gmail.com> <ayPZzYq-K0964Bwf@chamomile>
 <CAJobxikNqyuP36uH3BbmY_984JTURwxO6S3255q3j_QQ2he-8w@mail.gmail.com>
 <ayRJXrXVSai5YqA6@chamomile> <ayRKFa0zncpZr51_@chamomile>
In-Reply-To: <ayRKFa0zncpZr51_@chamomile>
From: JohnsonRan <johnsonrano@gmail.com>
Date: Fri, 18 Dec 2026 18:20:50 +0900
X-Gm-Features: Aa3M54ocKGGlLapVEpRjtW0zXSRMh5rpQPouVHcLHqT2HKFttLV4hWE2OcCLvKc
Message-ID: <CAJobxin7oNQMwivqpVEJk2ffhDuFacHqJx6Afrb6mEhEAksN1g@mail.gmail.com>
Subject: Re: [PATCH nf-next,v15 3/4] netfilter: flowtable: cache destination
 hw address for XMIT_NEIGH type
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: netfilter-devel@vger.kernel.org, Florian Westphal <fw@strlen.de>, 
	Phil Sutter <phil@nwl.cc>, Lorenzo Bianconi <lorenzo@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 17, 2026 at 09:46:13PM +0100, Pablo Neira Ayuso wrote:
> Forgot attachment to consolidate XMIT_DIRECT and XMIT_NEIGH in the
> flowtable offload codebase after this series.

I tested it on an MT7981 router (mtk_ppe, fw4 flowtable with "flags
offload"), with v15 backported to 6.18 together with the IPIP and 4in6
tunnel series.

As is, flows that leave through a plain Ethernet uplink lose hardware
offload in that direction. nft_dev_forward_path() stores h_source in the
route for XMIT_NEIGH, but flow_offload_fill_route() only copies h_dest
in the XMIT_NEIGH case, so out.h_source stays zero and
flow_offload_eth_src() emits a zero source MAC. mtk_flow_offload_replace()
rejects that with -EINVAL (airoha_ppe has the same check), so the LAN to
WAN direction stays in the software path while the reply direction
(bridge, XMIT_DIRECT) is offloaded. A driver without that check would
put 00:00:00:00:00:00 on the wire.

Copying h_source fixes it:

case FLOW_OFFLOAD_XMIT_NEIGH:
memcpy(flow_tuple->out.h_dest,
      route->tuple[dir].out.h_dest, ETH_ALEN);
+ memcpy(flow_tuple->out.h_source,
+       route->tuple[dir].out.h_source, ETH_ALEN);
fallthrough;

With that, both directions of IPv6 flows to the uplink are bound in the
PPE with the right addresses, and IPv4-in-IPv6 (MAP-E) tunnel flows stay
on XMIT_NEIGH in the software fast path and work, so the tunnel case I
reported needs no num_tuns exception.

Once fill_route copies it, the nf_flowtable_hw_offload() check around
the h_source copy in nft_dev_forward_path() can go, since the software
XMIT_NEIGH path does not use it; with it removed our software-only
flowtable tests (IPIP/4in6 in a VM) give the same results. Also, dev in
flow_offload_eth_src() is now always NULL, so its dev_put() is dead
code.
