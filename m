Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798433477;
	b=aMitIXBBdYEq6GpR6QSRcXD5M4wsskONChcbGYcWygRenbTsos78oqCJTO4PuHKfTAdp
	 syJUYemfal410itUbTT5Nfm4fLzn923zTzSh5kPIzyX05vv19zx47VdHsvFnGO5aXj7C5
	 YXFQjlxpO0d+08SA4P32u5FWGittISjSymstTPp206AFiEDIaURWueh05hc6akJ6v8zJq
	 Un4L5064iCmqXuuoMqkY00qLiyrRo9l8wRtG9WCflLfpL3VV8xHb4nOkzev8Fes4Md7Dn
	 ni6qgC6HNafT8QLdPMTEw5vM3eGnZxi+5gJyZ8IwePlpKofeKVlxc6v0Gz9J7MNyEdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798433477;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=MTDMj0osKCwpKs+8WM5cBAsT1TCZ4jiqqrNL4f0zP3c=;
	b=kDoOe8LnjljHaGB9x2ugYXN1iz09jCQmzJ6eHYQv7qKSAJw6urz3CxZoFRcLUfFxLLlL
	 8GD/SAw3EyAaAf7ACoFEDJhCCn2NDPGL1UDJYRxZiI74s58KP9ViUE5AIq8zezNLeZCDZ
	 +L7NEE3C9zfb6N9chkxlVtIuk97qOdgd0Vk5SG5vMwRFCTFDii3F+97oYzmifykPEk0eM
	 TTEAsp9BSQ/8S05t1ojPBOZmVW1NKRkRS768NZkfyxn7U2hMKH78ZKqo8AlmUJNaf7xo1
	 sKAMTO3+C6L9nmqjoClIUy4iywu2EIzHSLyOvQbuMOK0kzESES/9X8MILO7vYy7RpJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=hIweg6lC;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BD95E606A31F
	for <netfilter-devel@vger.kernel.org>; Mon, 28 Dec 2026 04:51:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD95E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=hIweg6lC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=MTDMj
	0osKCwpKs+8WM5cBAsT1TCZ4jiqqrNL4f0zP3c=; b=hIweg6lCvydv6c39pK+Gv
	qfxRNJk9Qu9Xrv6htDLSF00lUA57OSw6bqqdHbuSrC1BzgN2N7OpXFbmMKcxrVFi
	8IYH21nz8c7oqLGkfbVq52U/O6uEE+kpBTjaAg9nGtm/gShUrfBY+kUERvpXBasg
	GsZrN2H1+PPOCOwnhRPxuI=
Received: from Mac-mini.lan (unknown [166.111.237.36])
	by web4 (Coremail) with UTF8SMTPA id ywQGZQBXJzut6jFreVlBAA--.28988S2;
	Mon, 28 Dec 2026 12:50:54 +0800 (CST)
From: Yizhou Zhao <zhaoyz24@mails.tsinghua.edu.cn>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Yizhou Zhao <zhaoyz24@mails.tsinghua.edu.cn>,
	Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org
Subject: [PATCH nf] netfilter: ipt_ECN: do not rewrite TCP bits in non-first fragments
Date: Sun, 27 Dec 2026 20:50:36 -0800
Message-ID: <20261228045043.59825-1-zhaoyz24@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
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
X-CM-TRANSID:ywQGZQBXJzut6jFreVlBAA--.28988S2
X-Coremail-Antispam: 1UD129KBjvJXoWxJrWDtw4UJry7KF4DGry3Jwb_yoW8ZF1rpF
	W5K3ZxJFWkGF9IkwnrKF47Kw4UCws5Gw43WF4Yyr95Aw1DGrWkGa9IkF1ak3W8JrZ3Kw1F
	vFWjq34UCFn8Z3DanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9m14x267AKxVWUJVW8JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j
	6r4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oV
	Cq3wAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXwAv7VC2z280aVAFwI0_Jr0_Gr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IE
	rcIFxwCY1x0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_Gryl42xK82IYc2Ij64vIr41l4I
	8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AK
	xVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcV
	AFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8I
	cIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r
	1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x0JUIfO7UUUUU=
X-CM-SenderInfo: 52kd05r2suqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAQMPAWsxjX8wZQAEs1

ecn_tg() calls set_ect_tcp() for every IPv4 packet whose protocol field
is TCP.  set_ect_tcp() takes the bytes at ip_hdrlen(skb) to be the start
of the TCP header, but a fragment with a non-zero fragment offset has a
later part of the segment there, normally payload.

Such fragments reach the target when nothing has defragmented them, for
instance on a router without conntrack: "-p tcp" tests only the IP
protocol, and ecn_tg_check() asks for nothing more.  If the ECE/CWR bit
positions in byte 13 of the fragment's IP payload differ from what the
rule asks for, the target changes them and adjusts the 16-bit word at
byte 16 as if it were the TCP checksum.  The two changes cancel in the
checksum of the reassembled segment, so the receiver accepts it and hands
the altered data to the application.  A non-first fragment with fewer
than 20 bytes of IP payload is dropped instead, so a TCP segment that
ends in one does not get through.

Apply the TCP operations only when par->fragoff is zero, as xt_TCPMSS and
xt_TCPOPTSTRIP do.  The IP ECN operation still applies to every fragment.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Yizhou Zhao <zhaoyz24@mails.tsinghua.edu.cn>
---
This patch was assisted by Claude Code:Claude Sonnet 5.6.

 net/ipv4/netfilter/ipt_ECN.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/ipv4/netfilter/ipt_ECN.c b/net/ipv4/netfilter/ipt_ECN.c
index 5930d3b02555..b485b4bc1451 100644
--- a/net/ipv4/netfilter/ipt_ECN.c
+++ b/net/ipv4/netfilter/ipt_ECN.c
@@ -83,7 +83,7 @@ ecn_tg(struct sk_buff *skb, const struct xt_action_param *par)
 			return NF_DROP;
 
 	if (einfo->operation & (IPT_ECN_OP_SET_ECE | IPT_ECN_OP_SET_CWR) &&
-	    ip_hdr(skb)->protocol == IPPROTO_TCP)
+	    !par->fragoff && ip_hdr(skb)->protocol == IPPROTO_TCP)
 		if (!set_ect_tcp(skb, einfo))
 			return NF_DROP;
 

base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
-- 
2.34.1

