Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421729;
	b=fBjF5vUIovYTUSAklj4HPHYGxML507Z+oWyi7c8pBGpppNj4Gw4WWsdcsxNxb9RzPjm5
	 6E0k7vYKRig8Kx2JxAd0kziqb2SxUiRWXkyePlUAOyXABn2D7T+XLZI617MuU2YqqJv2/
	 Z0H6KCiHHZc9+Fk5MVHmICeFkeCftpwfDJy1qOg5Pj0UjVu9J7snf3BSgzGS2VML/3dYW
	 kfxevd6zb73dEWLGVJ1sfM9/N6Q8cd+3qVcHMMchphsyM9SEDllhNEzKDg473Tt1Jw6Ea
	 lzj/GnR5LkNPM9ihACLQMGN9X+7e4M7yEHHbnbYfTRAsZ+xkkrJdMo32EuGekBDduSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421729;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=KacmAAGCqFZbBmX3uoEscHJPeG4X/EFIrZJxw4i1GVM=;
	b=w56R9sTDLeAErinm3Q1OA4/HBMnZRG/Grex9axFMXy7+FoWZ8m/RhjoYwQ4V9ocBXrfX
	 03E8s1szuXCwVS0NTMNeTpYCDyuaQwe7ysNHAAAoL0tsWk9pFoASz6yYD5EQF3h40Qaz6
	 1WzDlvtZ9Q5kTZqryo/aLEjTaCDokQ31HbKChPG3jWC+94/uhmFkjJcUndnOSg/Q7vmIb
	 8AFuJ1Mrdj+OFu2x3K855WkkZQEN9DdoaTZlwczfir2IzHhMaAMUTCmzbIU/VUK6/qNej
	 9gIbI7caQWowDcg6GV1F1tJi8Z8tvssS25oR65T0N14FwOYTnTZUxwideooa+ks9qFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=FD8wFdYe;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52CC9606A329
	for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 11:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52CC9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=FD8wFdYe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797421722;
	bh=KacmAAGCqFZbBmX3uoEscHJPeG4X/EFIrZJxw4i1GVM=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=FD8wFdYeUw65ZejalKkTuqmeB/XmZc6XiGVRuSNBKTUX3gEN4T72bjJQvxO8dJt6S
	 APWCFInq4gEtOl/m/epUyyTso1R6CJHjYkVSn0scSJExSZ5dudiB/07ocRimx/91+l
	 PHZqECfXKNLY+oO0bTc46XovZbbO343wTu0qZELJmZP7Q7xHlmTXSq8Jl1wGGG/7XK
	 9f6MIMBnby6DFDLoJwDNH6knW+baI8jD0RPbaJAMzJJpnGGGpeiTtxa5dV7dSlNwSW
	 ZkIrUupNMLmDd6gV3diCIYdzxOcMw4EUU/7sIAs+8tkdTTSFUG4EZSnraYjRP/SOkz
	 yQZw8FeshkCAg==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 12AF16005D
	for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 12:48:42 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH net 1/2] netfilter: ipv6: stop the conntrack fragment search at AH
Date: Wed, 16 Dec 2026 12:48:26 +0100
Message-ID: <20261216114830.3256632-3-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216114830.3256632-1-pablo@netfilter.org>
References: <20261216114830.3256632-1-pablo@netfilter.org>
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

From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>

find_prev_fhdr() looks beyond an IPv6 Authentication Header (AH) for a
Fragment header. Reassembly there can change data covered by AH before
IPv6 input processes AH.

Stop the search at AH. Conntrack still reassembles fragments when the
Fragment header precedes AH.

[ Replace ipv6_ext_hdr() by explicit checks for HOP, ROUTING and DEST,
  and remove redundant existing checks. --pablo ]

Fixes: 6aafeef03b9d ("netfilter: push reasm skb through instead of original frag skbs")
Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
 net/ipv6/netfilter/nf_conntrack_reasm.c | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/net/ipv6/netfilter/nf_conntrack_reasm.c b/net/ipv6/netfilter/nf_conntrack_reasm.c
index e8830a5d6bb8..5910596727d1 100644
--- a/net/ipv6/netfilter/nf_conntrack_reasm.c
+++ b/net/ipv6/netfilter/nf_conntrack_reasm.c
@@ -417,13 +417,11 @@ find_prev_fhdr(struct sk_buff *skb, u8 *prevhdrp, int *prevhoff, int *fhoff)
 		struct ipv6_opt_hdr hdr;
 		int hdrlen;
 
-		if (!ipv6_ext_hdr(nexthdr)) {
+		if (nexthdr != NEXTHDR_HOP &&
+		    nexthdr != NEXTHDR_ROUTING &&
+		    nexthdr != NEXTHDR_DEST)
 			return -1;
-		}
-		if (nexthdr == NEXTHDR_NONE) {
-			pr_debug("next header is none\n");
-			return -1;
-		}
+
 		if (unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT))
 			return -1;
 
@@ -433,11 +431,8 @@ find_prev_fhdr(struct sk_buff *skb, u8 *prevhdrp, int *prevhoff, int *fhoff)
 		}
 		if (skb_copy_bits(skb, start, &hdr, sizeof(hdr)))
 			return -1;
-		if (nexthdr == NEXTHDR_AUTH)
-			hdrlen = ipv6_authlen(&hdr);
-		else
-			hdrlen = ipv6_optlen(&hdr);
 
+		hdrlen = ipv6_optlen(&hdr);
 		prevhdr = nexthdr;
 		prev_nhoff = start;
 
-- 
2.47.3

