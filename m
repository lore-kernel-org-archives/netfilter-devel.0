Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270396;
	b=ydA/KHTQXfml/ZvVCmjlgwc0jWlHMwCQY88aTFadgbSqcLBzgwnlYpXX30i0vmzWcDYB
	 rjgxH0Fgf+JmrSz2aURvRMt7cbPA2s2W35EhgE9/rTkki9nww1M0vVTDjzmyw8oS5kLEi
	 nHxdv9mc72bkyKohxzwsmRRe6FLXE5FDjNrZt35gcjqgGBG2QCviRvCzPsuG82r5EXU7W
	 3JlgPgkxPJHGLzKDIWNMhvzZXeQjxqgCdrYS194Vps5vKoWRi2hn/Fd0Yq7ImCaVJJKlx
	 7N6WddxDprJPkD4WJskiiQ47BFas5dTJu05uXWEZOyXJ9bruqBgCXEuyU1kbtHGlL/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270396;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZSQwNvtTxb1Hx0PR/wpIpiutpaZji2KQGv3XCPk6i4c=;
	b=XoZ5w9Qi9QjjY5I6wThWgx/DC0OU6Ck3667asortrHauw7dLnPalZN6/H7ETsT4fTJox
	 rBkhrnzFSswC6Jm+XLkvn71LhM7r3eZU/eP1rpxRXKKlOeknTLiguDLO/j5SMWfM0SPhg
	 yYw3BsvYGnT63RI3CqilrR8iEw26QGGG+TpjKXhUgw1wsY6dLvkeXwoKAanRWBb0Xs9wW
	 s4vYYa1+enOG32v23kEuwwUpQOluJ3sw/cguZMbeLDrQT4YnH3f7KVryxl/3nrv7EyAJq
	 FDaXVJ6s7fLMc7tgxamMBAdSY+/xwmirMyAHH3jpDn4zwnR4BYwEb0w2z3XysAAzo7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 037C6606A31D
	for <netfilter-devel@vger.kernel.org>; Mon, 14 Dec 2026 17:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 037C6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 516CA60295; Mon, 14 Dec 2026 18:46:34 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nft 08/15] src: netlink: BUG on excess field length
Date: Mon, 14 Dec 2026 18:45:46 +0100
Message-ID: <20261214174553.4796-9-fw@strlen.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214174553.4796-1-fw@strlen.de>
References: <20261214174553.4796-1-fw@strlen.de>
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

LLM finding:
 set->desc.field_len is a uint8_t[NFT_REG32_COUNT] on the heap
 data = nftnl_set_get_data(nls, NFTNL_SET_DESC_CONCAT, &len);
  // nftnl_set_get_data sets *len to the ACTUAL
  // data length in the netlink attribute;
  // e.g. a 100-byte attribute → len = 100

  // BAD: writes len bytes into a
  // NFT_REG32_COUNT-byte array
  memcpy(set->desc.field_len, data, len);

Correct AND wrong. libnftnl refuses to build the result if
kernel reply exceeds NFT_REG32_COUNT.

However, in theory, there could be a time when NFT_REG32_COUNT
gets bumped in the ABI.  An updated libnftnl might then accept
a larger value than the nft binary linked against it.

Don't bother to handle this, just BUG(), nftables
and libnftl must agree on the ABI.

Signed-off-by: Florian Westphal <fw@strlen.de>
---
 src/netlink.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/src/netlink.c b/src/netlink.c
index 452721ec0be9..059b18c61824 100644
--- a/src/netlink.c
+++ b/src/netlink.c
@@ -1288,6 +1288,9 @@ struct set *netlink_delinearize_set(struct netlink_ctx *ctx,
 
 		data = nftnl_set_get_data(nls, NFTNL_SET_DESC_CONCAT, &len);
 		if (data) {
+			if (len > sizeof(set->desc.field_len))
+				BUG("libnftnl returned excess field_len %d", len);
+
 			memcpy(set->desc.field_len, data, len);
 			set->desc.field_count = len;
 		}
-- 
2.56.1

