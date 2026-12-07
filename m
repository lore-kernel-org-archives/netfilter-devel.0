Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638477;
	b=cehQ2kL5zBfLXJDj+2OlJ+PymFfJkm3PWE5OeLECTkrEiAgmnseGIpePlYIyFB9HNvJj
	 yZyR3P1/lLIdmlzEIOPLHAthQEpuvOubRT7TgvGwW0BiaSg53UohBpK3fvnPET6nJAJRy
	 8vdBDUhvI691T+WwnWth1k774V7Z7p3IpoEiRylK1MybToC7dJAuh2dNfmk4C+zlzeL8k
	 HHy6wQnap/LHHxvadtqrpsoJTY1EuH9baTVdbl9t6eZV885e5c6fslqe4Q9zNORyUYmpu
	 c7GExVtXQla7dH8B4u+OvaIM1JccdQzecXbQCJ13h7hFnRk7qIUYsAp0AsBrhxEdfhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638477;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0H1r1stLxpnh917QOWb4NSyyHpgJ3An3NP87Mio30a8=;
	b=XFLjP81LKWZgzsb8JJOLG43oRmUeKodFdT+99/FluRFAWC392LukNTfTuxvbazTTUdu+
	 HYLJWrymb2r53KINKKLcznYXEat9le05+g8IzvwPVgiKzDaiuY3UfLfoAKfgvXit7M4ET
	 Uy6I/ydAKVxYyA2O8uwFDl8DdO0mDfwXhnxHeYEx6sXCWdYh6uzeWifNccO592tQIDJyC
	 bkakwkYPhOIQIm+/697cXqJNn6u6y0ygR/J1g9WKT99sG8lRQikHuAp6+iaupqcC5zpJW
	 TC8X2zL3SJbOPhpiCpCRD6Z+u1R4iVkqdeCuC3LrKCwv0FsIAsKVdsaLd9HI6SRp0KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=Fuc7Ih0q;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6C3AA606A324;
	Mon,  7 Dec 2026 10:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C3AA606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=Fuc7Ih0q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=Fuc7Ih0qfLACuhCRZojDX8u5AvZPL62xqSoiLi9ogy973k6x8qCaDVgQcujsQEjh6/Ilihr+j7t0v
	 6g2pHvmIkqFR5UMBveyUC/NrFRvw6a9cLriWJVMBhzkpo6vv0rhXwL+47k0BgSAOTHvdb+tzr6G4J3
	 BvYXw3yRT8UczFQ4=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app03-12003 (RichMail) with SMTP id 2ee36b1687048f6-88499;
	Mon, 07 Dec 2026 18:14:33 +0800 (CST)
X-RM-TRANSID:2ee36b1687048f6-88499
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr03-12003 (RichMail) with SMTP id 2ee36b168705775-facbf;
	Mon, 07 Dec 2026 18:14:33 +0800 (CST)
X-RM-TRANSID:2ee36b168705775-facbf
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: pablo@netfilter.org
Cc: fw@strlen.de,
	phil@nwl.cc,
	netfilter-devel@vger.kernel.org,
	netdev@vger.kernel.org,
	coreteam@netfilter.org,
	lvjunyu <lvjunyu@cmss.chinamobile.com>
Subject: [PATCH] netfilter: nf_flow_table: fix hw stats timeout update on jiffies wrap
Date: Mon,  7 Dec 2026 18:15:58 +0800
Message-ID: <20261207101558.342980-1-lvjunyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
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

flow_offload_work_stats() guards the flow timeout update with

	offload->flow->timeout = max_t(u64, offload->flow->timeout,
				       lastused + flow_offload_get_timeout(offload->flow));

but flow->timeout is a u32 in the (u32)jiffies domain, while lastused is
a u64 timestamp reported by the driver.  Before the 2^32 jiffies boundary
the comparison happens to work: the zero-extended u32 is in the same
range as lastused.  Once jiffies_64 passes 2^32 (49.7 days at HZ=1000),
the zero-extended u32 is always smaller than lastused + timeout, so
max_t() unconditionally picks the hardware-derived expiry.  A stale
hardware lastused -- for example after the hardware rule has been
evicted from the device table while the software fastpath keeps
refreshing the flow -- then pulls the expiry backwards on every stats
run, and nf_flow_has_expired() tears down a live flow.  The flow is
re-created and re-evicted in a loop instead of staying offloaded.

Compare the two expiry values with nf_flow_timeout_delta(), the signed
(u32)jiffies-domain delta already used by nf_flow_has_expired() and
nf_flow_offload_stats().  A hardware-derived expiry is then applied only
when it actually extends the lifetime of the flow; never shortening it
from a stale hardware timestamp is deliberate.

The truncation of lastused + timeout to u32 is intentional: both operands
are expiry stamps in the (u32)jiffies domain, which is the domain
nf_flow_timeout_delta() and nf_flow_has_expired() operate in.

Found by code inspection during review of the flowtable timeout
handling; no runtime trigger has been observed yet.

Fixes: c29f74e0df7a ("netfilter: nf_flow_table: hardware offload support")
Signed-off-by: lvjunyu <lvjunyu@cmss.chinamobile.com>
---
 net/netfilter/nf_flow_table_offload.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/net/netfilter/nf_flow_table_offload.c b/net/netfilter/nf_flow_table_offload.c
index 4365859..a203d54 100644
--- a/net/netfilter/nf_flow_table_offload.c
+++ b/net/netfilter/nf_flow_table_offload.c
@@ -1011,6 +1011,7 @@ static void flow_offload_tuple_stats(struct flow_offload_work *offload,
 static void flow_offload_work_stats(struct flow_offload_work *offload)
 {
 	struct flow_stats stats[FLOW_OFFLOAD_DIR_MAX] = {};
+	u32 timeout;
 	u64 lastused;
 
 	flow_offload_tuple_stats(offload, FLOW_OFFLOAD_DIR_ORIGINAL, &stats[0]);
@@ -1019,8 +1020,11 @@ static void flow_offload_work_stats(struct flow_offload_work *offload)
 					 &stats[1]);
 
 	lastused = max_t(u64, stats[0].lastused, stats[1].lastused);
-	offload->flow->timeout = max_t(u64, offload->flow->timeout,
-				       lastused + flow_offload_get_timeout(offload->flow));
+	timeout = (u32)(lastused + flow_offload_get_timeout(offload->flow));
+
+	if (nf_flow_timeout_delta(timeout) >
+	    nf_flow_timeout_delta(offload->flow->timeout))
+		offload->flow->timeout = timeout;
 
 	if (offload->flowtable->flags & NF_FLOWTABLE_COUNTER) {
 		if (stats[0].pkts)


