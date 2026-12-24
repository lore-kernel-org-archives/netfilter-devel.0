Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118162;
	b=BBdFC0uQ5GGmHnsYKs94b9YCASqIaaxAmkvarLHp/Hz2xA5MWsXb6hhVPIc3wNGjU2Hr
	 WItpeTQHWwal2k1WfmwyWt6aw8ujHydKPIUR2KRMmaQaNF8IpWSPb+gRe1ABM98r20ATf
	 OuTVHKNJoMsVyB8A8zgVEIuBsaMdNrptHakv8ESSEdFAkLQCk21QrBZFtBe4QMSvpgecl
	 /ffMonUAApJRa5fDQkTFbZD6Y7OTFMEUZUqcw5Acwod1Zz7hD4B3gsOLtgxmOWrbnX1Bk
	 AyutwvYhdeW5nM2RpuobIT48mRBI8SZcpt8ca2v60mwN6FoZHy4w69dgKm+ygUBG7qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=F2sx8RnBg6txPWKmR0/3rjoBp3jSDQ6mt/gu93l9fUs=;
	b=47BWSaipRbbpVFMA/9F5P94HKnnRUVK2gAnk4p0H1g6bsx7ZLxbpcB4nDxL+C53ntfTO
	 DkW77EqEnGE7srDWLf2faz1ePNIW7J2SPJLhNgEZJc+peLXtpvnkz8McMlwy6i7amtevA
	 kDfeHsHqNcrSa6bqIZPF6DccYZbEYGVyrjugEdkzF7YZBnfeeKxSyiCyyilM0Yyzws1E+
	 TQfNnVizNgSz+6zHG/yp2kHC25s6hTahvHh+gZ85RqA604G4FZWL9d8Znv6sIN/yU+ULS
	 9AaRrXMMmJWeCy7bHGqGNEWYvVefvS3sgUx0wh8VOPQQyoT+6NOl2ECCp5cvf0B4cCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=StRiyRrl;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB765606A321
	for <netfilter-devel@vger.kernel.org>; Thu, 24 Dec 2026 13:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB765606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=StRiyRrl
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b931543721so1642107a91.3
        for <netfilter-devel@vger.kernel.org>; Thu, 24 Dec 2026 05:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798118161; x=1798722961; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F2sx8RnBg6txPWKmR0/3rjoBp3jSDQ6mt/gu93l9fUs=;
        b=StRiyRrl0F5XE6oL21IL1IsvyBOugMKvr4yqgWKL0n6VpxnF6wBRZKbI6OmqptFhqS
         K3GvAnTz6JlRkmGXE2Y5v4Q2XE8+VBTlZi9N2BG6pSUw/4B9XsLTw96f41XX7NPwXngp
         jL9vrD6hpb426UMorBXO50Wih7cr8C0dTQs+AydC6GPecHiHmqhpGsKLeUkueFToY4PN
         1RAj+vrCF6Z1talY4DIHMRJvjZOBEY6tcf3UdOc9+2JaJ1EDX47IbvsQH6gzDv2awDJ0
         fD5d6wJtKSFo8CRpS8z8i4iN6qOmZNqlZfFbrkIWzujF3x0ro9WB80VJ6mysWfFv5pg5
         8JoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798118161; x=1798722961;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F2sx8RnBg6txPWKmR0/3rjoBp3jSDQ6mt/gu93l9fUs=;
        b=lT3xbxlFSBMQelW7daeqm8TTQEIc9oH8IFJDKlzoeWS/UIgxSt9fRjKHyxZN+ShgfI
         EH0z7BRDbMCLRfuO73XCUZygAWGnH3zGFhDH4CfqjWi5I21klZ62P4S2ZZvlnwdR4WH5
         fTFZ5xt1LFs/EJ8DCkOLoK3yfQq/Y3OYrwFnFrWAdhbG8qAtKyjA74aGuxO6GiskFhZ2
         mYGI4ijiWAxtDxcydK7zKBsfAAVRDMzi1Fkjc+Oa79liohaB1gTyPi1uoWEf8ZmvU7ss
         Z1gA9lDDuUpo/fmVgOa2+7t9vg9c6B401DdTXY2lOko77X+wPWByCqAEAhJC51add/By
         Nw0A==
X-Gm-Message-State: AB4q+uH7KYnmz0N8dYS5toCmg8glZibL0j5huI4hXTyJPLQw+ozc6PLa
	Fck6y0aZ1h4+7wt17Z5XPl112+mFU2mB4rFQ0raEaOMwyeUa+rWLxLIfXGJc9vCe
