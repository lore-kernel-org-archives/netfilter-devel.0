Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797297695;
	b=JnEL4bfcX6jCKvNvktbTwdFUtRSGLEZjGUV+EaV34brV+UtXePESKx46XSmNctzcnaek
	 LGTRhc10droeGhgAO0VA66jdowG5OP05SGxd7393ba/OnwlfXb6VmhmYpLk0gLQnFwrXY
	 dOaj+XJFtQyyGVK5PvBnsU4XUfeGBgLsW5yUtCD6jngwcBJpjJwyJt0uMsmfEIo2F7RN/
	 rj0fZlW56b1gFAjzPoQ2l3bakY9E1a2hLare1mXfN4RtZjtnrL6qrZPlTeSIfysBKmo56
	 bLKMPM1jGeGkWwxWt3DwRZr51Hj7Fj30/r95qwcm3M1zxuTx0FptgTEIR4j9DAwy/xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297695;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jvmXfr6rLWutjlAcODxd3U1bxDXGmNYHMIjA3O+zAw8=;
	b=oShO4S7WoKWhfI09KUrrEGNFncRDAm41shBACY4TrlMKZcOi0UwVBv+mRSMbsvuoZE+I
	 fa8rtgRcs4EG6+CerJ7AetO90jx1SI4JCeZdsaLe9lJWmyDLEPmF3su5KqGs/A7/3dBzA
	 O23ONnbFAM8mwMb/xrngeuaTofpp5p4cmaoidvokCyV9tYeE+/qiKDbk/2wWiE0f8shq8
	 W78NnwbJ2FPsqaNHT8I/s93AL31W/PL0uoc52xYpMCbOWCSJu+mmMEHH0JIEw0y+eRCEP
	 yX4P0i+ipyHZp8xFoIzlKJBMlziHRnbwiLBB4XjVbg7kKSdV6oDl1QfQDfhPXo9HSTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=RfylAeyR;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 84628606A31F;
	Tue, 15 Dec 2026 01:21:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84628606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=RfylAeyR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=RfylAeyR51Y8+2vS3N9ZsZbsKRM/u8obzG2PerjcDsItguyvbcWdDIU+WNNgZkqYMNeFeX//OTyKZ
	 L+01TFpa2W5zlOL9SqnFl8sRGMepuLHW1TkYmCMRRY3Hhi/8ibm/VNw78Fr1aXdVvl/wAUmlel881y
	 vzwgGzbGsJBAoE3U=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b20961bbfc-a1370;
	Tue, 15 Dec 2026 09:21:31 +0800 (CST)
X-RM-TRANSID:2ee86b20961bbfc-a1370
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr01-12001 (RichMail) with SMTP id 2ee16b2096187ae-43b9e;
	Tue, 15 Dec 2026 09:21:31 +0800 (CST)
X-RM-TRANSID:2ee16b2096187ae-43b9e
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: pablo@netfilter.org
Cc: fw@strlen.de,
	phil@nwl.cc,
	netfilter-devel@vger.kernel.org,
	netdev@vger.kernel.org,
	coreteam@netfilter.org,
	lvjunyu <lvjunyu@cmss.chinamobile.com>
Subject: [PATCH v2] netfilter: nf_flow_table: fix hw stats timeout update on jiffies wrap
Date: Mon, 14 Dec 2026 19:42:46 +0800
Message-ID: <20261214114246.107739-1-lvjunyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207101558.342980-1-lvjunyu@cmss.chinamobile.com>
References: <20261207101558.342980-1-lvjunyu@cmss.chinamobile.com>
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

    timeout = max_t(u64, timeout,
                    lastused + flow_offload_get_timeout(...))

but flow->timeout is a u32 in the (u32)jiffies domain, while
lastused carries the jiffies value the drivers sampled the
hardware stats with.

On 64-bit the two live in different domains almost from boot:
jiffies_64 starts 300*HZ below 2^32 (INITIAL_JIFFIES), so it
crosses 2^32 about 300 seconds after boot.  From then on the
zero-extended u32 timeout is always smaller than the 64-bit
lastused term, so the max_t() unconditionally picks the
hardware-derived expiry.  A stale hardware lastused - e.g. for
a flow whose hardware rule was evicted from the device table
while packets keep refreshing the flow from the software
fastpath - then pulls the expiry back in every stats run, and
nf_flow_has_expired() tears down a live flow.  The flow is
re-created and re-offloaded in a loop instead of staying
offloaded.

