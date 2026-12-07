Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649747;
	b=Nl17k482IV0hjrZxOCzwLwekcAqqqBnw0OWXqVXPxjincEBp8eB8LubviGj0UNfWH+fA
	 4fnXDKW+pE8wfErJpBvMiDc2Z25sHKK1C32NkW4pyyWPNbMUstA4F0FnARJui/LDkXxX5
	 IADcDGF7CW/TK4eMkHKmUYJxOmgFb/3nnVlorDkJc4k6Y0zAc3w1IPAp4p8qqYhJ7MiDy
	 22MY1DUC9IuTt1jb4+SDxH7SEIguSDMe7slsX7HMiCO356G+qpZde1uDjNjcXPgVNiIEw
	 iaXqjMu84VGAfNdgan6MhlhLp7QcZntDY4vC0HGEZdTnGHsvhjkUzxFNcuKYZh9xMNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649747;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2hZS6CLeFuYSXd+k6kBxq6fKkAE2dncyEz//mIaiyhM=;
	b=NVMe3fiPFaT8+BLIkybYFh6zi0IYfdD2C659ivm3dvP/G+ebhSltLQdhOnqLdvLWP+7I
	 +aij5UeH1Ga4lB+rq7wZOoM+1S8FAw3sfE82yvieS2ms3xrbtWXlzkCpGox/bUYTbKZ1E
	 /nF78l+M4sc1zku5mzXxO8zfZ3ngYb0JvFV66hIyoHo/mw+K8/WcyWLr06zFDgYRFwnR8
	 SsOHD4QSD4IVO9cptSEJ9oe9Mrl+ggdC/Zfau7kxmmhlnAFYqu//ubHcoiI4yfhjqqZaf
	 /Wknsk4LOBZs8AvIQtoydobelEPpFeJoOpZDeP6BW+/+6jpIyrct8NhgT5hO8EpCeig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=csw4TD79;
	arc=none smtp.remote-ip=79.135.106.26
Received: from mail-10626.protonmail.ch (mail-10626.protonmail.ch [79.135.106.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B3C7606A336
	for <netfilter-devel@vger.kernel.org>; Mon,  7 Dec 2026 13:22:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B3C7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=csw4TD79
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1796649743; x=1796908943;
	bh=2hZS6CLeFuYSXd+k6kBxq6fKkAE2dncyEz//mIaiyhM=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=csw4TD790Es3Vp6Ck8JLxdQCrV2Av/r+xBeYbVsM0/FA6/ieV2bHmlO+Iqh75QDwx
	 2qeWaKneyNEYjo4/CdQq/AXvwCyuiGQgcndmV5Om906HohhwNdVjTdz49zmbWrZUSs
	 ykDjgcoljG49B7ma9IrML3IfbCxzW5H14oW1y+lbA4PhT0AqmdZy3fm7aAsgockigN
	 gvpD8czbwqHbXtdDNEGAxoo0zrGwwMtuLvYFeJGyfFay4H2jWSxVY7Ogp/SR/N1rOJ
	 fATs/lSB/dAr/o4qgYU0P4DGFYb7yutqqqlo3Yeq82w6YslTXIIP59u5ZZWxPFTISc
	 gb0JabOlB+9yg==
Date: Mon, 07 Dec 2026 13:22:17 +0000
To: Pablo Neira Ayuso <pablo@netfilter.org>
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>, netfilter-devel@vger.kernel.org, coreteam@netfilter.org
Subject: [PATCH nf] netfilter: nft_tproxy: avoid leaking defrag references on init errors
Message-ID: <179664973328.59020.2680697529688242485@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: 20580a8cb424030222020c128d9c5f833db687ce
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

nft_tproxy_init() enables IPv4 or IPv6 defragmentation before
validating its source registers.  If register validation fails,
expression initialization aborts and the destroy callback is not
invoked, leaving the per-netns defrag user count elevated and the hooks
installed.  The NFPROTO_UNSPEC path also leaves the IPv4 reference
behind if enabling IPv6 fails.

Validate registers before acquiring defrag references, and release the
IPv4 reference when IPv6 setup fails.

Fixes: 4ed8eb6570a4 ("netfilter: nf_tables: Add native tproxy support")
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
---
 net/netfilter/nft_tproxy.c | 38 ++++++++++++++++++++++----------------
 1 file changed, 22 insertions(+), 16 deletions(-)

diff --git a/net/netfilter/nft_tproxy.c b/net/netfilter/nft_tproxy.c
index 89be443734f66..04c60dfb01d02 100644
--- a/net/netfilter/nft_tproxy.c
+++ b/net/netfilter/nft_tproxy.c
@@ -226,28 +226,13 @@ static int nft_tproxy_init(const struct nft_ctx *ctx,
 =09switch (priv->family) {
 =09case NFPROTO_IPV4:
 =09=09alen =3D sizeof_field(union nf_inet_addr, in);
-=09=09err =3D nf_defrag_ipv4_enable(ctx->net);
-=09=09if (err)
-=09=09=09return err;
 =09=09break;
 #if IS_ENABLED(CONFIG_NF_TABLES_IPV6)
 =09case NFPROTO_IPV6:
 =09=09alen =3D sizeof_field(union nf_inet_addr, in6);
-=09=09err =3D nf_defrag_ipv6_enable(ctx->net);
-=09=09if (err)
-=09=09=09return err;
 =09=09break;
 #endif
 =09case NFPROTO_UNSPEC:
-=09=09/* No address is specified here */
-=09=09err =3D nf_defrag_ipv4_enable(ctx->net);
-=09=09if (err)
-=09=09=09return err;
-#if IS_ENABLED(CONFIG_NF_TABLES_IPV6)
-=09=09err =3D nf_defrag_ipv6_enable(ctx->net);
-=09=09if (err)
-=09=09=09return err;
-#endif
 =09=09break;
 =09default:
 =09=09return -EOPNOTSUPP;
@@ -267,7 +252,28 @@ static int nft_tproxy_init(const struct nft_ctx *ctx,
 =09=09=09return err;
 =09}
=20
-=09return 0;
+=09switch (priv->family) {
+=09case NFPROTO_IPV4:
+=09=09return nf_defrag_ipv4_enable(ctx->net);
+#if IS_ENABLED(CONFIG_NF_TABLES_IPV6)
+=09case NFPROTO_IPV6:
+=09=09return nf_defrag_ipv6_enable(ctx->net);
+#endif
+=09case NFPROTO_UNSPEC:
+=09=09err =3D nf_defrag_ipv4_enable(ctx->net);
+=09=09if (err)
+=09=09=09return err;
+#if IS_ENABLED(CONFIG_NF_TABLES_IPV6)
+=09=09err =3D nf_defrag_ipv6_enable(ctx->net);
+=09=09if (err) {
+=09=09=09nf_defrag_ipv4_disable(ctx->net);
+=09=09=09return err;
+=09=09}
+#endif
+=09=09return 0;
+=09}
+
+=09return -EOPNOTSUPP;
 }
=20
 static void nft_tproxy_destroy(const struct nft_ctx *ctx,
--=20
2.43.0


