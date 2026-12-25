Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=132.226.202.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798196011;
	b=Vwn3E0czKA4vBSQ2qZejicS3IoBlWm2pKWnlTbpBXiR/EK11fK97ebmARzHveJVJSBoJ
	 Zm6vuz0oxMUOaGwMGqsOuXgt7OQITwTuXT0JqHEvwNU27AYcCqMhXEidS0RBvedfXt6/Z
	 34/RDd4sXUKzuKFlOAPw38q+17yGqRh2k9njxxp0KCvrspD6jc6DugYYC9LdVFnxjUa8i
	 RpfvJkiIYPAW5afrcKR/qU9L4NuCDapBLuTiBvOYxF7iDy5z7ORLJNFxR7itZT0lrjU0e
	 EK5lPHvnI60L1VPPnOw9tqcc5A5V5ukq1spwCEkR+r9/q+9NJGEijXrJwJ1hSm4XKXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196011;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=PO/c/I372k4+zKsccsdLbDFoaEsy3G7QllSlZPpHrmY=;
	b=qkq5pT8CglnYmJCech727Qgj1RbSDP61Mzgh1PrRpy9gFu0sUZ3DGJCM8KUPVh2Ov950
	 3c3LxHkkKMcggyDQVvY+PbkrP/8BB/89pTvmW2vXi7HFWHSFyEbnNLAfh2TsrXNpG2rkq
	 X5MRcNWgSpLn8/7vOBi1c3Zg4UQgMWttCUw1Wm7mSBKy+sKMJ4UpXZZHbwCP2fb8UWtGa
	 v7hrN0Vvsv3D23u8c+xtvtqhPQ870LFql5rTc2HyvTwIj5P4ZRB72PlLKepcMuLVPTwmu
	 F+850qNwdUUyqqzb3e5zv5ArOdhcpx/12Hry4p5NkpnLvU7ofwTB0AvY8VCI2zy0UbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=dnMW3Ab1;
	arc=none smtp.remote-ip=132.226.202.154
Received: from fraori-sdnproxy-3.icoremail.net (fraori-sdnproxy-3.icoremail.net [132.226.202.154])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B5958606A31F;
	Fri, 25 Dec 2026 10:53:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5958606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=dnMW3Ab1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-Id:MIME-Version:Content-Transfer-Encoding; bh=PO/c/
	I372k4+zKsccsdLbDFoaEsy3G7QllSlZPpHrmY=; b=dnMW3Ab1tRbTFiGLToVrm
	wVW9aVIGxMHdx+oeP92bQGBDGnz+JNywwU7vgmxj4UIq5oX+OybwyH/8WXFzhP5T
	WtjJYIFXx6OY+EzlD/gZtPbPOfZZ9rjC5KDNjw/Y+s4M6lg1rA26v+lVYwPtPJBo
	R64aJLRN5v7JllEGw0D9eI=
Received: from localhost.localdomain (unknown [101.52.241.91])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQDXXroXSy5rnbxFAA--.18056S2;
	Fri, 25 Dec 2026 18:53:17 +0800 (CST)
From: Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
Subject: [PATCH nf] netfilter: conntrack: tcp: do not enter FIN_WAIT on already-ACKed FIN
Date: Fri, 25 Dec 2026 18:53:10 +0800
Message-Id: <20261225105310.1995168-1-yangyx22@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:yAQGZQDXXroXSy5rnbxFAA--.18056S2
X-Coremail-Antispam: 1UD129KBjvJXoWxGw15ZF1kAr1xGw47XF45trb_yoW5AF43pa
	yrKw1fK3ZrJrWFyw4xX3s7AFW5Kws3Ca15ZrWDCryFkanxJwn8trsxKFsFgFWkAFs3Jry2
	ya4Yv3ZrAF1rZ3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9l14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j
	6r4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oV
	Cq3wAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWUAwAv7VC2z280aVAFwI0_Jr0_Gr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IE
	rcIFxwCY1x0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_Gw1l42xK82IYc2Ij64vIr41l4I
	8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AK
	xVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcV
	AFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8I
	cIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r
	4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjfUOjg4DUUUU
X-CM-SenderInfo: 51dqw5r0ssqzpdlo2hxwvl0wxkxdhvlgxou0/

Unlike TCP_CONNTRACK_CLOSE (which checks RST sequence numbers against
seen[!dir].td_maxack), the ESTABLISHED -> FIN_WAIT transition performs
no sequence check beyond tcp_in_window().

Consequently, a stale FIN whose ending sequence number has already been
cumulatively acknowledged by the peer (end <= seen[!dir].td_maxack,
such as seq == rcv_nxt - 1 with no payload) passes tcp_in_window()'s
receive-window lower bound and advances conntrack from
TCP_CONNTRACK_ESTABLISHED to TCP_CONNTRACK_FIN_WAIT (120s, eligible for
tcp_can_early_drop()).  The receiving endpoint drops the old segment in
TCP_ESTABLISHED and emits a duplicate ACK, which advances conntrack to
60-second TCP_CONNTRACK_CLOSE_WAIT from which normal traffic cannot
restore TCP_CONNTRACK_ESTABLISHED.  If the connection then remains idle
past the shortened timeout with nf_conntrack_tcp_loose=0 and a strict
"ct state invalid drop" rule, subsequent legitimate packets are dropped.

Keep TCP_CONNTRACK_ESTABLISHED in nf_conntrack_tcp_packet() when
seen[!dir].td_maxack is set and an incoming FIN ends at or before that
normalized cumulative ACK boundary.  For normally tracked, first-time
FINs (including legitimately reordered or pipelined FINs), the FIN
always consumes sequence space past everything previously acknowledged
by the peer, so this check does not suppress normal closes.  As a known
limitation under tracking-history loss (for example, a restored
ESTABLISHED entry without MAXACK_SET that learns a peer ACK for a missed
FIN before a FIN retransmission arrives), suppressing FIN_WAIT can keep
the entry in ESTABLISHED until another closing signal or timeout
applies.

Fixes: 9fb9cbb1082d ("[NETFILTER]: Add nf_conntrack subsystem.")
Signed-off-by: Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
---
 net/netfilter/nf_conntrack_proto_tcp.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/net/netfilter/nf_conntrack_proto_tcp.c b/net/netfilter/nf_conntrack_proto_tcp.c
index 0c61a16fc..a47f35519 100644
--- a/net/netfilter/nf_conntrack_proto_tcp.c
+++ b/net/netfilter/nf_conntrack_proto_tcp.c
@@ -1209,6 +1209,20 @@ int nf_conntrack_tcp_packet(struct nf_conn *ct,
 		    ct->proto.tcp.last_flags & IP_CT_TCP_SIMULTANEOUS_OPEN)
 			new_state = TCP_CONNTRACK_ESTABLISHED;
 		break;
+	case TCP_CONNTRACK_FIN_WAIT:
+		if (old_state == TCP_CONNTRACK_ESTABLISHED &&
+		    index == TCP_FIN_SET &&
+		    (ct->proto.tcp.seen[!dir].flags & IP_CT_TCP_FLAG_MAXACK_SET)) {
+			u32 seq = ntohl(th->seq);
+			u32 end = segment_seq_plus_len(seq, skb->len, dataoff, th);
+
+			/* Do not enter FIN_WAIT on a stale FIN whose end has
+			 * already been cumulatively acknowledged by the peer.
+			 */
+			if (!after(end, ct->proto.tcp.seen[!dir].td_maxack))
+				new_state = old_state;
+		}
+		break;
 	case TCP_CONNTRACK_CLOSE:
 		if (index != TCP_RST_SET)
 			break;
-- 
2.25.1

