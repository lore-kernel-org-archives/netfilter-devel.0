Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438101;
	b=htOkSHgtrcvSgoFYU753cwxrOFoVINk+PQzd8WI5lRRUdMATENiffxUDzxvz63BVj+jW
	 cJyT5A0RFzsyW2MmFgVy9BBc0tm/8lku137JlxYFJ34CKy/QrlbA+TFW7uNJM0dhUbqIM
	 DfJVlmgfmCEHaR/Exq14LZCAGH5loVUp5nh/Sz/uXzcQ9Togd9QMzs8oHQfptoaE4eROg
	 SgKpi0hgSbSyrj0KkKCcIcOlvqbNJ7NUs1itLNmGq75dmM0QIJRqkJIlvaRLNGENR6+2G
	 oFDZbYjRjhQgd+03CwhLAp76DMBXOg1BtE0CT1LycUf5ddfDk8bT+C0fG3nEP1gA+ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438101;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=w56aUPVbWDU0Hfb573c074K2o3qpDmru8Rs399BJyD4=;
	b=cpdg2u+//+6TJHMQocigaNwIFfxx8vTb5jGND+ljA5W5/757DRsbeGRxsSFNduNE+mH4
	 oW8WuyETioQFd5TlRzgyj7f68koNMokNlYs7sAjc4VIc76G8FaMI/xu57ktlaLYk4aDrZ
	 J+VuJhWfJaXN2mZWA3NCbyhtr0vVR8H5McFuOuILqTEJZZByVYIC84aSdTAs/BrAD0PBa
	 TIP83DmEBEVIc2f4hx1BDjMzJI+t4fjl54i3yuS8b/12IjLrqIjhBD6prug88qngewdap
	 HeO5RhHMXd3iFf6EAti+DwilXElii2vbBD9q09gxIaoUPv0qhKS5pwkeid9EQ22fCPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Y9BI7LfO;
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C90BB606A31F
	for <netfilter-devel@vger.kernel.org>; Mon, 28 Dec 2026 06:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C90BB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Y9BI7LfO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=w56aU
	PVbWDU0Hfb573c074K2o3qpDmru8Rs399BJyD4=; b=Y9BI7LfOnjlfKnt5pSts1
	q9XpdsmCNs1LE2HEIN/uEcZzZr2GemOoRs4cyyUENGUiNiFCpP/Mz3gL8DEGftSy
	dSEEu/8LO6N8gBdbNeCm0mlEx7GbZaDZeUxpunRryKX/yLD6cXVRMP+VmcCvzI8O
	+WZ12R6F27NY9fBXzxUYJ8=
Received: from Mac-mini.lan (unknown [166.111.237.36])
	by web4 (Coremail) with UTF8SMTPA id ywQGZQDXqDzJ_DFriXhBAA--.28851S2;
	Mon, 28 Dec 2026 14:08:09 +0800 (CST)
From: Yizhou Zhao <zhaoyz24@mails.tsinghua.edu.cn>
To: pablo@netfilter.org,
	Florian Westphal <fw@strlen.de>
Cc: Yizhou Zhao <zhaoyz24@mails.tsinghua.edu.cn>,
	Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org
Subject: [PATCH nf] netfilter: ip6t_ipv6header: do not parse payload of non-first fragments
Date: Sun, 27 Dec 2026 22:08:01 -0800
Message-ID: <20261228060801.67128-1-zhaoyz24@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:ywQGZQDXqDzJ_DFriXhBAA--.28851S2
X-Coremail-Antispam: 1UD129KBjvJXoWxur4fKF1DXryfur47Cw4DArb_yoWrKr4rp3
	43W345Jr4DGF1Fvw47WF40v3yrAr4xJa1a9FyfK34Fka1Ygrn5AFWkKw12kFyUtFySgF1F
	vr1Yqas8CFs5A3DanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9l14x267AKxVWUJVW8JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j
	6r4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oV
	Cq3wAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXwAv7VC2z280aVAFwI0_Gr0_Cr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IE
	rcIFxwCY1x0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_GF1l42xK82IYc2Ij64vIr41l4I
	8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AK
	xVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcV
	AFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8I
	cIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r
	4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjfUbYLBUUUUU
X-CM-SenderInfo: 52kd05r2suqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAQYPAWsxjX+DPwAAsd

ipv6header_mt6() walks the extension header chain without looking at the
fragment offset.  In a fragment with a non-zero offset the bytes after the
Fragment header are data from the middle of the fragmentable part (RFC
8200, section 4.5).  If the Fragment header names an extension header
type, such as AH or Destination Options, the walk nevertheless parses
those bytes as that header, and then as whatever headers they appear to
announce.

