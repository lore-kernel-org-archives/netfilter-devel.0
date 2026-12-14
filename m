Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270422;
	b=mcX6ZBogtS7093+5McLaI/Qq6lzG3BuMCTJIOY/mYl6UpK1i1uvNy9xp6o8spWA3RCrv
	 mTYp1DEuGPjeOiho3E/Xz89b5P7HkL/oRBK8f4mYJv8G4SwdRamkSatMZhw6e+/islcZJ
	 csEdjMy0rF4JSg0QyNNiUBaQ3Xq9MbZt8zhrTJ9V4OZsuKvhTGa+MPP1sMO2P8DxnB/4e
	 47kadDlvmuvv4HJxh7qDaXbkgBYw9em/cxu/3klPyKO5owSScKq7YFZSOw9s3re6wWsHc
	 s+VRJMF1c8+APePB4rm70aNyOBlHHPExhBAGI6dKomXkP1iLLHq8XnYOiH0OJi0M0Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270422;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=98dBydXiTMGkB3Uy98VWDYdqL871GcO4o1nFJ/c4/R8=;
	b=2026aHRuIk6V74JcQ+vYTdmF0yxjlgASE8lpNcdnvCyBkisD9neJfpn0+JfwpIbvsC3I
	 9Kw2r6IhzZrxXdiJm6V1XoRwMtYswTMflbLdzc14PXWNjDb8UMhVH5ibmUn40+5+KPOZK
	 douYFMxn1fe6lb0+GlnCNAwG/GnewLnQ3p8Ka9j1S5SDCNDSHOqWkLQAzAZHPkY/aGGVB
	 GHMPdIlBF6GmHFT8x52HijMJjsvNyk3bweY0i14mtGcIumwS2W617h60WBBGIHCsusqhP
	 EpO5hTkEbIHAe2tgpJa2qy8B9cuTUt/cpA4mJtgbIZWZsO+vou9YVs4jwwEpSlRBTDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C33606A31D
	for <netfilter-devel@vger.kernel.org>; Mon, 14 Dec 2026 17:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97C33606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 14E9A6028B; Mon, 14 Dec 2026 18:47:00 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nft 14/15] mnl: add BUG for unsupported etypes
Date: Mon, 14 Dec 2026 18:45:52 +0100
Message-ID: <20261214174553.4796-15-fw@strlen.de>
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
 in release/NDEBUG builds it expands to a no-op, so execution falls through.

Just use BUG(), its even better because it will also tell which
etype we encountered here.

Signed-off-by: Florian Westphal <fw@strlen.de>
---
 src/mnl.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/src/mnl.c b/src/mnl.c
index 0ee8306b4ed9..18c070a691cc 100644
--- a/src/mnl.c
+++ b/src/mnl.c
@@ -791,7 +791,8 @@ static struct nft_dev *nft_dev_array(const struct expr *dev_expr, int *num_devs)
 		i++;
 		break;
 	default:
-		assert(0);
+		BUG("nft_dev_array: unsupported etype %d", dev_expr->etype);
+		return NULL;
 	}
 
 	dev_array[i].ifname = NULL;
-- 
2.56.1

