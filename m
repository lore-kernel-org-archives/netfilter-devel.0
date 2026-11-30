Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073947;
	b=vhss8kHw9GaLGIWNViO8fx6kWCYbkO41ogyWDqvAcpY9eqwAoeca78joNX6WyMbp4k+4
	 Zqs5kN2yNahxD7YqoPxOFdOZir8y00csTNnZIQ58VHvzk0W/9PiGI1vC4JHSplw+4vbZp
	 SQc3iWT8WelS+lSR/JUx1OBx59SsQvItMYWLDKCniAzVMwDIUYyRDVMNCU96JGAVldFTU
	 q77zRDye8p4HAyxrwyC111i9P3KjwNwhW68OJ8VrFChrZRhaNaiESYGCSXDbJhGhlzuZP
	 KmX0umlOjdEWMHrwH39WiRXRxnJ4AcuxrObzWSHw09GvK0X0aH0Cd1ZJospjW93BR3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073947;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=3Lnc49AWQMCmdTsSXfhTvcnoOYTRqlTkDMKMjTZIfZ8=;
	b=ff67EsFZv7CsliWdpsYuVwq02OBN2+269a0Yux0bgeuoB1btp9SsMdae3pcUbKag/Avo
	 pknctrRZRFk3y7I5ROQEmd3KJcQHn6jQTX7C+NYhlvJmYgLQ5XUcV0nT1SsgWLPawyfkU
	 jCx0a+oD0foEtoKuTJORxFY7IJKFbV5O6FNLwi8EPmPMsXT40y2r6nFtWfCF04L6XMD2C
	 OBJb9uhxm/ogOKJaC5WMH2BlyBTthDmwhWp6pC0CnJxkPOVF2873HkLt2GjnQZhkEUs+p
	 KBcRZydB1srJhEzzIptZUP5pkkWGSyBY7VQtzQxXP029AU9J5sNGUvbuWydyQQj4XKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=pUCLJ+HP;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B15606A31A
	for <netfilter-devel@vger.kernel.org>; Mon, 30 Nov 2026 21:25:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36B15606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=pUCLJ+HP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796073945;
	bh=3Lnc49AWQMCmdTsSXfhTvcnoOYTRqlTkDMKMjTZIfZ8=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=pUCLJ+HPjGYGKFD33VQ2LNPYGSalzt9QeY01a9b2UoJYtbwxSPOlDpc8AF0yKg6fq
	 fLlW5aQ/lWcZsPVt4Uz3Lp3s0g+Yu98sAsj0j0chtqR/1cFZRVDUEv0xkw3njHhRL7
	 LBdUxkxuMXoYVWG2gv49S4RnUVT9h4tHtU0RzDXwRXCPP0XlTCL2/AYMrWWxVzBRgx
	 hA3zn6NDarD2yiE17d90L18RzLFvzfHB+K3CpUCHZxh5Lvi2g/vMprigy5iMnUfWMW
	 vad2awEDGWvJcgjLm/v32+593iduqsoLcYm9wYUIT6Mo3+ykNwcjNH2nsD5c6p81hB
	 FfwYU5PuXF4XQ==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 3166C6008D
	for <netfilter-devel@vger.kernel.org>; Mon, 30 Nov 2026 22:25:45 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH net 02/10] netfilter: xt_IDLETIMER: restrict to init_net
Date: Mon, 30 Nov 2026 22:25:31 +0100
Message-ID: <20261130212539.992130-3-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130212539.992130-1-pablo@netfilter.org>
References: <20261130212539.992130-1-pablo@netfilter.org>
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

From: Zhiling Zou <zhilinz@nebusec.ai>

IDLETIMER keeps its timer registry, reference counts, and sysfs files in
module-global state, while Xtables invokes checkentry and destroy for
rules in individual network namespaces. A matching label from another
namespace can therefore reuse and control an existing timer.

The sysfs interface is global and cannot represent per-namespace labels
with the current target design. Reject IDLETIMER rules outside init_net
so that global state stays in the namespace it was built for.

Fixes: 0902b469bd25 ("netfilter: xtables: idletimer target implementation")
Cc: stable@vger.kernel.org
Reported-by: Vega <vega@nebusec.ai>
Signed-off-by: Zhiling Zou <zhilinz@nebusec.ai>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
 net/netfilter/xt_IDLETIMER.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/netfilter/xt_IDLETIMER.c b/net/netfilter/xt_IDLETIMER.c
index 71b78b5da698..2449c091cdf6 100644
--- a/net/netfilter/xt_IDLETIMER.c
+++ b/net/netfilter/xt_IDLETIMER.c
@@ -28,6 +28,7 @@
 #include <linux/kobject.h>
 #include <linux/workqueue.h>
 #include <linux/sysfs.h>
+#include <net/net_namespace.h>
 
 struct idletimer_tg {
 	struct list_head entry;
@@ -308,6 +309,9 @@ static int idletimer_tg_checkentry(const struct xt_tgchk_param *par)
 	struct idletimer_tg_info *info = par->targinfo;
 	int ret;
 
+	if (!net_eq(par->net, &init_net))
+		return -EOPNOTSUPP;
+
 	ret = idletimer_tg_helper(info);
 	if(ret < 0)
 		return -EINVAL;
@@ -341,6 +345,9 @@ static int idletimer_tg_checkentry_v1(const struct xt_tgchk_param *par)
 	struct idletimer_tg_info_v1 *info = par->targinfo;
 	int ret;
 
+	if (!net_eq(par->net, &init_net))
+		return -EOPNOTSUPP;
+
 	if (info->send_nl_msg)
 		return -EOPNOTSUPP;
 
-- 
2.47.3

