Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382219;
	b=rjr3jQfxYv7TwGaLvodhj2GF/joczpC1n99TNC5kgFDf8hmiLMgTdiUtkywYTerVVqFk
	 gt7vYDkEr//g13AG2ldPvkxETrvyNXJmySVBEtdgdevbvmKic/qbfz4n97JJ9LO2OJTXV
	 jpt9KiqwgZ4etuKCfqQ3WEjSFAmSriO0OEBGuqOiaT+hFhI46KbW+RM57azrJ3MfzrWFT
	 Ct8+x5ngtSTQws4TR50oNr8/xulwWE8dAUIXfe7WipAFfly7mtv3KL5C7F/DNSKmE1+TJ
	 tyWkGQCdLf0GCWUta5PyVzzObMtK3lRh8FDRe4vEBON7luX4GVp8pj90g38D8NSzanA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=8vdtofEeABMttp8K5fUs7EgWrNW3mRTvLazsPB41T8s=;
	b=1BKjRc6RJAOakcAvdhmpOOD9gfAcPfOE242MScr8v1+Z1PbzwpUUM/4bqvkVuuS0YCPt
	 2oCVHIp4PKf8j2Q2rQS2j8BQQcc0GOPVPvacNSPDX72FMUbvB0oaSYCNPhN9CjFJzJfaq
	 XbHVbYX/vPuoeDC8XHExtET0cigVbqZrOdQitIyxkXtAT3rVjWp/lT7n6EtX8o4JQT1NS
	 rPmPN28kr35YjPpjdzi3EueCJY1aZWuhklMJRVIf+rhuChOxWM9EvhDHRA1jkCz2xcap/
	 dgD4qyumV08BsxlOcXJ1z3m0x/Hi+2CmhrKNVG4ruPLnicD868ELxJsPh9VPzcUoN3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="umf/ybg7";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEF77606A334
	for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 00:50:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEF77606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umf/ybg7
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1089864f8f.1
        for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 16:50:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797382217; x=1797987017; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8vdtofEeABMttp8K5fUs7EgWrNW3mRTvLazsPB41T8s=;
        b=umf/ybg7eSkUa2P3OepFWnfrPc8sWyskx9LhWXq7lyEYYIp3pIlUaBzv95BNHrw6HK
         GiAukfjL3ufwdFf8IiLugVoCgahWuRqTLUZEM9MP9QBXr4eqzQJfzI0MGxLqy6OVjZ0Y
         XpqyiCD+56yQsVLhBacxAoPnee2hokmx2cWYPszjsTPrdjNCU+fFPSMAmOu/cToHFpdS
         4tyr/finlf0OSjX2vrCmB68zYIEqMdQXKvz8McxRYBXK3pRl7Z47EB+OoD+hc7htKKcT
         //yrIp00pZPxhK8yu4lbtyMChXj7hDOly5POTBFQULL6oZn4DZiBFbNdUqCJ/zmWeH6y
         qc2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797382217; x=1797987017;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8vdtofEeABMttp8K5fUs7EgWrNW3mRTvLazsPB41T8s=;
        b=USfn160bB4u5rx0tHVFZ+lJ1cYs6Gjy35RHIMF6SPovxCR6ps4mpZtpmrZyuVoHgwA
         rOx/49Yv897TtNC99rk//oDf70+sWnRiMnRz9m0KdZN5INupjcEhOSFuMfwB0bEtsvpa
         HNVBDatjRGX59Q3A6S0X3yEs3wMz9plJeteNfmfgeMfkhiAl+i6P5pWQquDb67LOF7c5
         +LSXczaUJs0qDmdkjCemhf/Cl3Lj5wrqSPCdqSmrH0FRPPn8prPruelzJfdOct+SIWhn
         Ks+S5bkP/gtImxNPQ6Z4PzzKyF4OcpApkwk4k+/KV0QE58jHBdCADb0dk8LVbRx8dHgi
         bLMA==
X-Gm-Message-State: AB4q+uFk+DWlt62nKOJVLTJez42z9D6yB+87RWHwaneV1Fr/bJ3Wy7kS
	qIuOhLv5PhJL/2lwNxSZqpJkP37cNGdaNgIPJAVwJg6seDQU4M0UMBZt
