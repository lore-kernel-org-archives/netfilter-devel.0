Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642304;
	b=J4+9N45YFRxLp5OMTXmOABmnVeaXiQQZpAV7TSjpa/NXjE9Xswwke9E8S/zRhT5o7Oo6
	 /zOPq3Onk9K/G4QblUXBF7RDxuWUEBPZfOABqe+ipZSFgW5KEIhd39ClygwuHptqn9Bcw
	 vdlGw4j3yAF2mDCT4OY671Qsj6ULlgAENP3oUR+7+Al+2gNDyvsfeyJ9ArAa+pd1u5VTq
	 gFnbZRfrXddJuPkuDBp4QUIQ5/h6fyTwc9QMhdL6oLHan72KFIGTDUC5Bmob0z4Ysv6oU
	 qG8fyIQaSBLMbEpCZXmtJHYHBGh3K9ZiozJbQQwRbOIjPSLD9TIwZ73NAPrz8b/Hc4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642304;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=Sl9XQU8Kk+qu2vSoWyu6PbgXrXsu0Qr5wNE7H8mUwYo=;
	b=Kx8nSc6dBGWsoKj2OALkbXv0lC4ERkGok3aFZsaMhRrx+lePlt0ql9wGhgt5/XO9eJ2z
	 Z7owOasOZBtzJJJIO2vSkPyDF/mM5125gSUQVd1r1vPWcFrFg+riictzL9gl6vvGvojGG
	 qUynFBFnRAOdFSaOKx+8Ww8bL2L6jm+NJSpXyaDo162V8VwlX0Iee4ZUE2wbw1Jx77QnJ
	 vMhPGgwmoJwrW+9SdwEBMexS4MogTBUEYI85WjHpOxbahaH+M9xVUUGMfHx6B5o9HRfAr
	 puAVBVh5rq1GMTnCO1KscEozrEd/+ylvJZ7grjRvwDNYU74z7x5O64EDPAAzNb4FsVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=PWi5L+vV;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E128A606A687;
	Sat, 19 Dec 2026 01:05:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E128A606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=PWi5L+vV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797642302;
	bh=Sl9XQU8Kk+qu2vSoWyu6PbgXrXsu0Qr5wNE7H8mUwYo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=PWi5L+vVA+AOy4gv8boDWBXSHZbNgzkg2TA98UDP+rw8ze38zjrpFlUypzfGjk4hR
	 lBSLeMKx/daxwcb/smxrR730xpp+kw9COJEJvzyJGU7Q3TBiSIykYEr+7bJZ3s7LTZ
	 qDu0LiSRAxg6cs3B5DT50pvue+JSvTw9Tt1LCUgasAJQFgsS5g2jqv9Aa6msnalBuR
	 /2YpWDxjQex3GYtGBGjAjVFQPqTqNsjPLSH+4KGB3Id5LrWpxbUQxUZt4ntY3Ltmlp
	 0sSqJbEK3oJcdOdt4Xho58p2bTkaF7e7yy1ipdLX+16q5VPu/QvSKaYYOvowm+6Y9L
	 mnfughmsnwNlA==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 9B2B4603AD;
	Sat, 19 Dec 2026 02:05:01 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Cc: davem@davemloft.net,
	netdev@vger.kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	horms@kernel.org,
	fw@strlen.de,
	ja@ssi.bg
Subject: [PATCH net-next 12/14] netfilter: ipset: limit hashsize to 2^30
Date: Sat, 19 Dec 2026 02:04:38 +0100
Message-ID: <20261219010440.3670534-13-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261219010440.3670534-1-pablo@netfilter.org>
References: <20261219010440.3670534-1-pablo@netfilter.org>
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

From: Florian Westphal <fw@strlen.de>

The create path accepts any hashsize up to INT_MAX, but htable_bits is
fls(hashsize - 1), so a hashsize in (2^30, INT_MAX] results in
htable_bits = 31.  mtype_head() then reports jhash_size(31) = 2^31, which
is above INT_MAX, so 'ipset save | ipset restore' fails with -ENOMEM.

Reject hashsize values above 2^30 so every reported hashsize can be
created again.

Fixes: d9e64be130e1 ("netfilter: ipset: replace internal hash table with rhashtable")
Signed-off-by: Florian Westphal <fw@strlen.de>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
 net/netfilter/ipset/ip_set_hash_gen.h | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/netfilter/ipset/ip_set_hash_gen.h b/net/netfilter/ipset/ip_set_hash_gen.h
index 193a5e87989f..6f3474720baa 100644
--- a/net/netfilter/ipset/ip_set_hash_gen.h
+++ b/net/netfilter/ipset/ip_set_hash_gen.h
@@ -2025,9 +2025,12 @@ IPSET_TOKEN(HTYPE, _create)(struct net *net, struct ip_set *set,
 	if (tb[IPSET_ATTR_HASHSIZE]) {
 		/* Not used anymore, just for backwards compat, old hash
 		 * implementation used to -ENOMEM on too large hashsize.
+		 * Limit to 2^30 so that the size reported back via
+		 * mtype_head() (a power of two) is never above INT_MAX and
+		 * can always be fed back to create.
 		 */
 		hashsize = ip_set_get_h32(tb[IPSET_ATTR_HASHSIZE]);
-		if (hashsize > INT_MAX)
+		if (hashsize > (1U << 30))
 			return -ENOMEM;
 		if (hashsize < IPSET_MIMINAL_HASHSIZE)
 			hashsize = IPSET_MIMINAL_HASHSIZE;
-- 
2.47.3

