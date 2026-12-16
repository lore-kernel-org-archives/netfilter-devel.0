Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383873;
	b=dRhRf2aLwnBubjh7uHpaJhixZ+DltPn/c7iSGOzuA7VF34Kg0VI25OvVMPaTHyYHkTeX
	 VZoMajuRDeNAcU455ASuJGN3ZXvNZ3ZSIKthghIrzaxEcianlgjrWNdvG1XVLNs9TIH38
	 ek6Gd72BbHrufzUddp8CGrLF33BEkUwS249eC8wU38f/hNRoCTf5b2Ek5sojMrG9dCRdt
	 +UbeK7KClPdkNAsruCwZkuNMdnZ/edtJJCoIW6JYtX0fkfTySBpzi5io/Agr6lO42ca/l
	 R/HdbzN0Gg+C0rlERZiV4Qq4pqhN3RuT8N1f2FRHm6/0xjzVy5VxSIUpqjeCX/XJtzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383873;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=gyttsArK9Leq/0uK8e4caa8BUN5hjU1ZHAaoXxf9Egg=;
	b=hZm4K1Fz9G3q0cSIAvkQ3UAktMuhSoZw0fO0/x3BZLSAQUcpqh9CmYB5X+KvVyo1WLtk
	 zqNKXQnSwSDqK17sLc0RS/cKLhiWnaP00r4SAiiVJZ4gHn0GblC4L/b12m+zULS4Ccncm
	 lEo1Z9JSpzFycolM4itWxegJLtGXe13RKxZobwsVgRMemq9RrhmhZK7HIdMdvRiMP+0Ne
	 DFe1wL5P9t+WOKFydj85sUbMv0Gh2Daho9aKTkmLZZ0/2y0hTqmQneaUbrlrXp26wbx3l
	 BgbAsqIPRhkqrL1LWJZ1bFCFIz+hrBeF80F1yik1T7UwaqwFzVAzJIT2hiPwnwY5mCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=dYYDrIun;
	arc=none smtp.remote-ip=79.135.106.98
