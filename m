Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439509;
	b=bRwTI9jVSah6hbHzmEoV6zrXdfhmeYxlal78dthKy90frzdt2m6pcqE9MhuKSOI08+TC
	 NyKhLCTKIvc4v2lQE0JaT5hYCjD6uw57vmwTIB3Ju/F+mgttXqZc02Une4XoHU2maeUG7
	 mmwnA+slSIJ+cfNalvPBLLx9ZQg+2KfdPxT7ZRXYeW/BJjDykb6degl9sTD3b7YDzSetO
	 wYOpxIC4/499dHsDRARUcDuUp2yDgjQxFfUtzaKpeuplJsz+NDe76K8RXiYaGfwlyNQU8
	 feMtS3RKn9/xl07N6wAsF5ooU1Am6BgXJgZbmNmhFoF4HVeYWibaFOCwckPJysdvS6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439509;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=/CR2EpCxy2fis5LWSSlJjfvFnh1c/4dnDqJBW8bHKPM=;
	b=kibx4Q02NiZxYi9hv5yYjLoSy32meZWxGJAMIVYshdvBdx+5QO2dmrFrF8wOMpQNlOeQ
	 ZfgVqvvOzEBr0FeG7diAxMhqWbR4vD2yJINRShWeUXi980+lu9S5dUcGVhCJXIVxZyJ0B
	 krC9EgapD16FaNmF67y1SvWDkAj6ZHNETjty52PoKW4Tcbwfom/OhkPGD9X8YkCi927B2
	 9MullClpDOo66EJR0K2+yI38I7585fqJP97tvlux3alH/wLZ+o8jos4VOIxVifxwf6sz1
	 XHUarcBYn4SUjqp+EHLnKMgsvNDAKoTFarLXOnDGs3+KECzTVseQlZCSz5JY3LZP0Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=mOze0y4o;
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9E435606A68B
	for <netfilter-devel@vger.kernel.org>; Mon, 28 Dec 2026 06:31:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E435606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=mOze0y4o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=/CR2E
	pCxy2fis5LWSSlJjfvFnh1c/4dnDqJBW8bHKPM=; b=mOze0y4ob69JB9S8vw2JG
	fuzZpQg8zCk0zIkyDOiIEiC0XKzWhpffe94lBkNJ+NkyLkJwqVxZG6co5dbdLrgj
	9qsobDSLYppD4kJE11PIKvDwY6tXdqDloUNVYQoFDozr0LPaSEf0BVWv0y4cMzX8
	ySUE3SoZcl/Gqgb9Q5BHrE=
Received: from Mac-mini.lan (unknown [166.111.237.36])
	by web2 (Coremail) with UTF8SMTPA id yQQGZQAHYrdGAjJrJ_soAA--.17418S2;
	Mon, 28 Dec 2026 14:31:34 +0800 (CST)
From: Yizhou Zhao <zhaoyz24@mails.tsinghua.edu.cn>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Yizhou Zhao <zhaoyz24@mails.tsinghua.edu.cn>,
	Phil Sutter <phil@nwl.cc>,
	Michael Zhou <mzhou@cse.unsw.edu.au>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org
Subject: [PATCH nf] netfilter: ip6t_NPT: find the ICMPv6 header behind extension headers
Date: Sun, 27 Dec 2026 22:31:19 -0800
Message-ID: <20261228063124.69094-1-zhaoyz24@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:yQQGZQAHYrdGAjJrJ_soAA--.17418S2
X-Coremail-Antispam: 1UD129KBjvJXoWxCFW5GFWxAw1xWrykXry8Grg_yoW5ZFyxpr
	ySkan5tr4kGFyYyrsFgr48A3yrCFs5ta17WryxK3sYy3Z8Wr95Ka4xKry2gFy5tr93Gw4Y
	qFyqqFZ8AF1kAaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9G14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4U
	JVWxJr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gc
	CE3s1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xv
	F2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r4j6F
	4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I
	648v4I1lc7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r47MxAIw28IcxkI7VAKI48JMx
	C20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAF
	wI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20x
	vE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v2
	0xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxV
	W8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7VUUq2NJUUUUU==
