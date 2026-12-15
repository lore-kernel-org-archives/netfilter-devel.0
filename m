Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353966;
	b=QudkgguTVjYhdlaA+OwS57CjMyXsw9NcIfnvyxU/x9KTZDLyQDjxeGvIbYAPz17Er8mf
	 h+MbeiEc0iIYEoH0gJA84K+y/K1hsA8XRHElL8ger5kt+ZNB2BT3eQNUkRRzHnSOrIpXq
	 uSU4gBuUL9C4vjZfVodQ8lF9j165k5VqH9CpvXkRikf71e4ENU/N3zFODgRKItg/sO++y
	 iAC55TxlxZQY3SVgZ/iErlCDHu/C32xHdFs3gmb+DqkoFnqFGxoUFNdZQxFSEjt/G06Gz
	 fX8nGScdB0dBY3QwPYvGbZTtEow3hnaXak6W87qMfMEKLC06v7+wepAedXs5zKBVzYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353966;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UINsTUin6ucgpNsOXAjM6Nwh5mGciRLQeEPHUrZVraA=;
	b=5QCmtRIDKU0irWnlYxn8glngGBPVnxoWylegYrDy5j6zMe6SdzMGAeCar7FkRMxLXzo4
	 AkuOGWwp50MINl5pe32hFLZ3+S6gRi4pZf3f598Ej6/72Fz51lGRHnQ2M/dv6GFhXc2zi
	 dy5WA3OnfV1+pWX+V71vIk0SeI+F+xVO0V3yRzwt7AcPPQwBnl3xnPu2ITmyPOJxpVaRF
	 gI29khhdpEwzhP5M9yWlnvApNsmKx6ldQH/ML8VyRlGHG9+LKASIANWg90HCcU6bwkDSE
	 wYiD9Jm1/XbAb38oAMwuR8APk8GEbtWbrwzOsMD6i6TSKq3UN0NWcrsihruQabBOj8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A96A606A31D
	for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 16:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A96A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 5E10E60844; Tue, 15 Dec 2026 17:59:24 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nf-next] netfilter: nft_payload: allow clearing DF bit
Date: Tue, 15 Dec 2026 17:59:19 +0100
Message-ID: <20261215165919.10554-1-fw@strlen.de>
X-Mailer: git-send-email 2.56.1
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

nft_payload allowed to corrupt ip headers after inet stack had validated
them, which did cause crashes later in stack.

Hence, this had to be locked down to only permit safe use cases, e.g.
stateless NAT.

Another safe use case is clearing DF bit to work around PMTU blackholes,
but that no longer worked.

Fixes: df07998dfd40 ("netfilter: nftables: restrict linklayer and network header writes")
Signed-off-by: Florian Westphal <fw@strlen.de>
---

 net/netfilter/nft_payload.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/net/netfilter/nft_payload.c b/net/netfilter/nft_payload.c
index 5b76af68b704..e6be5a5e8f11 100644
--- a/net/netfilter/nft_payload.c
+++ b/net/netfilter/nft_payload.c
@@ -16,13 +16,13 @@
 #include <net/netfilter/nf_tables_core.h>
 #include <net/netfilter/nf_tables.h>
 #include <net/netfilter/nf_tables_offload.h>
+#include <net/ip.h>
 /* For layer 4 checksum field offset. */
 #include <linux/tcp.h>
 #include <linux/udp.h>
 #include <net/gre.h>
 #include <linux/icmp.h>
 #include <linux/icmpv6.h>
-#include <linux/ip.h>
 #include <linux/ipv6.h>
 #include <net/sctp/checksum.h>
 
@@ -840,6 +840,7 @@ static bool nft_nh_write_ok_ip4(const struct nft_pktinfo *pkt,
 {
 	unsigned int offset = priv->offset + skb_network_offset(pkt->skb);
 	const u8 *new_octets = (const u8 *)src;
+	__be16 old_frag_off, new_frag_off;
 	u8 old_octet;
 
 	switch (priv->offset) {
@@ -855,6 +856,15 @@ static bool nft_nh_write_ok_ip4(const struct nft_pktinfo *pkt,
 		return priv->len == 1;
 	case offsetof(struct iphdr, id):
 		return priv->len == 2;
+	case offsetof(struct iphdr, frag_off):
+		if (priv->len != 2)
+			return false;
+
+		if (skb_copy_bits(pkt->skb, offset, &old_frag_off, sizeof(old_frag_off)))
+			return false;
+
+		new_frag_off = nft_reg_load_be16(src);
+		return (old_frag_off & htons(~IP_DF)) == new_frag_off;
 	case offsetof(struct iphdr, ttl):
 		if (priv->len == 1)
 			return true;
-- 
2.56.1

