Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426112;
	b=r30Ki1Ni9t+jmq/AR0EbQ7cqFh5NZGdcL4tbRW/jMgtrzPJMAGDHP4UasxUJBv238Lu7
	 36d4OZ0dk9l6yX3lVtraxzBXfK0hl9+QDB2aYP4WbatmM2iukTwn5rpr93f2WlusHY5mP
	 oIaH83kMRycDGbPVPVZPpBuBPSQKM2y2Msh5Nv/EDYsoUd0p09E4XiZMKk8qF9QVc8CsW
	 KcIk15tl1S+e17zQ9dM6gGjyfiFB1V1c2vgTeb07nONXMy4bO218AmJjyoh/JgZRM/wkv
	 oDiGgAiSdAsbjS7H4aSVj6jHlv1Xy/8vAG8CDsrNs7VTiYfx0NQpJCna4s+6mynmeoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426112;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8SqzEJZXTHaQdULpYgTjrlDkvDiYBlLLif7KzXI+3WM=;
	b=EQE3MclkEJM3O/JIV5fSoxI083MDQqOEPyIWmtsCZbd7UhhDlqKjrmkqIgC0S4+afo7t
	 Knk8j9+9HcoDBnApClgZSuJIUY/dKND5KqrvFk3jePoQ3heOG8rhe2n9MLDqoPicnwPSw
	 j+aRrcEvuo94MGSUWCDYgK6xyM5a9m80gujX4OqQRm7rqh3nfnYI9c7CpFzYGhjJQvOsM
	 6Zn7GwQKv9kq4t68SSobPv7XrLWC3uwFcGjYZQqyfJ4AA7qYA/eIaR0qm41FqbbScE02p
	 efJq/uVl7Phl+YEqTaIGLwy8innuuNWUUPJBWfprHPzwY1ehtclFhSimqXgRRP/NEgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=jVXg5cW6;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C65E760A2600;
	Mon, 28 Dec 2026 02:48:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C65E760A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=jVXg5cW6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=jVXg5cW6Mn60i3RHfk7f3b14oqsIDAx04kZaRG9c9S/SyeGk4N4bH1dvIVPLuqRQ7bOZI4R2am+hN
	 6Ob9dDidO4pgxXmBRKzRPK5zRtt2omgLbTN4twlcl+ufYZHv81mF60tjVwiUHs76RxreCuYB+3He1K
	 uNy/IcLj8wfAUk9M=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app03-12003 (RichMail) with SMTP id 2ee36b31cdf8b45-402a7;
	Mon, 28 Dec 2026 10:48:24 +0800 (CST)
X-RM-TRANSID:2ee36b31cdf8b45-402a7
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr03-12003 (RichMail) with SMTP id 2ee36b31cdd8760-32226;
	Mon, 28 Dec 2026 10:48:24 +0800 (CST)
X-RM-TRANSID:2ee36b31cdd8760-32226
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: netdev@vger.kernel.org,
	ralf@mandelbit.com,
	horms@kernel.org,
	pablo@netfilter.org,
	netfilter-devel@vger.kernel.org,
	bpf@vger.kernel.org,
	lvjunyu@cmss.chinamobile.com,
	Florian Westphal <fw@strlen.de>
Subject: [PATCH RFC net-next v2 4/5] netfilter: nft_payload: fix L4 csum update for CHECKSUM_PARTIAL
Date: Mon, 28 Dec 2026 10:47:48 +0800
Message-ID: <20261228024749.1312869-5-lvjunyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com>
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

nft_payload_l4csum_update() open-codes the CHECKSUM_PARTIAL branch of
inet_proto_csum_replace_by_diff(): it applies the seed formula to the
layer 4 checksum field unconditionally, assuming the field holds the
uncomplemented pseudo-header seed at the offload target.

That does not hold for a locally generated encapsulated packet (LCO):
csum_start points at the inner transport header while the outer UDP
checksum is complete.  Rewriting the outer addresses through a payload
set with the L4 checksum flag then corrupts the outer checksum with a
delta of the wrong sign, and the peer drops the packet.

Under CHECKSUM_PARTIAL this function is only reached for a rewrite of
the network header (nft_payload_set_eval() skips it for transport
header and inner header writes), i.e. for a pseudo-header change, so
the pseudo-header flag is always set.

Delegate the CHECKSUM_PARTIAL branch to the helper, which updates a
complete checksum in place and leaves the seed update unchanged.  The
field is made writable before the update because the helper writes in
place.  A disabled UDP checksum is not affected: nft_payload_udp_checksum()
already makes the caller skip a UDP header whose checksum is zero.

When an update of a complete checksum folds it to zero, store
CSUM_MANGLED_0 instead: a zero UDP or UDP-Lite checksum over IPv6 is
not valid and makes the receiver drop the packet, and over IPv4 UDP it
would silently turn a checksummed packet into a nocheck one.  A
pseudo-header seed may legitimately be zero and is left alone.  The
non-PARTIAL branch already converts a zero result the same way in
nft_csum_replace().

The non-PARTIAL branch, including its skb->csum handling, is unchanged.

Cc: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: Florian Westphal <fw@strlen.de>
Cc: netfilter-devel@vger.kernel.org
Signed-off-by: lvjunyu <lvjunyu@cmss.chinamobile.com>
---
 net/netfilter/nft_payload.c | 28 ++++++++++++++++++++++++++--
 1 file changed, 26 insertions(+), 2 deletions(-)

diff --git a/net/netfilter/nft_payload.c b/net/netfilter/nft_payload.c
index 5b76af68b704..310b425785fb 100644
--- a/net/netfilter/nft_payload.c
+++ b/net/netfilter/nft_payload.c
@@ -742,8 +742,32 @@ static int nft_payload_l4csum_update(const struct nft_pktinfo *pkt,
 					      tsum);
 		}
 	} else {
-		sum = ~csum_fold(csum_add(csum_sub(csum_unfold(sum), fsum),
-					  tsum));
+		__sum16 *csump;
+
+		/* Under CHECKSUM_PARTIAL this is only reached for a network
+		 * header rewrite, i.e. a pseudo-header change.  Let the
+		 * helper tell the seed at the offload target apart from a
+		 * complete checksum (LCO, fraglist GRO).  It writes the
+		 * field in place, so make it writable first;
+		 * skb_ensure_writable() may move skb->data.
+		 */
+		if (skb_ensure_writable(skb, l4csum_offset + sizeof(sum)))
+			return -1;
+
+		csump = (__sum16 *)(skb->data + l4csum_offset);
+		inet_proto_csum_replace_by_diff(csump, skb,
+						csum_sub(tsum, fsum),
+						true,
+						pkt->state->pf == NFPROTO_IPV6);
+		/* A complete checksum that folds to zero must be stored as
+		 * CSUM_MANGLED_0: for IPv6 UDP and UDP-Lite zero is not a
+		 * valid checksum, and for IPv4 UDP it would turn a
+		 * checksummed packet into a nocheck one.  A seed may
+		 * legitimately be zero and must not be mangled.
+		 */
+		if (*csump == 0 && !skb_csum_is_seed(csump, skb))
+			*csump = CSUM_MANGLED_0;
+		return 0;
 	}
 
 	if (skb_ensure_writable(skb, l4csum_offset + sizeof(sum)) ||
-- 
2.43.0



