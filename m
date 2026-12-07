Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665118;
	b=lRTl2cVNVfVVeDJblg0G1VFZcBmnwI3EQjIT7lqRY8RDj31yFcOP3oDOrSy31Rb1+4hV
	 0KpaDTdqYvw70YuljJrRYblsLwT9NCnoBlgDz6KCoewEGDCEFX8JTtcrk7mwcQ4DHp6vZ
	 ay8qoI8MSBWAu4xORFZ4ED49q/nWV3GiA46s5CAa+98Pm8lUrZp3qGkyfMhieLTH9BOBf
	 0Eva7aS8C07w4w+DYicYYn2bggvFcxvc8xQHkMkz843xUfayI12j/8K+jajretOQsAOw0
	 kEwJxuMk6sAa8xHsk/0Lkczpx22xhXMXgIWdSl4G91IgnkUOtN9w+OrqP4zRlJMx6dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665118;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AOyORcTcW80+vWf72w5+gkUHTdb1xO77Z9p8WXDoDAQ=;
	b=QGLqX3A3gPHZusv9mPsw9mqMneGLWO/P2Ahi12bVs5bzWM3ibMZc9B9MwXvxiI1jsyhJ
	 SjzxO69MqEKqbZYdb1EIrwapdzf0c1xvOB1j3w66hFJDwhCZ8HgG9q93kaQ+kjqm+/ROI
	 RNlTcdsmVpat+tElxb9NNECgPhpNmlqTRn0FITzk8m6eEFz2qSzDFYJO+k1rFSBj9FgmN
	 j/Cdgv4DAvpHsoRdp7eLQKtlpxrDawiHh7GguacBOGbbCQlTojuQ5UjRYcwp42dnXcgqQ
	 wzAUOm/7GNOh8pCVld7jYuzKElXrB6GtibyQA2X5bpgBQ1YcmYlVdymn47T9pN0rXWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D2F8606A32D
	for <netfilter-devel@vger.kernel.org>; Mon,  7 Dec 2026 17:38:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D2F8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id C302F6028A; Mon, 07 Dec 2026 18:38:35 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nf-next] netfilter: nfnetlink_cthelper: reject l4 protocol 0
Date: Mon,  7 Dec 2026 18:38:29 +0100
Message-ID: <20261207173829.28268-1-fw@strlen.de>
X-Mailer: git-send-email 2.56.1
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

An l4proto of 0 is treated as protocol agnostic by the l4 protocol check
added to nf_ct_call_helper(), coming later in this series.
Userspace helpers parse protocol specific payload and must never be exempt
from that check.

Reject protocol 0 via netlink policy so this cannot happen.

LLM finding, no bug report, considered a cleanup.

Signed-off-by: Florian Westphal <fw@strlen.de>
---
 Detached from the 'ct helper hardening' series, as its not strictly
 related and that series is getting too large.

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

