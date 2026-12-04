Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419304;
	b=mCpJ9gURdrJCpGK/FlVmJalefxVIodtXmKK0OWYsL3LfXljnNkehhM0YoQxv6/BtNIfy
	 IqKF+FDlGLu4+USh3+W91hwl7dtY9qsKScgXKdyUyK7UqnF0GV3STUWXHZHgul+aO4eNv
	 5RAR5o8O7hckcB+QCF0uM6FPXYsotfaWGkSglRIo7IODDCTdrqEW6CA6ZphYlK9taUl3n
	 c1UvyGbFEEZWLqpFnzTfRjr5o8SmjOkdIf6UnjDiUQSGNIEohZfuunmekmaciTlp1rt2k
	 LWE3xj+U4i3/x8zqOcu9QnTdvhD+JGM0G2hDQM3Z+LfqxHZNeBWWtqR/C8krItVFoug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419304;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=gJxM6dx3A6Gkz1pgue1vtKkZLszdPWCj1f4oH3nmZTI=;
	b=sZ97sT3CQR8xuRZLT0a/CK6dFTCVmFevS1mD/7PmdkIzJQcoHYM/44tni2Iocn4SWVid
	 wgBzH7OxoTDPTh5PG/Q9rwhDXYOMMI2fQzlSl4wJujvFDn3V+kp1uxTIOKJi+rfg0fTDq
	 Eyj7fW9xpZlmkCSiK6vix7yFa6l7bEUpdlbJ2/XqWtasQGDf3P1wYFISt8kJPujhVklge
	 NI8/KQfuJaFL6qKMW8YFSinSZaKs/pfv1gjVB2Tm+kgYLtMVKqMTCd9US8CCGh3yfyD+7
	 PBuDS1UA/qg2a/gTAmbyPawOEHk8Ivwp0VH+7D5RURiB6s8z0is3EMECT+XDK74sKsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=Al1kqI2i;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE34E606A32D
	for <netfilter-devel@vger.kernel.org>; Fri,  4 Dec 2026 21:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE34E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=Al1kqI2i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796419294;
	bh=gJxM6dx3A6Gkz1pgue1vtKkZLszdPWCj1f4oH3nmZTI=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=Al1kqI2iPNN3GVmeYlnTCDbYQFlVMXmDKaZgnXH3yag2No3hhVc140ppuPbKwOD/T
	 7EyyJdjwAG+utkuo5Gjp0hLQikTMDAznaSFp8UttP6cD4DJXQ+bH0ssUjCzNR0v+HJ
	 f4pNUX1GjYup6mmI9EmF3S6hF68ij5ZuZ5C+LnYillVduApE/BTo7SOQ4VvkkgTdeM
	 A/FoKzBwvNtnrKTzQ3Je/ORUH0rmnwrhxC9Y0hwBI1FXAqZljooeAl3ilXd/FmMfwL
	 CH4+wH0ko8m/hJDknRDdVJAYd89cvUNR9W/sI/yIpP4C0ykumpCRfVAiPI1S8GLpR0
	 7Kx6d63hLdcMA==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 9050360057
	for <netfilter-devel@vger.kernel.org>; Fri,  4 Dec 2026 22:21:34 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf-next 2/2] netfilter: flowtable: remove HW_DYING bit after new pending bit
Date: Fri,  4 Dec 2026 22:21:29 +0100
Message-ID: <20261204212129.1757393-2-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204212129.1757393-1-pablo@netfilter.org>
References: <20261204212129.1757393-1-pablo@netfilter.org>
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

NF_FLOW_HW_DYING is redundant since the _PENDING bit already prevents
the GC from queuing a duplicate request to remove this flow from
hardware. Check for NF_FLOW_HW_DEAD is unset instead and remove
NF_FLOW_HW_DYING.

Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
 include/net/netfilter/nf_flow_table.h | 1 -
 net/netfilter/nf_flow_table_core.c    | 6 +++---
 net/netfilter/nf_flow_table_offload.c | 1 -
 3 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/include/net/netfilter/nf_flow_table.h b/include/net/netfilter/nf_flow_table.h
index 9bb46457c192..eaaf8e06c158 100644
--- a/include/net/netfilter/nf_flow_table.h
+++ b/include/net/netfilter/nf_flow_table.h
@@ -186,7 +186,6 @@ enum nf_flow_flags {
 	NF_FLOW_TEARDOWN,
 	NF_FLOW_PENDING,
 	NF_FLOW_HW,
-	NF_FLOW_HW_DYING,
 	NF_FLOW_HW_DEAD,
 	NF_FLOW_HW_BIDIRECTIONAL,
 	NF_FLOW_HW_ESTABLISHED,
diff --git a/net/netfilter/nf_flow_table_core.c b/net/netfilter/nf_flow_table_core.c
index fd5539bba88e..8d8b00a00ed8 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -598,15 +598,15 @@ static void nf_flow_offload_gc_step(struct nf_flowtable *flow_table,
 
 	if (teardown) {
 		if (test_bit(NF_FLOW_HW, &flow->flags)) {
-			if (!test_bit(NF_FLOW_HW_DYING, &flow->flags))
+			if (!test_bit(NF_FLOW_HW_DEAD, &flow->flags))
 				nf_flow_offload_del(flow_table, flow);
-			else if (test_bit(NF_FLOW_HW_DEAD, &flow->flags))
+			else
 				flow_offload_del(flow_table, flow);
 		} else {
 			flow_offload_del(flow_table, flow);
 		}
 	} else if (test_bit(NF_FLOW_HW, &flow->flags) &&
-		   !test_bit(NF_FLOW_HW_DYING, &flow->flags)) {
+		   !test_bit(NF_FLOW_HW_DEAD, &flow->flags)) {
 		if (test_bit(NF_FLOW_CLOSING, &flow->flags))
 			nf_flow_offload_del(flow_table, flow);
 		else
diff --git a/net/netfilter/nf_flow_table_offload.c b/net/netfilter/nf_flow_table_offload.c
index 11434cfb105b..4279511c897b 100644
--- a/net/netfilter/nf_flow_table_offload.c
+++ b/net/netfilter/nf_flow_table_offload.c
@@ -1160,7 +1160,6 @@ void nf_flow_offload_del(struct nf_flowtable *flowtable,
 	if (!offload)
 		return;
 
-	set_bit(NF_FLOW_HW_DYING, &flow->flags);
 	flow_offload_queue_work(offload);
 }
 
-- 
2.47.3

