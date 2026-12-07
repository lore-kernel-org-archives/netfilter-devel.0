Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796663951;
	b=CTWyJdx7cSfYVepVH2jh+xLltJB6bpDp9WXbZHK0/99j6t3j7a3CFmqCuXP8YBiaK5hm
	 j2WXyql633vlX2fJDuhog2nt2e/KTKyk5VSG14alQJqanQl/IbcRqJZQl4sTTeiZ12xIc
	 dU45Wcd9Q+PXrcJ5wdIIWAuBMt8mobv4nt2adZZIcJfE+cPYpr6wkFPW7itUE+PLsv877
	 fHaDF+ki7eJkSD1hVExAgLDcBq4DmmOLjjysMOkOLe7WrkkWNUQhOGqzJBkhemo6BA3zX
	 MG7X01vFQDKumSqnVNehnlNDpAVtItjwaTh0lVzTcrs73DvG9r0l2NrIwoUZHZ3DLrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663951;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QhoOo1TT7haKTsuQCpprn8x1eyjP6xOs0HMwlHuoEgE=;
	b=TZB7YXrpFTidyqVo1R7Jnbno+0AVJpJr/olscvG9tczDYtpGWGz5L5iTDSQrqafhCWkj
	 3Diq8J9nRIzLLQJmfFEw28ObQBF57VFb5kOsNUssZwm3K0v6hGOJYiw9/9tPi1DAg5nM1
	 WFm3oEsxx/kChrGrnbzr2/oqB5u+H9bHCy+Q0IxJjomlHo+yrR8jPlHg4NzZ507d1SpLR
	 /PONui7fFWJeVs+NsIDrwX3RE/vAEA4Vz5PUYsjRYwcc/tQl+7UJOfgkR8WMdQtzxBMd2
	 lXHZBs28lsLVdbKAx9BTT6gByICmj8UMD09LYWWMKa8M43h23OUDkIBn36tR77f/QFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3rVEdx5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B92606A333
	for <netfilter-devel@vger.kernel.org>; Mon,  7 Dec 2026 17:19:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3rVEdx5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796663951;
	b=S1NwSUotfzKJhp3DR8o+TqGMJ7mZK0qdWaATp6J/XrJwk+J/25s8tVXZRo4S3EhWQNxK
	 Lmstpcv04c4ylKL1ksQDj+r5oVLEBDZRc/xUmjxnhn0ZLo4exc2e0fzP50UusZpjZNpvc
	 cnqDjYpZpd6+iwAagycVN5KUakLF+yqQjVK3Ssvb8k1rpD56q+Pn2bQNynet+3kxdEb2D
	 CUjdeG5i5+keT+2Vu/GXxow+2vq1fUMRLKpDMC3MavBvAw8g+M1Ir3GI69GMNnewrsFnk
	 FzU2iUFGJXoytbJC8iafqF7SRY8lC4q9TfoJ9fSYI2GXCRj5vpf+iifMZVGEUyMyssA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796663951;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QhoOo1TT7haKTsuQCpprn8x1eyjP6xOs0HMwlHuoEgE=;
	b=fqOU0CFSOQxQFsafBDjTJ3/eYin7Kxnhvy3syfMX8UC5iPCkNXP3VTOd9GdcPSye8V7o
	 9Ib0hh1b4jcxc/rG/3K/xfWPIA/Bl1zW2nTGOpS708LvR/uPRlNC9Sxf+xLrmlYpSfk8h
	 +KOwBgp+6+HpgQuLY/axcS2na8Pk2psCjUhNsAVjfHZ9bgZdYaKHZFP5jRMtFi+/B2WUj
	 WzGYRQdKw2dHhLnN+xitaipt97tgDcbvd2jpq0/dDWy+4Gq1nMsDsU9GgHli0bbUwpb6j
	 cjO8lcj9n26oXVuQFJGcNZKxGVVxEcbnroCYsmd1dBCMkscnkjUyHb3WKNemCqTvP/Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 623A21F00A13;
	Mon,  7 Dec 2026 17:19:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796663951;
	bh=QhoOo1TT7haKTsuQCpprn8x1eyjP6xOs0HMwlHuoEgE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Y3rVEdx5zuR6Bk0HbliC6tTPeslM6s7p7s7CMuIHB5Q3T5pLcIIgWdkN02Xz53rbf
	 F7yBucLkoSrd6PzVOirXs/c6HdNO9Z6wLn9C6uEYD56W5LhTKDVsY0N+YcPjgLex+B
	 DOe/bsYUzikmw+BgPQ5Pc3ANl3+oAgSbdDJHj8q57chv0aM8lJ/V+Ukt3rO/cqmttE
	 yXz4+Wja0PwAkxh+CMrx2VFaPw/57mVM8f8YhebdFDsrXTxqPb3QVzmHGWpKjYs/4e
	 UZgYMgR50copDuMxrjNupITLGe3X69nu8gjtz23bLhDWoZlI6IxouqRnxwoGUSKyeU
	 oxe4vlb7hbw1Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B80BB50E4A;
	Mon,  7 Dec 2026 17:19:09 +0000 (UTC)
