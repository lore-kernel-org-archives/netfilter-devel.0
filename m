Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620076;
	b=1EzR5KUEDJ0gKIjuWwL37JmEOJP7/FeeTxiKfj7J7Id5dqC3QxUcbnGa4AjQlXTvTdyI
	 gXOvH3hPis4nhV4Mrvw1OcGI3ug+8UGo+54aGRzbYIMeVuz0gS5TiMKrcYQxjO2BsDJbY
	 duE52Vtj0rsLtPdyylz0SkzyqWQmSUc7I07sYWFBcnI/J23ynKs3boN2iM6IK5Qk51uOa
	 0B9UNYHW3GHfRVU7OsIK/cSBtmMrpnkQ0+Vmw/k3DJBeI0wKC4Jg8NU6W6cpwDtcaDUlI
	 db4YgybWV91hb6OgptMzYfZHPo+6suL8tah9GNMI0dfU672wUGw5czgq3EKq9Up0Iuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620076;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=QkO6db80/NxieVbyGETTdfH25H4fezaKorNMLVJRTCI=;
	b=GTvuO6O6IpWynNSpTf8t0m/AdgHVcCP685PBjxjuu6fLJrCYzEM4tvePTakA1qKxDMvy
	 fn/XSxp9DeVygjSIIWEbC88Htf7T4WbzgopGXce9D7VdbsrSnmnZNp7Nxu7wxXliG8UNE
	 5uGIPezKP0Eg8k6+viKmoYHCprtBn7qHZzMdgoHtlVffb3wvX1c6a0Mq8PA7EJX+qWj1W
	 rIdboaaP7ZCTr1Z+cYKK1YQqscnOcR9ph8opFEJCAYV6CbIwDYokYQ5HojQtiMRHNqe+D
	 nfFP0mAz11INosFLNd3VXgSp2BnZQ0I3FTDz/rKT31spXG7S3IOIxHLVcxpX3HMzVpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Yy7WotNE;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4F91860A260D;
	Wed, 30 Dec 2026 08:41:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F91860A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Yy7WotNE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=QkO6db80/NxieVbyGETTdfH25H4fezaKor
	NMLVJRTCI=; b=Yy7WotNEPcmtZqeRo0VUuVyRmRFX+hoZXeX5p+Fzs8LOr270ya
	B6Invb0frHLQ44no8d3Yjr3ZRyntkBW3Sbsg/1YfxzC5zznJLGSkhbo2PJuVXSAa
	XVqUymRFOVrfhRsyaHE0CUUpT9RqqefMNycI3s2u/bXgazJdEtR2CqYjY=
Received: from localhost.localdomain (unknown [101.52.241.91])
	by web2 (Coremail) with UTF8SMTPA id yQQGZQBXtrujwzRr4lwvAA--.5742S3;
	Wed, 30 Dec 2026 16:41:08 +0800 (CST)
From: Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Shuah Khan <shuah@kernel.org>,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf-next v2 1/2] netfilter: conntrack: tcp: do not accept right-edge FIN as in-window
Date: Wed, 30 Dec 2026 16:41:07 +0800
Message-Id: <20261230084108.816457-2-yangyx22@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261230084108.816457-1-yangyx22@mails.tsinghua.edu.cn>
References: <20261230084108.816457-1-yangyx22@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:yQQGZQBXtrujwzRr4lwvAA--.5742S3
X-Coremail-Antispam: 1UD129KBjvJXoWxuF1UtFWkAw4fAFW5Jr4UXFb_yoWrCr1xpa
	9Ykry5tr1UZr1Yya4I9348GFW5ZrZ3Cay5C34DJF93Cwsxt3yUtr45KFW7u3s2kr4xCF42
	vr4Yvr4rAFZ5JrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmSb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26rxl6s0DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEnc
	xIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17McIj6I8E
	87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7CjxV
	Aaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCj
	c4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4
	CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1I6r4U
	MIIF0xvE2Ix0cI8IcVCY1x0267AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r
	1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBI
	daVFxhVjvjDU0xZFpf9x07bzeOXUUUUU=
X-CM-SenderInfo: 51dqw5r0ssqzpdlo2hxwvl0wxkxdhvlgxou0/

In tcp_in_window(), the upper sequence check accepts any segment with
seq <= sender->td_maxend.  For a FIN, however, the FIN flag consumes one
sequence number, so a FIN starting at seq == sender->td_maxend lies
beyond the tracked receive window.

