Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270373;
	b=IcXuR3rNpIqxbEOtfIkwSP4Tp3Kd9oaggfBFyxWrCzXEv0uwHP7QSPmKnhA1vJ/rkqs/
	 su4hXqx1qcVOD5KUVvmbXiwGN4RdBzqArVVM76K5sgX+ZFdmMQR4uLgqFBOAT7eJODUtk
	 uuWfXU3i+ds7/Zu3VBfMs6PH9e9qfz5RI+3iBykHEZta3pquN2rTmvkHQ0H8ljJcWjWpD
	 02CwAUc2fGlI0E/vVFn7O9Nk67C+AEBTi3Oguz5ShAT8BK0Hvvq8L84A1e+r3yL4ZtC9Q
	 On65LSxDeDLFIJL8AiVhKU7+5EquB1x0LbSaqY282OmgVSfFXcYVOiLppt0Bx3+EB+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270373;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xQXNOokKY9my3pCZqBDM8Z4p3xIXhE+GDpf7jYhG/Vc=;
	b=YFyVFznu3dWEqWp+9BjuobGq/NzLDBoLNHURLFjPX829eJgm56aIVGgcSzjp4pF9P22X
	 0f2UxJkusfPKq3Y1spcoAbJtYPeWzuwfHE+p1t2KlbV8JDa2iklBqfWJnN9gAzT8pNV0E
	 vqQG8pnXE9vHcDC+MuW8BWYCB4F8jQX4lpxNpKsg9Tz6Z5yDpv8ys9ft2m+eSl0kjSToG
	 pUQy6waKnwSJWwiE/Oi2iaPXDu5bqNdtlXIrjtYGIxh/305dPT4tDJUbRM1wdDV8dwMQS
	 uoLCdLNQvKRZ9KhHPfPL4BJICr7Mf7WGPDutRdlVfMhBU/8z5mLBArL9SQ0pIfoUCRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E8CB606A687
	for <netfilter-devel@vger.kernel.org>; Mon, 14 Dec 2026 17:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E8CB606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 535A960295; Mon, 14 Dec 2026 18:46:04 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nft 01/15] cache: re-add missing break
Date: Mon, 14 Dec 2026 18:45:39 +0100
Message-ID: <20261214174553.4796-2-fw@strlen.de>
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

Blamed commit inserted new cases into the switch without adding
a break after prior cases.  LLM finding.

Fixes: 60ca762cda4d ("src: add connlimit stateful object support")
Signed-off-by: Florian Westphal <fw@strlen.de>
---
 src/cache.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/src/cache.c b/src/cache.c
index 3fb952eb1952..77408272fca1 100644
--- a/src/cache.c
+++ b/src/cache.c
@@ -304,6 +304,7 @@ static unsigned int evaluate_cache_list(struct nft_ctx *nft, struct cmd *cmd,
 	case CMD_OBJ_TUNNEL:
 	case CMD_OBJ_TUNNELS:
 		obj_filter_setup(cmd, &flags, filter, NFT_OBJECT_TUNNEL);
+		break;
 	case CMD_OBJ_CONNLIMIT:
 	case CMD_OBJ_CONNLIMITS:
 		obj_filter_setup(cmd, &flags, filter, NFT_OBJECT_CONNLIMIT);
-- 
2.56.1

