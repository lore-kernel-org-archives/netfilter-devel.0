Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593390;
	b=uwYkLepqmX9U6muZlOg8ZS/1rIWEY0t0/EkunDV3RFIY/BBjhRe06cy8sdjfqqKBYWTA
	 3GepZdCk++0VpTZCjrRMbpGnbdHpZI7jP9uafYbiDmukMW0vGTyaFDA7lo3mTO0s3LdlS
	 TwzcxLFRQ6ZEfIfvMA0PYJcUVxAgMme8Wg1Cf/KZOKSGlFOccYFTb9SqjCCHnffvIaK7k
	 zEFXZFEsiV1KtRbN59M5tWp2p9mSGFGrYHdckM/OJxb2tWnR5eZresRI+njzYwkKB8UYt
	 xT8+req7GzED2n22gkCxhg0FBe/nZd6q5t2tFzQkLARcoSyJG+kpZvlbbPt6LKVvFUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593390;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OMTh7lkNXFnL+Z/EzlZGWDlB/6DECKLl67/GCB0MGTU=;
	b=hd1b/filFZxnCFu80AdaquNFLZgjiOPAwQIzFFEtoERcw9aa41Rd2UCQ1hB1I3sBOODx
	 mnj4AcZawz7j2wSNqsECWmiiWbwL4fY7P1IVFSes5nR1/d6LuivW2tym3aZCUbK9HNnT4
	 rYAmO5ayO7o+Ioa8AatLamKc2mMMwzrbOs2BeYz1JSy4tBNyVvkJjwZhthHU2yTpNKF6B
	 V/1tfuyARmsDYtD6hjZqWMGdiTPWjylJXcdR843wTA3lNmlRPra+UnITaEOw+OG+KuL64
	 FaE9DtNy+kZyPVt2k5clBjqNTgZ+ATqQwodOS+tL+VJ9E0y8axFIbYMwMHpIT17QT9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=KS8PO3DX;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2A46F606A31F;
	Wed, 30 Dec 2026 01:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A46F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=KS8PO3DX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=KS8PO3DXX/8IS8ed5v4PJwV6K24PkfIZc7aNEKc8e8jiBxo3FqB9d9iirEjBpndHGZ+zut+Iha6qB
	 aMNXyAyCwCSTUjyg5e53fgW6pGXBcb/Atg4rrCddZv8r9LQJGtv6F8U6wD81wFRz1fiiCCx1P7/wIC
	 jCrYOyloP/gnlUl0=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app09-12009 (RichMail) with SMTP id 2ee96b345b6b29d-8c44b;
	Wed, 30 Dec 2026 09:16:27 +0800 (CST)
X-RM-TRANSID:2ee96b345b6b29d-8c44b
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr10-12010 (RichMail) with SMTP id 2eea6b345b65959-7b53c;
	Wed, 30 Dec 2026 09:16:27 +0800 (CST)
X-RM-TRANSID:2eea6b345b65959-7b53c
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: pablo@netfilter.org
Cc: fw@strlen.de,
	phil@nwl.cc,
	netfilter-devel@vger.kernel.org,
	netdev@vger.kernel.org,
	coreteam@netfilter.org,
	lvjunyu <lvjunyu@cmss.chinamobile.com>
Subject: [PATCH v3] netfilter: nf_flow_table: fix hw stats timeout update on jiffies wrap
Date: Wed, 30 Dec 2026 09:16:19 +0800
Message-ID: <20261230011619.1614921-1-lvjunyu@cmss.chinamobile.com>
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

but flow->timeout is a u32 in the (u32)jiffies domain, while lastused
is a u64 timestamp reported by the driver.

On 64-bit kernels jiffies_64 starts at INITIAL_JIFFIES (-300*HZ), so
jiffies_64 crosses 2^32 about 300 seconds after boot.  From then on
the zero-extended u32 timeout is always smaller than lastused +
timeout, so max_t() unconditionally picks the hardware-derived
expiry.  On 32-bit kernels jiffies also starts at INITIAL_JIFFIES
(truncated to u32), so the first wrap happens about 300 seconds
after boot there as well and the plain u32 arithmetic hits the same
problem.

A stale hardware lastused -- for example after the hardware rule
has been evicted from the device table while the software fastpath
keeps refreshing the flow -- then pulls the expiry backwards on
every stats run, and nf_flow_has_expired() tears down a live flow.
The flow is re-created and re-evicted in a loop instead of staying
offloaded.

Compare the expiry values through nf_flow_timeout_delta(), the
signed (u32)jiffies-domain delta already used by nf_flow_has_expired()
and nf_flow_offload_stats().  The unsigned max_t() across the two
directions also picks the wrong side of a wrap on 32-bit (a pre-wrap
lastused compares larger than a post-wrap one), so derive a
candidate per direction and fold it in through the signed delta.

