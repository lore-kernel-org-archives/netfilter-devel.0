Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653278;
	b=xzgjXL25uQd+/hgfBOQu6CvxjedAOCDTo263Z35a73Nhux0137T6ZU7gCWl9x+dRpALv
	 yOCsjdmi3KdmIjPdUoa2NIKyb12dZxrRXCDbRQs/sck6Rn9f/jXCaQH5BXaQGFTScp8YT
	 YR/W6459jL6uwVEnMD1zxa/7RIgu4tofE1GpAcBgYGKkSaD9xSeoN7Oz89vqOCle+qbjs
	 YLTFiuk5d90YHI8U2XFm0tS6psJOLPfRVnSw55Bk8yTHIHMpHYzbv2VeZatRYl9/nz3aN
	 0Ug9+VUYrB1bsf1TYzOylcl9lLJgwkKsja0fN3nhIO/Y2XCHUV2xw4DInZxEJfVOVwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653278;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=J0VqQfBdK5HaZBu818WovG9zdBFV3D0DWldZSTwSUcM=;
	b=W5oQ3faYgVC9xlYkdcwfclGk7GEnTf2DA2csLJpxdolgitWiie7Pea1njliE0apjzmjQ
	 m7r7JOriSq0eEaVR0d4rBStJpqYpLkY5ZtQFB1bVPG7J3FXfBFZb42hGZDn8nHTwxQH2M
	 UZGerJ3QxDDJzEJml3QiLI3w7mkxvQkwtNfTcpq+5BG+L2JLlGqIleYq/JrSzKAI6b03e
	 chLbVNkCzwxt8q/U6vN3YfIkEsA2It8khqAA2IKZ+Y4ARQUUgNcRYGbzT72iRjh9BZFNY
	 N39RUWpwihCdXE+dTH1ylMISzq4qQfYlG6yX4yV9Rh9NJJl/BWqDTluEtj6JZo+dzKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=000ty.net;
	spf=pass smtp.mailfrom=000ty.net;
	dkim=pass header.d=000ty.net header.i=@000ty.net header.a=rsa-sha256 header.s=protonmail3 header.b=P4rhI05j;
	arc=none smtp.remote-ip=109.224.244.22
