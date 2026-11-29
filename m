Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795910854;
	b=EA9CRdDb7Q35h40ATsT1gazOD3P1jdDDTRZ2VNcqMY0EEkcvGSoeQBvSszLSi69ZlaZr
	 a35LXWzzobFcnN5sY5X3phfPdV/1rH5CH9BH2k++PXIyjkO/yUUudSsG72E7rxTg/UMBW
	 hemLtKi94c6+zeLsFKZOHV3Qu7RE+Tz6OszUU3AJ8UMLvZrFd3m9lYaTHOMnVFyD9EqHG
	 NG8d4ysDnY+qI5BlmODiKmii31RuakRw7KjWsoKNYb4gx7Pfa/JukCZACXk1THOrGqvDF
	 q3Gk6qCXCDl3ACYVGGjOgMMh/Cg3+Gzzhy9QGAJGHB88gRXD8Hxg3YY8Oig5+PaB5kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795910854;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=3Lnc49AWQMCmdTsSXfhTvcnoOYTRqlTkDMKMjTZIfZ8=;
	b=Tr6MS1Qog40k4QhI7M5P+SVLRB1vKo3175asWTfh1PZMFlP5OlR33i50KGPC2Q32wkAd
	 FchB05LUHHOoCaaY35UM8ae8XXwNBPVQdQ4UtSY6pVvN3UxZjc1Gotwxijj0o1H9OWlzN
	 Zwmw6Sg3jQ+B18J6hTJBwx61DZZ389+h3Rcf2KjZkrv1s6cX2CM0+BKz2kCCstd/ybEBn
	 Kg1QvAi6LCIvX751kWpekToVqAd2mwY5VpdTRtH/LX/kRAEk5cOiwQYd4cwpecL66E3+P
	 7wyEvVq0gQ71sQenKutnc8O0huu/6RuV0r/vGMPXRfKdIGurG6MZOQvRe6K6slP1dsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=gmsXJhAs;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D939606A335;
	Sun, 29 Nov 2026 00:07:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D939606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=gmsXJhAs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1795910852;
	bh=3Lnc49AWQMCmdTsSXfhTvcnoOYTRqlTkDMKMjTZIfZ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=gmsXJhAszIvpSG8M+9zNhq5cUKd8UaX88jmRpVS6ozKlMkhHVCmlW3Wph97DTNXhT
	 mmHl/VTGFsn2+phjlAI4uun029TpdgWOInh5wktl9iwdSAJ4Xd6GiortKYvGpNVgfh
	 bK+vr4TuT3V50NgEAmwHOaZ4Ar7NzCS7XuHEGc9Ztd5X17n1wnma5/s3HMKwQjAEE+
	 GgJ8HiTlQjqgZzkQtqRxIZqEj7gmuPwug9MfR7ADOAFyNZopEnCzQStDXElUqug2CE
	 iDFeag+ZsyW3hiK4NfUYBejK9qqyZAsXYuEeIzcGxlbMysFENW1QfJg9zNe2K18EHl
	 Oxa9EVEK89xTw==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 1BEC0601B3;
	Sun, 29 Nov 2026 01:07:32 +0100 (CET)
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
Subject: [PATCH net 02/14] netfilter: xt_IDLETIMER: restrict to init_net
Date: Sun, 29 Nov 2026 01:07:12 +0100
Message-ID: <20261129000724.797425-3-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129000724.797425-1-pablo@netfilter.org>
References: <20261129000724.797425-1-pablo@netfilter.org>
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

