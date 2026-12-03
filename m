Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313510;
	b=b5b/159feVVn7j8yUS5C2Rmwus8ccAJcUnwJNjIYYPBkU27iIq6+csEA0M+GF85h/P9h
	 qzjlt0FSLlfRacMpmPhgN+qJ4yUO/momLRcG381x0ajRlPI/q/bTtpBX13WNGjBYn1ILZ
	 qYA+R0Z5lq82lD5R83aKdOL7cFmePJoLSo4mlbFYFQiEGXXuXuak8jZXQMEhEPpa9GEyb
	 cxR8dvbyJlqfMzrzU4EcIz2jtkwGvNKq9zbcd5ivXZ6d23ya1z8Dvxnq5fke80VpuoB6b
	 M1K0YO4bf4n74O/HFeJYgVx+v3Ix3D68LaHex64DBmAapMg0MipcCuCc/KxSBzNVe1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313510;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=A6YciM8QAl6gJ+tuIBufKjlx15h9eEvYy/UtYxQWOcs=;
	b=ZIYjjhv2Y+7FK71QwZ45WSXjBrlowmKT5K4GbumLzHzEbRw4GOLqLXxHsaCjeCdSnaUA
	 3b0I3zrA8dlLxnRZVsHJgyJWivb7m5CetG6sI54K0CztcqjRCIz/avd59Q1XNFGNNtY24
	 ylSY1ga14nAjQuxGDcGdcm4naUc1F5I/lo7UsNAK3DGmR5ADE48rRzy/PISjmpWlpjJ8g
	 Ctt4K8n9HtZAMrp1qiYL9BvxGd/5XtSVjHnsiTu5UtbAHN5LQsv0Pktquq/dOuhiyHUu7
	 cqgbC9b0n31YInMQlJP8BXzXgmjbvrBXHABG6sCuYp8MoVThp6q2khFjFibZt4rlVNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AFC2606A322
	for <netfilter-devel@vger.kernel.org>; Thu,  3 Dec 2026 15:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AFC2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id C4A0160538; Thu, 03 Dec 2026 16:58:27 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nf-next v4 1/9] netfilter: nfnetlink_cthelper: reject l4 protocol 0
Date: Thu,  3 Dec 2026 16:58:04 +0100
Message-ID: <20261203155812.8873-2-fw@strlen.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203155812.8873-1-fw@strlen.de>
References: <20261203155812.8873-1-fw@strlen.de>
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

A userspace helper is created with helper->l4proto taken from
NFCTH_TUPLE_L4PROTONUM, which accepts any u8 value, including 0.

Such a helper can never be assigned to a connection by tuple lookup,
as no connection has protocol 0.  But a conntrack helper with l4proto 0
is treated as protocol agnostic by the l4 protocol check added to
nf_ct_call_helper().  Userspace helpers parse protocol specific payload
and must never be exempt from that check.

Reject protocol 0 via netlink policy so this cannot happen.

LLM finding, no bug report, considered a cleanup.

Signed-off-by: Florian Westphal <fw@strlen.de>
---
 net/netfilter/nfnetlink_cthelper.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/netfilter/nfnetlink_cthelper.c b/net/netfilter/nfnetlink_cthelper.c
index a09b2fdbf9b4..b5e4433c32bc 100644
--- a/net/netfilter/nfnetlink_cthelper.c
+++ b/net/netfilter/nfnetlink_cthelper.c
@@ -68,7 +68,7 @@ nfnl_userspace_cthelper(struct sk_buff *skb, unsigned int protoff,
 
 static const struct nla_policy nfnl_cthelper_tuple_pol[NFCTH_TUPLE_MAX+1] = {
 	[NFCTH_TUPLE_L3PROTONUM] = NLA_POLICY_MAX(NLA_BE16, NFPROTO_IPV6),
-	[NFCTH_TUPLE_L4PROTONUM] = { .type = NLA_U8, },
+	[NFCTH_TUPLE_L4PROTONUM] = NLA_POLICY_MIN(NLA_U8, 1),
 };
 
 static int
-- 
2.56.1

