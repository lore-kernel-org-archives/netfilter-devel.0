Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.75.44.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798433844;
	b=hAgssiPzYzRrRYBw/tSl3TDQO2STmkns7BG4YhRISx0O7g6E7WoY5DbE/tUdDIhxEcs0
	 QQ8ufirVbzeR2DB2UJtzlcvXfhSotjlDBAR9sbkfxbQY2iW306XejbJIeOyD+PBN0luoy
	 qWpmtoYSSSrXi3A6YuLrBArdLS/An2nurFKD7+eR4E0Ahkpc9wvmG3lgIqJWR85DUFuQ3
	 ImfBtbX7X/oqGOjcYAP6yQKhGsB65RPGyH/sLqudsrJafYXCr3VBhUeLTTnyFfNjMuWtt
	 Qn/e510r+mrqejAArP5tXsRQ4OR3XJlGuIbxpovYIliddLI2LT9j3T8Imhln2p5iMOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798433844;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=yEn0yYoTLS9stNMQZ1YsNRRjwAkleSx4Y5ULt6/oOmE=;
	b=ne7XEkabQm0VotJWsA9yhrkLNk48euxQoCTQ1gVVBTWkM7DhfgI8DWpe/Pll+PfMeYPq
	 nusp6BuKJDVVodp5+HD/P68d9YwwifPa1UbGvwDhHQQEN0s+grBzEy6C5BDXi1DiRHern
	 mBL9KYTBZeC9BubeTzCdUzaLoszYGUxiZj7RUBFFSYAx4XhFVu+K4+BtTjIQqvjcg8+0K
	 y0l9mnJUfr7B8iJq2BAtRBHorcYcxEjuoiTdoEtctjW/yXwRhTbOo+wTusi3JeZkopacp
	 coZq9mJz5OGRX7hruTqa0FpzcsbJo6VxCHGVIHwm6HWBIVR1xpc/bbUby8SvOqaHLFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=gEBRxgAF;
	arc=none smtp.remote-ip=13.75.44.102
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2E811606A31F
	for <netfilter-devel@vger.kernel.org>; Mon, 28 Dec 2026 04:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E811606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=gEBRxgAF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=yEn0y
	YoTLS9stNMQZ1YsNRRjwAkleSx4Y5ULt6/oOmE=; b=gEBRxgAFVMJZ1BUDFNblW
	99gJdPWX9NIMpHvjKxXBepWeCTWqQgzl5o1Qz49dKM7hmjBZ8Tup+l/njjmpTavo
	r0PLh7x+/l0ZAX9pzyQiMPzplnEC20woMbqtKdQJF8sp2UmrntLnvFfWmkI+FTlG
	usdKIfTBVTu2DNXnSk1Ov0=
Received: from Mac-mini.lan (unknown [166.111.237.36])
	by web4 (Coremail) with UTF8SMTPA id ywQGZQC3hjoq7DFr7FtBAA--.29328S2;
	Mon, 28 Dec 2026 12:57:15 +0800 (CST)
From: Yizhou Zhao <zhaoyz24@mails.tsinghua.edu.cn>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Yizhou Zhao <zhaoyz24@mails.tsinghua.edu.cn>,
	Phil Sutter <phil@nwl.cc>,
	Lukas Wunner <lukas@wunner.de>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org
Subject: [PATCH nf] netfilter: nft_exthdr: fix IPv4 option lookup on netdev egress
Date: Sun, 27 Dec 2026 20:57:01 -0800
Message-ID: <20261228045703.60428-1-zhaoyz24@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:ywQGZQC3hjoq7DFr7FtBAA--.29328S2
X-Coremail-Antispam: 1UD129KBjvJXoWxAr4DKF47Zw1rWw4xJw4fZrb_yoW5Ary7pa
	yYk3WkXrs7Jr1Fqws2kFWxu34Skan7Xa43uFZ5G34Syry5tr1Uta4rKryYga4qyrZ3Cw1F
	vF98tw1Ygrn5A3DanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9l14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j
	6r4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oV
	Cq3wAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWUAwAv7VC2z280aVAFwI0_Jr0_Gr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IE
	rcIFxwCY1x0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_Gryl42xK82IYc2Ij64vIr41l4I
	8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AK
	xVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcV
	AFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8I
	cIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r
	4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjfU0R6wDUUUU
X-CM-SenderInfo: 52kd05r2suqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAgIPAWsxjrBuswACs1

ipv4_find_option() reads the IPv4 header at offset 0 of the skb and the
options at offset 20, and nft_exthdr_ipv4_eval() loads option data
relative to the same point. All three assume that skb->data is the IPv4
header. That does not hold in the netdev egress hook, where skb->data is
the link layer header if the device has one.

On an Ethernet device the header length is then taken from the first
byte of the destination MAC address and the options are read from the
middle of the IPv4 header. "ip option" expressions in an egress chain
miss packets that carry the option, so a rule such as
"ip option lsrr exists drop" lets them through, and they can match
packets that carry no option at all.

Start at skb_network_offset(), as ipv6_find_hdr() does for the IPv6 side
of this expression and nft_payload does for network header loads. The
offset is zero where skb->data already is the IPv4 header.

The problem was reproduced on mainline in a QEMU guest with two network
namespaces joined by veth, without kernel changes or error injection.
The change was tested with the same reproducer: rules in an egress chain
then match the same test packets as the same rules in an ip family output
chain and in a netdev ingress chain on the peer.

Fixes: 42df6e1d221d ("netfilter: Introduce egress hook")
Cc: stable@vger.kernel.org
Signed-off-by: Yizhou Zhao <zhaoyz24@mails.tsinghua.edu.cn>
---
This patch was assisted by Claude Code:Claude Sonnet 5.6.

 net/netfilter/nft_exthdr.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/net/netfilter/nft_exthdr.c b/net/netfilter/nft_exthdr.c
index 861bab93f435..a9e11cadd759 100644
--- a/net/netfilter/nft_exthdr.c
+++ b/net/netfilter/nft_exthdr.c
@@ -84,12 +84,13 @@ static int ipv4_find_option(struct net *net, struct sk_buff *skb,
 {
 	unsigned char optbuf[sizeof(struct ip_options) + 40];
 	struct ip_options *opt = (struct ip_options *)optbuf;
+	int nhoff = skb_network_offset(skb);
 	struct iphdr *iph, _iph;
 	bool found = false;
 	__be32 info;
 	int optlen;
 
-	iph = skb_header_pointer(skb, 0, sizeof(_iph), &_iph);
+	iph = skb_header_pointer(skb, nhoff, sizeof(_iph), &_iph);
 	if (!iph)
 		return -EBADMSG;
 
@@ -101,7 +102,7 @@ static int ipv4_find_option(struct net *net, struct sk_buff *skb,
 	/* Copy the options since __ip_options_compile() modifies
 	 * the options.
 	 */
-	if (skb_copy_bits(skb, sizeof(struct iphdr), opt->__data, optlen))
+	if (skb_copy_bits(skb, nhoff + sizeof(struct iphdr), opt->__data, optlen))
 		return -EBADMSG;
 	opt->optlen = optlen;
 
@@ -156,7 +157,7 @@ static void nft_exthdr_ipv4_eval(const struct nft_expr *expr,
 	} else if (err < 0) {
 		goto err;
 	}
-	offset += priv->offset;
+	offset += skb_network_offset(skb) + priv->offset;
 
 	if (nft_skb_copy_to_reg(pkt->skb, offset, dest, priv->len) < 0)
 		goto err;

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.34.1

