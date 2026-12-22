Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942056;
	b=zrsPMRn07WaQkBfgKPa8Tll4IvpcohEojdk0LV6N0m3n2IpPHzWUN8lQ2elvae+6XV69
	 Dnc7ti5aGSuc1OO5abmtXvISiPBMAa9/ILXzGXNIzmcCZ70YZY/fQWTC2HFDIcKGuSNW0
	 nzhJFrNjUo3sOEPSB5UrlmJ8lbuiZWZgWfjsu+NjXf0jd9X7nPfB0Xpc0VPnnAjV+g19d
	 6UdSg8TJLkj95Fve9nuZmhWmI8bg4T/bXqdcpp9qksd9fP0RHPbu4YFAV8AwfLGrK5tEp
	 V5kdg9BRClVUEqE/guqc9BBf14SkqW+EVdf1QLO+BTgJI/0qGbdnEdt871O1hiiOX+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942056;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=NSLCY8WDs2ulaw7HvsNJ+8U5NrT4NWcBLSJ3iWpyIwg=;
	b=1Wdc1SrVdP226+CPd549rxNC/2ttyqq4fz8bTplhpQlp702IRCERDxE/aV0jU0USmL2F
	 PFoxBAum6gdB1C1/tIAr739N+xMj8ydTloCK+fFXBGinr2Dzu+qxMU3o3rkAR7cOPTUl7
	 JYji0G4Na87EKmynnAfzFsJnifbNGww7cvP6cjxhJocdTZ5F62itO741LEqgH2O6w0yUA
	 VefqDcgzfcWCtZ3jWWLkCxdJN9frv2aqr3A/TBxn76KVk8VazKfJTghKxEMEo+V7uwyVz
	 c5gTr7IT9KeP8lyt69mgd6W9Ut6CyK0cAapKmSpy0KqTsPDJOhs2xkRlRfYyCLiGP/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XzFtqfau;
	arc=none smtp.remote-ip=95.215.58.169
Received: from mta1.migadu.com (out-169.mta1.migadu.com [95.215.58.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE1BE606A31A
	for <netfilter-devel@vger.kernel.org>; Tue, 22 Dec 2026 12:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE1BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XzFtqfau
X-Envelope-To: netfilter-devel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=sLMnHpV993TioP3uUwpgUrj9frg/Qf6mR7NylGq6QA4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797942054; v=1; x=1798546854;
 b=XzFtqfauZCs7zz2r/XhG2sachrgef8IVBb3Fn3+Nnmy/HDoHYIfS268KeVkMDXh2pEjX3gM/
 UgDbHR9sxeuqrelqyA7glDQwAPEmdKjG5qutTaNGjLnp2efbK+0mr+ke9Ho8uQNn1o0B2i8OCRb
 Xvem+ppdqyBIumsdQldPIgP0=
X-Envelope-To: netfilter-devel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2dd21250c36a25d2;
	Tue, 22 Dec 2026 12:20:43 +0000
X-Mizu-Trace-ID: 2dd21250c36a25d2
X-Migadu-Flow: FLOW_OUT
From: Jiayuan Chen <jiayuan.chen@linux.dev>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf] netfilter: nft_exthdr: fix reading past the end of an IPv4 option
Date: Tue, 22 Dec 2026 20:20:03 +0800
Message-ID: <20261222122003.85994-1-jiayuan.chen@linux.dev>
X-Mailer: git-send-email 2.43.0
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

An IPv4 RR option looks like this:

   0      1        2         3..6     7..10
  +------+--------+---------+--------+--------+
  | type | length | pointer | addr1  | addr2  | ...
  +------+--------+---------+--------+--------+

"ip option rr addr 10.0.0.1 drop" is expected to compare addr1 with
10.0.0.1. nft_exthdr_ipv4_eval() gets the start of the option from
ipv4_find_option(), adds priv->offset (3) and copies priv->len (4)
bytes from the skb.

However, an RR option with no address at all, e.g. "07 03 04", is
valid and __ip_options_compile() accepts it. In this case the 4 bytes
are copied from whatever follows the option, so the rule is matched
against bytes that do not belong to the RR option.

All the options handled here carry their length in the second byte.
Check priv->offset + priv->len against it before the copy, like
nft_exthdr_tcp_eval() already does.

Found by an LLM while reviewing an internal commit that uses
"ip option".

Fixes: dbb5281a1f84 ("netfilter: nf_tables: add support for matching IPv4 options")
Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
---
 net/netfilter/nft_exthdr.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/netfilter/nft_exthdr.c b/net/netfilter/nft_exthdr.c
index 861bab93f435..a2f85a75b489 100644
--- a/net/netfilter/nft_exthdr.c
+++ b/net/netfilter/nft_exthdr.c
@@ -144,6 +144,7 @@ static void nft_exthdr_ipv4_eval(const struct nft_expr *expr,
 	u32 *dest = &regs->data[priv->dreg];
 	struct sk_buff *skb = pkt->skb;
 	unsigned int offset;
+	u8 optlen;
 	int err;
 
 	if (skb->protocol != htons(ETH_P_IP))
@@ -156,6 +157,11 @@ static void nft_exthdr_ipv4_eval(const struct nft_expr *expr,
 	} else if (err < 0) {
 		goto err;
 	}
+
+	if (skb_copy_bits(skb, offset + 1, &optlen, sizeof(optlen)) < 0 ||
+	    priv->offset + priv->len > optlen)
+		goto err;
+
 	offset += priv->offset;
 
 	if (nft_skb_copy_to_reg(pkt->skb, offset, dest, priv->len) < 0)
-- 
2.43.0

