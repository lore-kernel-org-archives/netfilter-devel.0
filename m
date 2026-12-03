Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313514;
	b=0j5S861hduQEht5Vj4LuvrKHxXhD0e/ZTpupRTHvxljwCs/K+MG1vVjILfkYVllFqVka
	 76HpCSLhYObHfU+ySQcANn+udpGRad1RgaMVjyref3yJh7DYlpzfAGMjTNoD5rynANh0t
	 rvOF8daEkhK51Yipai7KK8WbFXlsxFHKE5TCNwnPI4did+y8DHaarQGQSb8fJbfLN6Zwr
	 U4PgCw9ZshU73ZGqYNU0+nvdODgfnpNH1u5WfjFKP3AqA5duBRVsm1ApPjKJE3a9LU8D6
	 lcEsASq6d9m8LmpYL0jiPXuPF5eMtDah9OjblDHcWNTA/HMaCJ0vIa6kcwYEEn0AxFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313514;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Ajk8EPrjzuCJn89MCC1IWtVqRNhxEBpXo6kq0HnEdWY=;
	b=LKm/5GzSyvOeJb01XD4Z0XIu6aQCMuesmMPxMVjPL5LtS88MAeSU+Zkaa8/Pcn6FR1Zu
	 +MENFv/E1Bmwjuktgjh6+zHzJvD/nKsTuR5NhNobKUJD2K4ZmzkM1iXUudj5qvTHBJqjj
	 lBUB98OlMOSHtWFAhfQ+58b4GLX/SOq8wNGT6XOxAA7oycSWPxt+QVw2va2XEIj7qaQ7M
	 sM53+bfe1/BVXwkgDr4TS1IctQANmythgVkmAwaStt3akEpW4XQItDgpsAoE+VF9ewAFv
	 lRyakZF1LhtfW51UuZQRqjlUh5JTavyHNvd4ZT0aqVEGt4MRgHgVQuTqYCehmpQzS8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B143B606A684;
	Thu,  3 Dec 2026 15:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B143B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 11EDC60538; Thu, 03 Dec 2026 16:58:32 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>,
	stable@vger.kernel.org
Subject: [PATCH nf-next v4 2/9] netfilter: nf_conntrack_h323: register H.245 helper as TCP
Date: Thu,  3 Dec 2026 16:58:05 +0100
Message-ID: <20261203155812.8873-3-fw@strlen.de>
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