X-Gm-Gg: AZFdTZdkMpNaFmexSOOj0QUWBOxiLuhItiTswQUu3cbd5CSikKazZnsCQlTuFN45r+f
	5Q1pD1KhCKMK/HhVcorfrFCjKhbE/6cKOADlXDB8k3HzvU4KQwhT/sM2gq6ZVBzq08pE7a9r52k
	lmz4cajzZzSAkM4fpagzm84kvoR0CKfzz9fGpykRMgvhsex9pehrd584Ehpfg/ilxaEx/XOlEA3
	SFhO0NAJrLoHA8e2vdO5MWU2TlNGKHCLASkHZlerkFOxb3uQ2LRE0ITtMQ510RevdRbMTvFC4+Q
	yaDNoacDsGoZYsJjm0vPJ+xocCSOeyzY4yrmvzxPOpdQQ3ejqB9zp7Y85Mma8rhpsHDeSN74gbJ
	u/3PPNEEKsiux6nQ/QroTsG6Qxd3dR1lMr1xCjsCcabnDKQ5Sn4IpeJQZ17LCx2kZVPosAYGfy1
	08uc9yUUpl6lXT5rJYQVtl4OsdPtMxHYSkWflR3XW9YjXgCWlS0tzFk1nICbgNd7v18M6PgMOMX
	Hlc6soSOL6EhO79X/GnXhl4n2u0wPnd2nISi3j9dNbjM5ZxivuTNm450oIMxlbAeHC5qHX/Quzt
	dVC074wgaSTRaOvfbHlVbap2iuHzssOtvab2nSVI2MqzbX7JmXyVX/lc4tW5
X-Received: by 2002:a17:90b:1c09:b0:3ba:d4f:77e8 with SMTP id 98e67ed59e1d1-3bbbbbcc91dmr7922747a91.67.1798118160909;
        Thu, 24 Dec 2026 05:16:00 -0800 (PST)
