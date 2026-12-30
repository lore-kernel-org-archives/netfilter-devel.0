Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640678;
	b=zfRyxI+SwEQ7Sa/WLuet1fiuShXQK94z0vfmQS2Qsx3oZ8DFM+Dhr1d10AoYHvipTIau
	 MRJGSD4FQjrrdmM0rSrsYSbhPQVqgDdR0erQQYFz5k1LEWzQ1SuKu7H/PqnbpcrO32tMM
	 0davMfWvmn/9AOnYc39l08n9SrIVBKazkk8N4KF/OzBy2VzpPc2twR7c5nZvVDOqNtpM0
	 KeMTwsdAgRyJdtehZ1skwVt+/immCKeXKziZ5aQnMiNx7V+st8h07jY2q1lXrNiWUPgMS
	 XQXH7dAnADFelMZM3oQkJQzLKUw6LjEKkuyCRNbDJF7MRk9mY8uAmia7sa/laKb8Mvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640678;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=07FerJLw9AFip59FiLl5OPAdkbeBIBbwtXieccvUf2I=;
	b=ZjB1RVTlPMcBWVP5V9YGlQtrxqPpexTzxm15ekRadWYmy8do8rtZqn4H/jDxUgiGi2a0
	 wlyLK7Z+teLKEKQbk9bdZ1WtaiO2YkK+3TvcSjZajt5/2YFLCYvOlEHulU/DasMxAIElL
	 Njcs2nhXku+RlX/jT8JwEfKyKCl2QizUoPyPZwNW71QoWVhn3L/UcLPA6AwUtvtO0B624
	 5B4cQuiphu+dvJWBVFHYIVsENp6QNeSwK8kBjJddjkdsSp/FdUrQBosTNUmTYhqQsu0mQ
	 xS39/kAZZdabJ939hcFepA0smVMioSDdJ50Xau3AXZyWbui2kd9JyUtElX8L09iJ3Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I8m64aRp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89B20606A31F;
	Wed, 30 Dec 2026 14:24:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I8m64aRp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDC151F000D9;
	Wed, 30 Dec 2026 14:24:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798640678;
	bh=07FerJLw9AFip59FiLl5OPAdkbeBIBbwtXieccvUf2I=;
	h=From:Date:Subject:To:Cc;
	b=I8m64aRpBGG504oh9kEzcSukFKnagjfd+XTwwIdjgWqTodIlK66nXFLHSTNbOk5xT
	 2z0eaLez7C15W9amYCLK9c4YY/G+5OtN91zdRV8LeIHIKIWczX0+chletX8bI/pu1z
	 cokBOcklxfEcxM1KWX3ftKXaZxF2cEr4mVmqafLpRmsmDZ/c0QiHoqY/Gd4Eu3vt0O
	 Bt70NNheVeG0w81RxlIXrfv1UcPzM9fRFT7FV67oliWg4tQ+QOUaRjceATsU4HgNbC
	 d8+pkt8YOAjT/U+UXkCvG1s2POaQPTz3MqkibZmUChXtvuIbTLGoein03Rn+Ls2hAO
	 7yxbMI5er5GvA==
From: Joshua Crofts <crofts@kernel.org>
Date: Wed, 30 Dec 2026 15:24:31 +0100
Subject: [PATCH nf] netfilter: flowtable: fix use-after-free in
 nf_flow_offload_refresh()
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-nf-flowtable-refresh-uaf-v1-1-523fd78662bc@kernel.org>
X-B4-Tracking: v=1; b=H4sIAB4UNWsC/yWMSw6CQBAFr0J6bScwxO9VjIuhfS1tyGCmQU0Id
 3fUZb2XqoUc2eB0qhbKeJrbmAo0m4qkj+kGtmthCnXYNaGtOSnrML6m2A3gDM3wnueofATkINt
 9KyFS0R/ltPcvfaakdPlvPnd3yPRt0rp+AFprrvmAAAAA
X-Change-ID: 20261230-nf-flowtable-refresh-uaf-9eec8c573c2a
To: Pablo Neira Ayuso <pablo@netfilter.org>, 
 Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>
Cc: netfilter-devel@vger.kernel.org, coreteam@netfilter.org, 
 stable@vger.kernel.org, Joshua Crofts <crofts@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798640676; l=4241;
 i=crofts@kernel.org; s=20260422; h=from:subject:message-id;
 bh=KeQ78hrY778IAYfXw4vNYrfJaxd0quWPa9QyZB23HkE=;
 b=0UUsgu7AYYh57r4QsD4DZ858exAXDM4eKSqwP9ywGrgkIi8V+t/uJPKGLsVhyzE7T8NgDhWEr
 4fe3ymRoep3C8+ovE0sOsJdpL/0l9kd4vaXrZdZazcjdQDqMn8SkFUy
X-Developer-Key: i=crofts@kernel.org; a=ed25519;
 pk=Xd+UVoRPiiI0K3LHQ2XIcXmO0jvVuFTv9eTx3lgBphI=