X-CM-SenderInfo: 52kd05r2suqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAQMPAWsxjX+DkwABs1

SNPT and DNPT translate the packet quoted in an ICMPv6 error only if the
Next Header field of the IPv6 header is ICMPv6, and look for that packet
at the transport header plus eight bytes.  Extension headers may precede
ICMPv6 (RFC 4443, section 2.1).  With a Hop-by-Hop or Destination Options
header there, only the outer address is translated.  The receiving host
then cannot match the error to its socket: a connected UDP socket gets
neither ECONNREFUSED nor EMSGSIZE, a TCP connect() is not refused, and
TCP does not lower the path MTU on a Packet Too Big.  In the SNPT
direction the quoted internal address also reaches the outside host.
Such headers are uncommon on errors, but no crafted packet is needed: an
IOAM6 inline route adds a Hop-by-Hop header to a Port Unreachable sent by
the kernel.

For IPV6_HDRINCL raw output the transport header does not point to the
ICMPv6 header, so errors sent that way are missed even without extension
headers.

Walk the extension headers with ipv6_skip_exthdr(), as nf_nat_ipv6_fn()
does, and use the offset it returns.  It stops at a non-first Fragment
header, so later fragments are still left alone.  First and atomic
fragments are now translated too; the mapping is checksum neutral, so the
ICMPv6 checksum stays valid.

The bug was confirmed on an unmodified mainline kernel (a79543c10b20)
with three network namespaces (host, NPT router, peer), without error
injection.  In the same setup with the patch applied, the quoted address
is translated and the sockets see the errors in both directions, while
errors without extension headers behave as before.  No kernel selftest
covers these targets.

Fixes: d5608a0578a0 ("netfilter: ip6t_NPT: rewrite addresses in ICMPv6 original packet")
Cc: stable@vger.kernel.org
Signed-off-by: Yizhou Zhao <zhaoyz24@mails.tsinghua.edu.cn>
---
This patch was assisted by Claude Code: Claude Sonnet 5.6.

 net/ipv6/netfilter/ip6t_NPT.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/net/ipv6/netfilter/ip6t_NPT.c b/net/ipv6/netfilter/ip6t_NPT.c
index 787c74aa85e3..df1efbe294ae 100644
--- a/net/ipv6/netfilter/ip6t_NPT.c
+++ b/net/ipv6/netfilter/ip6t_NPT.c
@@ -80,14 +80,21 @@ static bool ip6t_npt_map_pfx(const struct ip6t_npt_tginfo *npt,
 static struct ipv6hdr *icmpv6_bounced_ipv6hdr(struct sk_buff *skb,
 					      struct ipv6hdr *_bounced_hdr)
 {
-	if (ipv6_hdr(skb)->nexthdr != IPPROTO_ICMPV6)
+	u8 nexthdr = ipv6_hdr(skb)->nexthdr;
+	struct icmp6hdr _icmp6h, *icmp6h;
+	__be16 frag_off;
+	int hdrlen;
+
+	hdrlen = ipv6_skip_exthdr(skb, sizeof(struct ipv6hdr),
+				  &nexthdr, &frag_off);
+	if (hdrlen < 0 || nexthdr != IPPROTO_ICMPV6)
 		return NULL;
 
-	if (!icmpv6_is_err(icmp6_hdr(skb)->icmp6_type))
+	icmp6h = skb_header_pointer(skb, hdrlen, sizeof(_icmp6h), &_icmp6h);
+	if (!icmp6h || !icmpv6_is_err(icmp6h->icmp6_type))
 		return NULL;
 
-	return skb_header_pointer(skb,
-				  skb_transport_offset(skb) + sizeof(struct icmp6hdr),
+	return skb_header_pointer(skb, hdrlen + sizeof(_icmp6h),
 				  sizeof(struct ipv6hdr),
 				  _bounced_hdr);
 }

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.34.1

