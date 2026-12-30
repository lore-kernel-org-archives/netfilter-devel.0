Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798633981;
	b=zoW2ITUqqIZfXtbvCHY0DvbLt78F8yM7sj/g8DJ4N+K1vk/nK9vIMiR08kWmcoHYQahe
	 V1UlQKPolpTJRmFGgFzxETIuTqRV89C83GoiC+z0jKVOwOcWaC1a0/V+kn8S4vOFNQL/4
	 uZ5N14Xc30IPmMg1ZTHtJGxUYAwMw9r3XOQ/9WUetcNVduIxIA/ScOVHij0PJGY2QLSKE
	 KY8UvmtGfYqdJrEyQhM91orfZoejTQo9BPmK5OF4z8qz7uFmyx3in8U6NwBD/XW2Tw7kW
	 er/rz8LVVnfcDNxnJX7r/3GW68fk0zepVWWIAstAj+gy+zOBydNDnqifYa1ou0/5RMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633981;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+QLNFAXWNATuTMeNUYKQOEtk0uWfGHevM3jXgClJbPw=;
	b=5MXcs7G6HiDh3u2NbzbOx1XEr/vmi5Q+2DJs4dn8xCmWFwOjVWRJzpbUkfEJtXVTiLfI
	 5+MqVPLcxOJ78IAtcxIb/UN2JBIK0ki/9yosdk14j++pyTsNk5LrAOePywH2Bh0il7v1Z
	 OSVt6gNYdh7bUo2bZBHZs25gtVSQE//wJn5Ta5ioI6BSmos/AYYw8wUvN25wjZKe38s+R
	 nwhx0Osub3pHA/g5B9AM4JtL/ojM28ayjdgzNU6pjSnIQ5HUiUeQmcVtOgqvv7BSdu774
	 iBtAuYz7Q7R/OrTcLlzlm0wdw6XBsT0tTXtDYs+Ay6kg7hdenh0bIsPuFL9G/epwiig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3544606A31F
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 12:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3544606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 396E3603D9; Wed, 30 Dec 2026 13:32:59 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nft 6/8] mnl: fix netlink debug dump length in monitor
Date: Wed, 30 Dec 2026 13:32:21 +0100
Message-ID: <20261230123223.19004-7-fw@strlen.de>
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

mnl_nlmsg_fprintf() iterates with mnl_nlmsg_ok()/mnl_nlmsg_next() and
uses the datalen argument to decide whether another message follows in
a multipart dump.  Passing sizeof(buf) instead of the actual received
length makes it inspect the uninitialized bytes after ret as a
potential next netlink header.  In practice those bytes usually fail
mnl_nlmsg_ok() after the 4-byte nlmsg_len check and no payload is
dumped, but it still reads uninitialized stack memory and could dump
garbage if they happen to form a plausible header.

Use ret, the return value from recv(), as done in the non-monitor
dump paths.

Fixes: 8069b60a ("monitor: add debug messages")
Signed-off-by: Florian Westphal <fw@strlen.de>
---
 src/mnl.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/src/mnl.c b/src/mnl.c
index 66644b0ad6bd..db89dd0b9320 100644
--- a/src/mnl.c
+++ b/src/mnl.c
@@ -2577,7 +2577,7 @@ int mnl_nft_event_listener(struct mnl_socket *nf_sock, unsigned int debug_mask,
 		}
 
 		if (debug_mask & NFT_DEBUG_MNL) {
-			mnl_nlmsg_fprintf(octx->output_fp, buf, sizeof(buf),
+			mnl_nlmsg_fprintf(octx->output_fp, buf, ret,
 					  sizeof(struct nfgenmsg));
 		}
 		ret = mnl_cb_run(buf, ret, 0, 0, cb, cb_data);
-- 
2.56.1

