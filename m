Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798729521;
	b=Yeccnd82trNXUPHnWg5WltGYMmxhOEkP9Kqr/ePZlwKU+KMMcYNVeQY16MwSXeGCZQYu
	 hg1MI0JZxW45JAjUSknRXtCFR4qHoE/loFJPEYk4Ku3NJ4j+4xV3WcReK16A9GFWQplBQ
	 b0EZBvZvW1TSTeI4NoMWOqNgUIdxLg7YT+v2spOIaQlpUGUkHQ7BvACOHliJQRZLhNV/R
	 NzbsQOcVWECaq6ZkYrks1RzWgGKuZwIzzg9WK2hfF7rzJccr05alHjSujw/4xC6Iq33lG
	 6MoAh7ydfqvVE7kvsWAUe+9utNrF2Fz2Pcr0ec26I0pccYL+k00dD1XZ7FnpjcXRwFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798729521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HIDN3iMS1Uf6P+cAXbc5xiAnnXzWPnvndKu9rmfeu8M=;
	b=0ZiOgscUIBRRE4ViWZajCD0Wcg+7G/mdi4zkxqhaSbNWaJHnjVas4KxlKk2GfVJBHAIw
	 0/N69pAJb0887PE2JxIzgoH/nV5r1AgfjHGxZ4KdFm15evDJTO0tHQUgyQHQ+gm6aP9VK
	 s3m/yK3jU1ChODR3ROcpzw6cqFSZQikFG8Euz45Y51lBhYFSwfHrY7T+EYK8YyQ/atc7y
	 bLTXkHryejZGJ2Cu/JbCcecVefLGDrjPCaSunhThSHf1fAlGnGkvntFvzW4fy2b+xIvXJ
	 kPEdUQkqJi7D6LGhtV72QqekKZSl6yej/qXuH4PtXvsNYT1UODSwXcDE/u0XWcRFUhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DnWhQlZk;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA3D606A31F
	for <netfilter-devel@vger.kernel.org>; Thu, 31 Dec 2026 15:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FA3D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DnWhQlZk
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so4852084f8f.1
        for <netfilter-devel@vger.kernel.org>; Thu, 31 Dec 2026 07:05:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798729519; x=1799334319; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HIDN3iMS1Uf6P+cAXbc5xiAnnXzWPnvndKu9rmfeu8M=;
        b=DnWhQlZkOKInKBKdlogUwVFcWgq4DVEpMPBf0H9sl8GyXmlndJKvihkusI4Qzc3yY1
         Y5y0/wXCIj0DJfynZM3aFQCqEF55tMa89e3lnBFrpI5geGfYr7+F2FbRamBzZHnamBj6
         U05ZqQUM+HoAg7KqjPked9eVqYejtUqNHQ4WiEiNB9o/GLfvvAuBn+UnhbHN98eWg6QO
         7fd5fmYPtnyr1xY4QQKwm0pWdVHK4UbfWCA0GWMkLbTgfWoROz29V3fZ/RhPkt3/hF9H
         /evoSoEnj9wbHvr2ry3sgxzxc9Dy1Z3mxXUrAkdEN/c+qJoGVa9kWPtHfYMOwSiNSWmL
         h+GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798729519; x=1799334319;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HIDN3iMS1Uf6P+cAXbc5xiAnnXzWPnvndKu9rmfeu8M=;
        b=dNrBvw2rFzJmeXx626ukgRqhkDy7i6d0bxzTkBZPd/iM74kPP44IdswSmSRFgDuQ3Y
         JPrDZITvDDW6Vk4PEcH5eGlyqfaFVyXT7mdgGkNrQYV2ufajiVUEPDtwVrhkp2E2gcuI
         +If07pOHE6CNzLgBejzD2lYOlVGlPnr19wt63nO3/fPSotpZRn2/lmiW9iW/3c/KUnBx
         xAKeOPfwl2Cbsn8OBxf8qlD2DOG6rKWK5afDDMzvsQpAN+5ZuEfMN6KSpDPBPT27CHKW
         aQZ1F375SwLywYSg0NTKoEBXQOq2RjNggt+ZNeFFp2OuUZOASs0obgtzCEyYmb924bgX
         Nygw==
X-Forwarded-Encrypted: i=1; AL+hErFJNgyysp9W04FA8IaAq/9zTcNRoRmEdgPKh2AijVrdgAclcXQWpRKFJqrIleu6wTBZ0AoZfFcAOzHXwwQkCyg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4nQUI9kGSD7/Aau3Efc6rUQ9hfAqfgDwKRjPw7ywpm70jXANO
	82z1+Ytst7Pho3EIRSkBWiFXFeh9TpF61CtfKeT6Do3LXzehuOhWGAZK