From: Zhouyan Deng via B4 Relay <devnull+dengzhouyan.mail.nwpu.edu.cn@kernel.org>
Date: Tue, 08 Dec 2026 01:19:08 +0800
Subject: [PATCH nf-next] netfilter: conntrack: bound ack and clamp
 td_maxwin in tcp_in_window()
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
Message-Id: <20261208-p7m1-conntrack-maxwin-v1-1-53487446f836@mail.nwpu.edu.cn>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWMQQ6CMBBFr0Jm7SS0iUK9inFRhwFGw0Daqk0Id
 7fC3738vLdC5CAc4VqtEPgjUWYtYE4V0Oh1YJSuMNjaXoytW1yaySDNqil4euHk81cU26aMHXX
 u7KC4S+Be8t69gfaonBPcjyO+H0+m9K/Ctv0AoXTbA4IAAAA=
X-Change-ID: 20261208-p7m1-conntrack-maxwin-87777e9cd959
To: Pablo Neira Ayuso <pablo@netfilter.org>, 
 Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>
Cc: netfilter-devel@vger.kernel.org, coreteam@netfilter.org, 
 Zhouyan Deng <dengzhouyan@mail.nwpu.edu.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796663948; l=6250;
 i=dengzhouyan@mail.nwpu.edu.cn; s=20261207; h=from:subject:message-id;
 bh=iYSNeT/PQCQqzFUL4ieyVlzhxWCaUdESI7CYRRaPBxk=;
 b=v0nRvsG26nE/duI4w5HCugfQm2cv6jopIhoroMjAQJ9tQnEdgCJgJO0AsCL6wFY2elONI+pGN
 AtpCeFjghrGCaYjE2y7QYAPCKD7tgP0hyeobpkFcEteJXRyhZNbN8mu
X-Developer-Key: i=dengzhouyan@mail.nwpu.edu.cn; a=ed25519;
 pk=Jb1ZgLoYJdfbzs1XYVLCanOEmIgFZ4TemM2G+4gudyg=
X-Endpoint-Received: by B4 Relay for dengzhouyan@mail.nwpu.edu.cn/20261207
 with auth_id=1780
X-Original-From: Zhouyan Deng <dengzhouyan@mail.nwpu.edu.cn>
Reply-To: dengzhouyan@mail.nwpu.edu.cn
Content-Transfer-Encoding: 7bit

From: Zhouyan Deng <dengzhouyan@mail.nwpu.edu.cn>

In net/netfilter/nf_conntrack_proto_tcp.c, tcp_in_window() updates
sender->td_maxwin from a packet's SACK option without bounding ack or
capping the resulting window size. A single ACK with a valid SACK block
and a very old ack_seq can push td_maxwin to >= 0x80000000 (2 GiB),
wrapping the signed 32-bit after() window checks. Because td_maxwin
never decreases, conntrack permanently freezes window tracking and marks
subsequent valid packets as INVALID, breaking stateful firewalling and
NAT.

Specifically, tcp_in_window() validates only the highest SACK right edge
(sack) against receiver->td_end and MAXACKWINDOW(sender), and then runs:

    swin = win + (sack - ack);
    if (sender->td_maxwin < swin)
        sender->td_maxwin = swin;

Because ack itself is not checked against the window bounds, an ACK on a
SACK-permitted flow with a valid sack (e.g., receiver->td_end), win >= 1,
and ack = sack - 0x7fffffff passes the checks and stores
swin >= 0x80000000 into sender->td_maxwin (win == 0 with
swin == 0x7fffffff also wraps the opposite direction).

Once td_maxwin >= 0x80000000, the signed 32-bit after() lower-bound
checks wrap and fail in both directions:
after(sack, receiver->td_end - MAXACKWINDOW(sender) - 1) in the same
direction, and after(end, sender->td_end - receiver->td_maxwin - 1) in
the opposite direction. Valid packets then hit NFCT_TCP_IGNORE without
advancing td_end; once new data is acknowledged, normal ACKs exceed the
frozen receiver->td_end and return NFCT_TCP_INVALID.

Either endpoint (or an on-path sender) can trigger this with one packet
that the peer drops as TCP_TOO_OLD_ACK (replying with a challenge ACK),
leaving both endpoints ESTABLISHED while conntrack is stuck. On a NAT
gateway (even with FORWARD DROP INVALID), inbound INVALID packets skip
reverse DNAT into LOCAL_IN and trigger a local RST to the server, while
unblocked outbound packets skip SNAT.

Validate ack against both receiver->td_end + 1 and
receiver->td_end - MAXACKWINDOW(sender) - 1 (in addition to sack), guard
(sack - ack) with after(sack, ack) against multi-block SACK wraparound,
and cap swin and receiver->td_maxwin below 2^30 (RFC 7323 max scaled
window, U16_MAX << TCP_MAX_WSCALE) via tcp_maxwin_add() so the signed
32-bit after() checks cannot wrap.

Verified before and after on nf-next (ip netns NAT setup and netfilter
kselftests including nf_conntrack_packetdrill.sh), in addition to the
original Linux v7.3.6 NAT gateway reproduction.

