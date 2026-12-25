Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798195810;
	b=z8sZ+e8rVtPWPgiYpGNGpYqPuh6CPZMKxCMZbKAsSVZy3ItPV1T5U9ATJYZnVJ/TOhJ2
	 K9vGEXEomdTj6qBbwJE1vbjEqE+X/oPUnEwYfuK19Y3SdEj5ipCRpKPkgbv87w9Bp8XQM
	 TRgnIu0SnffFvoIg+HjzjKoWTZaVjJ7x7Ko02exC/Qhartj/T86rkYb/CnFXua51ttdHV
	 RGztBVpDIw5Fhl1vw3thRo2ad6WrAfHHHpC7AKiNDAkWQIFlFRP8V+MUpYQu1s15zkgsO
	 rVxt572cvzvltB8kXYlBxrjvov8QOorPK6iBS9C3t56aFocPhrSuCVlQOe9cmYvvYZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195810;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=gRpfasDe+JHfYmZLAJ9TrEjUsjGdQC2UGgaeF7sSU/o=;
	b=uE6+T61De8hCBrjMIk2aE9yxzq/Mc2V5NJC29eL75myO2Z4wGN99UYdlpWcbijRC/RWc
	 BgjHKGs33dufndTty3SIjcfFlBevFxxALhm2NEV8hxHnReb8/iAqGEEg56LaZlDZTWwrs
	 90m+Bo4ZavC4kqUgicScI8gyptwqMw+2Jy/BzUutJS2TrFl8GuXVwQnNZDFXVTr8Muy7c
	 riS1O4fRc1OIqWdyAFETjx445cgMvAMIfob2YRylnlN/ilv3sdVVbf1XwHs22nmMuoadY
	 y2/UrWygk2o9QbIlA07QOfPRuDnTOeoWQJfFHhYvTw5fEWiFzrMJCMJXZ0TGISjc7DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=e9u95e+k;
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 917DB606A329;
	Fri, 25 Dec 2026 10:50:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 917DB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=e9u95e+k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=gRpfasDe+JHfYmZLAJ9TrEjUsjGdQC2UGg
	aeF7sSU/o=; b=e9u95e+kAwhoW4cZUwfjXVm4KSEplaZdwDIje28wKYaibSRV+u
	ckeMhWlpv7wd70JyIjQjc87dXBBAa4EieTozGy+Fh76Rp4vViub2Wv/cDkFoA3XQ
	2DYnlEqqja3K1H3q/1nHUwv8qi1JaQXn7Eihz1dExKL6wOQMoXFrdk5lw=
Received: from localhost.localdomain (unknown [101.52.241.91])
	by web4 (Coremail) with UTF8SMTPA id ywQGZQA3CDxJSi5r7iA4AA--.15190S3;
	Fri, 25 Dec 2026 18:49:49 +0800 (CST)
From: Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
Subject: [PATCH nf 1/2] netfilter: conntrack: tcp: tighten unassured RST bypass exceptions
Date: Fri, 25 Dec 2026 18:49:38 +0800
Message-Id: <20261225104939.1986306-2-yangyx22@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:ywQGZQA3CDxJSi5r7iA4AA--.15190S3
X-Coremail-Antispam: 1UD129KBjvJXoWxGr1UXFWkCrykAFyfZFyUtrb_yoWrAr4xpa
	1Fka1fKrn7tFWSk3Z2yw1UAF1Fkws3Cr4rJF95JasayFnYkrs09Fs3KrZFqFWUCFsavry7
	Z3yaqw42vFn5AaUanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmm14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_Jr4l82xGYIkIc2
	x26xkF7I0E14v26r1I6r4UM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0
	Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UM2
	8EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v26rxl6s0DM2vY
	z4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c
	02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17McIj6I8E87Iv67AKxVWUJVW8JwAm72CE
	4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYxC7Mx
	kF7I0En4kS14v26r126r1DMxkIecxEwVAFwVW8twCF04k20xvY0x0EwIxGrwCFx2IqxVCF
	s4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r
	1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWU
	JVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r
	1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1U
	YxBIdaVFxhVjvjDU0xZFpf9x0JU6xRgUUUUU=
X-CM-SenderInfo: 51dqw5r0ssqzpdlo2hxwvl0wxkxdhvlgxou0/

