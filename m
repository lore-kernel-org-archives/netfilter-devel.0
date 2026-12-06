Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598712;
	b=StDEPozn8+G+ZPx78BC39vS3mvbjbWl71zeLsI3cONrR/zLvJ8ZDQWRsTbCpHMDzbV/4
	 txCbX2OrC56XOoqNXtayTWQp3G8vL4vkMaAwSxXAeiTGLJhC1tnhBT0A10+D1NLMEOAFG
	 9mtUcr8x0IH9qS6kghYopaLogdN3AWFEPUOm1ZEyPrtS5MT6GJ6vNIsVXzxw/dIZfp6RF
	 T3vduSOmfifFNUasBAZrC1wW0/tHUdN/OX/Kx6Jfh8DY0iB6ol8dKFkoh6PNNJt5CUye+
	 kpTN//YTXBztrNaxbOoYOcstATXcbNPzpgy4cr4kn5LpEwfMyeFIHwM6jRt6zpMZngw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598712;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=kZK7QRsqziSP/N8TlCG+ABjWWRTXrBrhQ30R5/AJ1P0=;
	b=VQ9+FqXt08cSul/YbtIqYgMX43rgUsBUMpegeZqfKvIlxwA/lOt3JWVXxzmfzUbPtkYI
	 TmtwAjw7alnvoBREq4R3M6w9PzywOrjbEclGKMJbJ8kcXIjloVGav0mbeKMxs04dT5vDr
	 gYVCrygKxbRJ3nykBVMv8H2vEtXjfR+AMNSbhj3hUg56Aog9t40oYCvOi/gojbXhewWvV
	 wY2fFf5YULn0c+I0EyHET7r4I0sEd+8dtU6ZoWvBQClGTLzNQ0z0bFYyMlmu3uHi05C4y
	 BoBylYEPIevprkdzyNUOHZL5rzFgvM7XfG4+GN6gqfGHAQinim8YYV+QSTmQpGd+Rcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=JIXfqAtj;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6095606A31F
	for <netfilter-devel@vger.kernel.org>; Sun,  6 Dec 2026 23:11:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6095606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=JIXfqAtj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796598702;
	bh=kZK7QRsqziSP/N8TlCG+ABjWWRTXrBrhQ30R5/AJ1P0=;
	h=From:To:Subject:Date:From;
	b=JIXfqAtjeMe1hoqjiGMDqhBOOOQu5lxz6OJFfXh0s0xddhne8FrnvoUSTqyIB3YyA
	 9pDuHH0VYfSX08Dgc0nP6EoWMO3aTWjdCJDaMGXuRn3kv1WrUP6Gn9bfjJyeP2/L3B
	 G1/dJdBOjw+4csdLMQRTfCOQ+XsCgWihChB+Xm0b5kdmh+HnZ1K9dlgN/Zp/M6pmIX
	 JPJ47ERCmIYc8dbq7q4HawdddVEQB4Bw0nHjYX9qQwxghYNLMhDLi4kq6LSPyzKVrg
	 hgflA/VKi6fz8DYuTxjpMJghgqF95VKuaJUIrOmJkuqxlIvLqzP7BYU5kJKoT2lb3Z
	 p5TPZ9YEcZ4PQ==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 663DC6008F
	for <netfilter-devel@vger.kernel.org>; Mon,  7 Dec 2026 00:11:42 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf] netfilter: nf_conntrack_reasm: Implement limits on extension header parsing
Date: Mon,  7 Dec 2026 00:11:36 +0100
Message-ID: <20261206231136.1919357-1-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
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

find_prev_fhdr() is modeled after ipv6_skip_exthdr(), implement limit
checks here too. This patch is an extension of commit 3744b0964d52
("ipv6: Implement limits on extension header parsing") that says:

"The loops have no iteration counter, relying solely on the packet length
to bound them. For a crafted packet with 8-byte extension headers
filling a 64KB jumbogram, this means a worst case of up to ~8k
iterations with a skb_header_pointer call each."

Fixes: 3744b0964d52 ("ipv6: Implement limits on extension header parsing")
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
 net/ipv6/netfilter/nf_conntrack_reasm.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/ipv6/netfilter/nf_conntrack_reasm.c b/net/ipv6/netfilter/nf_conntrack_reasm.c
index 599c49bf0a0a..c6a6f9bee9d7 100644
--- a/net/ipv6/netfilter/nf_conntrack_reasm.c
+++ b/net/ipv6/netfilter/nf_conntrack_reasm.c
@@ -402,6 +402,7 @@ find_prev_fhdr(struct sk_buff *skb, u8 *prevhdrp, int *prevhoff, int *fhoff)
 	int start = netoff + sizeof(struct ipv6hdr);
 	int len = skb->len - start;
 	u8 prevhdr = NEXTHDR_IPV6;
+	int exthdr_cnt = 0;
 
 	while (nexthdr != NEXTHDR_FRAGMENT) {
 		struct ipv6_opt_hdr hdr;
@@ -414,6 +415,9 @@ find_prev_fhdr(struct sk_buff *skb, u8 *prevhdrp, int *prevhoff, int *fhoff)
 			pr_debug("next header is none\n");
 			return -1;
 		}
+		if (unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT))
+			return -1;
+
 		if (len < (int)sizeof(struct ipv6_opt_hdr)) {
 			pr_debug("too short\n");
 			return -1;
-- 
2.47.3

