Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721622;
	b=xvEoW4ZPXdljoZAdQnmgmJFD6Fd6d0O9bFvS/ubNwMy33JP69AvwAIL2v0QOC0EBnQoL
	 wXZRDjijKr99YtsajevHtH9APbQ2odCZ6dnpczoBAkTmiWQHwnODr63ViD0Rv7f/sIl1P
	 5TEWq7fwaiWq6gSsnB6qlLH+Zcv4G07fRSBOByuZpXfVDHDXHf8mqtEx3vJsIuREqyIvk
	 i7sI8fV1ef0QvUt5p8cF/wnPQLRIYJi+TSlxNukqDV5diIVYwenAdA/pYWs0crLCUAGI3
	 fuqjm/jKB3iEwILT8yS32Z7zs72t1H8yW6ZgkpHyhuNvgu57DFyU+7wPPERwVCJg2Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721622;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bayci9El6WGsoiU+mKqUtUVhpMldHJ8RdDZlfC9T6MI=;
	b=wV6mDaT29daxK3U6Px8W9Ly/rQWK4YdWs+b9jYi32Owxb+beJD5ANFrmVdZNfSZFCVnG
	 d2D8pewOT+LNmeBbrTthtTdhJ7RCMTnkuiWS6GaNZV+1BoMfQuNUWQMmHlSBJzXG75YEC
	 qqANCia1exqQ5IRpgRFM8uMHtsJPiWtjFCHLjvlaWxr6hSRIecixEbJSPt1IQ4FXoz0NX
	 L4dFaF4MTFn8Utjbk3dqMGEhHoeI7DXvGQy//LRdvINwAclfXYB3Q7qj/6Xx2citX/O4A
	 nOm393qs6+cD57rgXcALwq6eFyy4WoYg8jnb4Ce41w1zs2tbxVvszStABj2idcqXHtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31439606A32D
	for <netfilter-devel@vger.kernel.org>; Tue,  8 Dec 2026 09:20:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31439606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 57B326008A; Tue, 08 Dec 2026 10:20:20 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nf-next 1/2] netfilter: nat: fix payload offsets when network header is not at skb->data
Date: Tue,  8 Dec 2026 10:20:08 +0100
Message-ID: <20261208092009.27088-2-fw@strlen.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208092009.27088-1-fw@strlen.de>
References: <20261208092009.27088-1-fw@strlen.de>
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

protoff and dataoff passed to conntrack helpers are relative to skb->data
and include the network header offset (skb_network_offset()).  This offset
can be non-zero in the bridge conntrack hooks.  For inet case, this
is always 0 which is likely why this was never noticed before.
This is an LLM finding, no actual bug report exists.

mangle_contents() and the h323 NAT helper compute pointers relative to
skb_network_header() and ip_hdrlen(), so they count/omit the offset:
mangle_contents() would operate on data at the wrong location and compute
a wrong memmove() length.

Use skb->data together with protoff/dataoff, like all other users.  No
change when the network header is at skb->data.

LLM finding, no bug report exists.

Fixes: 3c171f496ef5 ("netfilter: bridge: add connection tracking system")
Signed-off-by: Florian Westphal <fw@strlen.de>
---
 net/ipv4/netfilter/nf_nat_h323.c | 6 +++---
 net/netfilter/nf_nat_helper.c    | 4 ++--
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/net/ipv4/netfilter/nf_nat_h323.c b/net/ipv4/netfilter/nf_nat_h323.c
index 6bcd6734769b..58d366c1f634 100644
--- a/net/ipv4/netfilter/nf_nat_h323.c
+++ b/net/ipv4/netfilter/nf_nat_h323.c
@@ -46,11 +46,11 @@ static int set_addr(struct sk_buff *skb, unsigned int protoff,
 		}
 
 		/* Relocate data pointer */
-		th = skb_header_pointer(skb, ip_hdrlen(skb),
+		th = skb_header_pointer(skb, protoff,
 					sizeof(_tcph), &_tcph);
 		if (th == NULL)
 			return -1;
-		*data = skb->data + ip_hdrlen(skb) + th->doff * 4 + dataoff;
+		*data = skb->data + protoff + th->doff * 4 + dataoff;
 	} else {
 		if (!nf_nat_mangle_udp_packet(skb, ct, ctinfo,
 					      protoff, addroff, sizeof(buf),
@@ -61,7 +61,7 @@ static int set_addr(struct sk_buff *skb, unsigned int protoff,
 		/* nf_nat_mangle_udp_packet uses skb_ensure_writable() to copy
 		 * or pull everything in a linear buffer, so we can safely
 		 * use the skb pointers now */
-		*data = skb->data + ip_hdrlen(skb) + sizeof(struct udphdr);
+		*data = skb->data + protoff + sizeof(struct udphdr);
 	}
 
 	return 0;
diff --git a/net/netfilter/nf_nat_helper.c b/net/netfilter/nf_nat_helper.c
index 3853f41db499..c6f275672713 100644
--- a/net/netfilter/nf_nat_helper.c
+++ b/net/netfilter/nf_nat_helper.c
@@ -32,12 +32,12 @@ static void mangle_contents(struct sk_buff *skb,
 	unsigned char *data;
 
 	SKB_LINEAR_ASSERT(skb);
-	data = skb_network_header(skb) + dataoff;
+	data = skb->data + dataoff;
 
 	/* move post-replacement */
 	memmove(data + match_offset + rep_len,
 		data + match_offset + match_len,
-		skb_tail_pointer(skb) - (skb_network_header(skb) + dataoff +
+		skb_tail_pointer(skb) - (skb->data + dataoff +
 			     match_offset + match_len));
 
 	/* insert data from buffer */
-- 
2.56.1