X-Gm-Gg: AZFdTZfd9Um7t35jEQfG/ttviPaVVyMJNR9VXgOTfiAfuXJ9PrzzWGEwq2OzD9RfGFM
	xsgMvRoWt7nK3gCVt5CA//afiDKOsfDv/uN/zHjdElo99kp1/uSO/kHdJTxHM4A3BGZCOMhEMZW
	XNb1oijsHfEQIp+pP2tXmrP7zxr9Mxi0/MwmanbK5O8XpS9Z7uPeMv3F08WGiCOByHex1LpjKOz
	U9qer4Cw5hRieK96ApEsdl+l/WFuzAFio2qU0VQGwczuOVjPOoW/Wp3hWHBpZJok0QSVwRaADO/
	WEM97yFaH5NhYsQtGj63m9erGRtUDqP1qBCYgu0zjbtgIhJqzpb6fm5Nxp2r31IdJdSy7nwKqPu
	7ZNhTV7/X/EulnbErjz0rieze/CdtcN+ERsbzUB+rdJiumlTCCET06q+TDQHVyYdxn0NwhW/Jfm
	2HsnLWCVabpQf+tRiWPum1dsjLJxaccGYHqOf6UVN72bnIFANdfSiYCqBimu4wDpjwZMaTYW0oB
	ZFc+6Y3q30oPh+IC7EFaBjtKL5MEYJSh9hU49sO/mcAHSsPSeQdozz1zbRQY9NpPEnhiqwcjfv/
	ONAODefzj4UPvv2p1JQBFQZGrzwt9hWKwc19xxh2QwMINc0FBSuQjGPgspnxvaeevixYhWc+IUc
	GH2qQrephNWMryQbxtg==
X-Received: by 2002:a5d:588f:0:b0:48d:ff06:c626 with SMTP id ffacd0b85a97d-4ea5c7f23eemr1700400f8f.35.1797382216987;
        Tue, 15 Dec 2026 16:50:16 -0800 (PST)
Received: from smtpclient.apple ([2a02:c7c:7a6e:2800:99dc:e05f:cd85:60b3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm1903003f8f.33.2026.12.15.16.50.16
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 16:50:16 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.1\))
Subject: Re: [PATCH nft v2 1/2] cache: filter set element fetching to target
 sets
From: Thomas Coward <thomas01155@gmail.com>
In-Reply-To: <20261216-b4-setelem-cache-filter-v2-1-d63d6f9238ef@proton.me>
Date: Wed, 16 Dec 2026 00:50:05 +0000
Cc: netfilter-devel@vger.kernel.org,
 Pablo Neira Ayuso <pablo@netfilter.org>,
 Florian Westphal <fw@strlen.de>,
 Phil Sutter <phil@nwl.cc>
Content-Transfer-Encoding: quoted-printable
Message-Id: <33E3BC89-55FB-4B3B-9A65-1EEF32968993@gmail.com>
References: <20261216-b4-setelem-cache-filter-v2-0-d63d6f9238ef@proton.me>
 <20261216-b4-setelem-cache-filter-v2-1-d63d6f9238ef@proton.me>
To: sppmaster@proton.me
X-Mailer: Apple Mail (2.3864.700.51.1.1)

Hi sppmaster,

Thank you so much for turning v2 around so quickly, and for also
catching the non-auto-merge interval cases during your audit. This fix
makes a huge difference on OpenWrt routers running large blocklists.

I tested v2 patch 1/2 on both nftables 1.1.7 and a backport to 1.1.6 in
an arm64 OpenWrt VM (Linux 6.12.121) with 100,000 unrelated interval
elements loaded (80k IPv4 + 20k IPv6).

The speedup is dramatic: single-set add/get operations dropped from
~182-195 ms median down to ~0.10-0.17 ms (over a 1000x reduction in the
VM), with zero dumps of the unrelated 100k-element sets.

The mixed-batch reproducer now matches stock 1.1.7 and 1.1.6, along with
adjacent/subset auto-merge, non-auto-merge add set / table / add map
overlap checks, JSON input, define/typeof set declarations, persistent
libnftables contexts, and 15 upstream interval fixtures.

Tested-by: Thomas Coward <thomas01155@gmail.com>

Thanks again for all your work on this!

Cheers,
Tom (OddBlueDog)