Such a fragment reaches the match when nothing has defragmented it and the
rule has no "-p".  Its data then decides the result: headers which the
datagram does not have are reported as present, and if the next header to
be read would start less than 2 bytes before the end of the fragment, the
rule does not match at all, not even "frag" or the type named by the
Fragment header.  With AH in transport mode (hmac(sha256)) and a 1500-byte
MTU, for instance, a "--header auth --soft" rule matches neither the
second fragment of an all-zero 3000-byte UDP datagram nor the 1-byte last
fragment of a 2857-byte one, whatever it contains, so a filter relying on
the rule loses both datagrams.

End the walk at the type named by the Fragment header of a non-first
fragment, without reading or length-testing anything behind that header,
so that a last fragment with a single byte of data is treated like any
other.  The type is still reported, as is "frag", and "esp", "none" and
"prot" are derived from it as before, so the result is the one which such
a fragment already gives when its data happens not to look like a header.
par->fragoff is not a usable test here: ip6_tables sets it only for rules
with "-p", and nft_compat leaves it zero when the Fragment header names a
header such as AH, because ipv6_find_hdr() then returns -ENOENT.

The problem was reproduced on an unmodified mainline kernel of
2026-12-24 with ip6tables-nft and ip6tables-legacy; no kernel change or
error injection was needed.  With this patch applied, the same tests
show that the headers found in non-first fragments no longer depend on
the fragment data and that the AH datagrams above are delivered;
unfragmented packets and first fragments match as before.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Yizhou Zhao <zhaoyz24@mails.tsinghua.edu.cn>
---
This patch was assisted by Claude Code: Claude Sonnet 5.6.

 net/ipv6/netfilter/ip6t_ipv6header.c | 47 +++++++++++++++++++---------
 1 file changed, 32 insertions(+), 15 deletions(-)

diff --git a/net/ipv6/netfilter/ip6t_ipv6header.c b/net/ipv6/netfilter/ip6t_ipv6header.c
index c52ff929c93b..f7b66f255e0e 100644
--- a/net/ipv6/netfilter/ip6t_ipv6header.c
+++ b/net/ipv6/netfilter/ip6t_ipv6header.c
@@ -27,6 +27,7 @@ static bool
 ipv6header_mt6(const struct sk_buff *skb, struct xt_action_param *par)
 {
 	const struct ip6t_ipv6header_info *info = par->matchinfo;
+	bool nonfirst = false;
 	unsigned int temp;
 	int len;
 	u8 nexthdr;
@@ -53,7 +54,7 @@ ipv6header_mt6(const struct sk_buff *skb, struct xt_action_param *par)
 			break;
 		}
 		/* Is there enough space for the next ext header? */
-		if (len < (int)sizeof(struct ipv6_opt_hdr))
+		if (!nonfirst && len < (int)sizeof(struct ipv6_opt_hdr))
 			return false;
 		/* ESP -> evaluate */
 		if (nexthdr == NEXTHDR_ESP) {
@@ -61,20 +62,6 @@ ipv6header_mt6(const struct sk_buff *skb, struct xt_action_param *par)
 			break;
 		}
 
-		hp = skb_header_pointer(skb, ptr, sizeof(_hdr), &_hdr);
-		if (!hp) {
-			par->hotdrop = true;
-			return false;
-		}
-
-		/* Calculate the header length */
-		if (nexthdr == NEXTHDR_FRAGMENT)
-			hdrlen = 8;
-		else if (nexthdr == NEXTHDR_AUTH)
-			hdrlen = ipv6_authlen(hp);
-		else
-			hdrlen = ipv6_optlen(hp);
-
 		/* set the flag */
 		switch (nexthdr) {
 		case NEXTHDR_HOP:
@@ -96,6 +83,36 @@ ipv6header_mt6(const struct sk_buff *skb, struct xt_action_param *par)
 			return false;
 		}
 
+		/* A non-first fragment does not have the header which its
+		 * Fragment header names, only data from further into the
+		 * datagram: note the type, but read nothing of it.
+		 */
+		if (nonfirst)
+			break;
+
+		hp = skb_header_pointer(skb, ptr, sizeof(_hdr), &_hdr);
+		if (!hp) {
+			par->hotdrop = true;
+			return false;
+		}
+
+		/* Calculate the header length */
+		if (nexthdr == NEXTHDR_FRAGMENT) {
+			const __be16 *fp;
+			__be16 _frag_off;
+
+			fp = skb_header_pointer(skb,
+						ptr + offsetof(struct frag_hdr,
+							       frag_off),
+						sizeof(_frag_off), &_frag_off);
+			nonfirst = fp && (*fp & htons(IP6_OFFSET));
+			hdrlen = 8;
+		} else if (nexthdr == NEXTHDR_AUTH) {
+			hdrlen = ipv6_authlen(hp);
+		} else {
+			hdrlen = ipv6_optlen(hp);
+		}
+
 		nexthdr = hp->nexthdr;
 		len -= hdrlen;
 		ptr += hdrlen;

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.34.1

