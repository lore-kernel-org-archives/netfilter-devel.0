Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811098;
	b=iMvbsv1tGju4b5fieWRzYT3Sctg8K6P29PfFWxbjvuXJQp+pQN4uw49jokz5zQQLlq16
	 1DYcFjgTOi8bRX8jl1Iknxmtlt6zB7a1UWPqFNf4AVrlZgvQH4J8JYPSO6bIrBWEfLnpC
	 imAwnlp+CCW2szuZyAXwRio5X0HqAOBNeUqXZevD+rjnbypRAxrlTbeNlv4aEMAQjTVCa
	 XPkjR4yboMRRl0od9rg8maySOT9YaVdPFXAFFlnaBXld1qOMnShBrjEmQk3m6tnH13XgB
	 ezumc4fcL9y9O2yhbHUZxj1IbgbwMCizU8Ta0Cmep2uIanlUBqMOelLawEixNJa/l/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=c5zr1zOs/YZTD9lXOnH2lqZeIi0eP8c9lEOkkv8wO1g=;
	b=ntmEJjfPRiMyxLevGgI58TbzlV6lce30aQYwHejdrg/xr48bz7WUnBBj9kCUr3f3hVY8
	 R/RrkZbTJaeg6/71TUrrEFkRrT5eY1204d1V3Tmjw4ZFZskuALZ9KieW+VOa91SEwlWGW
	 yWJwExWqC+v0ZEGtnsYXXayaCYAPIqxMVtVZdqLoUuIiazSPlV5WE4mWojJx0YA7McTDB
	 amPnXD9MohE8qArn/UJ4MdWqeJx72vzXXjyMWEQ5YtFmacPdIcRwAs51ig6ADlH3bzJ7O
	 ZXlAqz3LPmNZd28YiJHWfyrC+s4P+A+nL4Gy74Tyar0W0Vh6KivoMWS2kjPz8P2yLdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qMXJ1YK7;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EC44606A330
	for <netfilter-devel@vger.kernel.org>; Wed,  9 Dec 2026 10:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EC44606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qMXJ1YK7
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f04e3bf46dso6770885ad.2
        for <netfilter-devel@vger.kernel.org>; Wed, 09 Dec 2026 02:11:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811097; x=1797415897; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c5zr1zOs/YZTD9lXOnH2lqZeIi0eP8c9lEOkkv8wO1g=;
        b=qMXJ1YK7iBfb5mQ4A5yObqZ3NQ/SuK98FGHBVsuQYsgbgVgUUvBanrrjqnf/0LZxgS
         RwpzfpRK/m+eLRNr4ctPaz/AxYB22FGNbGnQogiI29l36zEQj61mAQcS0SRLcLpn48iH
         3RvCRQtSRVm1klQZ2xkbPDq/z35tCUD3uSGZ+trH81WzCYrlmUPxTLgnDzZkG6r4KiLe
         /Y64dXhMMVOGM56J/tXgpVpXMeS0yyeiuZy1zc24XCWGmXPgwOHNUaUqzw16UeFlz81p
         4vu8hio17BPbXMm9vF4kwHiLPj5VOnVc1RcpcJf54YsoJXHfETO8z8tJyHcCbrMzWu7m
         7x7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811097; x=1797415897;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c5zr1zOs/YZTD9lXOnH2lqZeIi0eP8c9lEOkkv8wO1g=;
        b=PktFGX+dcr4ExHXhBFN6W3pqEL6OXbZC0UFYiWh1SSDOLdvNEuevkBJVkWMxoBCc/6
         xz4YgQkRMGMtNnbrBDaKd8ThKw42KR7MBhu/CQMVXA0qDkAmcGYlnkANI8gNPr9t/O82
         HM9YaYK+lBPCnvRsbdMSMSn8VoKoGtuiDupkO5wYNuc+EUvzTzu+uXZPRFdvyC/D6768
         iZEXEv9BOVSdHRRETsw13sutLlwCuWlMyA1pKURbg0g7e6V5zTZDBFIjZCccxnySHAxF
         h+dRgB+of2QoD6TA5H0OH3QUqJJDCv7OdUNZyZVJ0ZsliN1rbm5Y9WY2TJdC3ahiksSp
         UCiw==
X-Forwarded-Encrypted: i=1; AL+hErHmHwSJp0nfAU3IBzLJB79Au/ZMUmLbkVQgqyUcv2fQmBoBRbvT/He5CTjvIv2WUCFPX/VHo8v6moMN8v9AKQQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFELlyicKUnveu5fK0k2W0mu82CHrLuTQvSJMbb41BZKEdYVdld
	PsODzC423WNSPjPQieEKPZqtnvtKU/ae5BODBb2ILJfjAhqOb06V/TjL
X-Gm-Gg: AZFdTZcCevD78Z/cRYUhETHLyXBrgdShNs+a7zLHX9y6jmuntMMXCTzOv23P9gGvTX9
	8DojNj1KKlpte3uX4M275NtESgKdZus8Gaz/8KiYPs2u8Yo/8JMjWzhq9wyn2OIQ31HNPjRG0xc
	zoRxpIrDr+YUiqBRoX8zWe78MD1eHYKdK4yRPdcKaVpQbgGsj9s6y9p+NRAMQn+imMBURBBCRcy
	asihuSx6j363yYByKxdO2LGxaXVEue+Kd+6US1A3Msaq17tETaMwiZ3SMwfgmwnxG7KMnpvMQup
	M2h69O8NXwe5BwPPJu7BqFmSIFYJm6sSrr+0XTQz9l1W4fNFpaUumepw19croeDgsjDgAb3Eekc
	T8YzuCvjy6P27hdB3PHSv0Is5MqScLIQofoEHrBAjFJfcC3a0rIQzOkGULuOScorOWB+adiWouT
	AGOYK1O7dswZgBA5M1qGe+UFQqasJPc+JeWe+DDlKKRBbpy/toWXjABJWHALbqe0VACkyMdPXj8
	w4LQlisODFBwvUDhqN5JjVolHR4tFkXFRBVz2eWzSQxMeVlouXpo2Plz6WxaWpKMVMeUJ2mfI9u
	A4GyDI+3OXzJ74PopULV8M2HualCGuwgLBrlGQKNE53sFxz017jYYeU=
