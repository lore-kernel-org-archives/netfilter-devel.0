Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.75.44.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620072;
	b=AGTAkE+km7ERwrKmH1az6Ls+EEETFURNOzoL9C1qdz2IjOafd7C2w0g4DV3nwzIVmyOW
	 f2p+O7HoQuVZdXyE8VLHYU70FONBCEs2oghQe0aMclVGhyW/nXvKrAQXUXqtWlVFUUwVR
	 Cr+U4LYNdst228CuSfpb/EyDJorGF+K/YpWpB1Svzu0ywaLjhx/SpQuAHaxhE579mGvNI
	 mDuYLIW0IngNxrvZnvS5HFJD2dpb5z78reRjyHO7aDb2MlKC4noMD1O/PHIjxD5dkP4qj
	 tfMYk7ldaSd6z7Wm/12R7A7U2sW58NJYZ9QqIW3ZvaWRKOeCAmHNbS0aWoEYcWJ+2HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620072;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=VJq8pFQ5tfXHCrGPDjH3hlEUDBtkzLwLX1s2g56Hr2U=;
	b=lFpQg/vN0W1uMo/V+mgD47KhKbxm2RY41++aovf2eCm07uxksAnHaf4gGYCGGO4TMGHW
	 JIaKTX2PQ0sWMyNTfSmK4wp4gG5AoSTFizEquyzJC8UbXadivXLWRv9Ene9BgOcZJ2yll
	 IjOClX4ZuHphQ6YfBkbh9Ax+1PF9677o8TxBEdUHmPzLvkEmpUi2Rp3ACkNgK7yV+TTwF
	 SGVmSdVfHp9E1LHTY3XMvf8tcHkWV4pxoMtu75tG1YlyRVuppZvWIIsvW7LXp3aUB80kK
	 Ak8YVsXCxwnz/6zRmRTbXxMmo+cOniE7QpHk06zQASELXdCerVd7zGLTAvWEYPAckgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=rFNuTtr+;
	arc=none smtp.remote-ip=13.75.44.102
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 76E30606A31F;
	Wed, 30 Dec 2026 08:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76E30606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=rFNuTtr+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=VJq8pFQ5tfXHCrGPDjH3hlEUDBtkzLwLX1
	s2g56Hr2U=; b=rFNuTtr+3GaWuf4+qeZ+xmAK9XQV/6Gxd1EAsoRBfokUNy0cxQ
	B6ZLMo81MSTdtSmOEmSlP+J7Jrmad64KAj2Oo1csVkjnV7l/55FLfhABqJ8XTnhj
	PgL3FiUg3W2g/JYEzPWtH9onI1svmYRcjiutQ2S7lQGXqgCJghck84Qko=
Received: from localhost.localdomain (unknown [101.52.241.91])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQDXW7eUwzRrJEFaAA--.8473S4;
	Wed, 30 Dec 2026 16:40:54 +0800 (CST)
From: Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Shuah Khan <shuah@kernel.org>,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf-next v2 2/3] netfilter: conntrack: tcp: validate ACK range on reply RST in SYN_SENT
Date: Wed, 30 Dec 2026 16:40:51 +0800
Message-Id: <20261230084052.815736-3-yangyx22@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261230084052.815736-1-yangyx22@mails.tsinghua.edu.cn>
References: <20261230084052.815736-1-yangyx22@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:yAQGZQDXW7eUwzRrJEFaAA--.8473S4
X-Coremail-Antispam: 1UD129KBjvJXoW3AF47CF1xtr4fAF1fJF1UJrb_yoW3Xr1Dpa
	95K3yftr4xJFWSyws2yr1UAFs8Wrs3CF43C3s8G343CFs0grsYqFs8KrZFqFy8Crs7Ary2
	yw47Xw4UAFn5A3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmab7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUXwA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26rxl6s0DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEnc
	xIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E
	87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7CjxV
	Aaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCj
	c4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4
	CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1x
	MIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF
	4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsG
	vfC2KfnxnUUI43ZEXa7IUYwvKUUUUUU==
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

Found via manual code inspection of
net/netfilter/nf_conntrack_proto_tcp.c and local packetdrill/netns
testing on nf-next (Linux 7.4.0) with nf_conntrack_tcp_loose=0,
nf_conntrack_tcp_be_liberal=0, and a "ct state invalid drop" rule.
Before this series, bare reply RST and reply RST+ACK with ack == 0,
ack == syn_seq, or ack == syn_end + 1 destroyed unreplied SYN_SENT
entries while the client stayed in TCP_SYN_SENT; after this series, all
four are classified as INVALID without seeding seen[IP_CT_DIR_REPLY],
a subsequent valid SYN+ACK completes the handshake to ESTABLISHED
[ASSURED], genuine closed-port RST+ACK still closes both sides and
deletes the entry, and all 6 pre-existing plus 3 new
nf_conntrack_packetdrill.sh tests pass over IPv4 and IPv6.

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

