Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270385;
	b=fk4jCnzSf1zjmmW0PBRf/ZtBam261b0bGbi18a84jRJMxdzEg8KTBTHb/JXmfg6t98Mz
	 em4+O8w1nQIJYGcLbaXyImMQnSOncHjOI8v0VEfeJ85N9OtqLsbXtdTtKKio7F6PciyG9
	 HE8T5QbnNfwjVcAUGearlxbK46JmgO3+PezC21Gz8MCqAYI9IcUBy1/rtqOiMHyg2/qId
	 jSrOULhAT6Z5uUS5OlbJLVfNkDb4MHFfj5ljQnOuxdyGVIqDvuji1x0GrBcSoCQPngGS3
	 2d21XfS/qoeNH3IER4zFdC0jA4QtYOgOpYeSFPTo2eOv83QM2arXYS1XL/Am+hMzDYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270385;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=j+wVZ3T8cSQWiDKiuvQTITYq+5pTmA60n4lUGbQUV9Q=;
	b=eHKw4UjU+ErxvpuoVCbH+4nzR172ItRPpjrvctVOlUy9cA7+XR0Tqtt1ZsaSkEZVE/Wv
	 wrCKT7VGXXIkp1ATffTnrhUwmUXCAGvUXb1MAnQ+vXD4JJsxhHq9BBvozoCTe3oFeTREx
	 NFfYF2+6N/orI028A5CZGBF/NwkaiV34H20LA8gNW0J/qUwT4hp3ZhrA7DhSpOoRvKtmr
	 jtO2bs6/3dJAMhBBMuP2Dd+yatO6BTk2dlEaIjvo3kSSc/6MQTuRrZPz6nUYfRc1fxQn+
	 j9zdybQ4rEjvRcLioTn9chgzRcCjrtqFkXy5UORc1aCldwUuEgxDSLsQv8HgR8GWt7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21546606A339
	for <netfilter-devel@vger.kernel.org>; Mon, 14 Dec 2026 17:46:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21546606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 73B9060295; Mon, 14 Dec 2026 18:46:21 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nft 05/15] include: drop scope member from flowtable struct
Date: Mon, 14 Dec 2026 18:45:43 +0100
Message-ID: <20261214174553.4796-6-fw@strlen.de>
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
 `flowtable_free` does not release symbols held in
 `flowtable->scope.symbols`, leaking every heap-allocated
 `struct symbol` (and its `identifier` string and `expr`)
 when the last reference to a flowtable is dropped.

Drop the scope member.

Signed-off-by: Florian Westphal <fw@strlen.de>
---
 include/rule.h | 1 -
 1 file changed, 1 deletion(-)

diff --git a/include/rule.h b/include/rule.h
index 09fd045c7385..6ecc71b7a3af 100644
--- a/include/rule.h
+++ b/include/rule.h
@@ -590,7 +590,6 @@ struct flowtable {
 	struct list_head	list;
 	struct cache_item	cache;
 	struct handle		handle;
-	struct scope		scope;
 	struct location		location;
 	struct hook_spec	hook;
 	struct prio_spec	priority;
-- 
2.56.1

