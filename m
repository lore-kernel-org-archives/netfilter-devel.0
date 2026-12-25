Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798195808;
	b=4rsOSMGk2REgT8GJbCTu4wnzH96lZVqoTp8I1mVVgENMlshzdGtJWcyrKECveX6hURBW
	 BgsQvjqTSslun+gOr+1kqCC462j9yqCumH2MTnbN2cZD77ytMG4PPuhtZGLHwbkamhxgV
	 H2hYoJlXj94aBCUVADbe6FWKGfxRPnIZIYEmqgtJdbjCX8d2MVX2PBl2vfFspg5/v6mjB
	 VGOZlUoHmZq+K9CSORAUclbmC8bedqz9qdF4/gUXTy7/9myxfBhqQIKBSxGK/GiMNZn9N
	 ue8bZ1UscDmQPcaoqG6acvOpr0DTgbs/wZfBoIj1a9W6zp2E5mIbBRw3V8k872fEoNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195808;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=UOz4mE6TA5z1f5/iIXbv7+s/d5j8y/jOfkhkOkELX3o=;
	b=w6MEbSN717fhsrLNuYNFuYUHCZ6qwoPrTjxtRpmDeYYo2019YXr+36vBzhEClC1enRcM
	 FpSawkU8TdcMym/YvGGWjV6QQF4QSoc282q0EtHVH23Wf0rYSc68xPp8ZZRBH9gDgRxBX
	 Rx5mFMSj0kBRVdCUTtjQAqyUq+fMUnBeK41lhBlyWF3Nad/QdFe8wWrl8R3BhneRr4iKI
	 gjGHgV1hjxKXrHXG8nYBQGC5N96JoiUU/FGGabFtJsSmwGtf/UlVaR88k9bRBAmon52lN
	 jkCXf3hY9sTj6ix4oh+HpUThcgUVe+6ictFR3NNEZgGhucB9vbuF7pK/OJh+xpoEKoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=ag1q4crw;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AAB5F606A324;
	Fri, 25 Dec 2026 10:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAB5F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=ag1q4crw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=UOz4mE6TA5z1f5/iIXbv7+s/d5j8y/jOfk
	hkOkELX3o=; b=ag1q4crwYzB+jGVaGkZfz1db8vwGehFNVOH3x8PXs23fCn6bU9
	6ppA8h//qPPGdTos5n/SywgdquZecMIiHBDRrCiFindtbzY5cPM93wnhVqaXzAEv
	vTto9mADZYJhH2eI8IqOH/P1HuW2aBYJT9Xm9e4eyoiGGGiPArp7uusZk=
Received: from localhost.localdomain (unknown [101.52.241.91])
	by web4 (Coremail) with UTF8SMTPA id ywQGZQA3CDxJSi5r7iA4AA--.15190S4;
	Fri, 25 Dec 2026 18:49:52 +0800 (CST)
From: Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
Subject: [PATCH nf 2/2] netfilter: conntrack: tcp: validate ACK range on reply RST in SYN_SENT
Date: Fri, 25 Dec 2026 18:49:39 +0800
Message-Id: <20261225104939.1986306-3-yangyx22@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261225104939.1986306-1-yangyx22@mails.tsinghua.edu.cn>
References: <20261225104939.1986306-1-yangyx22@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:ywQGZQA3CDxJSi5r7iA4AA--.15190S4
X-Coremail-Antispam: 1UD129KBjvJXoW3AF47CF1xtr4fWFyxKFW5Awb_yoWxZr4xpa
	95K3yftrWxtFZayws2yr1UAFs8Wrs3CF43C3s8G3sxCFs0grsYqFs8KrZIgFW8Crs2yry2
	yw42qw45CFn5A3DanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmm14x267AKxVW5JVWrJwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_Jryl82xGYIkIc2
	x26xkF7I0E14v26r4j6ryUM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0
	Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UM2
	8EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v26rxl6s0DM2vY
	z4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c
	02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17McIj6I8E87Iv67AKxVWUJVW8JwAm72CE
	4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYxC7Mx
	kF7I0En4kS14v26r126r1DMxkIecxEwVAFwVW8twCF04k20xvY0x0EwIxGrwCFx2IqxVCF
	s4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r
	1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWU
	CVW8JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r
	1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1U
	YxBIdaVFxhVjvjDU0xZFpf9x0JUrfH8UUUUU=
X-CM-SenderInfo: 51dqw5r0ssqzpdlo2hxwvl0wxkxdhvlgxou0/