Received: from openbsd-7-1.localdomain ([159.196.181.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6a30cf5sm29575121a91.2.2026.12.24.05.15.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:16:00 -0800 (PST)
From: bcoles <bcoles@gmail.com>
To: netfilter-devel@vger.kernel.org
Cc: pablo@netfilter.org,
	fw@strlen.de,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	Brendan Coles <bcoles@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] netfilter: nf_tables: do not leak an address in NFTA_SET_TYPE
Date: Fri, 25 Dec 2026 00:15:46 +1100
Message-ID: <20261224131546.80436-1-bcoles@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Brendan Coles <bcoles@gmail.com>

nf_tables_fill_set_info() reports a set's backend by formatting the
backend's ops pointer with %ps. That pointer addresses a const global in
.rodata, and kallsyms holds no non-text symbols unless
CONFIG_KALLSYMS_ALL is set, so the lookup fails and %ps falls back to
printing the raw address. NFTA_SET_TYPE then carries a kernel virtual
address instead of a backend name. With CONFIG_KALLSYMS unset the
fallback applies to every %ps and the attribute always carries an
address.

The address is not an arbitrary pointer. ops is the first member of
struct nft_set_type, so it is the address of the backend's own global,
and a set created without NFTA_SET_DESC leaves desc.size at zero, which
both hash backends decline in their estimate() so that
nft_select_set_ops() settles on nft_set_rhash_type. Subtracting a
per-build offset therefore yields the kernel image base.

The dump is reachable without privilege. nfnetlink_rcv() gates on
netlink_net_capable(CAP_NET_ADMIN), which resolves to ns_capable()
against the socket's network namespace, so an unprivileged user
namespace satisfies it. kptr_restrict governs %pK and does not apply.

Only emit the attribute when the pointer resolved to a name, as
net/can/proc.c does for the same idiom since commit b98179a6e194
("can: proc: remove pointers from CAN specific proc output").
Userspace must already tolerate the attribute's absence, since every
kernel before the Fixes: commit below omits it. NFTA_SET_COUNT is
unaffected.

Fixes: 0014af802193 ("netfilter: nf_tables: export set count and backend name to userspace")
Cc: <stable@vger.kernel.org>
Signed-off-by: Brendan Coles <bcoles@gmail.com>
---

Found with assistance from Claude Opus 5 (Anthropic), which read the
nf_tables source and spotted the %ps fallback. The claims above and
below were then checked against the tree and confirmed by booting the
kernels named, rather than taken on the model's word.

Affected configurations:

  NF_TABLES=y,  KALLSYMS_ALL unset  -> kernel image base, byte exact
  NF_TABLES=m,  KALLSYMS_ALL unset  -> module RODATA allocation
  KALLSYMS unset                    -> unconditional, every %ps
  KALLSYMS_ALL=y                    -> symbol name, nothing disclosed

CONFIG_KALLSYMS_ALL has no Kconfig default and depends on DEBUG_KERNEL.
The in-tree defconfigs for x86_64, i386, arm64 and ppc64 set it, so
those are unaffected; riscv and s390 defconfigs leave it unset. Note
NF_TABLES is tristate, so CONFIG_MODULES=n forces it to y for any
kernel that wants nftables, and the goals that remove module support
also tend to remove kallsyms data; the two conditions are correlated
rather than independent.

On how common this is: general-purpose distributions build nf_tables as
a module and set KALLSYMS_ALL, so the combination is unusual there, and
the module case discloses only the module's own allocation. The builds
most likely to leave kallsyms data out are embedded, appliance and
single-purpose images, which are correspondingly hard to survey, so I
cannot say how large the affected population is. One confirmed case
follows; I make no claim beyond it.

Talos Linux v1.15.0 (released 2026-12-23, kernel 7.3.10) ships
CONFIG_KALLSYMS=y, CONFIG_KALLSYMS_ALL unset, CONFIG_NF_TABLES=y,
CONFIG_NF_TABLES_INET=y, CONFIG_USER_NS=y, CONFIG_NET_NS=y and
CONFIG_RANDOMIZE_BASE=y, read from the config embedded in their
released vmlinuz-amd64. Booting that kernel unmodified and reading the
attribute as an unprivileged user gives, over five boots:

  _text                 NFTA_SET_TYPE         delta
  0xffffffff98000000    0xffffffff9a50e188    0x250e188
  0xffffffff95400000    0xffffffff9790e188    0x250e188
  0xffffffffa5800000    0xffffffffa7d0e188    0x250e188
  0xffffffff83400000    0xffffffff8590e188    0x250e188
  0xffffffffa8a00000    0xffffffffaaf0e188    0x250e188

The delta is constant while the base moves, so the attribute discloses
the running image base exactly.

0014af802193 is an ancestor of v7.3, so this is in the 7.3 longterm
series. That matters if the affected builds are, as the configuration
shape suggests, mostly embedded and appliance kernels, since those
track longterm releases rather than mainline.

The same construct was fixed in CAN by commit b98179a6e194 ("can: proc:
remove pointers from CAN specific proc output"), v7.4-rc2:

	/* %ps falls back to the raw text address when the symbol
	 * can not be resolved (KALLSYMS=n, stripped module symbols)
	 */
	snprintf(symcheck, sizeof(symcheck), "%ps", r->func);
	if (strncmp(symcheck, "0x", 2))
		seq_printf(m, "  %ps\n", r->func);
	else
		seq_puts(m, "  (unknown)\n");

That changelog gives the reasoning directly: "exposing kernel addresses
was acceptable when this code was written the times have changed".
nf_tables_fill_set_info() has the identical construct, and this patch is
the same change applied there.

A #ifdef CONFIG_KALLSYMS guard, as used in
net/netfilter/nfnetlink_hook.c, would not be sufficient here: the
leaking case is CONFIG_KALLSYMS=y with CONFIG_KALLSYMS_ALL unset.

A more thorough fix would give the backend a name rather than deriving
one from a pointer. struct nft_set_type carries no name field today,
which is presumably why %ps was used; adding one would take the pointer
out of the path and make the reported name independent of the kallsyms
configuration. Happy to do that instead if preferred.

A reproducer is available if it would be useful.

 net/netfilter/nf_tables_api.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/net/netfilter/nf_tables_api.c b/net/netfilter/nf_tables_api.c
--- a/net/netfilter/nf_tables_api.c
+++ b/net/netfilter/nf_tables_api.c
@@ -5051,7 +5051,13 @@ nf_tables_fill_set_info(struct sk_buff *skb, const struct nft_set *set)
 	 */
 	DEBUG_NET_WARN_ON_ONCE(ret >= sizeof(str));
 
-	if (nla_put_string(skb, NFTA_SET_TYPE, str))
+	/* %ps prints the raw address when the symbol cannot be resolved,
+	 * which is the case for a .rodata symbol unless CONFIG_KALLSYMS_ALL
+	 * is set, and for every symbol if CONFIG_KALLSYMS is unset. Omit the
+	 * attribute rather than disclose a kernel address.
+	 */
+	if (strncmp(str, "0x", 2) &&
+	    nla_put_string(skb, NFTA_SET_TYPE, str))
 		return -EMSGSIZE;
 
 	nelems = nft_set_userspace_size(set->ops, atomic_read(&set->nelems));