On 32-bit both operands are zero-extended u32 jiffies values,
so the comparison only degenerates once jiffies itself wraps
past 2^32 (49.7 days with HZ=1000).

The hardware stats may also be missing entirely: when every
offload device fails the query - e.g. with -ENOENT after the
entry was evicted from the device table - nf_flow_offload_tuple()
still copies the zero-initialized stats out, so lastused arrives
as 0, which is not a hardware timestamp.

Compare the two expiry values through nf_flow_timeout_delta(),
the signed (u32)jiffies-domain delta this subsystem already
uses everywhere, so a hardware-derived expiry is only applied
when it actually extends the lifetime of the flow.  Keep the
software expiry when the hardware stats are missing altogether
(lastused == 0): zero is never a real jiffies timestamp on
64-bit, and on 32-bit it can only occur at the exact u32 wrap
tick, where skipping the single update is harmless.

The issue was found by manual code inspection of the flowtable
timeout accounting; it was not triggered at runtime.  The
domain mismatch has been present on 64-bit hosts since the
hardware offload support was added, but the visible damage
needs a stale or missing hardware stats report, and no such
occurrence has been observed.

Fixes: c29f74e0df7a ("netfilter: nf_flow_table: hardware offload support")
Signed-off-by: lvjunyu <lvjunyu@cmss.chinamobile.com>

---

Changes in v2:
- Keep the software expiry when no offload device returned stats
  (lastused == 0), so a failed stats query can no longer push
  the timeout up to ~2^31 jiffies ahead and pin an idle flow and
  its conntrack entry for weeks.
- Fix the trigger condition description: on 64-bit, jiffies_64
  starts 300*HZ below 2^32 (INITIAL_JIFFIES), so the u64
  comparison degenerates about 300 seconds after boot, not after
  49.7 days; on 32-bit it is the plain u32 wrap.

v1: https://lore.kernel.org/r/20261207101558.342980-1-lvjunyu@cmss.chinamobile.com/
---
 net/netfilter/nf_flow_table_offload.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/net/netfilter/nf_flow_table_offload.c b/net/netfilter/nf_flow_table_offload.c
index 4365859220e6..5fe8bdf4ed4d 100644
--- a/net/netfilter/nf_flow_table_offload.c
+++ b/net/netfilter/nf_flow_table_offload.c
@@ -1011,6 +1011,7 @@ static void flow_offload_tuple_stats(struct flow_offload_work *offload,
 static void flow_offload_work_stats(struct flow_offload_work *offload)
 {
 	struct flow_stats stats[FLOW_OFFLOAD_DIR_MAX] = {};
+	u32 timeout;
 	u64 lastused;
 
 	flow_offload_tuple_stats(offload, FLOW_OFFLOAD_DIR_ORIGINAL, &stats[0]);
@@ -1019,8 +1020,24 @@ static void flow_offload_work_stats(struct flow_offload_work *offload)
 					 &stats[1]);
 
 	lastused = max_t(u64, stats[0].lastused, stats[1].lastused);
-	offload->flow->timeout = max_t(u64, offload->flow->timeout,
-				       lastused + flow_offload_get_timeout(offload->flow));
+
+	/* A zero lastused means no offload device returned stats:
+	 * nf_flow_offload_tuple() still copies the zero-initialized
+	 * stats out when every callback fails, and the success count
+	 * is discarded, so a failed query is indistinguishable from
+	 * a real report here.  Zero is never a real jiffies timestamp
+	 * on 64-bit (jiffies_64 starts at INITIAL_JIFFIES); keep the
+	 * software expiry in that case instead of extending the flow
+	 * by the plain default timeout.
+	 */
+	if (lastused) {
+		timeout = (u32)(lastused +
+				flow_offload_get_timeout(offload->flow));
+
+		if (nf_flow_timeout_delta(timeout) >
+		    nf_flow_timeout_delta(offload->flow->timeout))
+			offload->flow->timeout = timeout;
+	}
 
 	if (offload->flowtable->flags & NF_FLOWTABLE_COUNTER) {
 		if (stats[0].pkts)
-- 
2.43.0



