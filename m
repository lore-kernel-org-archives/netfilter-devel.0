Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798368546;
	b=kRwzoCMMQUDQveGM/TM4z9ks5jtZLLTFY1XvoOYABE2PvobcUOTf35D8wrD9n8IBCBe1
	 +0p9YWanf6DM/p8wBcJnmkGGVIeVj43cGlZ05MIg39QD9ArQVeBm8RhtN8lo4qtO/bcoY
	 MTrYZhQD2SKJlF4FhocXIYHe/frtRBEjt1N3HldDFJimMdbnMuacX3JIWpUvvFThdd0OR
	 JMnk8NuFAZxX9k5mBjV8NXlDO7yJtaEn40Yq/t4Nb2ORg5+JyOYTRZOV92X91XYleiHfs
	 ZI5ul8tY5cgmD3FXxYrS36Cox1PMHVIuv5du3E5vv52xIGN/h3TWgSkplRQEfrl7+gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798368546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4kBkqfVt+KnnW5uTYt6bZK1hQ1d4gOLRr7aM3JUeH1U=;
	b=YuklXeocFkA+wG4QIPB9HlYjI7wLK/K0JPh3KsA482UdFksZjLXlE9Ya2DyZEHgi6Qfp
	 vhuIRxlTc3TEEteo9Sy/GMiGbLa8QuVNonKeCOqq9MJ/lcWv9IxLPuWKp5ERgkTge/VO9
	 UvIGLYDcLWhu7r/r3jF6cCRYO7qENO156UJ0qorSKexREMo6naIxwpHNwOPB1+meacZTw
	 C0rDYJG5sbwux1sf9usC3Z5u59W2JDzIEPsUBFC9b8iaxnBqnUn7PHY2yXAQjZr1N3pbI
	 /pSdGlh/v0GEzJNBwvwKP5EJBQwsuc3kPOp2Sv0JLfxw/8w/aE79paOE8qT7oiCAWxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBPwarvL;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A3C3606A31A
	for <netfilter-devel@vger.kernel.org>; Sun, 27 Dec 2026 10:49:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A3C3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBPwarvL
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c521de65d01so626880966b.1
        for <netfilter-devel@vger.kernel.org>; Sun, 27 Dec 2026 02:49:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798368545; x=1798973345; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4kBkqfVt+KnnW5uTYt6bZK1hQ1d4gOLRr7aM3JUeH1U=;
        b=sBPwarvLlsFmnOcWGEm2iJ/V1vv4v4tGBorvfy6b0TmYoz5PQr57BzMC+noGTSXGEF
         KFiazNm1xeQGb7U0EXTRP7g1taNOMbsUzqbsAX+6ERnNUkB9pXsZxGFMJ7Ko9YQmpQAz
         PDRyyfBru6jMytT6SOUwR6trPofG/1GC2nuGj3/5xGDP7jc3KfA+wQhSj+E1brsMI5MX
         9QHas/pxEddsrnAQDp4hRABLGLDAbTxRh3tJDJFhUMFesVFNT6tzH3vCS+i4fdgoin7J
         jfDPP7LAqKkhujhxG9lMDltuHBXhuuVZNnMaIfaJKZ8UCzWLAUvX03P14m2VRwjyk4UC
         MXdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798368545; x=1798973345;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4kBkqfVt+KnnW5uTYt6bZK1hQ1d4gOLRr7aM3JUeH1U=;
        b=oQdEHoy4PGKZKyc8nwMcjVR/OWObtQQ87xZ3XsZQK/483ME0hEqD4YZEka4lahyYb0
         caRdueEuOukXPbszLlcQo9dk9Q+Xrg89tDotXzcxMijOExtnXfdWlq9m2BzqrqULd3HY
         VwvIHyrNx4R2pGnZQb2hmmoGul3XDWsm57yylj8hwWi3u1dRWb8jX3gIpfNsE1YCPcu/
         /yTR9HHcKq/hXEtl2+JHhBH/kXBFjro6utHazsNmFoesKSXYXIWn9r5Jyrm/xZM54Oz8
         5kKtQfTjhpv2vNEkR8hV8hBImAcWXUOgvCuPKhYarNEWYPV6bdmeZpJiOIg1DZpRkBd4
         EjeA==
X-Gm-Message-State: AB4q+uF5MqU4Qjc9i51OKXbmhM57biL5riLwR0qch8DQMaOPxy35h+K8
	bYN7uncdWG/lfFk14H6+dReF9+ibycnFsarexooxgiUjdlQwj9ELFjvQmr+4AoUrMu7Bew==
X-Gm-Gg: AZFdTZetLOdEPytpOZ4akNMEMhxr1gAdh8GubRN8iaU5q/kGQBq2hCREK2ddvZUY6X5
	taOfVTGfT5/cOoiygsE7RIwMHX50q0lE7pVklVSJmBxe+SXNq29I3swB0NasTYx3zGYYnHGkNAI
	+1fGIztKiuf0e8Yn0bhVDCsYU0EnmTYBHY3fYbQvn+BSVC49NDj91FM4RcLB3uY/EpBE9moRnpt
	mIlh5KwnLDzPqXOcaAYEhImo4VpCbbOQntJ7JQHyysHeUK8DHuT3bubqkKl6z3+8KWgDJl/PKf6
	Y9FALyJGG0hnBqWH6so0vm6oK3Mv2KthhoUhD29O90C+KFYmPwPvGdp4BBrMj6Bn15bL2EdO/ZQ
	001O6OiBUo8wNe6V5ksDIaWUSefpgaT3+7qjWBxLNNnjgHEgLFbRElTXiB6y4c3zs8/Cfe8RhWa
	xh4EdQnvmsqZrd0f8bIHxlEBpqGMZKs3OYsbtxFJAt1wDuWkeDl+Zheu6/FvtwyvpHebP16+zMR
	Pu2c2B7h7+pWMWX5fvTuIhArD95HrmrgizUTEtGQmzMa5PrGWnRtlMGxtOjSOp1qSJyu3SSzmYu
	9pell+0svp/D2Vj8+qM10OsZvvNWSxub+gs273PntJANhz1Gwp7bOQIsEpjJEIYMqR2VA2xQd0z
	Ho/0jEn0VhtOmbVVD28luSMGIEmH9zhHk9EXLPyDseoGmmaE=
