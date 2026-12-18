Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622996;
	b=YrhuEdes7tgOaSvwVtmhuGU1ZxtA6PG+1ed3xue5n6RujbVrAgfmecL8M+SY/MJ6UG2G
	 ST4Ik50/DcKIh9yRtyPFikdszAEv2nsjmv5kimV1IUpv4n+JRxLmicDi5AFDjulZBvD88
	 toibQ2NQROj4U00JCGzfbJflpe1UKRBxcoe2zFBeOdqwkH1KzcavTNvQCFLXoDvysrrBT
	 8sc672Ib8vlBatePCHsdl60IaAu4d2mt3+3wzVPhC8FnPctveF1d2XrdluaWIyKiFT7um
	 IozLefDQyMiaXEnLclD21Z27WIxrlZ+iqQbWSldawMmcFpdHbwGy8HTvUwrgbOIBW/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aDsDJtOJw++/xvp1XoX/51n7Gc/ZfN/t8krWnAHQUBk=;
	b=IzQXRQ07fvjnPkTqd2dGKaUauOsOfV74V6ZesrnApZXqaSH9+iMqg8AYbx8NgsOgF/aL
	 UQI6Cj6aaaz9MJdwp9k4crl7tpng6f4niUsLqRWz5Azb+GxjXFOCE3Z2/nWKVrC88N856
	 /aQbfdbPaePg/sDk3ZsLvHKL4y2XuykNuw82W0SfMZnUvnOdQvXkCSgXOqTfbkSHelTr6
	 xrzQXSETG8GEvRskJxCLN1/y1xMBDcUroUD7oVm/R7TxQNMtwS+aVO6wAj6VmVfQIrJvF
	 CR25w/2PvpBW8IjuZSWtgnsJedSbkKhJ+SXZKB8h3aE9jBtuMk1aAPIzijVXUlNIeXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lVq/iknM";
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68797606A32D
	for <netfilter-devel@vger.kernel.org>; Fri, 18 Dec 2026 19:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68797606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lVq/iknM
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c525b413cceso412736166b.1
        for <netfilter-devel@vger.kernel.org>; Fri, 18 Dec 2026 11:43:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797622995; x=1798227795; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aDsDJtOJw++/xvp1XoX/51n7Gc/ZfN/t8krWnAHQUBk=;
        b=lVq/iknMmL1S6WI7sUMxbXyzU1MhSRTsmDpIPKJXeZsiyMIOnGthj3+Okgqy8mvjbM
         ROXELFDb4VJmCl1AzIK9YlpFIK+TqfRYa4NDwDAO3BkS1JOHADDvchyZXcesInJE4hgf
         ouxFMIn3M4QazbtFIlJ7Jpy8zK3J70R7b4f7KuEklfb7Fp5LZnKJ+rgVfVg5TjWwKo8F
         BN2MpRp/YcHo7CdJRKY+ttCgELJYzszoR5v1xpjwid8oumpJlko60Xvg5lukDbnhsNib
         Fd3iDRJxhcdbpPI33fwj3nn945N0N0SOi4NysDBXoZNrjju+9HSgSKOEqzYQbvv5jpoE
         sTXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622995; x=1798227795;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aDsDJtOJw++/xvp1XoX/51n7Gc/ZfN/t8krWnAHQUBk=;
        b=MllVSxJofZp8i9jpLqyjQ3ZknlClQke5HEVLB8AmF5GZ25mLlZRS+ItN3LSIIbISqU
         lESoqk5kCfqtz4fsTocHWSa0DQ41dG9Es0NnXo+df0YHx2+3RCeqPakwTavdCEMGeNyG
         rFb6bsYBBdsqF0mUPCDViaqjA8vGNWhuKdgBlgCPU5jzUv3Tt/2Z8PoKNtQQHvgzuRRJ
         oyHMoycUFSJ4TsQKZzW2+XZZUhmBtsKIO1qeNTSzl1iE/fBYGKsOmfY7MNlUV79WvpBX
         lLCgvTYq4z0jBz9RPLelpFhWPKWcW84e7J4y5YdnzsgULWlTCCmEIo+md57aP5KqnSvh
         HXQg==
X-Forwarded-Encrypted: i=1; AL+hErEiQcg2+Ka38NO7vgToeHInYpf7IUM9e+lIkk6yYrvPyttVLFGvJDBi1M27DcC9GCKJHMFksLb7EgRMQHaONn4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9FnWtjEu65kUprA6HbQJVVbnGMpG26xCTiKGuiSJzgzKO4IpZ
	2o81Gf44LzU5QLwnKBclA3hzjEnCCxnHpyGS7xmsvQzX8yBxP9tLeWke7VvVVOxS