This issue was found and the fix written with AI assistance.

Link: https://lore.kernel.org/netfilter-devel/axadoZenyWc5mOvK@chamomile/
Signed-off-by: Zhouyan Deng <dengzhouyan@mail.nwpu.edu.cn>
---
Notes for reviewers:
- Following up on Pablo's suggestion in the linked thread to provide a
  patch targeting nf-next for review.
- Built net/netfilter/nf_conntrack_proto_tcp.o with W=1 (0 warnings) and
  checked with checkpatch.pl --strict (0 errors, 0 warnings).
- Happy to add a packetdrill test under
  tools/testing/selftests/net/netfilter/packetdrill/ if desired.
- A minimal reproducer is available on request.
---
 net/netfilter/nf_conntrack_proto_tcp.c | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/net/netfilter/nf_conntrack_proto_tcp.c b/net/netfilter/nf_conntrack_proto_tcp.c
index ad6f1986d..d72937c51 100644
--- a/net/netfilter/nf_conntrack_proto_tcp.c
+++ b/net/netfilter/nf_conntrack_proto_tcp.c
@@ -15,6 +15,7 @@
 #include <linux/ipv6.h>
 #include <net/ip6_checksum.h>
 #include <linux/unaligned.h>
+#include <linux/overflow.h>
 
 #include <net/tcp.h>
 
@@ -323,10 +324,22 @@ static inline __u32 segment_seq_plus_len(__u32 seq,
 
 /* Fixme: what about big packets? */
 #define MAXACKWINCONST			66000
+#define MAX_TCP_SCALED_WINDOW		((u32)U16_MAX << TCP_MAX_WSCALE)
 #define MAXACKWINDOW(sender)						\
 	((sender)->td_maxwin > MAXACKWINCONST ? (sender)->td_maxwin	\
 					      : MAXACKWINCONST)
 
+static u32 tcp_maxwin_add(u32 base, u32 delta)
+{
+	u32 sum;
+
+	if (check_add_overflow(base, delta, &sum) ||
+	    sum > MAX_TCP_SCALED_WINDOW)
+		return MAX_TCP_SCALED_WINDOW;
+
+	return sum;
+}
+
 /*
  * Simplified tcp_parse_options routine from tcp_input.c
  */
@@ -692,7 +705,8 @@ tcp_in_window(struct nf_conn *ct, enum ip_conntrack_dir dir,
 				   NF_TCP_LOG_SEQ_OVER, sender->td_maxend + 1);
 	}
 
-	if (!before(sack, receiver->td_end + 1))
+	if (!before(sack, receiver->td_end + 1) ||
+	    !before(ack, receiver->td_end + 1))
 		return nf_tcp_store_invalid(ct, sender, log, NFCT_TCP_INVALID,
 					   NF_TCP_LOG_ACK_OVER, receiver->td_end + 1);
 
@@ -703,7 +717,8 @@ tcp_in_window(struct nf_conn *ct, enum ip_conntrack_dir dir,
 		return nf_tcp_store_invalid(ct, sender, log, NFCT_TCP_IGNORE,
 					   NF_TCP_LOG_SEQ_UNDER,
 					   sender->td_end - receiver->td_maxwin - 1);
-	if (!after(sack, receiver->td_end - MAXACKWINDOW(sender) - 1))
+	if (!after(sack, receiver->td_end - MAXACKWINDOW(sender) - 1) ||
+	    !after(ack, receiver->td_end - MAXACKWINDOW(sender) - 1))
 		return nf_tcp_store_invalid(ct, sender, log, NFCT_TCP_IGNORE,
 					   NF_TCP_LOG_ACK_UNDER,
 					   receiver->td_end - MAXACKWINDOW(sender) - 1);
@@ -713,7 +728,7 @@ tcp_in_window(struct nf_conn *ct, enum ip_conntrack_dir dir,
 		win <<= sender->td_scale;
 
 	/* Update sender data. */
-	swin = win + (sack - ack);
+	swin = after(sack, ack) ? tcp_maxwin_add(win, sack - ack) : win;
 	if (sender->td_maxwin < swin)
 		sender->td_maxwin = swin;
 	if (after(end, sender->td_end)) {
@@ -731,7 +746,8 @@ tcp_in_window(struct nf_conn *ct, enum ip_conntrack_dir dir,
 
 	/* Update receiver data. */
 	if (receiver->td_maxwin != 0 && after(end, sender->td_maxend))
-		receiver->td_maxwin += end - sender->td_maxend;
+		receiver->td_maxwin = tcp_maxwin_add(receiver->td_maxwin,
+						     end - sender->td_maxend);
 	if (after(sack + win, receiver->td_maxend - 1)) {
 		receiver->td_maxend = sack + win;
 		if (win == 0)

---
base-commit: 994089a3fa3882f27f4bed9fc5815ee7df502e88
change-id: 20261208-p7m1-conntrack-maxwin-87777e9cd959

Best regards,
--  
Zhouyan Deng <dengzhouyan@mail.nwpu.edu.cn>


