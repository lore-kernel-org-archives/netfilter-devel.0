Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797141036;
	b=HBPGskTGdAffn5RwTD7G0R9JihKeFsxX6rsPE2plPWw18MB7S49wFEUE0lZ1ohELCLNN
	 17Qc2tCrLdw+CtrtgfbrOKTMUmArGBq57ZIGzXG9y2D1MwtRouKMbLV1PAPYBbFA4BY0b
	 8V+1VS/bEnQUE4IIEb2InB+cS7gN64FmP1x3cerfItLBvWuthjHtPSIJa5TZ8mSdZdax3
	 AVrIPMb+7Gz2yoObnjWG3U5hKULS9EeteYaUJ4/ytOgir/z5s83RmCbZby5nL90pAcRqC
	 wP1+y0G8ed05XejMx0eZKJXS3Pn1dmadVop7/DryU5MDtXaTvJMSwMA6i4Q205g7LDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797141036;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KhSHKcS5heGT61skh4wAU9ulDCX7YcaagsAGT72qFDI=;
	b=oKhObPilwzXcIyB5yxlZltXiZjEzynqQpxM5qd3cHcgtZC0FKLk1OhoVLOIykq0BSvUG
	 mE/zbNA43OU2wHgNMttOo3zhyYueiEvDdY9fRj/yCH6M9F3hM8UKIc0APUwmySss5SRId
	 SCCHa52AP6WhkhGI/ilB31mpcrzPE06iVFlhjx1IvIjqzvaUBi2euSmfX0mkvem/WasPP
	 ejn7zDRvSfzDjBNVk+Mr6QEnOEOBIBJlrOYMefty/XWMU27UQUdrzcXNny2E3zA3ducLt
	 xqsH7yne5mENEnEuoah1zuX1DFzR/W46Qu6Jy9pI+3Vz6qd/naEi/+oEXe7qXfba2kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BSO8LWe8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F3F606A31D
	for <netfilter-devel@vger.kernel.org>; Sun, 13 Dec 2026 05:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BSO8LWe8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797141036;
	b=WO+Grx8sLDQHDYMeg07G9OV1kzwalg/TeR0pLexGPTcxM8tDqKPmp8wzxpZgIzDYb0/D
	 GyB0nrPCaxUP4dsQLlmgqaZVST5f0SkZ/igRbYl+s+uTM9XeDWbpOqMZsQUVDIupZsTNl
	 CU6b/mt0Ft6ZDJXOQIwP/VgPAzPW8YzClw9zeiy7SSmnEwi5eXzHBs/hQw6d5CRaK/ROr
	 cXlYVnlbtU8bpj9MIE4gNW4sU6h6Za8xjK7vNNPeQqlyyzeExQvmrDwB5xeB+20NXlxhx
	 4PQBMoUmcPlyYYlRo+Tul9at8tfxQP9lwTxJv9s/9Vr947SaQWzoHe6DOI52XxUUL2w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797141036;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KhSHKcS5heGT61skh4wAU9ulDCX7YcaagsAGT72qFDI=;
	b=rSlfS2bCwWqtyWxF+QbIY8kpeSyWTV8PcDVnrOc7w6RkqvcQoiFpgaMdjlWe6rrYTlXI
	 hm6thOlFQ0sOkgJD8asBo7lQyKXzrzwqDtm6UfVXtvua7YEx+aCq2HwnDQT8tGGXBtv5Q
	 L4UwSkbVWl7yrKx9IkUJv+wnuSOk8RVyiTqRbavwDbSXBEH9V1X9gXrIbGQ5H2UvtxrJ9
	 C88a3cfMkic4oRcah8l1JqQhG6bZqZR+ip5HhvgtQ0VO0eq9MhyQjRKk3b++W1/M0SDaX
	 MU0Llyv5LtIguud3vDeBS8rqF6vBXdYsoolGQa6LgmBLgCBCyV6qHbwxMMdPuVxnkLA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7178D1F00936;
	Sun, 13 Dec 2026 05:50:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797141036;
	bh=KhSHKcS5heGT61skh4wAU9ulDCX7YcaagsAGT72qFDI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=BSO8LWe83Y+prtqO81OM72U9T0wGp+Fs7VMay3L1GVUx5oUVW3OImNEpCf5yDx7Pr
	 DHd/dg3HP3MkcdtZZOOllMX7wlqrzwxKX64Ns+vddfQsMgXEX3+D4DCHA2+jHoHQbd
	 X2gZ9mFbhIBufHRXQkrc5SAk2N+AndXxwzpWE6snjDJeOphgvZaWKgSjMlGsqNhlXC
	 2RWwXrRR0m3EamPm4l0CJl3zSnMyRD3tDPpUCQGUWZR13oHIR/Z66jXK1LHGkVND0k
	 NHfh8VZCZPXqbLg+t6B9F7moF43qGjpAqwhVaehganXA/jtHWMeHedioe1wd3bOt8P
	 AE+cm6y/Omiig==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C6DE35321C;
	Sun, 13 Dec 2026 05:50:34 +0000 (UTC)
