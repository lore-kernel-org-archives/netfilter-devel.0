Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798633968;
	b=bDnaI/yWeHe3amykLo5oyu54vr3//5Zc34fVnW4iCvlJBgaT7iZRPTo754GKbo/QjNps
	 4lZFvMOE64lDxV14dF5imzPGj4cH82fPPXbvfFOQcQPEu5jTwyTAzmBuBdWVm1MaF98iy
	 f3SUe94aweP0Pe1FiUB2hIQx5LPVqjSW5erONHsEfx+xEpd98s6fvOJJw4B81Q8JrTmSm
	 5AwOJ1/xsKMQZBHTImW3Rh51PfW7ilT7vPFxT3AiFb7qUm3QhkJ/Q7EVoGOlhNOnQapY2
	 JeP0j6OcVGIzzsNTHyth4YZMVMymHW7oO5eR469uZUXw+l6ODs1E73qubxp6uasLuTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633968;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vZRiwhr6MwQEiTBlpuQjL9aBcB7oP5IS7Dl+9/rj9IE=;
	b=J87RCWGyq5dp4Rmeq/uFcBLiYnrj7YBylnpyCSL3TdE0ul+QTdNrf53nlj/0IbKjcTYU
	 ++WJVrksgc0KpuM5L+5iP+M0csE93UnRjSQt0zfp2PzjpaZXe/p2CciNdlqxaLWH3ERk/
	 JvH+WCS9KnoczB6+TjLJ6MbSKxYERwfH8vbC9ixz7weC7C9eO+4r38O3BoavFfPCXiGFY
	 4qNpTtkmkF2uG1LESnJLKJcbghsDfARQ66XymB39NQN84l44GAmO+ycnh6cE5Ww5BqtUi
	 8+xTfqpacFdVhLndStBm2Y1cWg3roqW68lOUKSdW6D0Q72cVg96AEFAZchxe2lbICLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C59606A31F
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 12:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5C59606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 44939603C7; Wed, 30 Dec 2026 13:32:46 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nft 3/8] src: json: check for fmemopen failure
Date: Wed, 30 Dec 2026 13:32:18 +0100
Message-ID: <20261230123223.19004-4-fw@strlen.de>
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

LLM finding:
  expr_print_json` does not check the return value of `fmemopen`.
  subsequent fprintf() calls would use NULL fp.

Fixes: e66f3187d891 ("json: add table map statement support")
Signed-off-by: Florian Westphal <fw@strlen.de>
---
 src/json.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/src/json.c b/src/json.c
index f0ae48361aaa..6fb3ebb3ce96 100644
--- a/src/json.c
+++ b/src/json.c
@@ -83,6 +83,10 @@ static json_t *expr_print_json(const struct expr *expr, struct output_ctx *octx)
 
 	fp = octx->output_fp;
 	octx->output_fp = fmemopen(buf, 1024, "w");
+	if (!octx->output_fp) {
+		octx->output_fp = fp;
+		return json_null();
+	}
 
 	ops->print(expr, octx);
 
-- 
2.56.1