X-Received: by 2002:a17:902:e884:b0:2ed:2856:6442 with SMTP id d9443c01a7336-2f42c41c40emr24809775ad.28.1796811096664;
        Wed, 09 Dec 2026 02:11:36 -0800 (PST)
Received: from [127.0.0.1] ([219.152.236.32])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm12965155ad.26.2026.12.09.02.11.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:11:36 -0800 (PST)
From: zhuorao yang <alex000young@gmail.com>
To: ja@ssi.bg
Cc: pablo@netfilter.org, fw@strlen.de, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 netdev@vger.kernel.org, lvs-devel@vger.kernel.org,
 netfilter-devel@vger.kernel.org, coreteam@netfilter.org
Subject: [PATCH net v2] ipvs: inherit forwarding fields when binding hashed
 connections
Date: Wed, 09 Dec 2026 10:11:23 +0000
Message-ID: <dd440ee99784441391f026c25bdcfef9@kernelpatch.local>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

v2 now follows Julian's suggestion and treats hashed connections like synchro=
nized connections when inheriting forwarding fields from the destination.

From dd441a3be7713fa67a9d450b70b5890cca3aafb8 Mon Sep 17 00:00:00 2001
From: zhuorao yang <alex000young@gmail.com>
Date: Wed, 9 Dec 2026 18:02:54 +0800
Subject: [PATCH v2] ipvs: inherit forwarding fields when binding hashed
 connections

ip_vs_try_bind_dest() can late-bind an existing connection that is
already hashed but does not carry IP_VS_CONN_F_SYNC. The current
non-SYNC path only ORs the destination flags, so an old forwarding
method such as BYPASS is not replaced by the destination forwarding
method.

Treat hashed and synchronized connections alike when inheriting the
forwarding method and NOOUTPUT flag from the destination. Preserve
IP_VS_CONN_F_ONE_PACKET and IP_VS_CONN_F_INACTIVE in the connection
flags and update hashed connections through
ip_vs_conn_change_fwd_mask().

Fixes: f20c73b0460d ("ipvs: use more keys for connection hashing")
Signed-off-by: zhuorao yang <alex000young@gmail.com>
---
Changes in v2:
- Treat HASHED connections like SYNC connections when inheriting the forwardi=
ng method from the destination.
- Preserve IP_VS_CONN_F_ONE_PACKET and IP_VS_CONN_F_INACTIVE in cp->flags.
- This addresses Julian's note that a non-SYNC connection can already have a =
forwarding method such as BYPASS.
- Link to v1: https://lore.kernel.org/all/20261201110012.77694-1-alex000young=
@gmail.com/

 net/netfilter/ipvs/ip_vs_conn.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/net/netfilter/ipvs/ip_vs_conn.c b/net/netfilter/ipvs/ip_vs_conn.c
index 83d8a9153a34..bdc5b4d2e755 100644
--- a/net/netfilter/ipvs/ip_vs_conn.c
+++ b/net/netfilter/ipvs/ip_vs_conn.c
@@ -1122,7 +1122,7 @@ ip_vs_bind_dest(struct ip_vs_conn *cp, struct ip_vs_des=
t *dest)
 	if (flags & IP_VS_CONN_F_TEMPLATE)
 		conn_flags &=3D ~IP_VS_CONN_F_ONE_PACKET;
 	/* Bind with the destination and its corresponding transmitter */
-	if (flags & IP_VS_CONN_F_SYNC) {
+	if (flags & (IP_VS_CONN_F_SYNC | IP_VS_CONN_F_HASHED)) {
 		/* Synced conns are hashed, so they can not get this flag */
 		conn_flags &=3D ~IP_VS_CONN_F_ONE_PACKET;
=20
@@ -1134,17 +1134,16 @@ ip_vs_bind_dest(struct ip_vs_conn *cp, struct ip_vs_d=
est *dest)
 		/* connections inherit forwarding method from dest */
 		flags &=3D ~(IP_VS_CONN_F_FWD_MASK | IP_VS_CONN_F_NOOUTPUT);
 		flags |=3D conn_flags;
-		/* Changing forwarding method for hashed conn can
-		 * happen only under locks
-		 */
-		if (cp->flags & IP_VS_CONN_F_HASHED)
-			ip_vs_conn_change_fwd_mask(cp, flags);
-		else
-			cp->flags =3D flags;
 	} else {
 		flags |=3D conn_flags;
-		cp->flags =3D flags;
 	}
+	/* Changing forwarding method for hashed conn can
+	 * happen only under locks.
+	 */
+	if (cp->flags & IP_VS_CONN_F_HASHED)
+		ip_vs_conn_change_fwd_mask(cp, flags);
+	else
+		cp->flags =3D flags;
 	cp->dest =3D dest;
=20
 	IP_VS_DBG_BUF(7, "Bind-dest %s c:%s:%d v:%s:%d "
--=20
2.56.0
