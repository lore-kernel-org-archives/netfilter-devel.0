Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377319;
	b=uovnTTTi6sMJFPRwSdvL76ed/NUu+FS6B8F/9GJhQLW2BIs/Ywv3BqCKbHK5d/Eu2VbE
	 T9BiRJMviQB1j153hU/pGSl+MKWuPFARKDRhbH7b+C7sgc+hv1m0EFnXQEVyYZXVfsrkD
	 UycRbbVYZK3b80//RwNnZyvJzpVaDzo4/yJVEKXj43fSJWWjlKahO0JrVVDQRUDlmRzo6
	 lRN68vyOq3eKosro0zxBX9HFpz6oH1KQ3DqIPjZWcvnmpOlRBFTU84TNOx15iQDHh62a+
	 kU7SdPeSzi4G7w2tj8ZB0/0cPkkeW5JMPFkFNthOtPoZfIk/lZVSMrnMV0fjTL0cEXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377319;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ew4NZ06vAhoPY2cVYK+seXhOm8KL36soaKjWrN+B5M4=;
	b=FxUKLZNv0NxW5uYhhFx46pCATtTvAIUmZxcq2eopJ1eepmE2gPkbwD8tNbDLM9JDBsZh
	 T6EHKxdx858sTvnfibMjHld/YZI2gukusop7kuVbe1OF6ijSmClLUL3O9RKOoCNU9FNMA
	 goOzWsoxFEIw3Es3hHOR9RIncoEoweg8fnfD61IxtUCVrqjx9ToBUqWgLJsswdz7HbltK
	 crBLemhbC67iNP33+v2jwMs5Z9WKs2VNU3VnZC2+RzQqkaV6rGejvS26N/RAqSP/2rmUA
	 bG7U0AQ/gGybw0HPcZCrS/WHJp6CBTVY+CR5fnL1EAQUh4zUxshkVnFVcIi8mbfNMCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=hY476hb5;
	arc=none smtp.remote-ip=185.70.43.167