A candidate delta outside (0, timeout] cannot come from a real
lastused: the timestamp is stale by more than 2^31 jiffies and the
u32 truncation aliases it into a large positive value that the
delta comparison would take as an extension (for example mlx5 keeps
reporting the creation jiffies while its counter does not move).
Discard such candidates so the stats queueing gate in
nf_flow_offload_stats() cannot be pinned into returning early and an
idle flow with its conntrack entry stays around for weeks.

Skip a direction whose lastused is 0: a failed query leaves the
zero-initialized stats, and a successful query may also record no
hardware use (nfp reports 0 for a CT_TYPE_NFT entry without merged
rules), so zero keeps the software expiry.

Use READ_ONCE()/WRITE_ONCE() around flow->timeout, matching
flow_offload_refresh(), which updates the same field from the
softirq fastpath.

Found by code inspection during review of the flowtable timeout
handling; no runtime trigger has been observed yet.

Fixes: c29f74e0df7a ("netfilter: nf_flow_table: hardware offload support")
Signed-off-by: lvjunyu <lvjunyu@cmss.chinamobile.com>

---

Changes in v3:
- Derive a candidate expiry per direction and compare it through the
  signed nf_flow_timeout_delta() instead of an unsigned max across
  the directions, which picks the wrong side of a wrap on 32-bit
- Discard candidate deltas outside (0, timeout] so a lastused stale
  by more than 2^31 jiffies cannot alias into an extension
- Skip a zero lastused per direction; the comment now also covers a
  successful query with no recorded hardware use (nfp)
- READ_ONCE()/WRITE_ONCE() around flow->timeout, matching
  flow_offload_refresh()
- Correct the 32-bit wrap timing: jiffies starts at INITIAL_JIFFIES
  there too, first wrap about 300 seconds after boot
---
 net/netfilter/nf_flow_table_offload.c | 40 ++++++++++++++++++++++++---
 1 file changed, 36 insertions(+), 4 deletions(-)

diff --git a/net/netfilter/nf_flow_table_offload.c b/net/netfilter/nf_flow_table_offload.c
index 4365859220e6..78c91823c6c9 100644
--- a/net/netfilter/nf_flow_table_offload.c
+++ b/net/netfilter/nf_flow_table_offload.c
@@ -1011,16 +1011,48 @@ static void flow_offload_tuple_stats(struct flow_offload_work *offload,
 static void flow_offload_work_stats(struct flow_offload_work *offload)
 {
 	struct flow_stats stats[FLOW_OFFLOAD_DIR_MAX] = {};
-	u64 lastused;
+	unsigned long timeout_val = flow_offload_get_timeout(offload->flow);
+	u32 timeout;
+	s32 best;
+	int i;
 
 	flow_offload_tuple_stats(offload, FLOW_OFFLOAD_DIR_ORIGINAL, &stats[0]);
 	if (test_bit(NF_FLOW_HW_BIDIRECTIONAL, &offload->flow->flags))
 		flow_offload_tuple_stats(offload, FLOW_OFFLOAD_DIR_REPLY,
 					 &stats[1]);
 
-	lastused = max_t(u64, stats[0].lastused, stats[1].lastused);
-	offload->flow->timeout = max_t(u64, offload->flow->timeout,
-				       lastused + flow_offload_get_timeout(offload->flow));
+	timeout = READ_ONCE(offload->flow->timeout);
+	best = nf_flow_timeout_delta(timeout);
+	for (i = 0; i < FLOW_OFFLOAD_DIR_MAX; i++) {
+		u32 expiry;
+		s32 delta;
+
+		/* A zero lastused means no hardware use was reported:
+		 * either the query failed (mtk, mlx5 tc_ct return an
+		 * error without touching the stats) or it succeeded
+		 * with nothing recorded (nfp without merged rules).
+		 */
+		if (!stats[i].lastused)
+			continue;
+
+		expiry = (u32)(stats[i].lastused + timeout_val);
+		delta = nf_flow_timeout_delta(expiry);
+		/* An unsigned max across the directions picks the wrong
+		 * side of a wrap; compare each expiry through the signed
+		 * delta.  A delta outside (0, timeout] cannot come from
+		 * a real lastused: the timestamp is stale by more than
+		 * 2^31 jiffies and aliased by the u32 truncation.
+		 */
+		if (delta <= 0 || (unsigned long)delta > timeout_val ||
+		    delta <= best)
+			continue;
+
+		best = delta;
+		timeout = expiry;
+	}
+
+	if (best > nf_flow_timeout_delta(READ_ONCE(offload->flow->timeout)))
+		WRITE_ONCE(offload->flow->timeout, timeout);
 
 	if (offload->flowtable->flags & NF_FLOWTABLE_COUNTER) {
 		if (stats[0].pkts)
-- 
2.43.0



