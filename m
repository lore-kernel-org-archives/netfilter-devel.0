Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636990;
	b=WqUSeV4H51nVHCjRTvmAVFaBlm2CNTOHil0M0QCRuX/onLWkNTjirMKFizIst8/skL5E
	 +rZvDVZkphZYT0wSqBlpwdOf7wzurmaMibWL2aZwTGuqPdB3/kyRfjVNa7RW6ZExlrYU/
	 m3dXvWPrLbEp6lN7uKtwy+WBvapFfn1hzdYdFq1WW1IFOCWkBM4RnbT8th+bN+RJXembx
	 TQ+dHQT7IAVVuVxq6JJnFaMFZEJ9j68nn6F3Ubhd5PX5EZPCU5s6h2iobXeW+Zs5JC0P6
	 kCp3a5B8moP16OOqh/Wo4TZo3K3+t6eEPRA0KdZCudK1Ln8kHRa6qHn3SctoLAgPV3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636990;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z8cGhJO9/SoFe/KLcCgK21v34h/gofSLxjkXIZAYBo4=;
	b=vio5xRzUdJCpoH92o+TTQD1BMpePEls/9X2sGDKXOaT1yexqz1WKk6ZC+DOWufw1d+eq
	 onDK2gpBNkysrwOCTNZWkt3A79tV4a4uIK9PL+uQXnVWA9E4FtTfENw1IOwZ+ZWPEhF3v
	 B32PXmNgcsGPCXw9XSbnSL3kKAWTfnNkOeBIc3l+qmjfKLBAG/fp6ypzlCVv/OFkrqcKS
	 f5wLwvH/7nPnFM/RpYZeX881skAtnyrHibcQHNVarbx1Iq1whJxOLua52o/ITRhGKQNqL
	 ae55DxsPaw2u643BW+XVirZOSDRQblqEqhQFcXm2yHrGSgHCnPH8x5MmQwm7fYxBf6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F8F1606A682
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 13:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F8F1606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 1D71E603C7; Wed, 30 Dec 2026 14:23:07 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH lnftnl 00/10] LLM fixes, part 1
Date: Wed, 30 Dec 2026 14:22:47 +0100
Message-ID: <20261230132257.26319-1-fw@strlen.de>
X-Mailer: git-send-email 2.56.1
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

LLM findings.  Most of these are harmless because this
requires API users to ab(use) the library in certain ways,
e.g. calling nftnl_chain_list_lookup_byname() after un-setting
chain name via nftnl_chain_unset() results in UaF.

I consider those latent heisenbugs, so I would prefer to
make libnftnl more tolerant.

Florian Westphal (10):
  src: set_elem: unlink elements from list before freeing
  src: batch: fix uint32_t overflow in page buffer allocation
  src: udata: fix out-of-bounds read in attribute iterators
  src: str_array: fix use-after-free in nftnl_str_array_set()
  src: set: fix use-after-free in nftnl_set_list_lookup_byname()
  src: make nftnl_*_set_array() argument const-correct
  src: batch: fix silent drop of messages larger than page_size
  src: set_elem: fix invalid free in nftnl_set_elem_free()
  src: chain: fix use-after-free in nftnl_chain_list_lookup_byname()
  expr: immediate: fix invalid free in nftnl_expr_immediate_free()

 include/libnftnl/chain.h     |  3 +-
 include/libnftnl/flowtable.h |  3 +-
 include/libnftnl/udata.h     | 20 ++++++++-
 src/batch.c                  | 13 +++++-
 src/chain.c                  | 14 ++++--
 src/expr/immediate.c         |  9 ++++
 src/flowtable.c              |  2 +-
 src/set.c                    | 11 ++++-
 src/set_elem.c               | 13 +++++-
 src/str_array.c              | 23 ++++++----
 src/udata.c                  |  7 +++
 tests/Makefile.am            |  4 ++
 tests/nft-chain-test.c       | 36 +++++++++++++++-
 tests/nft-rule-test.c        | 21 +++++++++
 tests/nft-set-test.c         | 41 +++++++++++++++++-
 tests/nft-udata-test.c       | 83 ++++++++++++++++++++++++++++++++++++
 16 files changed, 280 insertions(+), 23 deletions(-)
 create mode 100644 tests/nft-udata-test.c

