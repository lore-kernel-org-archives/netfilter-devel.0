Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642296;
	b=zUPirJTMsU5ZgIBrD2JqfVLR7jq75TM90lrzOC30zOjIa1hZUTRzK2fO5eyC7ygPVcVU
	 pbGQbIp0sJgDILCPErV9WWUAYdN4vQEv77YSlDeUtV7GyZ3bpEi2Ig/r1cSXo91euPzeM
	 KCnMyb2XackWkDVt8q+l+1RUnKK1Bek08FilrgnnGCclXsxGwQ35HmUX/cgSGoML3zawx
	 OGPaUw5yitE1DpYLdUgyhLFllcZszgnaVhzxhFaUKQa4444v7yQcQF7JJO+Fbr9nkmLZo
	 gtISU9CmJNrwSQBGfrGyQeATUKcmYGbacxykbFcL5JT+FWJ9F/iu8o5N3Lj0tkkU0kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642296;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=yD0bRdZ59h/fuI4cUTsKRInWq6cowq/odUm/G6hypos=;
	b=ZkdbpGOJJbDbXuhkfA+AUIPM+G5n2ta8rYLqzyq8ckNk9N/EfMMjL1jYGf9qwjuHtd64
	 DRQIz6ZHFl+XqvVLa59ihBY9C+YE3eRiFva7+ceor/QR0bjfrOlnomm4FJDKV9pHEu5O6
	 Lw/JDF0w6Go30ISauPTIQvYrY4uX1kG+HUrIqmTV42V6SULHRkDULzpCA+1LsoQ0bHYQh
	 YyFtbaApLx+pYAQg/BzBtFU79NekRj/jfIK+iik5h0ZBPnam090Sz2awxPITqxemaPU3j
	 hwBmbgrV2TnmWokIOvBV1tnwxYseS6LrmkKu+5rwcOnkH8g6cuNFukn0NxYsRalTHOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=VmUSeFbo;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD89E606A690;
	Sat, 19 Dec 2026 01:04:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD89E606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=VmUSeFbo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797642293;
	bh=yD0bRdZ59h/fuI4cUTsKRInWq6cowq/odUm/G6hypos=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=VmUSeFbot+Rj6nehtw5l1ruIhRaQw171B4BZo71gPBOhvdKwN0IFJRKrCMKh+mZQR
	 hYOG9TlH8CoKA9QdNPEgBI3p+wzdemD7m+d3v9clbuWPPpn3I6KHAAsgGCO5MmSW64
	 s6VvzEeiI1j4oPPyp2K6JaHRn//eNNaw3ZGGEi66tNJ52GGPoCbwLtwdVeY5+L7aOP
	 hKpay10Yd7UEZskpi1pAHlUPHAEmkLdDG2fC88lEK0ZpWDjN25x9SmHiTrj4V9tfCy
	 zpWg9e29YtGiOAO2WD9cywRJ1qYcMloDCm6Ejga2Q0xwKmIojWOyEa/JBZOZY/sPUB
	 QCbVSYhNGDIlA==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 2D36B603B4;
	Sat, 19 Dec 2026 02:04:53 +0100 (CET)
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
Subject: [PATCH net-next 06/14] netfilter: flowtable: remove HW_DYING bit after new pending bit
Date: Sat, 19 Dec 2026 02:04:32 +0100
Message-ID: <20261219010440.3670534-7-pablo@netfilter.org>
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
index 7bf7ba588b7e..f67e22489191 100644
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

