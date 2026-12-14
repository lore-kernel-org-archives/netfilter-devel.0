Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270379;
	b=R6EtVlvuKOwpxM6Vm2Zx7kkfB74kFHe/5j985btCiEDkjPDaDrhzIG5w3Pm0lWy6/9dd
	 kiGaM7ArX21hylS68mN8NWrESCXMz8YZsdWufGQUajIVQqSxei5kxlsFzZL0FGcwXyx3W
	 uMDML+ItF5NcaserfGmsUPo1A9sS0h9G0I2OOQTedOzssjU6+dNbKiluwzyWwmF31WMBv
	 Rir96OxOb8iT4LkeYDN+qqYqeEHRXf+/OlVEdKraCulczbdrY1oSLP693flI0X09gd/nC
	 Gxgg5wvFclLPQTgSSDTY1gXnS8MB3X1zjBP2Wedrn8T+qwb8BJ343V8qykB1ZKVTvWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270379;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OdQC/HnMnI+UhtYpCkRguMND+KhYbMt1wWWu1Q5ZVoo=;
	b=c4sfzFjsKtyFhjGe+VdCtdu7ymP9njJGBKxtsGuxNIA6V8Vjfb6mridcsInmNHQGS4oz
	 F1x4yJCbdFA0wRJahTkek6HjbcyoNzIaiMmI7FjKIGKhGfeq93sD4HQ/kzd1ldguTHQY8
	 RTvI22EbIIfR8DH95JhaHyu+8ppYGejrFqb+of/g/5ipXZEXtbtldB4qzPYLoVE907zRp
	 w7TzgeX5U/uk4nojAMk2vfZfCP/SBVYhF1VGJre2/39DMUQobccd2RJrOqWRArkgh7vAN
	 7APRUhy6jdRXJ8sPcz0xNodj+9gSyJ7HQo3rWOywCpIID/9O0jgeBo244FpcLRcvdZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB360606A334
	for <netfilter-devel@vger.kernel.org>; Mon, 14 Dec 2026 17:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB360606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 2CBF36028B; Mon, 14 Dec 2026 18:46:17 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nft 04/15] datatype: add refcnt assert
Date: Mon, 14 Dec 2026 18:45:42 +0100
Message-ID: <20261214174553.4796-5-fw@strlen.de>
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
 `datatype_get` increments `refcnt` (unsigned int, 32-bit) with no
 overflow guard.

Just add an assertion here, like we do for other reference
counts.

Signed-off-by: Florian Westphal <fw@strlen.de>
---
 src/datatype.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/src/datatype.c b/src/datatype.c
index 5025b2762853..b772870f40d3 100644
--- a/src/datatype.c
+++ b/src/datatype.c
@@ -1384,6 +1384,7 @@ const struct datatype *datatype_get(const struct datatype *ptr)
 	if (!dtype->alloc)
 		return dtype;
 
+	assert_refcount_safe(dtype->refcnt);
 	dtype->refcnt++;
 	return dtype;
 }
-- 
2.56.1