X-Gm-Gg: AZFdTZf8KL6grxXhlRyDAkzeOyVs2C1qn3v9Xgq+1H1ehSSbrymBo2bNxfqJe2s3rxQ
	fKwRdisQhVvMCIJ4BSAqHLLlVHNyQ5Oe7x6+6rXT1HApsFu7vcnsRtz7v68AFIM07Uyh4wRzGi0
	AUxIFjrJePrRBVLVoXP08sQ25OHRIRazeGBdXz+rKRChPQyteC4RH4jKfHkelF/449cJ4+qdUe3
	2LCasi7DsRQmnwbIuElr2D+S4+TIbtzo6a2nyYce6B1LUXcuNmXAilGBuHlByAiyGMlyxdAryVm
	uM+R5oWm95cQLBN8v+oXFAaS6psqFueoQV+VedFg8yp8CZud+POrQAjAd+GGiGLJ/+rEQ3728Rr
	fUMywMcj8ExPIYVYEJSjYtkxfcz4pY5XYBcrXEl7LNAm7973OrW3ZEAEyU9nr+k/nU21OCNgQ9x
	nMXK1ghyNSaHMilwrDwmvh0VmD+abAFLLB4rQ1IO7XItVtFoIDxlw24AruklSSEa1ZYHrQyW0b8
	C6/xHm/8YLsZpWqo5LAZQ/TS7XUHse5oYhaJRFm7Bv060oHdWMXMckqz5hs14PyMPMKFsr2+YPs
	7OnsFXN/tbHSIsnqJrlwYPn8B77a9+yePCfxx7RML6gKq9kemSdz5txcbQ==
X-Received: by 2002:a17:906:c102:b0:c31:8cfe:9a25 with SMTP id a640c23a62f3a-c56a35a26eemr478275466b.9.1797622994452;
        Fri, 18 Dec 2026 11:43:14 -0800 (PST)
Received: from debian13.wyjok.lan ([185.12.23.224])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf1fasm286215166b.52.2026.12.18.11.43.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:43:14 -0800 (PST)
From: =?UTF-8?q?Mateusz=20Trzesi=C5=84ski?= <matjss3346@gmail.com>
To: pablo@netfilter.org,
	fw@strlen.de
Cc: phil@nwl.cc,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org
Subject: [PATCH nf 2/2] netfilter: flowtable: hold the dst in all direct xmit flows
Date: Fri, 18 Dec 2026 19:42:45 +0000
Message-ID: <20261218194245.2895380-3-matjss3346@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218194245.2895380-1-matjss3346@gmail.com>
References: <20261218194245.2895380-1-matjss3346@gmail.com>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A direct xmit flow does not keep its dst, unless it goes through a
tunnel. So neither the packet path nor the gc can notice that the route
or the xfrm policies changed. If the flowtable has the offload flag, all
flows to Ethernet devices are direct xmit flows. They keep using the old
gateway, and bypass a new IPsec policy, for as long as there is traffic,
no matter if the hardware took them. Without the flag both changes work
at once.

Commit edd51a233438 ("netfilter: flowtable: tear down flow entries with
stale dst from GC") added the check to the gc for hardware offload, but
it has no dst to check for these flows.

Hold the dst in all direct xmit flows. A flow in hardware is then torn
down by the next gc run, within a second, and the next packet sets up a
new one.

An AI assistant (Claude) helped to find the bug, write the patch and
test it.

Fixes: 73f97025a972 ("netfilter: nft_flow_offload: use direct xmit if hardware offload is enabled")
Signed-off-by: Mateusz Trzesiński <matjss3346@gmail.com>
---
 net/netfilter/nf_flow_table_core.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/net/netfilter/nf_flow_table_core.c b/net/netfilter/nf_flow_table_core.c
index d18057c6c982..a5db7e4ac431 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -127,13 +127,11 @@ static int flow_offload_fill_route(struct flow_offload *flow,
 
 	switch (route->tuple[dir].xmit_type) {
 	case FLOW_OFFLOAD_XMIT_DIRECT:
-		if (route->tuple[!dir].in.num_tuns) {
-			flow_tuple->dst_cache = dst;
-			flow_tuple->dst_cookie =
-				flow_offload_dst_cookie(flow_tuple);
-		} else {
-			dst_release(dst);
-		}
+		/* Not only tunnels need the dst: the gc checks it to notice
+		 * that the route or the xfrm policies changed.
+		 */
+		flow_tuple->dst_cache = dst;
+		flow_tuple->dst_cookie = flow_offload_dst_cookie(flow_tuple);
 		memcpy(flow_tuple->out.h_dest, route->tuple[dir].out.h_dest,
 		       ETH_ALEN);
 		memcpy(flow_tuple->out.h_source, route->tuple[dir].out.h_source,
-- 
2.47.3