X-Received: by 2002:a17:906:478c:b0:c4d:4e5f:b138 with SMTP id a640c23a62f3a-c59ea818facmr1032356166b.20.1798368544500;
        Sun, 27 Dec 2026 02:49:04 -0800 (PST)
Received: from Csonic (ip-077-022-224-136.vkd68.pools.vodafone-ip.de. [77.22.224.136])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5a531e87e5sm38747966b.4.2026.12.27.02.49.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:49:03 -0800 (PST)
From: Manuel Garcia <1904cruz@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: netfilter-devel@vger.kernel.org,
	Florian Westphal <fw@strlen.de>,
	John Morkel <john@morkel.me>
Subject: Re: [PATCH nf,v2] netfilter: flowtable: force a cleanup before unbinding flow_block
Date: Sun, 27 Dec 2026 11:48:37 +0100
Message-ID: <20261227104839.90717-1-1904cruz@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <010101a2aa384ef0-3e49480e-af6b-47dc-9f0a-82e98c120ddd-000000@us-west-2.amazonses.com>
References: <20261224170845.440649-1-pablo@netfilter.org> <010101a2aa384ef0-3e49480e-af6b-47dc-9f0a-82e98c120ddd-000000@us-west-2.amazonses.com>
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

Hi Pablo, hi John,

I tested v2 on real hardware through the ndo_setup_tc path, which
complements John's test of the indirect block path: a BPI-R4 Pro
(MediaTek MT7988A, mtk_eth_soc PPE, flows to Wi-Fi through WED).

John's second point also affects mtk_eth_soc, even though it shares one
hardware flow table across all devices. With "nft delete table", the
chain with the "flow add" rule is deleted in the same batch, so no new
rule blob is built for it and the old rules keep running until
NFT_MSG_DELCHAIN unregisters the hook. nft_flush_table() queues
NFT_MSG_DELFLOWTABLE before that, so the rules are still live while the
devices are unbound one by one. A flushed flow is offloaded again right
away through a device that is still bound. If none of the remaining
devices is used by the flow, nothing flushes that entry again.

Test: "nft delete table" under load, a flowtable with wlan0, wlan1,
wlan2 and eth1, 12 fresh UDP flows from eth1 to wlan2 per round (about
23900 packets/s of 100 bytes), 20 rounds per row. PPE entries left after
table deletion:

                      devices of the   rounds with   entries
                      flows unbound    leftovers     left
  v2                  first            11 of 20      60
  v2                  last              0 of 20       0
  v2 + both changes   first             0 of 20       0
  v2 + both changes   last              0 of 20       0

"Both changes" are John's two proposals: no FLOW_CLS_REPLACE for a flow
with NF_FLOW_HW_DEAD, checked under flow_block_lock, and dev == NULL in
both callers of nf_flow_table_gc_offload_flush(). On the router I only
tested both together. 55 of the 60 entries had been destroyed and were
then installed again, the other 5 had not been bound before the
deletion. Only the direction towards Wi-Fi was affected, with no
warnings in the kernel log.

nft 1.1.3 unbinds the devices in the reverse of the order in which they
are written in the flowtable, and "nft list" shows them sorted, so the
failing order is easy to miss.

In a QEMU VM (netdevsim with a stub table mimicking mtk_eth_soc's shared
table, lockdep on, no splat), v2 left entries in 11 of 26 deletions when
the devices of the flows were unbound first and in 0 of 32 otherwise.
With both changes it was 0 of 26. Each change alone still left entries
(4 of 6 deletions with only the NF_FLOW_HW_DEAD check, 2 of 6 with only
dev == NULL).

Limits: the kernel is 7.3.10 with out-of-tree patches, not nf.git, with
0abb54363974, 2785eca574b0, 1ba460c8e20b, d3414260db0a and ec8a7174f26f
backported below v2. One local patch pauses the PPE while deleting bound
entries, which adds about 100 us to each FLOW_CLS_DESTROY. The VM
imitates that delay; without it, v2 left nothing behind in 28 VM runs. So
the window depends on how long a destroy takes, and it is probably
narrower with the mainline driver, which I have not measured.

I also have two related changes, tested in the VM only. One keeps
IPS_HW_OFFLOAD from staying set on the conntrack entry when a flow is
flushed while it is being added. The other offloads a flow only if both
of its devices are bound to the flowtable, checked under
flow_block_lock. For drivers with a shared table (mtk_eth_soc, airoha)
or an ingress device check (mlx5) this makes dev == NULL unnecessary. It
also closes a race that v2 with both changes still has: removing or
renaming a single device under load leaves its flows in hardware. I can
send both as patches if you are interested, and I am happy to test a v3
on this board.

The tests were run and this mail was drafted with an AI assistant
(Claude).

Thanks,
Manu