Commit 0abb54363974 ("netfilter: flowtable: do not hw offload flows in
teardown state") added a check for NF_FLOW_TEARDOWN in
nf_flow_offload_refresh() after setting NF_FLOW_PENDING, assuming the GC
worker always skips entries with NF_FLOW_PENDING set.

However, a race remains between nf_flow_offload_refresh() and
nf_flow_offload_gc_step() when NF_FLOW_HW_DEAD is already set while
NF_FLOW_TEARDOWN is still clear:

1. A TCP FIN/RST sets NF_FLOW_CLOSING in nf_flow_state_check() without
   setting NF_FLOW_TEARDOWN. GC queues nf_flow_offload_del(), whose
   worker sets NF_FLOW_HW_DEAD and clears NF_FLOW_PENDING.
2. On a subsequent GC pass, nf_flow_offload_gc_step() observes
   NF_FLOW_PENDING == 0 and proceeds to tear down the flow (e.g., on
   expiration, dying conntrack, or invalidated route).
3. Before GC sets NF_FLOW_TEARDOWN, a packet path CPU that had already
   passed the NF_FLOW_CLOSING check in flow_offload_refresh() enters
   nf_flow_offload_refresh(), sets NF_FLOW_PENDING, observes
   NF_FLOW_TEARDOWN == 0 (neither NF_FLOW_CLOSING nor NF_FLOW_HW_DEAD
   is checked), queues a FLOW_CLS_REPLACE work item, and exits its RCU
   read-side critical section.
4. GC sets NF_FLOW_TEARDOWN, sees NF_FLOW_HW_DEAD is already set, and
   calls flow_offload_del() without checking or claiming NF_FLOW_PENDING,
   unlinking the flow and scheduling its RCU destruction.
5. Once the RCU grace period elapses, flow_offload_free_rcu() frees the
   flow while the queued FLOW_CLS_REPLACE work is still pending or
   running in flow_offload_work_handler(), causing a slab-use-after-free
   (as well as re-installing a leaked hardware offload rule after
   NF_FLOW_HW_DEAD was set).

Fix both halves of the race:
- Abort nf_flow_offload_refresh() if NF_FLOW_TEARDOWN, NF_FLOW_CLOSING,
  or NF_FLOW_HW_DEAD is set after acquiring NF_FLOW_PENDING.
- Atomically claim NF_FLOW_PENDING with test_and_set_bit() in
  nf_flow_offload_gc_step() before calling flow_offload_del(), deferring
  deletion to the next GC pass if offload work is concurrently in flight.

Fixes: 0abb54363974 ("netfilter: flowtable: do not hw offload flows in teardown state")
Fixes: 7c549fb7eecd ("netfilter: flowtable: generalize pending status bit")
Cc: stable@vger.kernel.org
Signed-off-by: Joshua Crofts <crofts@kernel.org>
---
 net/netfilter/nf_flow_table_core.c    | 11 ++++-------
 net/netfilter/nf_flow_table_offload.c |  4 +++-
 2 files changed, 7 insertions(+), 8 deletions(-)

diff --git a/net/netfilter/nf_flow_table_core.c b/net/netfilter/nf_flow_table_core.c
index 6fe49199b2c2..2690fe0350c1 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -598,14 +598,11 @@ static void nf_flow_offload_gc_step(struct nf_flowtable *flow_table,
 	}
 
 	if (teardown) {
-		if (test_bit(NF_FLOW_HW, &flow->flags)) {
-			if (!test_bit(NF_FLOW_HW_DEAD, &flow->flags))
-				nf_flow_offload_del(flow_table, flow);
-			else
-				flow_offload_del(flow_table, flow);
-		} else {
+		if (test_bit(NF_FLOW_HW, &flow->flags) &&
+		    !test_bit(NF_FLOW_HW_DEAD, &flow->flags))
+			nf_flow_offload_del(flow_table, flow);
+		else if (!test_and_set_bit(NF_FLOW_PENDING, &flow->flags))
 			flow_offload_del(flow_table, flow);
-		}
 	} else if (test_bit(NF_FLOW_HW, &flow->flags) &&
 		   !test_bit(NF_FLOW_HW_DEAD, &flow->flags)) {
 		if (test_bit(NF_FLOW_CLOSING, &flow->flags))
diff --git a/net/netfilter/nf_flow_table_offload.c b/net/netfilter/nf_flow_table_offload.c
index 4279511c897b..5564b09256d5 100644
--- a/net/netfilter/nf_flow_table_offload.c
+++ b/net/netfilter/nf_flow_table_offload.c
@@ -1132,7 +1132,9 @@ void nf_flow_offload_refresh(struct nf_flowtable *flowtable,
 	if (!offload)
 		return;
 
-	if (test_bit(NF_FLOW_TEARDOWN, &flow->flags)) {
+	if (test_bit(NF_FLOW_TEARDOWN, &flow->flags) ||
+	    test_bit(NF_FLOW_CLOSING, &flow->flags) ||
+	    test_bit(NF_FLOW_HW_DEAD, &flow->flags)) {
 		clear_bit(NF_FLOW_PENDING, &flow->flags);
 		kfree(offload);
 		return;

---
base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
change-id: 20261230-nf-flowtable-refresh-uaf-9eec8c573c2a

Best regards,
--  
Joshua Crofts <crofts@kernel.org>