Commit bed6e04be8e6 ("netfilter: conntrack: tcp: do not force CLOSE on
invalid-seq RST without direction check") added a last_dir != dir check
to the TCP_SYN_SET arm of the invalid-SYN/ACK reset exception,
preventing a same-direction SYN followed by an invalid-sequence RST from
bypassing tcp_in_window().

However, three gaps remain in the two adjacent packet-correlated reset
exceptions in nf_conntrack_tcp_packet():

1. The !IPS_ASSURED_BIT && TCP_ACK_SET arm does not check
   last_dir != dir, and neither arm of this ack_seq == last_end
   exception verifies that th->ack is actually set.
2. The IPS_SEEN_REPLY_BIT && TCP_SYN_SET arm is meant for an ignored SYN
   recorded in TCP_CONNTRACK_IGNORE, but in TCP_CONNTRACK_SYN_SENT and
   TCP_CONNTRACK_SYN_SENT2 SYNs are accepted rather than ignored and
   never update last_end.  An accepted SYN retransmission after an
   ignored reply ACK (or a simultaneous-open SYN with last_end == 0)
   therefore sets last_index = TCP_SYN_SET while leaving last_end stale,
   allowing an opposite-direction RST+ACK matching that stale value to
   skip tcp_in_window().
3. The SYN_SENT challenge-ACK reset exception checks
   last_dir == IP_CT_DIR_REPLY and ntohl(th->seq) == last_ack, but does
   not verify dir == IP_CT_DIR_ORIGINAL.

On unassured entries (such as SYN_SENT, SYN_SENT2, SYN_RECV, or
unassured midstream entries), an unauthenticated RST can therefore skip
tcp_in_window() and transition the entry directly to TCP_CONNTRACK_CLOSE
while the peer remains half-open.

Factor last_dir != dir across both arms of the first exception, require
th->ack when matching ntohl(th->ack_seq) == last_end, exclude
TCP_CONNTRACK_SYN_SENT and TCP_CONNTRACK_SYN_SENT2 from the ignored-SYN
arm, and require dir == IP_CT_DIR_ORIGINAL for the reply challenge-ACK
reset exception (preserving bare ORIGINAL resets during connection
reuse).  Closing states handled earlier via tcp_can_early_drop() keep
their existing shortcut; resets excluded by these guards fall through to
normal tcp_in_window() validation (tightened for SYN_SENT reply resets
in the following patch).

Fixes: 9fb9cbb1082d ("[NETFILTER]: Add nf_conntrack subsystem.")
Fixes: 73f306024c15 ("[NETFILTER]: Ignore ACKs ACKs on half open connections in TCP conntrack")
Fixes: c410cb974f2b ("netfilter: conntrack: handle tcp challenge acks during connection reuse")
Signed-off-by: Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
---
 net/netfilter/nf_conntrack_proto_tcp.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/net/netfilter/nf_conntrack_proto_tcp.c b/net/netfilter/nf_conntrack_proto_tcp.c
index 0c61a16fc..86f184351 100644
--- a/net/netfilter/nf_conntrack_proto_tcp.c
+++ b/net/netfilter/nf_conntrack_proto_tcp.c
@@ -1261,12 +1261,15 @@ int nf_conntrack_tcp_packet(struct nf_conn *ct,
 			 */
 			new_state = old_state;
 		}
-		if (((test_bit(IPS_SEEN_REPLY_BIT, &ct->status)
-			 && ct->proto.tcp.last_index == TCP_SYN_SET
-			 && ct->proto.tcp.last_dir != dir)
-			|| (!test_bit(IPS_ASSURED_BIT, &ct->status)
-			    && ct->proto.tcp.last_index == TCP_ACK_SET))
-		    && ntohl(th->ack_seq) == ct->proto.tcp.last_end) {
+		if (th->ack &&
+		    ct->proto.tcp.last_dir != dir &&
+		    ((test_bit(IPS_SEEN_REPLY_BIT, &ct->status) &&
+		      old_state != TCP_CONNTRACK_SYN_SENT &&
+		      old_state != TCP_CONNTRACK_SYN_SENT2 &&
+		      ct->proto.tcp.last_index == TCP_SYN_SET) ||
+		     (!test_bit(IPS_ASSURED_BIT, &ct->status) &&
+		      ct->proto.tcp.last_index == TCP_ACK_SET)) &&
+		    ntohl(th->ack_seq) == ct->proto.tcp.last_end) {
 			/* RST sent to invalid SYN or ACK we had let through
 			 * at a) and c) above:
 			 *
@@ -1281,6 +1284,7 @@ int nf_conntrack_tcp_packet(struct nf_conn *ct,
 
 		/* Reset in response to a challenge-ack we let through earlier */
 		if (old_state == TCP_CONNTRACK_SYN_SENT &&
+		    dir == IP_CT_DIR_ORIGINAL &&
 		    ct->proto.tcp.last_index == TCP_ACK_SET &&
 		    ct->proto.tcp.last_dir == IP_CT_DIR_REPLY &&
 		    ntohl(th->seq) == ct->proto.tcp.last_ack)
-- 
2.25.1