X-Gm-Gg: AZFdTZePonpltWs0L0yTlUUQtQbF6KTq9XcvWNBIF6Q3XjrSyiQeFy1+Ck22v86BDVr
	blLQ7yZNqSg6WLW/xbiahy7a/NRUsXiDW+PyF62xjmyneY20+SVzcCKnQqLBL+tFDlrVPI2AuuU
	dqRqYGMwGsj2PpBiUfKDfLy5SO5K95IbYmRTDwhpvk4P/uOxVhPijCKE7YZr8qInTu1Y0XMacAU
	tBeM6oaUupMeImonz3uFnYflBxYyCXN8n9EUDQXdKbt7bJeWThM1QZi9mzq15rsg4ciPhAbE9SP
	gYah70ip3nKhA+cF+eueWuDni/DIiObJnjP89qOW/TCc2DbD89jbfJ9R5WFF5Q50T8GaCQL9Mwx
	WMJnYmzyCZXx1AH9MRqTXkxL9x/TzySddBjQ0gzoHbdcsdG1u6lKPUU8WvdQ28x2fo0g9EU6x9E
	NqxoKnKL/LApMj4sdaMxt5gBgWtb8y72WHkcnMzO65/vO/5YNAUhx3IbJCoh7fB7PHYJSyTFDfZ
	rzcLuheT9/TkdEXfttUon36ApfPhz0GoBEp/NT2oWE7JaH54X/8++NnP6WoSbjRhHjkRFb9ymEy
	nopo7MySiza68pvcRUQU+HjxZhWU312CCy04i5WCjSyl9TaR
X-Received: by 2002:a05:600c:524e:b0:4bd:c0f3:c05b with SMTP id 5b1f17b1804b1-4bdcf8c9abemr494265835e9.12.1798729519431;
        Thu, 31 Dec 2026 07:05:19 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm875158915e9.8.2026.12.31.07.05.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:05:18 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org
Subject: [PATCH nf] netfilter: nft_payload: honour nhoff when mangling network header
Date: Thu, 31 Dec 2026 18:02:31 +0300
Message-ID: <20261231150504.381089-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkt->nhoff is the offset of the inner IP header for vlan and pppoe
frames.  nft_payload_eval() takes it into account but
nft_payload_set_eval() and nft_nh_write_ok_ip4() do not, so in the bridge
family a network header store lands 4 or 8 bytes too early and corrupts
the encapsulation header or an unrelated IP header field.

Add nhoff in both places.

Found by Sashiko. Tested in QEMU with a bridge
that forwards double tagged VLAN and PPPoE frames. Before this patch,
"ip saddr set 10.9.9.9" overwrites the ttl, protocol and checksum fields
(VLAN) or the id and fragment fields (PPPoE), and "ip dscp set cs1" is
not applied at all. With it, both change the right field and the IP
checksum is correct.

Fixes: 3785091c6c16 ("netfilter: nft_meta: add double-tagged vlan and pppoe support")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
How to test: bridge family, "ip saddr set" on double tagged VLAN and PPPoE frames; only the address and the checksum may change.

 net/netfilter/nft_payload.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/net/netfilter/nft_payload.c b/net/netfilter/nft_payload.c
index 5b76af68b704..3e1725e1bcc3 100644
--- a/net/netfilter/nft_payload.c
+++ b/net/netfilter/nft_payload.c
@@ -838,7 +838,8 @@ static bool nft_nh_write_ok_ip4(const struct nft_pktinfo *pkt,
 				const struct nft_payload_set *priv,
 				const u32 *src)
 {
-	unsigned int offset = priv->offset + skb_network_offset(pkt->skb);
+	unsigned int offset = priv->offset + skb_network_offset(pkt->skb) +
+			      pkt->nhoff;
 	const u8 *new_octets = (const u8 *)src;
 	u8 old_octet;
 
@@ -1137,7 +1138,7 @@ static void nft_payload_set_eval(const struct nft_expr *expr,
 	case NFT_PAYLOAD_NETWORK_HEADER:
 		if (!nft_nh_write_ok(pkt, priv, src))
 			goto err;
-		offset = skb_network_offset(skb);
+		offset = skb_network_offset(skb) + pkt->nhoff;
 		break;
 	case NFT_PAYLOAD_TRANSPORT_HEADER:
 		if (!(pkt->flags & NFT_PKTINFO_L4PROTO) || pkt->fragoff)
-- 
2.43.0

