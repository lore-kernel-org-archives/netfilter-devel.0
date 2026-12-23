Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005120;
	b=DLKUzgH+4eK0K/OR3o+Apdpg2/t4o8MmqELwuCamWI7iQl1OM9xwm8a/ZHNZDH/WSHuP
	 HUdAmaA7rPbCmWsH6YhxQGwCkF7/6v17So+mAvU7ATgFXA9CuiJaLOPUER+/o54PTOcFn
	 /GtrYqRXZ1NSrZed66HChpJghXemwW3W6JjrgpyjRfy4HpwKe2S1hyTIy6Dmh55mD9Lom
	 Ui1zFJ7mr1KtfStCEmHBtgBm7XEfhyx1WHCTseJ6R49w5vC2MitXrwLGPRvipuKBscueQ
	 vfODSh5zzQOoei/hdO4HZqJ8f4YAaShUdhLd2k84GWUohYRF6ZrBbhGsQCgp21egyLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JUSPLTSxYDTzE7T+WjXHGQ3lk6tZ0LKqOLqfaWMVNyE=;
	b=WSsoNAJ7BxbHNmbiwOvyh5S1qBlWxt/vsRTLADVYO182pJ4FsnLWveDEEwVfnl49gNGf
	 +co+jtw7msOrYBn6vUlbQu/hb3PtxnGh4jXLh2ImB3CRBzTjUPa+JyFcnhGSSO2cURvpV
	 XJlr8/yeXPlX/0dP1KkJW7gzdToaLv/80wWSO++ZGs+dubO0+NVqSxHA3noR1Ifxn9TI7
	 9oSlwgcsVH5CC/V8T8jYLLqF+6CnU+AsiF7/U3DAbk84wflAehjnnTfWh86yLsrUW6G22
	 gAiPzjm3m5MC5lAYcOkQDnwpwKIl//1JSk52Mb8+JbkLhFEEMqpzM2d7koEnqfxd6aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bFGmdVZn;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAFAB606A339
	for <netfilter-devel@vger.kernel.org>; Wed, 23 Dec 2026 05:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAFAB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bFGmdVZn
Received: by mail-pj2-f8.google.com with SMTP id 98e67ed59e1d1-3b997ce4123so800976a91.1
        for <netfilter-devel@vger.kernel.org>; Tue, 22 Dec 2026 21:51:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005119; x=1798609919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JUSPLTSxYDTzE7T+WjXHGQ3lk6tZ0LKqOLqfaWMVNyE=;
        b=bFGmdVZnx7FSn6d1Eqv8hAqNo3dZgXIAYp/Bm2X7z0UFTrNI9KpXAQTYUDWcmrmfmn
         tAOkeJPdVDTtgAK+t+5co+Fsjodz2Bef4gblXIOl1gbzujozTbSHBdTTc/mt9Ecu483i
         ptQEMG43hL/6B8XY9i0Fm9j4b6cjSAJtbtOGTBgxZ4XpEvTDV566nNAdY0lSpwqnPa+/
         Ywbw0oRVgcVYGJoIATxoK07rx7sgXLSq4G/Qe95bFVo9XAst5/Lp0ZWV+xjKolrt0pGv
         drLvw70JyaescFpWBaFT3d5FW0097foQM85Ke2B4F7VHmbJYfXVzBHDzTQFPzp1tIov5
         Pr8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005119; x=1798609919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JUSPLTSxYDTzE7T+WjXHGQ3lk6tZ0LKqOLqfaWMVNyE=;
        b=hClSsOpW7ZgxT31qzJaN+cV4pxFfz+GYKhXEEkHy+cowlkKiO6cyNbJaXK6IrAvNdu
         7qf3gX5La1ogszHvqYYH+ZSnAphpNl2OLemRSn6WLIHES9gRFcJSgm2CzWTM5E/ONc2n
         IkIa3KokZUdQP5NBAYB/0v89PAkmlSigQ3KiVyjpwHDOc9Ry7vvf7KgmgNFjTRPplI35
         C+cZOwp1FXAfDA5X4TAsf9aiUSd5wdSErNi/yf8JaKC4lHKIHckravUvlnwl6BKFsS8F
         nmcsaNCtT8yWbqhK32Cn5nAl5yL0f951usKoAILTO9jgnzqlYC3i3gihHpPf5FCN+FoD
         /Pow==