Per RFC 9293 Section 3.10.7.3 (and tcp_rcv_synsent_state_process() in
net/ipv4/tcp_input.c), an endpoint in SYN-SENT ignores any incoming RST
segment unless the ACK flag is set and SEG.ACK lies in the acceptable
interval (SND.UNA < SEG.ACK <= SND.NXT).

In tcp_in_window(), however, a reply-direction RST arriving in
TCP_CONNTRACK_SYN_SENT first enters the sender->td_maxwin == 0
midstream-pickup branch (initializing seen[IP_CT_DIR_REPLY] from the
unverified RST header, and bumping receiver->td_end if ack == td_end+1)
and then substitutes ack = sack = receiver->td_end whenever !tcph->ack
or ack == 0.  Consequently:

- A bare reply RST or an RST+ACK with an unacceptable ACK (including
  ack == 0 when zero is outside the acceptable interval, or a non-zero
  stale ACK inside conntrack's permissive ACK window) passes
  tcp_in_window() and deletes an unreplied SYN_SENT entry via
  nf_ct_kill_acct() (or moves a replied entry to CLOSE) while the
  client remains in TCP_SYN_SENT.
- Even when a reply RST+ACK carries a non-zero unacceptable ACK and
  later fails Rule III (INVALID) or Rule IV (IGNORE), initializing
  seen[IP_CT_DIR_REPLY].td_end beforehand causes a subsequent server
  SYN+ACK whose end is not after that seeded value to skip
  tcp_init_sender().

Record the original SYN sequence number in struct ip_ct_tcp (fitting in
the existing 4-byte tail padding of union nf_conntrack_proto on 64-bit
systems).  When original SYN history is present (receiver->td_maxwin !=
0) and strict tracking is active, classify reply-direction RST segments
in TCP_CONNTRACK_SYN_SENT as NFCT_TCP_INVALID directly before sender
initialization unless tcph->ack is set and the NAT-adjusted ack lies in
(syn_seq, receiver->td_end].  Checking the interval rather than exact
equality preserves legitimate closed-port resets answering plain-SYN
retransmissions after a lost TCP Fast Open SYN-with-data (where
receiver->td_end retains the larger data end), and uses TCP serial
arithmetic so wraparound across zero works normally.  Reading
nf_tcp_be_liberal() once avoids a sysctl race between the guard and
invalid-packet reporting; explicit liberal mode falls through to the
existing path unchanged.  Resets carrying an acceptable ACK can still
initialize reply tracking before subsequent checks, and
simultaneous-open (SYN_SENT2) and original-direction resets remain out
of scope.

Fixes: 9fb9cbb1082d ("[NETFILTER]: Add nf_conntrack subsystem.")
Signed-off-by: Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
---
 include/linux/netfilter/nf_conntrack_tcp.h |  1 +
 net/netfilter/nf_conntrack_proto_tcp.c     | 45 +++++++++++++++++++---
 2 files changed, 41 insertions(+), 5 deletions(-)

diff --git a/include/linux/netfilter/nf_conntrack_tcp.h b/include/linux/netfilter/nf_conntrack_tcp.h
index f9e3a6630..6263bb513 100644
--- a/include/linux/netfilter/nf_conntrack_tcp.h
+++ b/include/linux/netfilter/nf_conntrack_tcp.h
@@ -28,6 +28,7 @@ struct ip_ct_tcp {
 	/* For SYN packets while we may be out-of-sync */
 	u_int8_t	last_wscale;	/* Last window scaling factor seen */
 	u_int8_t	last_flags;	/* Last flags set */
+	u32		syn_seq;	/* Original SYN sequence number */
 };
 
 #endif /* _NF_CONNTRACK_TCP_H */
diff --git a/net/netfilter/nf_conntrack_proto_tcp.c b/net/netfilter/nf_conntrack_proto_tcp.c
index 86f184351..38dba266b 100644
--- a/net/netfilter/nf_conntrack_proto_tcp.c
+++ b/net/netfilter/nf_conntrack_proto_tcp.c
@@ -487,6 +487,7 @@ enum nf_tcp_invalid_log_type {
 	NF_TCP_LOG_ACK_OVER,
 	NF_TCP_LOG_SEQ_UNDER,
 	NF_TCP_LOG_ACK_UNDER,
+	NF_TCP_LOG_SYNSENT_RST,
 };
 
 struct nf_tcp_invalid_log {
@@ -494,6 +495,15 @@ struct nf_tcp_invalid_log {
 	u32 value;
 };
 
+static bool nf_tcp_be_liberal(const struct nf_conn *ct,
+			      const struct ip_ct_tcp_state *sender)
+{
+	const struct nf_tcp_net *tn = nf_tcp_pernet(nf_ct_net(ct));
+
+	return sender->flags & IP_CT_TCP_FLAG_BE_LIBERAL ||
+	       READ_ONCE(tn->tcp_be_liberal);
+}
+
 static enum nf_ct_tcp_action
 nf_tcp_store_invalid(const struct nf_conn *ct,
 		     const struct ip_ct_tcp_state *sender,
@@ -502,11 +512,7 @@ nf_tcp_store_invalid(const struct nf_conn *ct,
 		     enum nf_tcp_invalid_log_type type,
 		     u32 value)
 {
-	const struct nf_tcp_net *tn = nf_tcp_pernet(nf_ct_net(ct));
-	bool be_liberal;
-
-	be_liberal = sender->flags & IP_CT_TCP_FLAG_BE_LIBERAL || READ_ONCE(tn->tcp_be_liberal);
-	if (be_liberal)
+	if (nf_tcp_be_liberal(ct, sender))
 		return NFCT_TCP_ACCEPT;
 
 	log->type = type;
@@ -545,6 +551,11 @@ static void nf_tcp_log_invalid(const struct sk_buff *skb,
 					  "ignored ACK under lower bound %u (possible overly delayed)",
 					  log->value);
 		break;
+	case NF_TCP_LOG_SYNSENT_RST:
+		nf_ct_l4proto_log_invalid(skb, ct, state,
+					  "invalid reply RST in SYN_SENT (expected ACK <= %u)",
+					  log->value);
+		break;
 	case NF_TCP_LOG_NONE:
 		break;
 	}
@@ -581,11 +592,31 @@ tcp_in_window(struct nf_conn *ct, enum ip_conntrack_dir dir,
 	ack -= receiver_offset;
 	sack -= receiver_offset;
 
+	/* Per RFC 9293 Section 3.10.7.3, a SYN-SENT endpoint ignores reply
+	 * RST segments unless ACK is set and syn_seq < ack <= td_end.
+	 * Validate before seen[REPLY] initialization in strict mode so bad
+	 * resets cannot delete SYN_SENT or seed seen[REPLY].td_end.
+	 */
+	if (state->state == TCP_CONNTRACK_SYN_SENT &&
+	    dir == IP_CT_DIR_REPLY && tcph->rst &&
+	    receiver->td_maxwin != 0 &&
+	    (!tcph->ack ||
+	     !after(ack, state->syn_seq) ||
+	     after(ack, receiver->td_end)) &&
+	    !nf_tcp_be_liberal(ct, sender)) {
+		log->type = NF_TCP_LOG_SYNSENT_RST;
+		log->value = receiver->td_end;
+		return NFCT_TCP_INVALID;
+	}
+
 	if (sender->td_maxwin == 0) {
 		/*
 		 * Initialize sender data.
 		 */
 		if (tcph->syn) {
+			if (dir == IP_CT_DIR_ORIGINAL &&
+			    state->state == TCP_CONNTRACK_SYN_SENT)
+				state->syn_seq = seq;
 			tcp_init_sender(sender, receiver,
 					skb, dataoff, tcph,
 					end, win, dir);
@@ -629,6 +660,9 @@ tcp_in_window(struct nf_conn *ct, enum ip_conntrack_dir dir,
 		 * Re-init state for this direction, just like for the first
 		 * syn(-ack) reply, it might differ in seq, ack or tcp options.
 		 */
+		if (dir == IP_CT_DIR_ORIGINAL &&
+		    state->state == TCP_CONNTRACK_SYN_SENT)
+			state->syn_seq = seq;
 		tcp_init_sender(sender, receiver,
 				skb, dataoff, tcph,
 				end, win, dir);
@@ -894,6 +928,7 @@ static noinline bool tcp_new(struct nf_conn *ct, const struct sk_buff *skb,
 	if (new_state == TCP_CONNTRACK_SYN_SENT) {
 		memset(&ct->proto.tcp, 0, sizeof(ct->proto.tcp));
 		/* SYN packet */
+		ct->proto.tcp.syn_seq = ntohl(th->seq);
 		ct->proto.tcp.seen[0].td_end =
 			segment_seq_plus_len(ntohl(th->seq), skb->len,
 					     dataoff, th);
-- 
2.25.1