1) Unlink each nftnl_expr from the element's ->expr_list via list_del before
freeing it in nftnl_set_elem_free. The struct is freed right after anyway,
so this only removes dangling pointers to silence static-analysis noise.

2) Fix a uint32_t overflow in nftnl_batch_page_alloc(): the buffer size is
computed as page_size + page_overrun_size in 32-bit unsigned arithmetic,
so a wrapped sum can let malloc() succeed with a small buffer while
mnl_nlmsg_batch_next() still enforces the unwrapped limit, allowing writes
past the end of the heap allocation. Compute the size in size_t to avoid
the wrap on 64-bit builds and reject sizes that would have wrapped on
32-bit ones. No known caller is affected, since all pass fixed page sizes
that do not overflow.

3) Fix out-of-bounds reads in the udata attribute iterators: require a
complete attribute
 two-byte header plus payload
 before running the callback, so truncated tails and attributes whose len
claims more data than the buffer holds are no longer passed on to
callbacks or to nftnl_udata_next(). Add an opaque-safe NFTNL_UDATA_HDRSIZE
constant for the bound checks, tied to the packed struct size via
BUILD_BUG_ON_ZERO() so build breaks if they drift apart.

4) Fix a use-after-free in nftnl_str_array_set(): duplicate the new string
array before dropping the old one, matching nftnl_set_str_attr() and
nftnl_set_udata_attr(). Callers passing an object's own current array
(e.g. via the chain device array getters) would otherwise read freed
memory and crash in strdup(NULL). A failing call no longer destroys the
old array either.

5) Fix a use-after-free in nftnl_set_list_lookup_byname() by unlinking the
set from the name hash when its name is unset, and clear s->name and
s->table there as well, since nftnl_set_snprintf() prints them
unconditionally.
Replace hlist_del() with hlist_del_init() in nftnl_set_unset(),
nftnl_set_list_del() and nftnl_set_list_free() so any order of
unset/del/free is safe against double unlinking.

6) Make nftnl_chain_set_array() and nftnl_flowtable_set_array() take const
char * const * so matching getter results can be passed without a cast.
The ABI is unaffected: symbol names stay the same and both types are
passed as one pointer, so no soname bump is needed. Callers holding
non-const char ** arrays now need an explicit cast.

7) Fix silent drop of messages larger than page_size in nftnl_batch_update():
reject such messages with -1 before allocating a new page, instead of
reporting success after the second mnl_nlmsg_batch_next() fails. This also
stops appending an unusable empty page that gets overwritten by the next
message, wasting one page per oversized message.

8) Fix an invalid free in nftnl_set_elem_free(): the verdict chain name and
the plain data value share the same union, so setting the DATA attribute
overwrites the chain pointer while the CHAIN flag remains set, and free()
is later called on a pointer built from value bytes. Release the chain
string and clear its attribute flag whenever the data of an element is
replaced.

9) Fix a use-after-free in nftnl_chain_list_lookup_byname() by unlinking the
chain from the name hash when its name is unset, using hlist_del_init() so
repeated unlinks stay safe. Clear the name, table and type on unset, since
nftnl_chain_snprintf() prints them without checking attribute flags.
Switch to hlist_del_init() in nftnl_chain_list_del() and
nftnl_chain_list_free() so any order of unset/del/free is safe.

10) Fix an invalid free in nftnl_expr_immediate_free(): setting the DATA
attribute overwrites the union shared with the verdict chain name, so a
later free() is called on a pointer assembled from value bytes. Release
the chain string and clear its attribute flag when data replaces it,
mirroring the preceding set_elem fix.

-- 
2.56.1