In Linux TCP's tcp_data_queue(), segments with
seq >= tp->rcv_nxt + tcp_receive_window(tp) are dropped (aside from a
bare FIN when tcp_receive_window(tp) == 0 and seq == tp->rcv_nxt).
Accepting a right-edge FIN as in-window therefore moves conntrack from
ESTABLISHED to early-droppable FIN_WAIT (and on the peer's duplicate ACK
to 60-second CLOSE_WAIT) while both endpoints stay TCP_ESTABLISHED.
With nf_conntrack_tcp_loose=0 and a strict "ct state invalid drop" rule,
subsequent legitimate traffic is dropped once the idle entry expires.

Treat a FIN with seq == sender->td_maxend as failing seq_ok so it enters
the existing overshot handling from commit cf97769c761a ("netfilter:
conntrack: work around exceeded receive window") instead of committing
FIN_WAIT: in strict mode, a bare FIN (overshot == 2) that satisfies the
remaining overshot checks returns NFCT_TCP_IGNORE when
receiver->td_maxwin >= 2 (leaving the TCP connection-tracking state
unchanged while forwarding the packet; an advancing FIN still sets
IP_CT_TCP_FLAG_DATA_UNACKNOWLEDGED, so a subsequent duplicate ACK can
select the 300-second UNACK timeout) and NFCT_TCP_INVALID when
receiver->td_maxwin == 1 (a FIN with L payload bytes has overshot ==
L + 2).  Also guard the overshot branch's sender->td_end update with
after(end, sender->td_end) so a redirected FIN cannot move an
already-higher td_end backward.  A legitimate bare FIN against an
advertised zero window remains accepted because conntrack increments
td_maxend by 1 when win == 0.  In explicit liberal mode,
NFCT_TCP_IGNORE and NFCT_TCP_INVALID continue to be converted to
NFCT_TCP_ACCEPT, so FIN_WAIT still commits under opt-in liberal
tracking.

Found via manual code inspection of
net/netfilter/nf_conntrack_proto_tcp.c and local packetdrill/netns
testing on nf-next (Linux 7.4.0) with nf_conntrack_tcp_loose=0,
nf_conntrack_tcp_be_liberal=0, and a "ct state invalid drop" rule.
Before this patch, a bare FIN+ACK at seq == sender->td_maxend moved
conntrack from ESTABLISHED [ASSURED] to FIN_WAIT and then CLOSE_WAIT
while both endpoints stayed TCP_ESTABLISHED; after this patch, conntrack
remains in ESTABLISHED [ASSURED], a legitimate in-window FIN and a
zero-window bare FIN remain accepted, and all 6 pre-existing plus
conntrack_right_edge_fin.pkt pass over IPv4 and IPv6.

Signed-off-by: Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
---
 net/netfilter/nf_conntrack_proto_tcp.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/net/netfilter/nf_conntrack_proto_tcp.c b/net/netfilter/nf_conntrack_proto_tcp.c
index 0c61a16fc..c983a3bb3 100644
--- a/net/netfilter/nf_conntrack_proto_tcp.c
+++ b/net/netfilter/nf_conntrack_proto_tcp.c
@@ -658,7 +658,13 @@ tcp_in_window(struct nf_conn *ct, enum ip_conntrack_dir dir,
 		 */
 		seq = end = sender->td_end;
 
-	seq_ok = before(seq, sender->td_maxend + 1);
+	/* A FIN at sender->td_maxend begins one byte past the tracked
+	 * receive window.  Endpoints drop such segments (except bare FIN
+	 * at zero window, where td_maxend was already incremented by 1).
+	 * Route it through the overshot path instead of entering FIN_WAIT.
+	 */
+	seq_ok = before(seq, sender->td_maxend + 1) &&
+		 !(tcph->fin && seq == sender->td_maxend);
 	if (!seq_ok) {
 		u32 overshot = end - sender->td_maxend + 1;
 		bool ack_ok;
@@ -681,8 +687,11 @@ tcp_in_window(struct nf_conn *ct, enum ip_conntrack_dir dir,
 			 * Thus if only the sequence check fails then do update td_end so
 			 * possible ACK for this data can update internal state.
 			 */
-			sender->td_end = end;
-			sender->flags |= IP_CT_TCP_FLAG_DATA_UNACKNOWLEDGED;
+			if (after(end, sender->td_end)) {
+				sender->td_end = end;
+				sender->flags |=
+					IP_CT_TCP_FLAG_DATA_UNACKNOWLEDGED;
+			}
 
 			return nf_tcp_store_invalid(ct, sender, log, NFCT_TCP_IGNORE,
 				   NF_TCP_LOG_OVERSHOT, overshot);
-- 
2.25.1

