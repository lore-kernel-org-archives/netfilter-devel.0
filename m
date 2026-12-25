Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798196022;
	b=ZODt6kMX/bIqVtHNkf86NqfvwQ7k+/mLH6qh2WKtbFO8g4WjeQwVyPwEFPCp5Eju44QQ
	 v9mNtVN2/9lggy5eRPtGeRB3w1rklo7FLcZz0PBIY/Wp7f9VzATM9r1E1MA3Zi4PHHAmH
	 6gV82eoPBQSn+To3iLvTKRpnYxxk6kp1quh8dC5s1HrQY9B/dE8xK9bg3Su8IL4f9FWwW
	 Rqh6dNb1SVKy3IwPYpAaR1EUfhMkOaJaLo67FdZvZaGNprlDppkAp+Jkcvj6PowhFT23v
	 KDB1k20PdC6IWqq0ybpmgu2NAaH2ZXy0KTRyCT0/qwNv4FQw7j4nfWhfwaQGSuWpxdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196022;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=BSOZDI/xUiKxhan7D7zeaHB5J0hC73ONl4AX2GW1afE=;
	b=Z5wHjgoZihPmuQsGjL2bZJx78JGqYMK5s7GaUuezGWLgB1KMp9dXj7m5zReHprjQWeya
	 QNf58Zg8NV/66gVKSvBFRG5IPofoRZoDBGyBZIXxrNaDOi7s6SoL3eKGTEOBNag/+XG/F
	 Afjg0k5yfZSe2bCyb88sBjTXcNsD+WkonoYqeW962nAk/I18uBx4cLHgPgu3uzRnxQifs
	 YJBBV3fyJk3kPkTdNmPHA+MtCMg6AxycKPb5wkqQ0IHFauzd12wwwDiH+xMfcWfGOpnaq
	 A1FSzvmNKuhEdxSpQ/5NcOPIQN1IfxJc4kjZusF/VeEqMkK+/xEG1MU/Jb1kLcEnL+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Ic2oYnrl;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7A2EC606A31A;
	Fri, 25 Dec 2026 10:53:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A2EC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Ic2oYnrl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-Id:MIME-Version:Content-Transfer-Encoding; bh=BSOZD
	I/xUiKxhan7D7zeaHB5J0hC73ONl4AX2GW1afE=; b=Ic2oYnrl/NWXDw4g9y+SM
	QeWEiONxcCJ+2GIlwgKVkt/osTis4v8Xto9bN3C5Ogu1ESwQ5/FQblJXyHVJKrqL
	QbO6QuLZ2AbVCAXygQ1skrEJ/TFQ0NQ8sVX1gpL5F9RFRJGy+V0U/jCbnBIICC8F
	bRGqMidPDoFJ1psTICpk1A=
Received: from localhost.localdomain (unknown [101.52.241.91])
	by web3 (Coremail) with UTF8SMTPA id ygQGZQDXuvYrSy5r7akNAA--.32554S2;
	Fri, 25 Dec 2026 18:53:35 +0800 (CST)
From: Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
Subject: [PATCH nf] netfilter: conntrack: tcp: do not accept right-edge FIN as in-window
Date: Fri, 25 Dec 2026 18:53:30 +0800
Message-Id: <20261225105330.1995918-1-yangyx22@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:ygQGZQDXuvYrSy5r7akNAA--.32554S2
X-Coremail-Antispam: 1UD129KBjvJXoWxuF1UtFWkAw4fGw4rWw4fuFg_yoWrJr1fpF
	Wvkry5tr1UZr1Yya48uw1UGFy5ZrZ3Cay5C34DGF93Cwsxt3yUtr45GFy293s2kr4xCF42
	vr1Fvr4rCFn5JrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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
the existing overshot handling instead of committing FIN_WAIT: in strict
mode, a bare FIN (overshot == 2) that satisfies the remaining overshot
checks returns NFCT_TCP_IGNORE when receiver->td_maxwin >= 2 (leaving
the TCP connection-tracking state unchanged while forwarding the packet;
an advancing FIN still sets IP_CT_TCP_FLAG_DATA_UNACKNOWLEDGED, so a
subsequent duplicate ACK can select the 300-second UNACK timeout) and
NFCT_TCP_INVALID when receiver->td_maxwin == 1 (a FIN with L payload
bytes has overshot == L + 2).  Also guard the overshot branch's
sender->td_end update with after(end, sender->td_end) so a redirected
FIN cannot move an already-higher td_end backward.  A legitimate bare
FIN against an advertised zero window remains accepted because conntrack
increments td_maxend by 1 when win == 0.  In explicit liberal mode,
NFCT_TCP_IGNORE and NFCT_TCP_INVALID continue to be converted to
NFCT_TCP_ACCEPT, so FIN_WAIT still commits under opt-in liberal
tracking.

Fixes: 9fb9cbb1082d ("[NETFILTER]: Add nf_conntrack subsystem.")
Fixes: cf97769c761a ("netfilter: conntrack: work around exceeded receive window")
Signed-off-by: Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
---
 net/netfilter/nf_conntrack_proto_tcp.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/net/netfilter/nf_conntrack_proto_tcp.c b/net/netfilter/nf_conntrack_proto_tcp.c
index 0c61a16fc..f0fd8c3fa 100644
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
@@ -681,8 +687,10 @@ tcp_in_window(struct nf_conn *ct, enum ip_conntrack_dir dir,
 			 * Thus if only the sequence check fails then do update td_end so
 			 * possible ACK for this data can update internal state.
 			 */
-			sender->td_end = end;
-			sender->flags |= IP_CT_TCP_FLAG_DATA_UNACKNOWLEDGED;
+			if (after(end, sender->td_end)) {
+				sender->td_end = end;
+				sender->flags |= IP_CT_TCP_FLAG_DATA_UNACKNOWLEDGED;
+			}
 
 			return nf_tcp_store_invalid(ct, sender, log, NFCT_TCP_IGNORE,
 				   NF_TCP_LOG_OVERSHOT, overshot);
-- 
2.25.1

