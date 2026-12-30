Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620077;
	b=DcAgBE/yBZ3u5QN3sDUZ51i76x7IFN8sDyYDHAK618nXofxlRtOxjYNf2dPLAstqUJUC
	 hBR0iEDZD3d1vmd2YS8WecNO7bAi5raHx92hwV3JYFvcPViGVg1QvQnHyvUxuvS4qDyHp
	 Bh4EMoN/25bPdcMIsiMkQTHQwo9qunb3goL6VLUsnzvjw3HhJT1eeJ2qeoLUg5gjSqO/S
	 EBQPIJT4YBf6t1v2F7b+GFH7XYVK4Ep+1ZkxwtSTqfzT+QcC6la55fHLFCSlxTSzCfSx/
	 JLBF4rRf8qTRFOWPgapAtU7pPAxkgLWYuZdGdBPPj9Y3cuRp3gAmrkPcbz67a74hcFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620077;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=bOArHD454j+gAdD2NeLU6yQ4HBhbeNiPtFpE4F89ihQ=;
	b=adlgBXYqpi6yH3yGpX9shlgVSrC2gKOt3vpdXe3vg7qgBlP1ARdDsUyIcq5Ie1SL68Yw
	 YA/EXIy0c+mdgUsKi6UYN9JLqNzUzZorRJvSj/UDE6PgmxmdNcsiGG3iCcM2tK+Vtk3mQ
	 +LIsOT17SxkQPtJn1e97JdFjWgVuxvEge1bUvt+0huKP+7Elxjvp5l8KYX1JgBMIKetAk
	 CDn5NwWOUUODPFsEGknd+ZM/32W2XiwQW3WNLkrZ4JdFw3QEHkGKEFDTIYx1loV71Iqr5
	 vBAflIOr4LSBXSVvmiZSI8BPLzK2S24kczl8BjQrKHylreWhSzbUMU//agP37Brqnlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=As5womJA;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 278AB60A2614;
	Wed, 30 Dec 2026 08:41:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 278AB60A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=As5womJA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=bOArHD454j+gAdD2NeLU6yQ4HBhbeNiPtF
	pE4F89ihQ=; b=As5womJAdfkYum8f+WiggSkKA6hEryhy/XmEBCcccEbV2vWrr6
	vyKXh6tocgncuJdyppxYhQtOk5Lq7sGqaYhjjj9h05F6dIBFmJg27sPzaQZNFTqs
	BLFnkaZsLHQLM5WPL13F5F8JUjeKQpw0e01AjlwBR39DHGMENb77NJkc8=
Received: from localhost.localdomain (unknown [101.52.241.91])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQDXXrqcwzRrM0FaAA--.48101S3;
	Wed, 30 Dec 2026 16:41:01 +0800 (CST)
From: Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Shuah Khan <shuah@kernel.org>,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf-next v2 1/2] netfilter: conntrack: tcp: do not enter FIN_WAIT on already-ACKed FIN
Date: Wed, 30 Dec 2026 16:40:59 +0800
Message-Id: <20261230084100.816037-2-yangyx22@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261230084100.816037-1-yangyx22@mails.tsinghua.edu.cn>
References: <20261230084100.816037-1-yangyx22@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:yAQGZQDXXrqcwzRrM0FaAA--.48101S3
X-Coremail-Antispam: 1UD129KBjvJXoWxGw15ZF1kAr1xGw47XF45trb_yoW5KrWUpa
	yFkw4fK3ZrJrWFy3yxX34xGFZ8Kws3Ca15ZrWDGryFkanxJwn8KwsxKFsFgF95CFs3Jry2
	ya4YvF1DAF1rAa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmab7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26rxl6s0DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEnc
	xIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E
	87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7CjxV
	Aaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCj
	c4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4
	CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1I6r4U
	MIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF
	4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsG
	vfC2KfnxnUUI43ZEXa7IU5Cg4PUUUUU==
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

Found via manual code inspection of
net/netfilter/nf_conntrack_proto_tcp.c and local packetdrill/netns
testing on nf-next (Linux 7.4.0) with nf_conntrack_tcp_loose=0,
nf_conntrack_tcp_be_liberal=0, and a "ct state invalid drop" rule.
Before this patch, a bare FIN+ACK at seq == rcv_nxt - 1 moved conntrack
from ESTABLISHED [ASSURED] to FIN_WAIT and then CLOSE_WAIT while both
endpoints stayed TCP_ESTABLISHED; after this patch, conntrack remains in
ESTABLISHED [ASSURED], a subsequent fresh FIN transitions to CLOSE_WAIT
normally, and all 6 pre-existing plus conntrack_stale_fin.pkt pass over
IPv4 and IPv6.

Signed-off-by: Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
---
 net/netfilter/nf_conntrack_proto_tcp.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/net/netfilter/nf_conntrack_proto_tcp.c b/net/netfilter/nf_conntrack_proto_tcp.c
index 0c61a16fc..c4dc0185b 100644
--- a/net/netfilter/nf_conntrack_proto_tcp.c
+++ b/net/netfilter/nf_conntrack_proto_tcp.c
@@ -1209,6 +1209,22 @@ int nf_conntrack_tcp_packet(struct nf_conn *ct,
 		    ct->proto.tcp.last_flags & IP_CT_TCP_SIMULTANEOUS_OPEN)
 			new_state = TCP_CONNTRACK_ESTABLISHED;
 		break;
+	case TCP_CONNTRACK_FIN_WAIT:
+		if (old_state == TCP_CONNTRACK_ESTABLISHED &&
+		    index == TCP_FIN_SET &&
+		    (ct->proto.tcp.seen[!dir].flags &
+		     IP_CT_TCP_FLAG_MAXACK_SET)) {
+			u32 seq = ntohl(th->seq);
+			u32 end = segment_seq_plus_len(seq, skb->len,
+						       dataoff, th);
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

