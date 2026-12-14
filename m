Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270392;
	b=gSsanlN8wHLSjTPkHXvNCtcrDwzBaBjEL1Q7XPk3ulvYzprEBJmpEoHXne+VI0EsL4Vd
	 b54bX5DL5T86sYh9jSXVzd+hfdy/daMm5GhhHGRcBtePEzrr907xCVLEz9TfIDzI6AcF6
	 73R7jyvFhbZfIcaaAdvm444j57e6j/pV4WhQoZ5mMYslCe9fwMVjXBUWfBfDMRpmgpCod
	 VOS1dpGuw0ln7Il0Bw8LGJK2n8Rxk1wt2amFVh13sElNbXYR1FazudL+W9KN8Xn0b/AN+
	 UG5ey66Sc+bTmP8QAY1Xj/7YdOVEstxAQesJeRrEvgN5OgWbqFfvD6aL/Es2SYyUjVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270392;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=roDD5mcjVA/gOHz0pNraiNS/ksc3FITEIbPGZ15uyn4=;
	b=qNlTbZ0gMY8HNPTg4Z3tzazVsXPD7OI+FoOJFX+9uOZMQ/YH4zRqqDz3RI4v6GPtwx94
	 VvYPwQrkSkeFWUH2eP80deQsLQW56OXQgsJUEPWBnxHFv/NJeO9WkAPgqWy46YtQRTjTY
	 iAebKnKdTVzwrWIXDktL6655OZXjx6xUaJmlSG1pVPKNI2CZBBD4mo+pr1QP6exJLwkLa
	 qoYaznlHNiPirb6ir82HMwuWWFa1DsbxM76BufXozbOmcjILe5lHBvi2Pg+gIASkcJ0QL
	 zjEddXRc4A1TfiJFmKoKxPYjmPiaPOSVznjgdsQsDMNbJGKYlgZ0hw9SPncwaSQn3Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA093606A31F
	for <netfilter-devel@vger.kernel.org>; Mon, 14 Dec 2026 17:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA093606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 0B7AC6028B; Mon, 14 Dec 2026 18:46:30 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nft 07/15] mnl: don't return uninitialised value
Date: Mon, 14 Dec 2026 18:45:45 +0100
Message-ID: <20261214174553.4796-8-fw@strlen.de>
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
Content-Transfer-Encoding: 8bit

LLM finding:
err` in `mnl_nft_dump_nf` is read without ever being initialized when every
`__mnl_nft_dump_nf_hooks` call in the loop returns a non-zero error, causing
the function to return an indeterminate (uninitialised) value.

The function should return 0 when at least one family call returns 0, so
pre-init to -1.

Fixes: 194dc496177a ("src: mnl: make family specification more strict when listing")
Signed-off-by: Florian Westphal <fw@strlen.de>
---
 src/mnl.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/src/mnl.c b/src/mnl.c
index a6d8d3d3ca08..0ee8306b4ed9 100644
--- a/src/mnl.c
+++ b/src/mnl.c
@@ -2851,7 +2851,7 @@ static void print_hooks(struct netlink_ctx *ctx, int family, struct list_head *h
 static int mnl_nft_dump_nf(struct netlink_ctx *ctx, int family,
 			   const char *devname, struct list_head *hook_list)
 {
-	int i, err;
+	int i, err = -1;
 
 	for (i = 0; i <= NF_INET_POST_ROUTING; i++) {
 		int tmp;
-- 
2.56.1