Received: from mail-10698.protonmail.ch (mail-10698.protonmail.ch [79.135.106.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B3D5606A31F
	for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 01:17:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B3D5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=dYYDrIun
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797383868; x=1797643068;
	bh=gyttsArK9Leq/0uK8e4caa8BUN5hjU1ZHAaoXxf9Egg=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=dYYDrIunkjOe82kP8u7iqBolH9Z0jRxQdqNtCiwG3b3x4btP1LHmqQ/PadaZ9i32Z
	 Be7esYq+yiTr3srfn15SIN0PJNkmfEU56ZmhfTe5OH3vUTpPNWcSgOwFgP/g1G623a
	 WQAv1cGK1fDwq8qkzUQMqZBkcesdQGzWRe0Cmcx5+8un26O9Jbese9zW3JXEYQHlZT
	 IHRDpwkrRu9zaHU6/5gY2Dsnkohov20wy4WF9tPMYoeLzJciW8S6wTFWCRhEW6qt4L
	 +au/qapo1K1yQZ9iZecXtxvTuzIBE1ZGuyyawckUy1U+qMM3vUKyWuGefPHKO9s4zh
	 WfB/Qm5ZksjNw==
Date: Wed, 16 Dec 2026 01:17:44 +0000
To: Thomas Coward <thomas01155@gmail.com>
From: SP <sppmaster@proton.me>
Cc: netfilter-devel@vger.kernel.org, Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>
Subject: Re: [PATCH nft v2 1/2] cache: filter set element fetching to target sets
Message-ID: <bLcXDaPqvf864O_YUVu6lJITSu20I8tPGo3emlI2OsqqIk289XJOEJ9f7woS_9kJKQ38QEWQ_O5AAfS-uwKutIC6ZZN5bN6D04Pt08GK8q4=@proton.me>
In-Reply-To: <33E3BC89-55FB-4B3B-9A65-1EEF32968993@gmail.com>
References: <20261216-b4-setelem-cache-filter-v2-0-d63d6f9238ef@proton.me> <20261216-b4-setelem-cache-filter-v2-1-d63d6f9238ef@proton.me> <33E3BC89-55FB-4B3B-9A65-1EEF32968993@gmail.com>
Feedback-ID: 119952476:user:proton
X-Pm-Message-ID: d6b4c385da8a0b4768cbc081c18033420c48418b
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

Hi Tom,

Thanks a lot for running such a thorough verification across both 1.1.7
and 1.1.6 (including JSON, maps, define/typeof, and persistent contexts)
and for the Tested-by!

I've credited you as a Tested-by here
https://github.com/openwrt/openwrt/pull/27427#issuecomment-7753596360

Best regards,
sppmaster



Sent with Proton Mail secure email.

On Wednesday, December 16th, 2026 at 2:50, Thomas Coward <thomas01155@gmail=
.com> wrote:

> Hi sppmaster,
>=20
> Thank you so much for turning v2 around so quickly, and for also
> catching the non-auto-merge interval cases during your audit. This fix
> makes a huge difference on OpenWrt routers running large blocklists.
>=20
> I tested v2 patch 1/2 on both nftables 1.1.7 and a backport to 1.1.6 in
> an arm64 OpenWrt VM (Linux 6.12.121) with 100,000 unrelated interval
> elements loaded (80k IPv4 + 20k IPv6).
>=20
> The speedup is dramatic: single-set add/get operations dropped from
> ~182-195 ms median down to ~0.10-0.17 ms (over a 1000x reduction in the
> VM), with zero dumps of the unrelated 100k-element sets.
>=20
> The mixed-batch reproducer now matches stock 1.1.7 and 1.1.6, along with
> adjacent/subset auto-merge, non-auto-merge add set / table / add map
> overlap checks, JSON input, define/typeof set declarations, persistent
> libnftables contexts, and 15 upstream interval fixtures.
>=20
> Tested-by: Thomas Coward <thomas01155@gmail.com>
>=20
> Thanks again for all your work on this!
>=20
> Cheers,
> Tom (OddBlueDog)
>=20
> > On 15 Dec 2026, at 23:17, sppmaster via B4 Relay <devnull+sppmaster.pro=
ton.me@kernel.org> wrote:
> >
> > From: sppmaster <sppmaster@proton.me>
> >
> > For add/create/delete/destroy/get element commands and table declaratio=
ns
> > containing auto-merge interval sets, nft_cache_evaluate() requests
> > NFT_CACHE_SETELEM_MAYBE or NFT_CACHE_SETELEM without narrowing the cach=
e
> > filter to the affected set(s).
> >
> > In cache_init_objects(), this causes libnftables to dump every non-conc=
at
> > interval set across every table in the kernel (for example large blockl=
ist
> > sets containing tens of thousands of elements) on every element update,
> > even when targeting a single small set or a non-interval hash set.
> >
> > Track required sets in filter->obj alongside flush exclusions (with flu=
sh
> > exclusions taking precedence) and enable setelem_only filtering wheneve=
r
> > every command requiring set elements specifies its target set(s). Also
> > collect non-concat interval sets with initial elements from add/create
> > set/map and table declarations so mixed batches retain both auto-merge
> > and userspace interval-overlap checks when another command requests the
> > element cache.
> >
> > When all commands in a batch are set-element operations on a single tab=
le
> > (or a single set), also narrow filter->list accordingly. Set
> > NFT_CACHE_REFRESH whenever either filter is active so persistent nft_ct=
x
> > users never reuse a partially populated cache.
> >
> > Closes: https://bugzilla.netfilter.org/show_bug.cgi?id=3D1735
> > Signed-off-by: sppmaster <sppmaster@proton.me>
> > ---
> > include/cache.h |   8 +++
> > src/cache.c     | 187 +++++++++++++++++++++++++++++++++++++++++++++++++=
+++----
> > 2 files changed, 182 insertions(+), 13 deletions(-)
> >
> > diff --git a/include/cache.h b/include/cache.h
> > index c969534..81fcdf0 100644
> > --- a/include/cache.h
> > +++ b/include/cache.h
> > @@ -40,11 +40,17 @@ enum cache_level_flags {
> > NFT_CACHE_FLUSHED =3D (1 << 31),
> > };
> >
> > +enum nft_filter_obj_flags {
> > + NFT_FILTER_SETELEM_SKIP =3D (1 << 0),
> > + NFT_FILTER_SETELEM_NEED =3D (1 << 1),
> > +};
> > +
> > struct nft_filter_obj {
> > struct list_head list;
> > uint32_t family;
> > const char *table;
> > const char *set;
> > + unsigned int flags;
> > };
> >
> > #define NFT_CACHE_HSIZE 8192
> > @@ -70,6 +76,8 @@ struct nft_cache_filter {
> > bool rule;
> > bool elem;
> > } reset;
> > +
> > + bool setelem_only;
> > };
> >
> > struct nft_cache;
> > diff --git a/src/cache.c b/src/cache.c
> > index 3fb952e..b56c007 100644
> > --- a/src/cache.c
> > +++ b/src/cache.c
> > @@ -125,36 +125,62 @@ void nft_cache_filter_fini(struct nft_cache_filte=
r *filter)
> > free(filter);
> > }
> >
> > -static void cache_filter_add(struct nft_cache_filter *filter,
> > -     const struct cmd *cmd)
> > +static void cache_filter_add(struct nft_cache_filter *filter, uint32_t=
 family,
> > +     const char *table, const char *set,
> > +     unsigned int flags)
> > {
> > struct nft_filter_obj *obj;
> > uint32_t hash;
> >
> > + if (!table || !set)
> > + return;
> > +
> > + hash =3D djb_hash(set) % NFT_CACHE_HSIZE;
> > + list_for_each_entry(obj, &filter->obj[hash].head, list) {
> > + if (obj->family =3D=3D family &&
> > +    !strcmp(obj->table, table) &&
> > +    !strcmp(obj->set, set)) {
> > + obj->flags |=3D flags;
> > + return;
> > + }
> > + }
> > +
> > obj =3D xmalloc(sizeof(struct nft_filter_obj));
> > - obj->family =3D cmd->handle.family;
> > - obj->table =3D cmd->handle.table.name;
> > - obj->set =3D cmd->handle.set.name;
> > + obj->family =3D family;
> > + obj->table =3D table;
> > + obj->set =3D set;
> > + obj->flags =3D flags;
> >
> > - hash =3D djb_hash(cmd->handle.set.name) % NFT_CACHE_HSIZE;
> > list_add_tail(&obj->list, &filter->obj[hash].head);
> > }
> >
> > -static bool cache_filter_find(const struct nft_cache_filter *filter,
> > -      const struct handle *handle)
> > +static bool cache_filter_skip_setelem(const struct nft_cache_filter *f=
ilter,
> > +      const struct handle *handle)
> > {
> > struct nft_filter_obj *obj;
> > + unsigned int flags =3D 0;
> > uint32_t hash;
> >
> > + if (!filter)
> > + return false;
> > +
> > hash =3D djb_hash(handle->set.name) % NFT_CACHE_HSIZE;
> >
> > list_for_each_entry(obj, &filter->obj[hash].head, list) {
> > if (obj->family =3D=3D handle->family &&
> >    !strcmp(obj->table, handle->table.name) &&
> > -    !strcmp(obj->set, handle->set.name))
> > - return true;
> > +    !strcmp(obj->set, handle->set.name)) {
> > + flags =3D obj->flags;
> > + break;
> > + }
> > }
> >
> > + if (flags & NFT_FILTER_SETELEM_SKIP)
> > + return true;
> > +
> > + if (filter->setelem_only && !(flags & NFT_FILTER_SETELEM_NEED))
> > + return true;
> > +
> > return false;
> > }
> >
> > @@ -166,7 +192,9 @@ static unsigned int evaluate_cache_flush(struct cmd=
 *cmd, unsigned int flags,
> > case CMD_OBJ_MAP:
> > case CMD_OBJ_METER:
> > flags |=3D NFT_CACHE_SET;
> > - cache_filter_add(filter, cmd);
> > + cache_filter_add(filter, cmd->handle.family,
> > + cmd->handle.table.name, cmd->handle.set.name,
> > + NFT_FILTER_SETELEM_SKIP);
> > break;
> > case CMD_OBJ_RULESET:
> > flags |=3D NFT_CACHE_FLUSHED;
> > @@ -483,6 +511,76 @@ err_name_too_long:
> > return -1;
> > }
> >
> > +static bool set_needs_setelem_cache(const struct set *set)
> > +{
> > + if (!set || !set->init)
> > + return false;
> > + if (!set_is_interval(set->flags))
> > + return false;
> > + if (set->key && set->key->etype =3D=3D EXPR_CONCAT)
> > + return false;
> > +
> > + return true;
> > +}
> > +
> > +static bool setelem_filter_add(const struct cmd *cmd,
> > +       struct nft_cache_filter *filter)
> > +{
> > + const char *table, *set_name;
> > + uint32_t family;
> > + struct set *set;
> > +
> > + switch (cmd->obj) {
> > + case CMD_OBJ_ELEMENTS:
> > + if (!cmd->handle.table.name || !cmd->handle.set.name)
> > + return false;
> > +
> > + cache_filter_add(filter, cmd->handle.family,
> > + cmd->handle.table.name, cmd->handle.set.name,
> > + NFT_FILTER_SETELEM_NEED);
> > + return true;
> > + case CMD_OBJ_SET:
> > + case CMD_OBJ_MAP:
> > + if (!set_needs_setelem_cache(cmd->set))
> > + return true;
> > +
> > + family =3D cmd->handle.family ? cmd->handle.family :
> > +      cmd->set->handle.family;
> > + table =3D cmd->handle.table.name ? cmd->handle.table.name :
> > + cmd->set->handle.table.name;
> > + set_name =3D cmd->handle.set.name ? cmd->handle.set.name :
> > +  cmd->set->handle.set.name;
> > + if (!table || !set_name)
> > + return false;
> > +
> > + cache_filter_add(filter, family, table, set_name,
> > + NFT_FILTER_SETELEM_NEED);
> > + return true;
> > + case CMD_OBJ_TABLE:
> > + if (!cmd->table)
> > + return true;
> > +
> > + family =3D cmd->handle.family ? cmd->handle.family :
> > +      cmd->table->handle.family;
> > + table =3D cmd->handle.table.name ? cmd->handle.table.name :
> > + cmd->table->handle.table.name;
> > +
> > + list_for_each_entry(set, &cmd->table->sets, list) {
> > + if (!set_needs_setelem_cache(set))
> > + continue;
> > + if (!table || !set->handle.set.name)
> > + return false;
> > +
> > + cache_filter_add(filter, family, table,
> > + set->handle.set.name,
> > + NFT_FILTER_SETELEM_NEED);
> > + }
> > + return true;
> > + default:
> > + return false;
> > + }
> > +}
> > +
> > static void reset_filter(struct nft_cache_filter *filter)
> > {
> > memset(&filter->list, 0, sizeof(filter->list));
> > @@ -494,11 +592,19 @@ int nft_cache_evaluate(struct nft_ctx *nft, struc=
t list_head *cmds,
> >       unsigned int *pflags)
> > {
> > unsigned int flags, batch_flags =3D NFT_CACHE_EMPTY;
> > + bool only_setelems =3D !list_empty(cmds);
> > + bool same_table =3D true, same_set =3D true;
> > + bool setelem_only =3D true;
> > + uint32_t elem_family =3D NFPROTO_UNSPEC;
> > + const char *elem_table =3D NULL;
> > + const char *elem_set =3D NULL;
> > struct cmd *cmd;
> >
> > assert(filter);
> >
> > list_for_each_entry(cmd, cmds, list) {
> > + bool handled_setelem =3D false;
> > +
> > if (nft_handle_validate(cmd, msgs) < 0)
> > return -1;
> >
> > @@ -510,6 +616,14 @@ int nft_cache_evaluate(struct nft_ctx *nft, struct=
 list_head *cmds,
> > case CMD_INSERT:
> > case CMD_CREATE:
> > flags =3D evaluate_cache_add(cmd, flags);
> > + if (flags & NFT_CACHE_SETELEM_MAYBE)
> > + handled_setelem =3D setelem_filter_add(cmd, filter);
> > + else if (cmd->obj =3D=3D CMD_OBJ_SET ||
> > + cmd->obj =3D=3D CMD_OBJ_MAP ||
> > + cmd->obj =3D=3D CMD_OBJ_TABLE) {
> > + if (!setelem_filter_add(cmd, filter))
> > + setelem_only =3D false;
> > + }
> > break;
> > case CMD_REPLACE: /* only for rule */
> > flags =3D NFT_CACHE_TABLE | NFT_CACHE_SET;
> > @@ -517,9 +631,13 @@ int nft_cache_evaluate(struct nft_ctx *nft, struct=
 list_head *cmds,
> > case CMD_DELETE:
> > case CMD_DESTROY:
> > flags =3D evaluate_cache_del(cmd, flags);
> > + if (flags & NFT_CACHE_SETELEM_MAYBE)
> > + handled_setelem =3D setelem_filter_add(cmd, filter);
> > break;
> > case CMD_GET:
> > flags =3D evaluate_cache_get(cmd, flags);
> > + if (flags & NFT_CACHE_SETELEM_BIT)
> > + handled_setelem =3D setelem_filter_add(cmd, filter);
> > break;
> > case CMD_RESET:
> > if (nft->check)
> > @@ -546,8 +664,51 @@ int nft_cache_evaluate(struct nft_ctx *nft, struct=
 list_head *cmds,
> > default:
> > break;
> > }
> > +
> > + if ((flags & (NFT_CACHE_SETELEM_BIT | NFT_CACHE_SETELEM_MAYBE)) &&
> > +    !handled_setelem)
> > + setelem_only =3D false;
> > +
> > + if (only_setelems) {
> > + if ((cmd->op =3D=3D CMD_ADD || cmd->op =3D=3D CMD_CREATE ||
> > +     cmd->op =3D=3D CMD_DELETE || cmd->op =3D=3D CMD_DESTROY ||
> > +     cmd->op =3D=3D CMD_GET) &&
> > +    cmd->obj =3D=3D CMD_OBJ_ELEMENTS &&
> > +    cmd->handle.table.name && cmd->handle.set.name) {
> > + if (!elem_table) {
> > + elem_family =3D cmd->handle.family;
> > + elem_table =3D cmd->handle.table.name;
> > + elem_set =3D cmd->handle.set.name;
> > + } else if (cmd->handle.family !=3D elem_family ||
> > +   strcmp(cmd->handle.table.name, elem_table)) {
> > + same_table =3D false;
> > + same_set =3D false;
> > + } else if (same_set &&
> > +   strcmp(cmd->handle.set.name, elem_set)) {
> > + same_set =3D false;
> > + }
> > + } else {
> > + only_setelems =3D false;
> > + }
> > + }
> > +
> > batch_flags |=3D flags;
> > }
> > +
> > + if (only_setelems && same_table) {
> > + filter->list.family =3D elem_family;
> > + filter->list.table =3D elem_table;
> > + if (same_set)
> > + filter->list.set =3D elem_set;
> > + batch_flags |=3D NFT_CACHE_REFRESH;
> > + }
> > +
> > + if (setelem_only &&
> > +    (batch_flags & (NFT_CACHE_SETELEM_BIT | NFT_CACHE_SETELEM_MAYBE)))=
 {
> > + filter->setelem_only =3D true;
> > + batch_flags |=3D NFT_CACHE_REFRESH;
> > + }
> > +
> > *pflags =3D batch_flags;
> >
> > return 0;
> > @@ -1186,7 +1347,7 @@ static int cache_init_objects(struct netlink_ctx =
*ctx, unsigned int flags,
> > }
> > if (flags & NFT_CACHE_SETELEM_BIT) {
> > list_for_each_entry(set, &table->set_cache.list, cache.list) {
> > - if (cache_filter_find(filter, &set->handle))
> > + if (cache_filter_skip_setelem(filter, &set->handle))
> > continue;
> > if (!set_is_anonymous(set->flags) &&
> >    flags & NFT_CACHE_TERSE)
> > @@ -1199,7 +1360,7 @@ static int cache_init_objects(struct netlink_ctx =
*ctx, unsigned int flags,
> > }
> > } else if (flags & NFT_CACHE_SETELEM_MAYBE) {
> > list_for_each_entry(set, &table->set_cache.list, cache.list) {
> > - if (cache_filter_find(filter, &set->handle))
> > + if (cache_filter_skip_setelem(filter, &set->handle))
> > continue;
> >
> > if (!set_is_non_concat_range(set))
> >
> > --
> > 2.53.0
> >
> >
>=20
> 
