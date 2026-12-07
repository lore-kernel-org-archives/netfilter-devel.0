Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665175;
	b=RRdkC2euqtTcMdkBksxjxQte96YhByW6C4COdAVDPjg8t37Rk9fAjs7w2q2/HtrPoRbj
	 2X1FbQj9Ble0r4XVwEhi/WlqmP8ahMXKP732ONglAUzsT7coKf4mkI7YHAR4Ia8hip1R+
	 FUtcRNGkjhw0TGJRz/1E1RQ/5E0Q3TxuUSuaZ3OuBvydl1aH+U6YNUjQW8gJ9DxT364Wl
	 zUcmPaxdBZhr9B8sCuWS8CNMu3JvEIrmvwGea/2mSGL0NVDY0YQhdgprLFPhG789S3Q+R
	 oy9ywXRaIOi4EqziwE6rQ9p2IfL6UPMz458STloewsXM+H6pkSTS1fvTxa2JaOUaodw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665175;
	h=DMARC-Filter:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9wS21AfjDXoLHEI6CBLw5+5F/hBneTVwZ7G9dbJN9/A=;
	b=xxPUl4c5bY38RnplOBDU8+WOTrpcU/PEn2JzPFZLKIRipz6Pys2yaU2cd5WSJ/akdcg2
	 Xy624BJteXLlPa1082ht97Sx0N1Q8lIVtquCdUwHXbL2gCFvIERkwjJBXD0NP/4ogQ9Gq
	 4jMkPIWAGhaTowWmBu7ezJydgLsWq8JcSMpDNRLJfQyzW3JaH/kBj6m1FhTzGtDD24nOo
	 72uszKGncP1puiBx4nHN33MMEMJTfQMkFB/1Y7B5r1YnbdfWo/lGgFcdkNZdOEPbjSJu4
	 Jb1aqE6eN5Ogwpnok288rhQfn5VdiMQqFXUWhreQlnqTcwjzAA82VTSiBnHFEwaphDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02998606A31D
	for <netfilter-devel@vger.kernel.org>; Mon,  7 Dec 2026 17:39:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02998606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 2926B6028A; Mon, 07 Dec 2026 18:39:33 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Subject: [PATCH nf-next] netfilter: nf_conntrack_h323: register H.245 helper as TCP
Date: Mon,  7 Dec 2026 18:39:27 +0100
Message-ID: <20261207173927.28386-1-fw@strlen.de>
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

The H.245 helper is only ever assigned to the TCP child connection that
expect_h245() creates, and h245_help() parses a TCP header via
get_tpkt_data().  Yet it is registered with IPPROTO_UDP.

This has been harmless for the conntrack core path, which invokes
helpers without comparing helper->l4proto to the protocol of the
connection the helper is attached to.  The OVS/act_ct path
(nf_ct_helper() in nf_conntrack_ovs.c) does compare, so the H.245
helper was skipped for the TCP child connections there; after this
change h245_help() also runs on that path.

LLM finding, no bug report.

Fixes: f587de0e2feb ("[NETFILTER]: nf_conntrack/nf_nat: add H.323 helper port")
Cc: stable@vger.kernel.org
Signed-off-by: Florian Westphal <fw@strlen.de>
---
 Detached from 'ct helper hardening' series, as that is getting too
 large.

 net/netfilter/nf_conntrack_h323_main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/netfilter/nf_conntrack_h323_main.c b/net/netfilter/nf_conntrack_h323_main.c
index 4cb1665bba02..a259319e7b1f 100644
--- a/net/netfilter/nf_conntrack_h323_main.c
+++ b/net/netfilter/nf_conntrack_h323_main.c
@@ -1718,7 +1718,7 @@ static int __init h323_helper_init(void)
 	nf_ct_helper_init(&nf_conntrack_helper_ras[1], AF_INET6, IPPROTO_UDP,
 			  "RAS",
 			  &ras_exp_policy, 0, ras_help, NULL, THIS_MODULE);
-	nf_ct_helper_init(&nf_conntrack_helper_h245, AF_UNSPEC, IPPROTO_UDP,
+	nf_ct_helper_init(&nf_conntrack_helper_h245, AF_UNSPEC, IPPROTO_TCP,
 			  "H.245",
 			  &h245_exp_policy, 0, h245_help, NULL, THIS_MODULE);
 	nf_ct_helper_init(&nf_conntrack_helper_q931[0], AF_INET, IPPROTO_TCP,
-- 
2.56.1