Received: from mail-43167.protonmail.ch (mail-43167.protonmail.ch [185.70.43.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C96606A31D
	for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 23:28:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9C96606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=hY476hb5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797377315; x=1797636515;
	bh=Ew4NZ06vAhoPY2cVYK+seXhOm8KL36soaKjWrN+B5M4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=hY476hb5Iik4r/6KzHJL8vV+KuZChMPR6hbsEaWd9Gu1t0qWzWat4BKiJdSlxT5aN
	 1GI96o/iYC/64eLmWZsuH/R6qiz3kleh7yq0gxHGSkfEJ/T/+H9+VQYe0+Fxlo++UK
	 N2XZVC+efbDWwOkJm556eHQJy4BPAATez5WkqgoMW594DcU5hDSqritpuNPnk0FJa4
	 9b4P4hpAgc11v0T0xT6HY1CDBN9gbB2IrixoiJJO54gE5VV5Abd6RhAtcB9xOBPmNB
	 wTlwSRXyKNp7jscGJE1j0vWVeX8q9PvQzheuz4/MoS8Zc8XhFdw0/SJ4iAadIhcnM0
	 7wRb3GEiQcmYQ==
Date: Tue, 15 Dec 2026 23:28:32 +0000
To: Thomas Coward <thomas01155@gmail.com>
From: SP <sppmaster@proton.me>
Cc: netfilter-devel@vger.kernel.org, Phil Sutter <phil@nwl.cc>, Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>
Subject: Re: [PATCH nft 1/2] cache: filter set element fetching to target sets
Message-ID: <HOkmJ8JAw9_mdtu_96PMjD1S0ZMo6fosS9x3EjuSeOz3UBAEE2fdSV3tVZp8_dxbJTw4_pLeK7d-iyZnWmky9PPINvmlrw98RDuhmq65K-U=@proton.me>
In-Reply-To: <2136787B-A3C5-4E1E-A8FA-C4A41DD4A7CE@gmail.com>
References: <20261211-b4-setelem-cache-filter-v1-0-c0f3b49782e1@proton.me> <20261211-b4-setelem-cache-filter-v1-1-c0f3b49782e1@proton.me> <2136787B-A3C5-4E1E-A8FA-C4A41DD4A7CE@gmail.com>
Feedback-ID: 119952476:user:proton
X-Pm-Message-ID: 45070ef408147b03da18d85f96a5ed6d8d6ba907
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

Thanks for testing v1 on OpenWrt and for the clear reproducer.

You nailed the cause: evaluate_cache_add() does not set
NFT_CACHE_SETELEM_MAYBE for CMD_OBJ_SET, so v1 never recorded `a` in
filter->obj, even though nft_cmd_expand() later turns set declarations
with initial elements into CMD_OBJ_SETELEMS -> elems_evaluate() ->
interval_set_eval().

While auditing the rest of src/cache.c and src/evaluate.c, the same
mixed-batch issue also applies to non-auto-merge interval sets with
initial elements (both `add set` and `table` declarations), since
interval_set_eval() runs set_overlap() against existing_set->init when
another command requests the element cache.

I just sent v2 (Cc'd you) which:
- collects non-concat interval sets with initial elements from
  add/create set/map and table commands in setelem_filter_add(), while
  keeping standalone `add set` cache flags unchanged;
- adds both your auto-merge mixed-batch case and the non-auto-merge
  interval-overlap mixed-batch case to
  tests/shell/testcases/cache/0012_setelem_filter_0.

Thanks again for catching this!

Best regards,
sppmaster



Sent with Proton Mail secure email.

On Tuesday, December 15th, 2026 at 23:12, Thomas Coward <thomas01155@gmail.=
com> wrote:

> > [...] enable setelem_only filtering whenever
> > every command requiring set elements specifies its target set(s).
>=20
> Thanks for working on this. The patch avoided fetching 100,000
> unrelated elements in my OpenWrt tests. In one mixed batch, v1
> also skips a set needed for auto-merge.
>=20
> This reproduces on nftables 1.1.7 with patch 1/2 applied, in an
> arm64 OpenWrt VM running Linux 6.12.121. A backport to 1.1.6 gave
> the same result. Run the two batches separately in a fresh network
> namespace.
>=20
> nft -f - <<'EOF'
> table inet t {
>     set a {
>         type ipv4_addr; flags interval; auto-merge
>         elements =3D { 192.0.2.0/25 }
>     }
>     set b { type ipv4_addr; }
> }
> EOF
>=20
> nft -d netlink -f - <<'EOF'
> add set inet t a {
>     type ipv4_addr; flags interval; auto-merge
>     elements =3D { 192.0.2.0/24 }
> }
> add element inet t b { 198.51.100.1 }
> EOF
>=20
> nft list table inet t
>=20
> With stock 1.1.7, set a grows to 192.0.2.0/24 and set b contains
> 198.51.100.1. With v1, the second batch fails with "File exists"
> on the add set command. Set a keeps its /25 and b stays empty.
>=20
> The stock debug output shows "inet t @a" before the update. That
> line is missing with v1. The add element command for b requests
> NFT_CACHE_SETELEM_MAYBE, but the separate CMD_OBJ_SET for a
> doesn't set that flag itself, so the filter only records b.
>=20
> Omitting the command for b makes the update fail on stock too.
> Using add element for both sets works with and without v1.
>=20
> Could the filter also collect auto-merge set declarations with
> initial elements when another command requests the element cache?
> Would it make sense to add this case to the test in 2/2?
>=20
> Cheers,
> Tom
>=20
> > On 11 Dec 2026, at 13:08, sppmaster <sppmaster@proton.me> wrote:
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
> > every command requiring set elements specifies its target set(s). When =
all
> > commands in a batch are set-element operations on a single table (or a
> > single set), also narrow filter->list accordingly. Set NFT_CACHE_REFRES=
H
> > whenever either filter is active so persistent nft_ctx users never reus=
e a
> > partially populated cache.
> >
> > Closes: https://bugzilla.netfilter.org/show_bug.cgi?id=3D1735
> > Signed-off-by: sppmaster <sppmaster@proton.me>
> > ---
> > include/cache.h |   8 +++
> > src/cache.c     | 148 +++++++++++++++++++++++++++++++++++++++++++++++++=
++-----
> > 2 files changed, 143 insertions(+), 13 deletions(-)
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
> > index 3fb952e..ea20e64 100644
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
> > @@ -483,6 +511,43 @@ err_name_too_long:
> > return -1;
> > }
> >
> > +static bool setelem_filter_add(const struct cmd *cmd,
> > +       struct nft_cache_filter *filter)
> > +{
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
> > + case CMD_OBJ_TABLE:
> > + if (!cmd->table)
> > + return true;
> > + if (!cmd->handle.table.name)
> > + return false;
> > +
> > + list_for_each_entry(set, &cmd->table->sets, list) {
> > + if (!set->automerge)
> > + continue;
> > + if (!set->handle.set.name)
> > + return false;
> > +
> > + cache_filter_add(filter, cmd->handle.family,
> > + cmd->handle.table.name,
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
> > @@ -494,11 +559,19 @@ int nft_cache_evaluate(struct nft_ctx *nft, struc=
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
> > @@ -510,6 +583,8 @@ int nft_cache_evaluate(struct nft_ctx *nft, struct =
list_head *cmds,
> > case CMD_INSERT:
> > case CMD_CREATE:
> > flags =3D evaluate_cache_add(cmd, flags);
> > + if (flags & NFT_CACHE_SETELEM_MAYBE)
> > + handled_setelem =3D setelem_filter_add(cmd, filter);
> > break;
> > case CMD_REPLACE: /* only for rule */
> > flags =3D NFT_CACHE_TABLE | NFT_CACHE_SET;
> > @@ -517,9 +592,13 @@ int nft_cache_evaluate(struct nft_ctx *nft, struct=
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
> > @@ -546,8 +625,51 @@ int nft_cache_evaluate(struct nft_ctx *nft, struct=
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
> > @@ -1186,7 +1308,7 @@ static int cache_init_objects(struct netlink_ctx =
*ctx, unsigned int flags,
> > }
> > if (flags & NFT_CACHE_SETELEM_BIT) {
> > list_for_each_entry(set, &table->set_cache.list, cache.list) {
> > - if (cache_filter_find(filter, &set->handle))
> > + if (cache_filter_skip_setelem(filter, &set->handle))
> > continue;
> > if (!set_is_anonymous(set->flags) &&
> >    flags & NFT_CACHE_TERSE)
> > @@ -1199,7 +1321,7 @@ static int cache_init_objects(struct netlink_ctx =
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