Received: from mail-24422.protonmail.ch (mail-24422.protonmail.ch [109.224.244.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C43606A31F
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 17:54:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47C43606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=000ty.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=000ty.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=000ty.net header.i=@000ty.net header.a=rsa-sha256 header.s=protonmail3 header.b=P4rhI05j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=000ty.net;
	s=protonmail3; t=1798653276; x=1798912476;
	bh=J0VqQfBdK5HaZBu818WovG9zdBFV3D0DWldZSTwSUcM=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=P4rhI05jG8t0kHzTIaMb8Mymrf/993agKaGfb9hJE+HrjuoJbJCHLjfVeGeSsuw3K
	 nzLrxqO9LNhEMBB0rHTSRv3sPIc8mLlw5FycIUhMfvVwfnZxTuW14mA1skgB77LnYV
	 Sum+qmO5L4fyx/uZzbHsyWIQUkr36k3vbQ6XBlAbYROgbTseKMR7vEX2ccTC2FNibE
	 DUWiBFBGicjhxxbD4IqDGpD5pkBPY9uAg/1Kd2LbSEH+ArhAEUyAt6c48d5O1c3k51
	 0nZvmQOGMgqZs7xXlNSPPz3XsHAUiqBkYyPmY6NbUvEjHRIVZPfQ4r6TZJthSOsCSY
	 YYblroa1qZglA==
Date: Wed, 30 Dec 2026 17:54:32 +0000
To: netfilter-devel@vger.kernel.org
From: Tamaki Yanagawa <ty@000ty.net>
Cc: pablo@netfilter.org, fw@strlen.de, phil@nwl.cc, coreteam@netfilter.org, linux-kernel@vger.kernel.org, yigitturan29@gmail.com, ty@000ty.net
Subject: [PATCH nf v3] netfilter: ipset: don't mask the element in place in mtype_test_cidrs()
Message-ID: <20261230175424.626-1-ty@000ty.net>
Feedback-ID: 168296199:user:proton
X-Pm-Message-ID: 3a79fed3678bd40d51a601b331b7b43db792bce5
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

mtype_test_cidrs() masks the element under test in place with
mtype_data_netmask() while walking the cidr array from the most to the
least specific prefix. Since the walk is restarted on concurrent cidr
array updates, it rescans with an element already masked to the widest
prefix tried, so a lookup can wrongly match a more specific entry at the
network base address (e.g. 10.200.3.4 matching 10.0.0.0/29). The
IPSET_NET_COUNT =3D=3D 2 types are affected too, as mtype_data_reset_elem()
only restores ip[1] and leaves ip[0] masked. Work on a local copy of the
element that is reinitialised on every scan instead.

Fixes: e80456d79ec8 ("netfilter: ipset: remove need to allocate memory on d=
elete operations")
Suggested-by: Florian Westphal <fw@strlen.de>
Signed-off-by: Tamaki Yanagawa <ty@000ty.net>
Assisted-by: Claude:claude-opus-5-6
---
v3: rebase on top of the rhashtable conversion, no change in logic;
    mention the IPSET_NET_COUNT =3D=3D 2 types in the changelog (Yi=C4=
=9Fit Turan)
v2: https://lore.kernel.org/netfilter-devel/20261018052340.29588-1-ty@000ty=
.net/
v1: https://lore.kernel.org/netfilter-devel/20261018035205.1008-1-ty@000ty.=
net/

 net/netfilter/ipset/ip_set_hash_gen.h        | 17 +++++++++--------
 net/netfilter/ipset/ip_set_hash_netnet.c     |  4 ++--
 net/netfilter/ipset/ip_set_hash_netportnet.c |  4 ++--
 3 files changed, 13 insertions(+), 12 deletions(-)

diff --git a/net/netfilter/ipset/ip_set_hash_gen.h b/net/netfilter/ipset/ip=
_set_hash_gen.h
index 9fd689085a..5095d59f31 100644
--- a/net/netfilter/ipset/ip_set_hash_gen.h
+++ b/net/netfilter/ipset/ip_set_hash_gen.h
@@ -1492,18 +1492,18 @@ mtype_group_test(struct htype *h, const struct mtyp=
e_elem *d,
  * sizes added to the set
  */
 static int
-mtype_test_cidrs(struct ip_set *set, struct mtype_elem *d,
+mtype_test_cidrs(struct ip_set *set, const struct mtype_elem *orig,
 =09=09 const struct ip_set_ext *ext,
 =09=09 struct ip_set_ext *mext, u32 flags)
 {
 =09struct htype *h =3D set->data;
 =09struct net_prefixes *nets0;
+=09struct mtype_elem d;
 #ifndef IP_SET_HASH_WITH_MULTI
 =09struct mtype_rht_elem *e;
 #endif
 #if IPSET_NET_COUNT =3D=3D 2
 =09struct net_prefixes *nets1;
-=09struct mtype_elem orig =3D *d;
 =09unsigned int seq1;
 =09int ret, j, k;
 #else
@@ -1514,6 +1514,7 @@ mtype_test_cidrs(struct ip_set *set, struct mtype_ele=
m *d,
=20
 =09pr_debug("test by nets\n");
 retry:
+=09d =3D *orig;
 =09stop =3D false;
 =09nets0 =3D ipset_dereference_bh_nfnl(h->rnets[0]);
 =09seq0 =3D read_seqcount_begin(&nets0->seq);
@@ -1527,23 +1528,23 @@ mtype_test_cidrs(struct ip_set *set, struct mtype_e=
lem *d,
 =09=09if (!p0.count)
 =09=09=09continue;
 #if IPSET_NET_COUNT =3D=3D 2
-=09=09mtype_data_reset_elem(d, &orig);
-=09=09mtype_data_netmask(d, p0.cidr, false);
+=09=09mtype_data_reset_elem(&d, orig);
+=09=09mtype_data_netmask(&d, p0.cidr, false);
 =09=09for (k =3D 0; k < nets1->len && !stop; k++) {
 =09=09=09struct net_prefix p1 =3D READ_ONCE(nets1->nets[k]);
=20
 =09=09=09if (!p1.count)
 =09=09=09=09continue;
-=09=09=09mtype_data_netmask(d, p1.cidr, true);
+=09=09=09mtype_data_netmask(&d, p1.cidr, true);
 #else
-=09=09mtype_data_netmask(d, p0.cidr);
+=09=09mtype_data_netmask(&d, p0.cidr);
 #endif
 #ifdef IP_SET_HASH_WITH_MULTI
-=09=09ret =3D mtype_group_test(h, d, &stop, ext, mext, set, flags);
+=09=09ret =3D mtype_group_test(h, &d, &stop, ext, mext, set, flags);
 =09=09if (ret)
 =09=09=09goto check_retry;
 #else
-=09=09e =3D rhashtable_lookup(&h->ht, d, mtype_rht_params);
+=09=09e =3D rhashtable_lookup(&h->ht, &d, mtype_rht_params);
 =09=09if (e) {
 =09=09=09ret =3D mtype_data_match(&e->elem, ext, mext, set, flags);
 =09=09=09if (ret !=3D 0)
diff --git a/net/netfilter/ipset/ip_set_hash_netnet.c b/net/netfilter/ipset=
/ip_set_hash_netnet.c
index a6bd24e3b1..9431b92374 100644
--- a/net/netfilter/ipset/ip_set_hash_netnet.c
+++ b/net/netfilter/ipset/ip_set_hash_netnet.c
@@ -84,7 +84,7 @@ hash_netnet4_data_reset_flags(struct hash_netnet4_elem *e=
lem, u8 *flags)
=20
 static void
 hash_netnet4_data_reset_elem(struct hash_netnet4_elem *elem,
-=09=09=09     struct hash_netnet4_elem *orig)
+=09=09=09     const struct hash_netnet4_elem *orig)
 {
 =09elem->ip[1] =3D orig->ip[1];
 }
@@ -321,7 +321,7 @@ hash_netnet6_data_reset_flags(struct hash_netnet6_elem =
*elem, u8 *flags)
=20
 static void
 hash_netnet6_data_reset_elem(struct hash_netnet6_elem *elem,
-=09=09=09     struct hash_netnet6_elem *orig)
+=09=09=09     const struct hash_netnet6_elem *orig)
 {
 =09elem->ip[1] =3D orig->ip[1];
 }
diff --git a/net/netfilter/ipset/ip_set_hash_netportnet.c b/net/netfilter/i=
pset/ip_set_hash_netportnet.c
index 8575a2c5e2..a4da39151a 100644
--- a/net/netfilter/ipset/ip_set_hash_netportnet.c
+++ b/net/netfilter/ipset/ip_set_hash_netportnet.c
@@ -87,7 +87,7 @@ hash_netportnet4_data_reset_flags(struct hash_netportnet4=
_elem *elem, u8 *flags)
=20
 static void
 hash_netportnet4_data_reset_elem(struct hash_netportnet4_elem *elem,
-=09=09=09=09 struct hash_netportnet4_elem *orig)
+=09=09=09=09 const struct hash_netportnet4_elem *orig)
 {
 =09elem->ip[1] =3D orig->ip[1];
 }
@@ -380,7 +380,7 @@ hash_netportnet6_data_reset_flags(struct hash_netportne=
t6_elem *elem, u8 *flags)
=20
 static void
 hash_netportnet6_data_reset_elem(struct hash_netportnet6_elem *elem,
-=09=09=09=09 struct hash_netportnet6_elem *orig)
+=09=09=09=09 const struct hash_netportnet6_elem *orig)
 {
 =09elem->ip[1] =3D orig->ip[1];
 }

base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
--=20
2.56.1


