Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798633990;
	b=1bir4rykIjO71Z1rlFQoMdmf5o3VlPhRS4S2L23TJPhLn7gqooIjchxD2NZaYc1PxJ2Z
	 v2QiK1udic0Xdp5ntswXis9LMIq7lFoS37DK5Se/0erYp7Pbp5DvAwXOLxl3AKnze509D
	 h7y+zl4v0mPLkHEhufvuiSuw4uEuhVm9AbiyNejhj0dR79MzX0FxCZdbh5kdgiqG5r0tm
	 80amsx1qwetEycQXxNW++jrZqy2iUVlxP+XLZ71Mpfzr22xvbN1WQyk/9dVIv7o812dFH
	 aJB/UUbGqG/yJ/Gk55NRzo6BdVklcgpGe098wMEkYS6LSgjM2fWOaYMrp4TiQyJC1AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633990;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wSfR9QkrfEq42MfmaCbOyG0rlON2YvlQx6kM79VANxQ=;
	b=QeuyVgN4qxIW0o1Wvt9dWnYSvI3rUcE5jqNn6yEJpuaZ/hE7AY+WV+04CPjxvXB2IIUH
	 BjNC1ssAqqyHClZEiXjjca0yqu4y5+uHx5wN97TgUoT04kH/RvOAOcurfqakImeAs8ttp
	 W4tZU74CJESLIVNj2gesXDuk57RfNmjBibx59YdFiI03NRMDrGTPuAXArUoDH1hwL+Oap
	 tJOruRmoEZkTiZQHm24vDtt7eeRVoDrH5QHscnllcU+nl14a+NohvPkcATHNufCZsFhQe
	 12gYr9AD+Bxrg36g2ofbIYqpan0ekI9nLwW1s5qKlHex4A3IGWrr/gVpWr2yfNAXdOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF41606A335
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 12:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DF41606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id DDF73603C7; Wed, 30 Dec 2026 13:33:07 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nft 8/8] mnl: handle EINTR in recv paths
Date: Wed, 30 Dec 2026 13:32:23 +0100
Message-ID: <20261230123223.19004-9-fw@strlen.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230123223.19004-1-fw@strlen.de>
References: <20261230123223.19004-1-fw@strlen.de>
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

In nft_mnl_recv(), EINTR from mnl_nft_recvfrom_kernel() was not
deferred like EINTR from mnl_cb_run().  Defer it via eintr=true so
already-received multipart messages are processed before reporting the
interruption.  EAGAIN is left as a hard error (return -1) - returning
0 would make mnl_nft_setelem_get_one() miss the error path that frees
the allocated set and would return an empty set as success.

In mnl_batch_talk(), EINTR from recvmsg() should retry the poll loop,
not abort the batch.

Signed-off-by: Florian Westphal <fw@strlen.de>
---
 src/mnl.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/src/mnl.c b/src/mnl.c
index feb37bedb6e9..bb480209e956 100644
--- a/src/mnl.c
+++ b/src/mnl.c
@@ -206,6 +206,13 @@ nft_mnl_recv(struct netlink_ctx *ctx, uint32_t portid,
 		}
 		ret = mnl_nft_recvfrom_kernel(ctx->nft->nf_sock, buf, sizeof(buf),
 					      mnl_nft_debug_fp(ctx));
+		if (ret < 0) {
+			if (errno == EINTR) {
+				eintr = true;
+				break;
+			}
+			break;
+		}
 	}
 	if (eintr) {
 		ret = -1;
@@ -549,6 +556,8 @@ int mnl_batch_talk(struct netlink_ctx *ctx, struct list_head *err_list,
 			/* Too many errors, not all errors are displayed. */
 			if (errno == ENOBUFS)
 				continue;
+			if (errno == EINTR)
+				continue;
 
 			return -1;
 		}
-- 
2.56.1

