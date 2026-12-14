Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270368;
	b=1A7VIbXO7lJnBmvsY5YRFoVPgD6Cp2LhAUeblPfZraU7bO8JFQIY9mxQcpNP2bB7wp3M
	 yBU8e0TUastKYSxnZOfK0ov+mQwiK70Y/mGBOAlGRzP5WAwirC2RYkHMZIN50PxCn7q1Y
	 78Hxc1erjKridKEdBNKPAHxTDHNjHx5Ezz8uKgGk5ivlTI7uJ/737qnn6DdmC2ioBGi/5
	 2R+zO7dUJ+Bbngew4XiIX8haA3DABLYLWiEzns2HE8kCdREJ05rrxkHnGg762ZZO+hSb0
	 d4ltcLQY+HUUu/loy2wcal+/kGVtnnv4wQ8RxF5I6fpzociuE77qFQ52Jm/LH0jaCag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270368;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pYGlW6eO7SDSkPgk11+YDfpTh7ukHKIhIFNtSpM/GS4=;
	b=1VA5lpuefq03T97yUkWsryTbE3+qX6u2Qd6Qm6ygLUzi8gxhTvBVy+8AWwGzh73umP8r
	 hvbFviH6QRRz47pykMEP0dnff0EcoyK8yvnbDajt55P4BHxxET5uoS46AnqNGWDdDrGN3
	 ykVsO18LG7ObYa3ovovjR6v9Py/HvKEwFBid6VCm/UErovaXhSyR6vwvLAI1SEOPUH6g3
	 261hAW4+mQXlkgrzk3pYvS7u95onSV/PYMQD2uOLnazFeqB7PKUk9JkFnKTqV0vZ5cKuh
	 cq41XkoMU+FZv9NerytzUvS1b4iWXe3ek9f7FB8b0cQRCVmDVc0h0GynuZweryIQ+AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D838A606A334
	for <netfilter-devel@vger.kernel.org>; Mon, 14 Dec 2026 17:46:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D838A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 0CE616028B; Mon, 14 Dec 2026 18:46:00 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nft 00/15] LLM fixes
Date: Mon, 14 Dec 2026 18:45:38 +0100
Message-ID: <20261214174553.4796-1-fw@strlen.de>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NB: Most of these have no impact in practice.
Let me know if you disagree with any of these.

1) Switch erec_vcreate to zalloc and explicitly initialize the list_head
node.  Eliminates indeterminate values that appear buggy despite being
functionally harmless.

2) Widen the genid parameter in nft_cache_is_updated from uint16_t to
uint32_t to avoid implicit narrowing of the 32-bit argument. Align the
type with the rest of the codebase where genid is already uint32_t.

3) Zero-initialize the erec struct in erec_vcreate (switch malloc to zalloc).
Initialize the list_head field.

4) Add an overflow assertion to datatype_get refcnt increment, matching the
pattern used for other reference counts.

5) Drop the scope member from the flowtable struct. it is unused.

6) Fix a type mismatch in the table owner flag handling. Use unsigned long
instead of uint32_t for the inode to avoid truncation.

7) Fix uninitialised err read in mnl_nft_dump_nf when all family calls fail.
Pre-initialise to -1 so the function returns a defined value again.

8) BUG() on netlink field length exceeding NFT_REG32_COUNT to prevent heap
overflow. Enforce ABI agreement between nftables and libnftnl at runtime.

9) Fix GMP limb buffer double-free in segtree add_interval caused by
interval_to_range taking mpz_t by value. A subsequent mpz_add reallocation
frees the caller's shared _mp_d pointer, leaving a dangling reference for
mpz_clear.

10) Release the stray rg_cache expression in set_free() to fix a per-set
memory leak.

11) Fix datatype assertion to compare against the rounded value rather than
the raw length. Prevent an out-of-bounds write when the guard passes but
the actual byte count exceeds the buffer.

12) Add BUG() guard in datatype path against switch_byteorder reading/writing
beyond the 8-byte uint64_t when len > 8.

13) Fix out-of-bounds array read in fib_result_str where a uint32_t value
implicitly converts to a negative signed enum, bypassing the <=
NFT_FIB_RESULT_MAX guard.

14) Add BUG() for unsupported etypes in mnl, replacing a no-op in NDEBUG
builds. BUG() also reports the offending etype.

15) Fix underflow in payload_expr_trim_force when a mask's bit-span exceeds
its byte-aligned width.  AFAICS this can only hit when decoding non-nft
generated netlink inputs.

Florian Westphal (15):
  cache: re-add missing break
  cache: don't truncate genid to 16bit
  erec: zero and init complete struct
  datatype: add refcnt assert
  include: drop scope member from flowtable struct
  owner: fix type mismatch
  mnl: don't return uninitialised value
  src: netlink: BUG on excess field length
  segtree: fix possible limb buffer double-free
  rule: release stray rg_cache element
  datatype: assertion should consider rounded value
  datatype: BUG when value is too large
  fib: avoid out-of-bounds read with negative subscript
  mnl: add BUG for unsupported etypes
  payload: fix underflow in payload_expr_trim_force

 include/rule.h | 1 -
 src/cache.c    | 3 ++-
 src/datatype.c | 6 +++++-
 src/erec.c     | 4 ++--
 src/fib.c      | 2 +-
 src/mnl.c      | 5 +++--
 src/netlink.c  | 3 +++
 src/owner.c    | 2 +-
 src/payload.c  | 3 +++
 src/rule.c     | 1 +
 src/segtree.c  | 5 ++---
 11 files changed, 23 insertions(+), 12 deletions(-)

-- 
2.56.1