From: Zhouyan Deng via B4 Relay <devnull+dengzhouyan.mail.nwpu.edu.cn@kernel.org>
Date: Sun, 13 Dec 2026 13:50:33 +0800
Subject: [PATCH nf-next] netfilter: conntrack: ignore ack_seq on RST in
 ESTABLISHED state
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
Message-Id: <20261213-p4am1-conntrack-rst-ack-v1-1-e64008cd7af3@mail.nwpu.edu.cn>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWM0Q6CMAxFf4X02SZ0IgZ/xfAwS6fVWMg2DQnh3
 x34dHNyc84CSaJKgku1QJSvJh2tAB0q4Ie3u6AOhcHVriVHR5wa/ybk0SxHzy+MKeO2oTt1Z2o
 91dxAsacoQee9fAULaDJn6P9H+tyewnnrwrr+AAubWBqEAAAA
X-Change-ID: 20261213-p4am1-conntrack-rst-ack-f959716a10c4
To: Pablo Neira Ayuso <pablo@netfilter.org>, 
 Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>
Cc: netfilter-devel@vger.kernel.org, coreteam@netfilter.org, 
 Zhouyan Deng <dengzhouyan@mail.nwpu.edu.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797141033; l=4249;
 i=dengzhouyan@mail.nwpu.edu.cn; s=20261207; h=from:subject:message-id;
 bh=exhOy4gC36pkQdKNWDNK4rw9/tAgBFsLgnXT0XNKL+g=;
 b=VaznDR3zU4NEkSilUnoKs8KveQuwm2fLOqEd6nTNxM+27qwvbFmOYtAPflvy6qxXWCPoZHfCB
 ncD6tU+EBWpAQDMkxvvkUSXcqQmhTgjjPZZG5JFDr5VhdacPth1xyQ5
X-Developer-Key: i=dengzhouyan@mail.nwpu.edu.cn; a=ed25519;
 pk=Jb1ZgLoYJdfbzs1XYVLCanOEmIgFZ4TemM2G+4gudyg=
X-Endpoint-Received: by B4 Relay for dengzhouyan@mail.nwpu.edu.cn/20261207
 with auth_id=1780
X-Original-From: Zhouyan Deng <dengzhouyan@mail.nwpu.edu.cn>
Reply-To: dengzhouyan@mail.nwpu.edu.cn
Content-Transfer-Encoding: 7bit

From: Zhouyan Deng <dengzhouyan@mail.nwpu.edu.cn>

In net/netfilter/nf_conntrack_proto_tcp.c, conntrack ignores ack_seq
only for bare RST and RST|ACK with ack_seq == 0, so a RST|ACK carrying
an out-of-window non-zero ack_seq fails to move an ESTABLISHED flow to
CLOSE (10s). However, Linux TCP endpoints accept an in-sequence reset in
ESTABLISHED without checking ack_seq. Such a RST|ACK can therefore close
the peer while leaving the 5-day ASSURED entry pinned in conntrack,
allowing repeated resets to exhaust SNAT ports to a destination or
nf_conntrack_max.

Specifically, when a non-zero ack_seq falls under the lower bound,
tcp_in_window() returns NFCT_TCP_IGNORE, so conntrack accepts the packet
(NF_ACCEPT) and keeps it classified as ESTABLISHED instead of moving the
entry to CLOSE. The RST|ACK is therefore translated and forwarded as
normal traffic while the ASSURED entry remains ineligible for early
eviction or NAT port reuse.

