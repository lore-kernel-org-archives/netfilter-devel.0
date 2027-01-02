Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798864652;
	b=bHCwBllUoQQqw8EgxqLqA18XLday6sHhM2BUq/bs+xtCW6At0IdSuZgdR2LMzeFuB7mt
	 OTKqtYUu0lCG9/AFme8eL7iskstByy6K8BuxBJufWMcnRK6WMv9sf0aEtbVwwllg1jjpe
	 66fEQ0kW7rdQ4xTrz+HkPEbzxOIWmEAotcOckLavfAiMjdX3OYujkR1GNj+49Z4gUkcdr
	 2YE4e5/uTKwrrCgHLpznrF9EvRaJRNtQhOSMzRO7zg6aQT+gL45ce3uShjSoqnzCut59A
	 jzbSme7RGndIvjQrEGfTa5Of/1zrUFkDW5+K14xfn87JBCtm/hiSLa13IVZlJABrWLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798864652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5VtNUKzv1KdBIlNyqcMpl/tFD8DqEiddaTie42pf/3Y=;
	b=VEOwjF0U4n1c+PUtW3bW/5VrjjOGfiZ/rihRlxYr7X+hdS1u81HML8Al/yhy5bRSL1lE
	 s+NOBaqc1G8J1Ti1jfxbA63MLOiFldYIUD1Xl4XKb8ncUqod7Y7lfDSk0OCbDI2Me4Gkv
	 /Lo+sqtmWs87O3wlM9hNz55adMSXcwp9VyWUGRDP3yefSpd/napLp4cP5z0zC0sYVXMOk
	 Pnqk8OxVliAJ+e8vnc9HYZb6twnzT/TdDFxLfbhrpn3pheocw7gz6MYrwuxgKCnAdNw0l
	 hFoFTfgOEXXW7oZ2mEATu+fnlAzdh3r9gGWzjm+uE9j2uNiPRFNNxZ3DcTFzXydHfJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJ0yTNuC;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 544A3606A683
	for <netfilter-devel@vger.kernel.org>; Sat,  2 Jan 2027 04:37:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 544A3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJ0yTNuC
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a2a394335so12205250eec.1
        for <netfilter-devel@vger.kernel.org>; Fri, 01 Jan 2027 20:37:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798864651; x=1799469451; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5VtNUKzv1KdBIlNyqcMpl/tFD8DqEiddaTie42pf/3Y=;
        b=CJ0yTNuCpFOEEY8ND+Igagq7Lwr5aBYx1uLwQat7YJcMuLMX+vTITKIBQajb1JNAbl
         q3F48DlP48+7DrmaFi9LB5WsJLLXVGVXy/hQoJTxvpnMzRg5MrTscXwZdMA1xqb1biC3
         sgi0GpTBNz1VU5Qv1Cjm2hTmGiWjomL8M2Q+J+WtCGRkI3RcN1DBmDTGnoPq3u+gi47Q
         aPqqBJjfgN0sbqXCsyRFyMNJ/7d9+inT1xeAEhSfYyCHQaMS8Ce/IFMmDR9kIXHXtns0
         K++QGSzAyJYBTkyoNAd0iKS3z/nGcjmZNe3LzCMylCqsz7Ia9l5357yN716ZUix/eY4f
         iJJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798864651; x=1799469451;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5VtNUKzv1KdBIlNyqcMpl/tFD8DqEiddaTie42pf/3Y=;
        b=GXHWb2bjYmRFtJt0G9fJo+ZNketiGI8YncSQgPwImu31xh77GDKq7TFSqzWfDDPNtc
         GUoIoiaRJ5GJKTPoHkC4sNlqRcWdoZ2hwoY93it7ZFymwSk8wwcH2Rc2tOIgq/VhLWq5
         WR/GLDLiOV2EK3lJmufZZ9BCWO6A+OjsdeM5KBGIemsWMTEQbgETxw8y1JMM1zyEy2lY
         6e2zJoZm3ZRVBjLTsxi58FQ9sT9DjzpkHNsKKq7Wlu+mGgadUeehk/8QiZsmKywaaGVR
         lI2kj8RnNj515sQgZ0iwczae8AE4ASiB90YbzbPJmp1sNwVvvRJzRpPkzroti5OTA3XZ
         LvhA==
X-Forwarded-Encrypted: i=1; AL+hErGUJPxhsecuvMyjlES2xFbnuvaaSzdK0648kvksvvi7ZpHUyZjC50pZdxnjsf8kSVPVJPtdTlGQUYKtLa8MRhQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9qFdXEBqFIpeJQSWQloqmQdvCfFz+u/edjPwvRVPsJVs1qT37
	bvQgLYi3gTzvnbLfNOiWhq6LF081uI+KOTx/NUBAxf6S+VXm9JchGdU6