> On 15 Dec 2026, at 23:17, sppmaster via B4 Relay =
<devnull+sppmaster.proton.me@kernel.org> wrote:
>=20
> From: sppmaster <sppmaster@proton.me>
>=20
> For add/create/delete/destroy/get element commands and table =
declarations
> containing auto-merge interval sets, nft_cache_evaluate() requests
> NFT_CACHE_SETELEM_MAYBE or NFT_CACHE_SETELEM without narrowing the =
cache
> filter to the affected set(s).
>=20
> In cache_init_objects(), this causes libnftables to dump every =
non-concat
> interval set across every table in the kernel (for example large =
blocklist
> sets containing tens of thousands of elements) on every element =
update,
> even when targeting a single small set or a non-interval hash set.
>=20
> Track required sets in filter->obj alongside flush exclusions (with =
flush
> exclusions taking precedence) and enable setelem_only filtering =
whenever
> every command requiring set elements specifies its target set(s). Also
> collect non-concat interval sets with initial elements from add/create
> set/map and table declarations so mixed batches retain both auto-merge
> and userspace interval-overlap checks when another command requests =
the
> element cache.
>=20
> When all commands in a batch are set-element operations on a single =
table
> (or a single set), also narrow filter->list accordingly. Set
> NFT_CACHE_REFRESH whenever either filter is active so persistent =
nft_ctx
> users never reuse a partially populated cache.
>=20
> Closes: https://bugzilla.netfilter.org/show_bug.cgi?id=3D1735
> Signed-off-by: sppmaster <sppmaster@proton.me>
> ---
> include/cache.h |   8 +++
> src/cache.c     | 187 =
++++++++++++++++++++++++++++++++++++++++++++++++++++----
> 2 files changed, 182 insertions(+), 13 deletions(-)
>=20
> diff --git a/include/cache.h b/include/cache.h
> index c969534..81fcdf0 100644
> --- a/include/cache.h
> +++ b/include/cache.h
> @@ -40,11 +40,17 @@ enum cache_level_flags {
> NFT_CACHE_FLUSHED =3D (1 << 31),
> };
>=20
> +enum nft_filter_obj_flags {
> + NFT_FILTER_SETELEM_SKIP =3D (1 << 0),
> + NFT_FILTER_SETELEM_NEED =3D (1 << 1),
> +};
> +
> struct nft_filter_obj {
> struct list_head list;
> uint32_t family;
> const char *table;
> const char *set;
> + unsigned int flags;
> };
>=20
> #define NFT_CACHE_HSIZE 8192
> @@ -70,6 +76,8 @@ struct nft_cache_filter {
> bool rule;
> bool elem;
> } reset;
> +
> + bool setelem_only;
> };
>=20
> struct nft_cache;
> diff --git a/src/cache.c b/src/cache.c
> index 3fb952e..b56c007 100644
> --- a/src/cache.c
> +++ b/src/cache.c
> @@ -125,36 +125,62 @@ void nft_cache_filter_fini(struct =
nft_cache_filter *filter)
> free(filter);
> }
>=20
> -static void cache_filter_add(struct nft_cache_filter *filter,
> -     const struct cmd *cmd)
> +static void cache_filter_add(struct nft_cache_filter *filter, =
uint32_t family,
> +     const char *table, const char *set,
> +     unsigned int flags)
> {
> struct nft_filter_obj *obj;
> uint32_t hash;
>=20
> + if (!table || !set)
> + return;
> +
> + hash =3D djb_hash(set) % NFT_CACHE_HSIZE;
> + list_for_each_entry(obj, &filter->obj[hash].head, list) {
> + if (obj->family =3D=3D family &&
> +    !strcmp(obj->table, table) &&
> +    !strcmp(obj->set, set)) {
> + obj->flags |=3D flags;
> + return;
> + }
> + }
> +
> obj =3D xmalloc(sizeof(struct nft_filter_obj));
> - obj->family =3D cmd->handle.family;
> - obj->table =3D cmd->handle.table.name;
> - obj->set =3D cmd->handle.set.name;
> + obj->family =3D family;
> + obj->table =3D table;
> + obj->set =3D set;
> + obj->flags =3D flags;
>=20
> - hash =3D djb_hash(cmd->handle.set.name) % NFT_CACHE_HSIZE;
> list_add_tail(&obj->list, &filter->obj[hash].head);
> }
>=20
> -static bool cache_filter_find(const struct nft_cache_filter *filter,
> -      const struct handle *handle)
> +static bool cache_filter_skip_setelem(const struct nft_cache_filter =
*filter,
> +      const struct handle *handle)
> {
> struct nft_filter_obj *obj;
> + unsigned int flags =3D 0;
> uint32_t hash;
>=20
> + if (!filter)
> + return false;
> +
> hash =3D djb_hash(handle->set.name) % NFT_CACHE_HSIZE;
>=20
> list_for_each_entry(obj, &filter->obj[hash].head, list) {
> if (obj->family =3D=3D handle->family &&
>    !strcmp(obj->table, handle->table.name) &&
> -    !strcmp(obj->set, handle->set.name))
> - return true;
> +    !strcmp(obj->set, handle->set.name)) {
> + flags =3D obj->flags;
> + break;
> + }
> }
>=20
> + if (flags & NFT_FILTER_SETELEM_SKIP)
> + return true;
> +
> + if (filter->setelem_only && !(flags & NFT_FILTER_SETELEM_NEED))
> + return true;
> +
> return false;
> }
>=20
> @@ -166,7 +192,9 @@ static unsigned int evaluate_cache_flush(struct =
cmd *cmd, unsigned int flags,
> case CMD_OBJ_MAP:
> case CMD_OBJ_METER:
> flags |=3D NFT_CACHE_SET;
> - cache_filter_add(filter, cmd);
> + cache_filter_add(filter, cmd->handle.family,
> + cmd->handle.table.name, cmd->handle.set.name,
> + NFT_FILTER_SETELEM_SKIP);
> break;
> case CMD_OBJ_RULESET:
> flags |=3D NFT_CACHE_FLUSHED;
> @@ -483,6 +511,76 @@ err_name_too_long:
> return -1;
> }
>=20
> +static bool set_needs_setelem_cache(const struct set *set)
> +{
> + if (!set || !set->init)
> + return false;
> + if (!set_is_interval(set->flags))
> + return false;
> + if (set->key && set->key->etype =3D=3D EXPR_CONCAT)
> + return false;
> +
> + return true;
> +}
> +
> +static bool setelem_filter_add(const struct cmd *cmd,
> +       struct nft_cache_filter *filter)
> +{
> + const char *table, *set_name;
> + uint32_t family;
> + struct set *set;
> +
> + switch (cmd->obj) {
> + case CMD_OBJ_ELEMENTS:
> + if (!cmd->handle.table.name || !cmd->handle.set.name)
> + return false;
> +
> + cache_filter_add(filter, cmd->handle.family,
> + cmd->handle.table.name, cmd->handle.set.name,
> + NFT_FILTER_SETELEM_NEED);
> + return true;
> + case CMD_OBJ_SET:
> + case CMD_OBJ_MAP:
> + if (!set_needs_setelem_cache(cmd->set))
> + return true;
> +
> + family =3D cmd->handle.family ? cmd->handle.family :
> +      cmd->set->handle.family;
> + table =3D cmd->handle.table.name ? cmd->handle.table.name :
> + cmd->set->handle.table.name;
> + set_name =3D cmd->handle.set.name ? cmd->handle.set.name :
> +  cmd->set->handle.set.name;
> + if (!table || !set_name)
> + return false;
> +
> + cache_filter_add(filter, family, table, set_name,
> + NFT_FILTER_SETELEM_NEED);
> + return true;
> + case CMD_OBJ_TABLE:
> + if (!cmd->table)
> + return true;
> +
> + family =3D cmd->handle.family ? cmd->handle.family :
> +      cmd->table->handle.family;
> + table =3D cmd->handle.table.name ? cmd->handle.table.name :
> + cmd->table->handle.table.name;
> +
> + list_for_each_entry(set, &cmd->table->sets, list) {
> + if (!set_needs_setelem_cache(set))
> + continue;
> + if (!table || !set->handle.set.name)
> + return false;
> +
> + cache_filter_add(filter, family, table,
> + set->handle.set.name,
> + NFT_FILTER_SETELEM_NEED);
> + }
> + return true;
> + default:
> + return false;
> + }
> +}
> +
> static void reset_filter(struct nft_cache_filter *filter)
> {
> memset(&filter->list, 0, sizeof(filter->list));
> @@ -494,11 +592,19 @@ int nft_cache_evaluate(struct nft_ctx *nft, =
struct list_head *cmds,
>       unsigned int *pflags)
> {
> unsigned int flags, batch_flags =3D NFT_CACHE_EMPTY;
> + bool only_setelems =3D !list_empty(cmds);
> + bool same_table =3D true, same_set =3D true;
> + bool setelem_only =3D true;
> + uint32_t elem_family =3D NFPROTO_UNSPEC;
> + const char *elem_table =3D NULL;
> + const char *elem_set =3D NULL;
> struct cmd *cmd;
>=20
> assert(filter);
>=20
> list_for_each_entry(cmd, cmds, list) {
> + bool handled_setelem =3D false;
> +
> if (nft_handle_validate(cmd, msgs) < 0)
> return -1;
>=20
> @@ -510,6 +616,14 @@ int nft_cache_evaluate(struct nft_ctx *nft, =
struct list_head *cmds,
> case CMD_INSERT:
> case CMD_CREATE:
> flags =3D evaluate_cache_add(cmd, flags);
> + if (flags & NFT_CACHE_SETELEM_MAYBE)
> + handled_setelem =3D setelem_filter_add(cmd, filter);
> + else if (cmd->obj =3D=3D CMD_OBJ_SET ||
> + cmd->obj =3D=3D CMD_OBJ_MAP ||
> + cmd->obj =3D=3D CMD_OBJ_TABLE) {
> + if (!setelem_filter_add(cmd, filter))
> + setelem_only =3D false;
> + }
> break;
> case CMD_REPLACE: /* only for rule */
> flags =3D NFT_CACHE_TABLE | NFT_CACHE_SET;
> @@ -517,9 +631,13 @@ int nft_cache_evaluate(struct nft_ctx *nft, =
struct list_head *cmds,
> case CMD_DELETE:
> case CMD_DESTROY:
> flags =3D evaluate_cache_del(cmd, flags);
> + if (flags & NFT_CACHE_SETELEM_MAYBE)
> + handled_setelem =3D setelem_filter_add(cmd, filter);
> break;
> case CMD_GET:
> flags =3D evaluate_cache_get(cmd, flags);
> + if (flags & NFT_CACHE_SETELEM_BIT)
> + handled_setelem =3D setelem_filter_add(cmd, filter);
> break;
> case CMD_RESET:
> if (nft->check)
> @@ -546,8 +664,51 @@ int nft_cache_evaluate(struct nft_ctx *nft, =
struct list_head *cmds,
> default:
> break;
> }
> +
> + if ((flags & (NFT_CACHE_SETELEM_BIT | NFT_CACHE_SETELEM_MAYBE)) &&
> +    !handled_setelem)
> + setelem_only =3D false;
> +
> + if (only_setelems) {
> + if ((cmd->op =3D=3D CMD_ADD || cmd->op =3D=3D CMD_CREATE ||
> +     cmd->op =3D=3D CMD_DELETE || cmd->op =3D=3D CMD_DESTROY ||
> +     cmd->op =3D=3D CMD_GET) &&
> +    cmd->obj =3D=3D CMD_OBJ_ELEMENTS &&
> +    cmd->handle.table.name && cmd->handle.set.name) {
> + if (!elem_table) {
> + elem_family =3D cmd->handle.family;
> + elem_table =3D cmd->handle.table.name;
> + elem_set =3D cmd->handle.set.name;
> + } else if (cmd->handle.family !=3D elem_family ||
> +   strcmp(cmd->handle.table.name, elem_table)) {
> + same_table =3D false;
> + same_set =3D false;
> + } else if (same_set &&
> +   strcmp(cmd->handle.set.name, elem_set)) {
> + same_set =3D false;
> + }
> + } else {
> + only_setelems =3D false;
> + }
> + }
> +
> batch_flags |=3D flags;
> }
> +
> + if (only_setelems && same_table) {
> + filter->list.family =3D elem_family;
> + filter->list.table =3D elem_table;
> + if (same_set)
> + filter->list.set =3D elem_set;
> + batch_flags |=3D NFT_CACHE_REFRESH;
> + }
> +
> + if (setelem_only &&
> +    (batch_flags & (NFT_CACHE_SETELEM_BIT | =
NFT_CACHE_SETELEM_MAYBE))) {
> + filter->setelem_only =3D true;
> + batch_flags |=3D NFT_CACHE_REFRESH;
> + }
> +
> *pflags =3D batch_flags;
>=20
> return 0;
> @@ -1186,7 +1347,7 @@ static int cache_init_objects(struct netlink_ctx =
*ctx, unsigned int flags,
> }
> if (flags & NFT_CACHE_SETELEM_BIT) {
> list_for_each_entry(set, &table->set_cache.list, cache.list) {
> - if (cache_filter_find(filter, &set->handle))
> + if (cache_filter_skip_setelem(filter, &set->handle))
> continue;
> if (!set_is_anonymous(set->flags) &&
>    flags & NFT_CACHE_TERSE)
> @@ -1199,7 +1360,7 @@ static int cache_init_objects(struct netlink_ctx =
*ctx, unsigned int flags,
> }
> } else if (flags & NFT_CACHE_SETELEM_MAYBE) {
> list_for_each_entry(set, &table->set_cache.list, cache.list) {
> - if (cache_filter_find(filter, &set->handle))
> + if (cache_filter_skip_setelem(filter, &set->handle))
> continue;
>=20
> if (!set_is_non_concat_range(set))
>=20
> --=20
> 2.53.0
>=20
>=20

