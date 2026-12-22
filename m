Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797931272;
	b=s8fm2DvupSEyeJ1fDucsEttkWAAhqM6uN5z7DGqHebnXgz1eJ6zfLZ3YkLagKmIAnyIP
	 WYTc0PFnMDLPZzYeFmLFopfBNoMVDHYQtbT5A+x30Nf9gqToI/O4CTulq68679f7CguED
	 +m/eAPR3j0wQzLow569Kc00FXggXbTTB0SKkWIoOMoAVitT2JD/p4eFSMYiVcpY0D7yrJ
	 TKI3qfNwesB9NvjZUUtAlJLZQc2SMISf4ECUD6nz/hUiQ5cca+EGbEx79WgjBrjA+LlYv
	 jvPyviXdPdqppXwmlz7eUBygJ2Uf39Nt4FD7xZGdVi1v53D/maKj7pOeFJmJcWDunkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931272;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=89tXyb/9iUwcT4NKnWLIPXk2cjdbKn6eZ/XN25mZFTg=;
	b=DL7XEe79+bOh9gbYvG2BFjhbtB/bPBWaXJnAWlN5cL8wIq3IuvgikgzN839lsFN5zOhS
	 wdmGMvOBmnVUca43QnqGZS4Z2UiC1QuciYWaqiK3V3dtOSYT1H0AXVyCunnOtUIRpR/Kc
	 GzYeXD5eU7I1gu/TrvbsAlIWvT5IvYYeJdTIdNgOCmCCVVeuIZNV2QSZ6/E9N7Ig7zY3f
	 rE/oYsKkOg7zAj6+CFg4iLbd5yZu2a+a9IKUD1/szge2bVpMw2147XnR4cr8lnWB78DWd
	 Up6o10hjL10E3GwflXgEayc4PuvPniCXaCN2F509aMqIj5sx9tYbarMt4wQum9+U5kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b="pV/VI6A0";
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2EF99606A680;
	Tue, 22 Dec 2026 09:21:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EF99606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=pV/VI6A0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=pV/VI6A0AgAk3CISGr7/K0n8iXW2lBCXZCzX/Sc+sPK349WtLGWvU09c1AgTNONX8yoMsSq0Tb3ER
	 7ZE9ULEfmaevnoh/hMgEXHdmS6z0EBkYhjrLGrME5tAS8uazgmklhGycTiGwIL4TSjqZ/CP2bw1maa
	 6J3kCLKWKBiOkOcE=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app01-12001 (RichMail) with SMTP id 2ee16b2a4104df8-22e09;
	Tue, 22 Dec 2026 17:21:08 +0800 (CST)
X-RM-TRANSID:2ee16b2a4104df8-22e09
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr02-12002 (RichMail) with SMTP id 2ee26b2a40f3ae4-af083;
	Tue, 22 Dec 2026 17:21:08 +0800 (CST)
X-RM-TRANSID:2ee26b2a40f3ae4-af083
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
Subject: [PATCH RFC net-next 4/5] netfilter: nft_payload: fix L4 csum update for CHECKSUM_PARTIAL
Date: Tue, 22 Dec 2026 17:20:49 +0800
Message-ID: <20261222092050.523576-5-lvjunyu@cmss.chinamobile.com>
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
delta of the wrong sign, and a nocheck tunnel gets its zero checksum
replaced by the delta.

Under CHECKSUM_PARTIAL this function is only reached for a rewrite of
the network header (nft_payload_set_eval() skips it for transport
header and inner header writes), i.e. for a pseudo-header change, so
the pseudo-header flag is always set.

Delegate the CHECKSUM_PARTIAL branch to the helper, which updates a
complete checksum in place and leaves a disabled checksum zero.  The
non-PARTIAL branch, including its skb->csum handling, is unchanged.
The seed case produces the same value as before; the field is now
made writable before the update because the helper writes in place.

Cc: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: Florian Westphal <fw@strlen.de>
Cc: netfilter-devel@vger.kernel.org
Signed-off-by: lvjunyu <lvjunyu@cmss.chinamobile.com>
---
 net/netfilter/nft_payload.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/net/netfilter/nft_payload.c b/net/netfilter/nft_payload.c
index 5b76af68b704..6dbb0fa06862 100644
--- a/net/netfilter/nft_payload.c
+++ b/net/netfilter/nft_payload.c
@@ -742,8 +742,22 @@ static int nft_payload_l4csum_update(const struct nft_pktinfo *pkt,
 					      tsum);
 		}
 	} else {
-		sum = ~csum_fold(csum_add(csum_sub(csum_unfold(sum), fsum),
-					  tsum));
+		/* Under CHECKSUM_PARTIAL this is only reached for a network
+		 * header rewrite, i.e. a pseudo-header change.  Let the
+		 * helper tell the seed at the offload target apart from a
+		 * complete checksum (LCO, fraglist GRO) and from a disabled
+		 * one.  It writes the field in place, so make it writable
+		 * first; skb_ensure_writable() may move skb->data.
+		 */
+		if (skb_ensure_writable(skb, l4csum_offset + sizeof(sum)))
+			return -1;
+
+		inet_proto_csum_replace_by_diff((__sum16 *)(skb->data +
+							   l4csum_offset),
+						skb, csum_sub(tsum, fsum),
+						true,
+						pkt->state->pf == NFPROTO_IPV6);
+		return 0;
 	}
 
 	if (skb_ensure_writable(skb, l4csum_offset + sizeof(sum)) ||
-- 
2.43.0



