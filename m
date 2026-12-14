Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270413;
	b=mdHaqhYGltW5hVK7BWPsGru+Pk3QBMomnbnecTjPo+MwmyfYJaqG28GsGEAgPX7/kMpY
	 EgsG/KVC9XfSVyfbxdEaFND0k01U+bnZuhhPqeMuTiL1tJEIUnjONGXPfAjEPIqX9Ckx9
	 0xedPyRL+rD9XdVLOy6eGSfmBeAxYHJ/vpmiXzGzIb/sL3t1WduJEVlD+dtB5VZXVAtDT
	 g2Psa+wi1sBzhw/RE22eN+NGIqbg1kSF0+BInU/fyEimp6fcMAmiDnxYVkXXrNuiLeFlk
	 TWCw4dvqTWVhigCzGQsLFoo7a0WFDFT+jv73Nwr7qyV6fYa1sbFG1IDqG3IAU2nQivQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270413;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=69obX0LcuqLmWs7q33p9m7VMTmHHrgTpr7j75wGh094=;
	b=vgb11KFXsSdcEGTXctMpcKGJHGKO+pEVPJEhathQrFEprCE20fJfF1IldUOxzKZywY0f
	 ahLUpy4aIBtDUEFXVvwURdK8/uGVFoZeChUrUXZUk662CBumC6z1li3rxFGbp3TyQa0M8
	 AzhcHLsw78cuVO9tb7GnGqMkPw+vS7xsMv9bb71/XPq9D1ml4cWDGtnyBAezboLyJAFIk
	 4hXXtuOmRcTLkYS5I1cUQ4wXSwLAk8NMXXvVJm1lGUMBAMcc3M7UvFAbZoEopyA31Y4TQ
	 4fOSuvN729LBPnSPSe5JyW+HT7oMN3fYmHBavCwgX3aXg5OQ1uxryoA4shnSxPHEuWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56094606A31D
	for <netfilter-devel@vger.kernel.org>; Mon, 14 Dec 2026 17:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56094606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 7F17360295; Mon, 14 Dec 2026 18:46:51 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nft 12/15] datatype: BUG when value is too large
Date: Mon, 14 Dec 2026 18:45:50 +0100
Message-ID: <20261214174553.4796-13-fw@strlen.de>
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
  `value` is a local stack variable of type `uint64_t` (8 bytes). If `len > 8`, `switch_byteorder` reads/writes beyond the 8-byte object

I don't think this can happen, but add a BUG()
for this.

Signed-off-by: Florian Westphal <fw@strlen.de>
---
 src/datatype.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/src/datatype.c b/src/datatype.c
index 269b4ed97e04..592df3c368c0 100644
--- a/src/datatype.c
+++ b/src/datatype.c
@@ -288,6 +288,9 @@ void symbol_table_print(const struct symbol_table *tbl,
 	const struct symbolic_constant *s;
 	uint64_t value;
 
+	if (len > sizeof(value))
+		BUG("symbolic value len %u too large", len);
+
 	for (s = tbl->symbols; s->identifier != NULL; s++) {
 		value = s->value;
 
-- 
2.56.1

