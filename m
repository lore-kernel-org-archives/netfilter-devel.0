Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798553560;
	b=iPeQn1Pm7kkpe7tBQRgo+3eqvJl8+jjaMnWdc7ud+Q4ixSJQhBGQjLvrl+5/Yi1lN5HE
	 Y/vmVHPJB77SvtD6zt/hfTCzI09VOPHYGEJI1fwcWyFXcnGE6p3givupS9cfSfAJvIspp
	 49gfhAzr09eLKZJFikjnuBk3gBgz2O3C9JWQcKzVPJcZF6jvAo0LCMrMWEmu1+3ac6D0M
	 5qhO8ekBC7jdM1kbNFU2ZrXQzGka3IXIKCeqKDui5R0LY7yNQ8z8o9g5/Uik38vWaK5lJ
	 CQmtHQGxJaw+V9DdDgnnqQivbEUL+OGoxug8n98fxsYSKfSL0k8Ju2qP3iM/9Z0gKUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553560;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=TYac8984r7eMbO/eKKjPJyg8yuM1/wJEhRyla6Qz9mk=;
	b=uInLa8Sme152U2TnnhefprhLPwq4RHvRgmDDuVWAn6Ed/nKuLbVDUgkCJMe34t04AJUR
	 fI7IFtKNMsEPMHEwaHVBy3QKMDysD+xy2qHbBWgfpHnjVTZfd/KgYN7GPEgOm1jSMbqqc
	 vpByf823QKbi+bJcXYR5wBz5bYUnf+g1rWWCh8Bex+iRHkUPB01p6ug6e8XVIxSpABpYG
	 Y5/jFNxiVSu2nrPWMtDVc3vBQ7b6KOB7KeZWviQCg+GeAYdcMzGDcGnn4kn48Vczv5lL+
	 L9o4iUhAtWPo1DIwdPT18ezMA6C1toNi9BCRnzp8reT3XI8xO9OgDMpGYdiZgRTIPKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=jGx8Feka;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52089606A31F;
	Tue, 29 Dec 2026 14:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52089606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=jGx8Feka
ARC-Seal: i=1; a=rsa-sha256; t=1798553524; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=AHNJTdOBrqkc3k2WAlU8H/cOknfABBc8FRNmSTKAMSWpnC4xf5P83nWiP6G276ekwSHDXmLP+9HxBQGoHMWkS7pZWTnLGYFcwZjKsAmfprtdRpi0qX67Jw7BhnxKahcwLby04SlpLhZclslQk7cS5Dg47Jom9HERVMvvxa+YroE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798553524; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=TYac8984r7eMbO/eKKjPJyg8yuM1/wJEhRyla6Qz9mk=; 
	b=hEaqTRq8rVXvlDYZFgM9Y/+xdHH4F0eTQEXS2hB9LMsgu6oFTDVQlouB7C6vGxP1KsxaWsEZctSjTuCP9iPD2bXh9k1hku7DT/ou5gqVOneAMdP1p37rWE6YFytOB8/OmulZETehSFbZy63FE2ViW4R292my8BWYWQSPDJdOgEM=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=jGx8FekaTuQFMvZ2JZjGr5JgAaWgIRv9sjAdMNcUpQEgX/S5tK18+z6QChaL9AzaXoGPxaQsz3WFM+BSVvekW3jsuEb/v2ch3Ne6qq7EONiB8PN0svc26yiLbEq6UsRisR0O0FwmRc8KNsY2doRiz8fD7kjCvi3rh2Aj/pHVZKA=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=TYac8984r7eMbO/eKKjPJyg8yuM1/wJEhRyla6Qz9mk=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798553520907589.0908592543254;
	Tue, 29 Dec 2026 06:12:00 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	coreteam@netfilter.org,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Zhiling Zou <zhilinz@nebusec.ai>,
	Oxunjon Ubaydullayev <oxunjonub@gmail.com>
Subject: [PATCH nf 1/2] netfilter: nft_payload: fix "tcp flags set" being silently ignored
Date: Tue, 29 Dec 2026 06:11:56 -0800
Message-ID: <1cc22a1ee6e310bad650fedb7ce901b6dd1c8fc0.1798268583.git.laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1798268583.git.laveeshb@laveeshbansal.com>
References: <cover.1798268583.git.laveeshb@laveeshbansal.com>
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
X-ZohoMailClient: External

Rules using "tcp flags set" load but no longer change the flags. The
rest of the rule is also skipped. Commit 112e447d17f7 ("netfilter:
validate L4 headers after userspace packet writes") keeps doff stable by
refusing every write that covers byte 12 of the TCP header. nft writes
bytes 12 and 13 together so that it can update the checksum.

Refuse only the writes that change doff.

Fixes: 112e447d17f7 ("netfilter: validate L4 headers after userspace packet writes")
Cc: stable@vger.kernel.org # 6.18+
Reported-by: Oxunjon Ubaydullayev <oxunjonub@gmail.com>
Closes: https://lore.kernel.org/r/nh-4b1325cc-21a6-492b-a331-3713f9d61db1@google.com
Suggested-by: Oxunjon Ubaydullayev <oxunjonub@gmail.com>
Signed-off-by: Laveesh Bansal <laveeshb@laveeshbansal.com>
---
I tested on x86_64 with KASAN and lockdep. The test from patch 2 fails
without this patch and passes with it.

 net/netfilter/nft_payload.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/net/netfilter/nft_payload.c b/net/netfilter/nft_payload.c
index 5b76af68b7049..8309de90c2236 100644
--- a/net/netfilter/nft_payload.c
+++ b/net/netfilter/nft_payload.c
@@ -1094,14 +1094,24 @@ static bool nft_payload_csum_write_ok(const struct nft_pktinfo *pkt,
 }
 
 static bool nft_th_write_ok(const struct nft_pktinfo *pkt,
-			    const struct nft_payload_set *priv)
+			    const struct nft_payload_set *priv,
+			    const u32 *src)
 {
 	unsigned int doff = offsetof(struct tcphdr, ack_seq) + sizeof(__be32);
+	const u8 *new_octets = (const u8 *)src;
+	u8 old_octet;
 
 	if (pkt->tprot != IPPROTO_TCP)
 		return true;
 
-	return priv->offset > doff || priv->offset + priv->len <= doff;
+	if (priv->offset > doff || priv->offset + priv->len <= doff)
+		return true;
+
+	if (skb_copy_bits(pkt->skb, nft_thoff(pkt) + doff,
+			  &old_octet, sizeof(old_octet)))
+		return false;
+
+	return !((old_octet ^ new_octets[doff - priv->offset]) & 0xf0);
 }
 
 static void nft_payload_set_eval(const struct nft_expr *expr,
@@ -1142,7 +1152,7 @@ static void nft_payload_set_eval(const struct nft_expr *expr,
 	case NFT_PAYLOAD_TRANSPORT_HEADER:
 		if (!(pkt->flags & NFT_PKTINFO_L4PROTO) || pkt->fragoff)
 			goto err;
-		if (!nft_th_write_ok(pkt, priv))
+		if (!nft_th_write_ok(pkt, priv, src))
 			goto err;
 		offset = nft_thoff(pkt);
 		break;
-- 
2.43.0