Reproduced on an unmodified Linux v7.3.6 NAT gateway with default
conntrack settings: a host behind NAT opened TCP connections to a remote
server and closed them with exact-sequence RST|ACK segments carrying a
stale non-zero ack_seq. The server closed each connection immediately,
while conntrack kept 65,520 ESTABLISHED [ASSURED] entries, exhausting
SNAT source ports to that server so new TCP connections from another
host behind NAT to the same server failed (0/40; SYNs dropped at NAT)
while connections to other destinations succeeded.

To fix this, in tcp_in_window() ignore ack_seq for RST segments in
ESTABLISHED state, skip the window-overshot workaround for RST, and
return early after sequence validation so reset packets do not update
tracked window or ACK state. Verified on nf-next (v7.4-rc2): with this
fix, such RST|ACK entries move to CLOSE (10s), new connections succeed,
and netfilter kselftests (including nf_conntrack_packetdrill.sh) pass. A
minimal reproducer is available privately on request.

This issue was found and the fix written with AI assistance.

Fixes: 9fb9cbb1082d ("[NETFILTER]: Add nf_conntrack subsystem.")
Signed-off-by: Zhouyan Deng <dengzhouyan@mail.nwpu.edu.cn>
---
Feedback on whether handling this in tcp_in_window() is the preferred
approach is welcome.
---
 net/netfilter/nf_conntrack_proto_tcp.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/net/netfilter/nf_conntrack_proto_tcp.c b/net/netfilter/nf_conntrack_proto_tcp.c
index ad6f1986d..e0cba54c5 100644
--- a/net/netfilter/nf_conntrack_proto_tcp.c
+++ b/net/netfilter/nf_conntrack_proto_tcp.c
@@ -642,12 +642,13 @@ tcp_in_window(struct nf_conn *ct, enum ip_conntrack_dir dir,
 		 * If there is no ACK, just pretend it was set and OK.
 		 */
 		ack = sack = receiver->td_end;
-	} else if (((tcp_flag_word(tcph) & (TCP_FLAG_ACK|TCP_FLAG_RST)) ==
-		    (TCP_FLAG_ACK|TCP_FLAG_RST))
-		   && (ack == 0)) {
+	} else if (tcph->rst &&
+		   (ack == 0 || state->state == TCP_CONNTRACK_ESTABLISHED)) {
 		/*
-		 * Broken TCP stacks, that set ACK in RST packets as well
-		 * with zero ack value.
+		 * RFC 9293 Section 3.5.2: in synchronized states, RST segments
+		 * are validated by their sequence number regardless of ACK.
+		 * Also handle broken TCP stacks that set ACK in RST packets
+		 * with zero ack value during handshake.
 		 */
 		ack = sack = receiver->td_end;
 	}
@@ -667,7 +668,8 @@ tcp_in_window(struct nf_conn *ct, enum ip_conntrack_dir dir,
 		in_recv_win = receiver->td_maxwin &&
 			      after(end, sender->td_end - receiver->td_maxwin - 1);
 
-		if (in_recv_win &&
+		if (!tcph->rst &&
+		    in_recv_win &&
 		    ack_ok &&
 		    overshot <= receiver->td_maxwin &&
 		    before(sack, receiver->td_end + 1)) {
@@ -708,6 +710,9 @@ tcp_in_window(struct nf_conn *ct, enum ip_conntrack_dir dir,
 					   NF_TCP_LOG_ACK_UNDER,
 					   receiver->td_end - MAXACKWINDOW(sender) - 1);
 
+	if (tcph->rst)
+		return NFCT_TCP_ACCEPT;
+
 	/* Take into account window scaling (RFC 1323). */
 	if (!tcph->syn)
 		win <<= sender->td_scale;

---
base-commit: 994089a3fa3882f27f4bed9fc5815ee7df502e88
change-id: 20261213-p4am1-conntrack-rst-ack-f959716a10c4

Best regards,
--  
Zhouyan Deng <dengzhouyan@mail.nwpu.edu.cn>


