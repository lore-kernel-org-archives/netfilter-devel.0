Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019183;
	b=Wq5o/fNDeR7KR72TDbvBtI90xGP2enVypVcXNZWVBMmmPoXu2u5tbi7hS908ixmMDDxa
	 8e97Z5iF9vydnx4mI+IkF0Lpc4TUBWK9oM25YPXdGiZF0CNhFTxcr0oQU4bnkTlR/TqYa
	 NQRHZWwcdzy8ffP6yH6XVCcjK48zoocu5njhnv+JFbw5JAn/SmiQYuakXMFQ+FUVBWvHr
	 CcLkZaYh54j9uv57Lv0jaY4fhO5H/CRyH3t5D1DI/mswATIc3VfTIt4zff0THi6OhdPz/
	 8MUJZSl2k7LayGv8id99DgR9NUj82bmcE6YrSodO2bmdS7CE5D9dX4qygrjhdL4o2RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019183;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ASAWL4Yn3ANFYYWCUStkQUlwHQJKZm4lQKtXji2fEYw=;
	b=imyi5ElDwENXnDXfrwFHjF7i59E8ZDxl02qbDdsqbXpCQJcWHosN89auVXtP4itzkO1s
	 rxAa9EhilxH64aupF6znfCU8v+yPRQAGxAFWC4VXsYDhpQXBz7n/11/mVqMzGxhxFa/hR
	 lMfmi/46De3xVxvOKsBD2p9XG4j1/4owWKxt3FzRdwiWNU5cZGHCN6OIZSmySus+q6Wwi
	 Qs9kOlznn86lrYRTUk8n2G5FhJ68GNrJctoldvyDQ83iwiqaJxQFbAq3fRCJiyF1pGLlX
	 AKDYhn/duv0w/m0HmKPylDdKBT3InxzZHaPFhqpUJt3j301t562qhrupIhN/8DgcPZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A02BC606A31C
	for <netfilter-devel@vger.kernel.org>; Mon, 30 Nov 2026 06:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A02BC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id B727860302; Mon, 30 Nov 2026 07:12:54 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: kadlec@netfilter.org,
	Florian Westphal <fw@strlen.de>
Subject: [PATCH nf-next v11 0/5] ipset: replace internal hash table with rhashtable
Date: Mon, 30 Nov 2026 07:12:41 +0100
Message-ID: <20261130061246.29146-1-fw@strlen.de>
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

v11:
- Only first patch is unchanged (I ignored AI comments)
- patch 2 only has commit message changed
- squash patch 4 into patch 3, AI complained about Fixes-tag and
  stable backport (it was dependant on rhashtable conversion)
- changes in patches 3, 4, 5, see those patches for details.

1) Add rhashtable_flush_and_free, From Herbert Xu.
The initial user of this function is added in patch 3.

2) Add rhashtable boilerplate stubs to ipset. Implement its initialization
and destruction logic.

3) Replace ipset internal hash tables with rhashtables.
This drops functionality, in particular, MULTI sets will not work
correctly.  This is restored in patch 5.

4) Reimplement hash:net,iface (IP_SET_HASH_WITH_MULTI) using a
group-of-elements structure with explicit exact-over-wildcard match
priority. Update gc, list, flush, and destroy paths for the extra group
level.

5) Restore SET_WITH_FORCEADD eviction support to netfilter ipset. Add
mtype_remove_random() helper to facilitate element eviction during
additions.

Florian Westphal (4):
  netfilter: ipset: add rhashtable boilerplate stubs
  netfilter: ipset: replace internal hash table with rhashtable
  netfilter: ipset: re-add IP_SET_HASH_WITH_MULTI support
  netfilter: ipset: re-add forceadd support

Herbert Xu (1):
  rhashtable: Add rhashtable_flush_and_free helper

 include/linux/rhashtable.h                   |   40 +-
 lib/rhashtable.c                             |  186 +-
 net/netfilter/ipset/ip_set_hash_gen.h        | 2218 ++++++++++--------
 net/netfilter/ipset/ip_set_hash_ip.c         |    6 +-
 net/netfilter/ipset/ip_set_hash_ipmac.c      |    6 +-
 net/netfilter/ipset/ip_set_hash_ipmark.c     |    6 +-
 net/netfilter/ipset/ip_set_hash_ipport.c     |    6 +-
 net/netfilter/ipset/ip_set_hash_ipportip.c   |    6 +-
 net/netfilter/ipset/ip_set_hash_ipportnet.c  |    6 +-
 net/netfilter/ipset/ip_set_hash_mac.c        |    3 +-
 net/netfilter/ipset/ip_set_hash_net.c        |    6 +-
 net/netfilter/ipset/ip_set_hash_netiface.c   |   73 +-
 net/netfilter/ipset/ip_set_hash_netnet.c     |    6 +-
 net/netfilter/ipset/ip_set_hash_netport.c    |    6 +-
 net/netfilter/ipset/ip_set_hash_netportnet.c |    6 +-
 15 files changed, 1510 insertions(+), 1070 deletions(-)

-- 
2.56.1