X-Gm-Gg: AZFdTZeJXHL+1SrFfgISj1+pW2ILkHvHkmJ5+KkzZQJLRDOUgj8QVfkoVyVg3qTSduH
	NxEJfUmXiCfQkYYdDxhSS/BYP2uaZO2odWomHV5i/xpo/FTPnwS4XhGjsKLXzZVmWjOZqDAJxiv
	GsoSl/W/b9rMWjjNTm2qvZMzia9bJeSvF+l5a3zKG3Ez5/jsPZVg9WkLLt397htdLWeyElCd/K8
	KHPeGKVoR649Fc4EgSugulkJU3xZTRTdn2a5dNEcYGAOUbt7yTucJiog+O/yczoqWjEb4nYqGE4
	zz1aNOdHY/MPd3OSkMBUg0xHWmN/O4x2aPC7k7xM/o8i1XHz7bQDRy9YpHxOBw0E5tzp96a8rnF
	tq/7dJhARS+2+aCdluqhlBsm3xrrFm/uVCbe3MUhvlzif8VxZpC+KsFXyPiuPJzxryU61BVBpAL
	9O4vsN7uRMEpj2E3WFF8npcRLMLFXMxce/TRyb0n0tMTlTHsOgELtucZ2/pcpxWNDMcMckktrjE
	vc0C+Sr3uK1vkEuXBpf0OGodQVnVCRtYjecZWyChcdi27Ujjn9QWkmEqed84yOOphoRrLKfj6vw
	xX8Do/7EmvB9giatOGhknVN1ZPhcn4uT4hfn+rkNXgHgMrMU4RzzSyEmbVNVX5MFQUcTQTfStaF
	KUZ8ClBkKvMX3/Ot3Ip8p2ISBtf4=
X-Received: by 2002:a05:7300:8c2a:b0:38a:7bc2:f802 with SMTP id 5a478bee46e88-38b182e1c50mr45725756eec.21.1798864651301;
        Fri, 01 Jan 2027 20:37:31 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm121833239c88.6.2027.01.01.20.37.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 20:37:30 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>,
	guigom@riseup.net,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org
Subject: [PATCH nf] netfilter: nft_reject_netdev: require Ethernet MAC header before eth_hdr()
Date: Sat,  2 Jan 2027 12:37:20 +0800
Message-Id: <20270102043720.64844-1-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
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

Injecting four IPv6 UDP packets into an IFF_TUN|IFF_NO_PI tun device
(ARPHRD_NONE) with a netdev ingress reject rule caused four spurious
ICMPv6 destination-unreachable replies to be transmitted.  The original
packets were already dropped with NF_DROP; the bug is that replies were
generated from network-layer header bytes.

nft_reject_netdev_eval() reads h_dest and h_proto via eth_hdr(pkt->skb)
without checking for an Ethernet header, and nft_reject_queue_xmit()
passes h_source and h_dest from eth_hdr(oldskb) to dev_hard_header().
For an IFF_TUN|IFF_NO_PI device without IFF_VNET_HDR, tun_get_user()
resets mac_header at the start of the IP header, so eth_hdr() aliases
network-layer bytes as Ethernet addresses and EtherType (0x86dd at IPv6
header offsets 12-13, source-address bytes 4-5, matches ETH_P_IPV6).
If the MAC header is unset or shorter than ETH_HLEN before skb->data,
reading fields through eth_hdr(skb) could also access bytes outside a
valid Ethernet header.

Require skb->dev to be ARPHRD_ETHER or ARPHRD_LOOPBACK (preserving
Ethernet-framed loopback traffic), skb_mac_header_was_set(skb), and at
least ETH_HLEN bytes between skb_mac_header(skb) and skb->data before
calling eth_hdr().  Otherwise skip reply generation and keep NF_DROP.

Found by code audit.  Reproduced in QEMU (x86_64, KASAN enabled)
without kernel modifications or fault injection.  In each of three
runs, four IPv6 UDP packets on tun0 elicited four ICMPv6
destination-unreachable replies before the fix and none were observed
afterward.  In separate IPv4 UDP tests, an AF_PACKET socket captured
1 ICMP packet on veth1 and 2 on lo in each of three runs, both before
and after the fix.  No KASAN reports occurred.  Built
net/netfilter/nft_reject_netdev.o with W=1 under allmodconfig (=m) and
allyesconfig (=y) using GCC 15.2.0 and Clang 21.1.8 (CC=clang) with
zero warnings.  Full-tree builds, nftables kselftests, TCP reset reject
paths, and unset/short/reversed mac_header runtime cases were not run.

Fixes: 6bbb9ad36c93 ("netfilter: nft_reject: add reject verdict support for netdev")
Cc: stable@vger.kernel.org
Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
 net/netfilter/nft_reject_netdev.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/net/netfilter/nft_reject_netdev.c b/net/netfilter/nft_reject_netdev.c
index b53e81e4c..25dc8a044 100644
--- a/net/netfilter/nft_reject_netdev.c
+++ b/net/netfilter/nft_reject_netdev.c
@@ -5,6 +5,7 @@
  */
 
 #include <linux/etherdevice.h>
+#include <linux/if_arp.h>
 #include <linux/kernel.h>
 #include <linux/init.h>
 #include <linux/module.h>
@@ -85,9 +86,21 @@ static void nft_reject_netdev_eval(const struct nft_expr *expr,
 				   struct nft_regs *regs,
 				   const struct nft_pktinfo *pkt)
 {
-	struct ethhdr *eth = eth_hdr(pkt->skb);
 	struct nft_reject *priv = nft_expr_priv(expr);
-	const unsigned char *dest = eth->h_dest;
+	struct sk_buff *skb = pkt->skb;
+	const unsigned char *dest;
+	struct ethhdr *eth;
+
+	if (!skb->dev ||
+	    (skb->dev->type != ARPHRD_ETHER &&
+	     skb->dev->type != ARPHRD_LOOPBACK) ||
+	    !skb_mac_header_was_set(skb) ||
+	    skb_mac_header(skb) >= skb->data ||
+	    skb->data - skb_mac_header(skb) < ETH_HLEN)
+		goto out;
+
+	eth = eth_hdr(skb);
+	dest = eth->h_dest;
 
 	if (is_broadcast_ether_addr(dest) ||
 	    is_multicast_ether_addr(dest))
-- 
2.53.0

