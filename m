Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392911;
	b=XReauAUMGmM8bLd+XnTSsxIWPXK0WmmiwtNCAV+mW72n2SJSpODib0grl9xX/o1WW6KA
	 mxiekOxOcm6Tso4yOa8qG2GyXssstzvTJPsPQAtSLiF46AQi0O9ssrenbXC+CuV8g26RS
	 5F8OB6wf9slxp613lyyt3sdqh+CJLQijvI6PI8Vy2Sc9nEtBzu3TKIQTNl8cRsY2WWc10
	 B/5x443yBDVI3iRt/2GnlMmoHfYOU3XeGXzu3LLLReV4lYQhSwxVvAyNO9UIstpXXxzGg
	 sjelBUqD8DUkxfUBgRGKuw5oW1D1wt68ASCDjSdyqf/+N4IBexaOt2uNs94/zpCs0zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392911;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=K+K+kemzN3USZIPn7t1p4HtwS4wtfol2RY25OghtyOw=;
	b=DNbaDe6xI0t8MZKiBbFtXlGVyV+T3QvE1Tqdn4IIhy+FQpBjcmL8a2q3/VOojy4fSHof
	 7y/VE03AnPmFf3pMQaOfgE31xUWQTULL8u6T9AafnsuUlN8wW1I5/yqajxIgCgP4ZGgO5
	 juH40BGKNdZ2VplrYHm7jb0la1V7hqKEqr8rfideK+xUMAz0WQNBQ9a2bmLVlQypI4Z+7
	 X8gXOvyYCJJjrLaoM1AM1V3YIqS+YTCKBZNkEwmE2BmLdXkrHdE4SGYirhdJqaDhZX318
	 AroGGMDL6YFMhl7pPTyaIgKViex5My7BC8K3jqN+qL5UvLOUr8g5G3dFsJ/J2DjggmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HsJ6hsV6;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C1C2606A330
	for <netfilter-devel@vger.kernel.org>; Fri,  4 Dec 2026 14:01:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C1C2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HsJ6hsV6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=K+
	K+kemzN3USZIPn7t1p4HtwS4wtfol2RY25OghtyOw=; b=HsJ6hsV6Gq/PMOWICk
	eH2ml1HJXR7+Qewpl5QAMOQ3CU92dAlc8Q4vLaTuLSdhHXbK11p5TEodd+B9W9ki
	HNxBQOjjg1hP4IKE3ESR11F+WKNHVgylHTJ8lJ9MEy5tY8NMURzLBZRnR+itIsEI
	UJoZU+t6CEfxKOv4u9KfZeCq0=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAHAXGNxxJrgdCiJw--.17364S2;
	Fri, 04 Dec 2026 22:00:47 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc
Cc: coreteam@netfilter.org,
	netfilter-devel@vger.kernel.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH nf-next] netfilter: xt_TPROXY: enable defrag after protocol validation
Date: Fri,  4 Dec 2026 22:00:44 +0800
Message-Id: <20261204140044.1822125-1-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:PygvCgAHAXGNxxJrgdCiJw--.17364S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WrWDXr1rAFWkGF43JrWkZwb_yoW8Cw1Up3
	W7A34xJFWUWry2kw4kJr4rXay5urWrGr4Ik3s8K3s2qF1DCF48tayxtrW8uas0k3s5Ka43
	tF4UtayDC345AaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UY9a9UUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7g90FGsSx4+IkgAA3q

Both tproxy_tg4_check() and tproxy_tg6_check() enable defragmentation
before validating the rule protocol. If protocol validation fails,
the target destructor is not called, leaving the defragmentation
user count elevated.

Move protocol validation before enabling defragmentation to avoid
leaking references on rejected rules.

Found by a self-developed static analysis tool and compile-test passed.

Fixes: de8c12110a13 ("netfilter: disable defrag once its no longer needed")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 net/netfilter/xt_TPROXY.c | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/net/netfilter/xt_TPROXY.c b/net/netfilter/xt_TPROXY.c
index 5f60e7298a1e..cf710d758d0d 100644
--- a/net/netfilter/xt_TPROXY.c
+++ b/net/netfilter/xt_TPROXY.c
@@ -173,15 +173,10 @@ tproxy_tg6_v1(struct sk_buff *skb, const struct xt_action_param *par)
 static int tproxy_tg6_check(const struct xt_tgchk_param *par)
 {
 	const struct ip6t_ip6 *i = par->entryinfo;
-	int err;
-
-	err = nf_defrag_ipv6_enable(par->net);
-	if (err)
-		return err;
 
 	if ((i->proto == IPPROTO_TCP || i->proto == IPPROTO_UDP) &&
 	    !(i->invflags & IP6T_INV_PROTO))
-		return 0;
+		return nf_defrag_ipv6_enable(par->net);
 
 	pr_info_ratelimited("Can be used only with -p tcp or -p udp\n");
 	return -EINVAL;
@@ -196,15 +191,10 @@ static void tproxy_tg6_destroy(const struct xt_tgdtor_param *par)
 static int tproxy_tg4_check(const struct xt_tgchk_param *par)
 {
 	const struct ipt_ip *i = par->entryinfo;
-	int err;
-
-	err = nf_defrag_ipv4_enable(par->net);
-	if (err)
-		return err;
 
 	if ((i->proto == IPPROTO_TCP || i->proto == IPPROTO_UDP)
 	    && !(i->invflags & IPT_INV_PROTO))
-		return 0;
+		return nf_defrag_ipv4_enable(par->net);
 
 	pr_info_ratelimited("Can be used only with -p tcp or -p udp\n");
 	return -EINVAL;
-- 
2.25.1

