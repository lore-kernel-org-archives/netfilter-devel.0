Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270377;
	b=kceQ4iGSA8wzcV7dPezxqa3CyUFfVF6Dlo3rKfAy4G9S7OO/ghdDwgTDSARTIMVDnldo
	 gaDPV09abSS8nI8PoW1lPraRGowgzp++tJ5OTjI5Bo2UHM94tGEZ0EkRsc8Xe2d7LcQEG
	 IyFtbPi3fsa6+3i2SKvDUXnJmznRdrrHnMuU4OkP4YzHnNGHtFbKqA80yEcsYahRoeOHk
	 KTEoK/fnGV2+D9rsUaDe1ZJKXXdOgHtwHYjnyeR2xlr4kVdQQTE9AuvoRy7+PqIWZPxgl
	 ITCECn9PheRkVVG54ECLSkcc0ZBh5Q1MpmXgxo8sLuLrB6bPsK/wGkZxw7FJi1CVTng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270377;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zk94wZpTUXG1lxcWyUkFzBmv7MuGO0bEbtM5eGHBaSo=;
	b=0Cy354zuQFn4TfLMGfghEWZ6l6WMPEUiU2WDcjLhuIgZxDa8LOf2frpWoLQF4BU6mY/z
	 RdkuUXfEnyiW3+mkMR7lrJAl7biQE5fQQGNc+NYBaYVlwmvlNWl0QLozbiEUSxZ6U77A6
	 rOR3ZZNXXcB2n+qFXUafsKzAOUsXqIOPRgZ73UOLPtmeqxeQWkYuO3ub8pgQ4P8amyLIT
	 D2nl2zHRCIv/+QTO6ZixMMUvLeLaOPx5NKdx5g8ph33mttgG2eLJRq+ozt9Y/W0Os/RjE
	 6KUBek5BwLRuk9VbYZ8+nD4bPuJMRRLq3Nepie7K/YxwcnCm7NiOuGL7hkl/aT5YqUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCCA5606A68B
	for <netfilter-devel@vger.kernel.org>; Mon, 14 Dec 2026 17:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCCA5606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id DE1C7603CA; Mon, 14 Dec 2026 18:46:12 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nft 03/15] erec: zero and init complete struct
Date: Mon, 14 Dec 2026 18:45:41 +0100
Message-ID: <20261214174553.4796-4-fw@strlen.de>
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

LLM report:
 In `erec_vcreate`, the `erec->list` member (a `struct list_head`) is
 never initialised; the struct is returned to the caller with these
 fields still containing indeterminate values from raw `malloc`.

Its not a bug per se, because list_add() doesn't require `new`
to be an empty list_head, but it does look like one.

erec instantiation is hardly performance cricitcal, so
switch to zalloc and init the list node, too.

Signed-off-by: Florian Westphal <fw@strlen.de>
---
 src/erec.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/src/erec.c b/src/erec.c
index 8f480a80a0d0..9b869e11a03f 100644
--- a/src/erec.c
+++ b/src/erec.c
@@ -54,9 +54,9 @@ struct error_record *erec_vcreate(enum error_record_types type,
 {
 	struct error_record *erec;
 
-	erec = xmalloc(sizeof(*erec));
+	erec = xzalloc(sizeof(*erec));
+	init_list_head(&erec->list);
 	erec->type		= type;
-	erec->num_locations	= 0;
 	erec_add_location(erec, loc);
 
 	if (vasprintf(&erec->msg, fmt, ap) < 0)
-- 
2.56.1