X-Forwarded-Encrypted: i=1; AL+hErF2BFMZhGAWXgkFiRr9wyh6xz7KdcFpUtzZqtkoH7J5FXYUFctyXpAg/bMD7ahCBp0siPTZ4lRcDTHHaJja9ZM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhh7PTwedqFU+X4CF3gMD40PHltj7wtYW6Nio1Sy/c6pYGORFf
	Re1mSO56uRMYBo9pPEc4oEqau6FQiAZ+N6Sg22OjTA09GlT4qen3b/oI
X-Gm-Gg: AZFdTZfZMzpzw08aNiQu0CXlIRCXeCrjktKodu7JmPz1ECIEsp1CAsj809qimy+4f2d
	81WVlJNsHXzLeaJ1JXHGcc8z2TlIv0YkKxm9369EJwoHFAH65wHKq7FEEr4ipGeATR3VfOpkMLo
	QChufhGNtj1Ueo/VDDcoKjWdsmUkWfkCe9J7yJoUom52h0OfVG5nNYDj3ERpSc748xepZq2yoz8
	oOklg+ZDunVSxAD1MDaVt27wgx2ORWCeBMAFuaKC9cgMNamFXbFjafDDImUX9UuDhBeBsgvGagT
	Ivzk/sQIw4fribK8rKnBE8XJ12x4zLqgHx/AeCeQRuD6crDb32X//XcHXdKdiNoRPTi6spPmo7W
	sVGEe3VTUilEAJJbk6HiR08z6k62bjJLWMBi5kBpJi8yau2UB3rdE44w3+jCmn6FiQEnO+0muKy
	tKwW1sDd4f4zF0chw3jLf3ZPh0u4y+aWfEjr3+pdRelE0hu2v94u6rgqXmKHRURLiO7ufr7iqT3
	WG+QC4YBiIcYK+kDCCgikGs6VqewwzBsdXgJtYZnmBJ2osIbsO68dxKtubbIlxt+r9elSPdDA09
	nIgEDSNSwHpKHvazXQ7gQbkkCDqw5IGa9nSPk6d20B72ZAAkwLWz84z7DwuphQ==
X-Received: by 2002:a17:90b:3ec7:b0:3bb:98f3:ddda with SMTP id 98e67ed59e1d1-3bbbb7d41b4mr3739444a91.44.1798005118651;
        Tue, 22 Dec 2026 21:51:58 -0800 (PST)
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd5be0efcsm3713107a91.11.2026.12.22.21.51.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:51:58 -0800 (PST)
From: Yingjie Wang <flashhhhha@gmail.com>
To: Willem de Bruijn <willemb@google.com>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Simon Horman <horms@kernel.org>,
	Florian Westphal <fw@strlen.de>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	netdev@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next] inet: frags: charge reassembly queues to the netns memory cgroup
Date: Wed, 23 Dec 2026 13:51:37 +0800
Message-ID: <20261223055137.2751746-1-flashhhhha@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <willemb.256c4de5afa9@google.com>
References: <20261213081138.2237272-1-flashhhhha@gmail.com> <179746647810.3147.4254481929577127743@kernel.org> <willemb.256c4de5afa9@google.com>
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

On Sat, Dec 19, 2026 at 03:48:02PM -0500, Willem de Bruijn wrote:
> Both medium points look valid.
>
> The series also does not apply to net-next currently.
>
> Please address or respond to these medium comments and rebase.

Agreed on both.  They have the same cause: the queues are allocated
because packets arrive, so they are charged in softirq to a cgroup that
did not send them and cannot reclaim them.  A GFP_NOWAIT charge then
drops fragments for a container that sits at memory.max with page
cache, and whoever created the netns pays for its traffic.

The problem I set out to fix is narrower: the owner of a user namespace
can raise ipfrag_high_thresh, ip6frag_high_thresh and
nf_conntrack_frag6_high_thresh without an upper bound.  Instead of
charging the queues, v2 would not let a netns owned by a non-initial
user namespace set these above the current init_net values.  Such a
netns could still lower them, or raise them up to the host's values,
and could still hold that much outside of its memory cgroup, as it can
today with the defaults.  6LoWPAN already does not expose its
thresholds to such a netns.

This partly goes back on 52a773d645e9 ("net: Export ip fragment sysctl
to unprivileged users") and 18dcbe12fe9f ("ipv6: export ip6 fragments
sysctl to unprivileged users"): writes above the cap would fail with
EINVAL.  Would that be acceptable?  If you would rather keep the memcg
charge, I could charge only the queues of a netns whose thresholds are
above the init_net values.  That avoids both points with the default
settings, but needs to track per fragment what was charged.

The patch still applies to net-next as of 73726e7bf8e6; the contest
failure was a conflict with the pending net patches of 13 Dec.  Either
way, v2 will be based on net-next after it reopens.

Thanks,
Yingjie
