Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798633976;
	b=nklIpP1AWMlE2ocm3Ik4gsN7YIp7CW1a2ueOFIi3r5SSioZVFSdzgJAbRnEbg6fbEmNd
	 eo4Nn8s2IVxxsHRnE1/1yR6vYTTUDOKM/1QqF+6otZAZYLQv3+rZ6jrh+kZ4iZrP2aJns
	 Dal2ZToEUWvNJJookYALiH3PpZsQWsCwQS5zk0eZ0DmovC/dtM9oXVqHwj1qewmrOs5Ys
	 QB2D0z9WvpoBIVpT2K4QAfEAXQkiH63kNei0/ezgaDy+woLf/FY7tZjlGlbhq+feKadcy
	 C4b54YJVcbL5EIjLzndXcN/OI2PGCUJxV2MXm4Vf/9zq7ioSPH4ikFbsN3DaAb3cRSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633976;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nb3HhWa93yZO5iKlZhMh1kU2/tH7ovKV5tL7SUBjX4k=;
	b=g+40X2Xe9o5CT1SrtUyFxaF/jEeXjlgP1ZAt2ZAlF+Q3WY5IlK07YTFEI3LnkuakdofH
	 l9HWg8kHSa+km+jAqYxb0i45kaoYxWYTcRDklMUAV9cxMOrDJCWPfaeizv1gHal8JXEjJ
	 chOM8MrolLXrU3U+nJd0edygDzc7wmnmvx/30C5+apNue3j9YJZ+OSvWdCTBkP4fVJ59Y
	 +3ddMfwtXhZQGMaHxzwAWTnHeRJ+SOD8opHMWzupWTsw1pdrAC8r5zhdzLFCUkuv8JN5J
	 JnxX2HFQ5Xa5GF1YgK7i2/rH+kWXzluf6jc9x2aDa+5NS7Nlhu1r8nsaESL7ggIBwew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64CEB606A31F
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 12:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64CEB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id CF1E8603D9; Wed, 30 Dec 2026 13:32:54 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nft 5/8] mnl: fix event listener to not process stale buffer on signal
Date: Wed, 30 Dec 2026 13:32:20 +0100
Message-ID: <20261230123223.19004-6-fw@strlen.de>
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

When poll() reports only the signalfd as readable, the old code still
fell through to mnl_cb_run() with ret holding the poll() return value
(1) and an unchanged buf from the previous iteration.  This could
cause the previous netlink message to be processed twice or garbage to
be parsed.

Check POLLIN on the netfilter socket first and continue to the next
poll() iteration if it is not set.  The signalfd is still handled
before the check.

Fixes: 8d97995b ("mnl: support RLIMIT_NOFILE soft limit > FD_SETSIZE")
Signed-off-by: Florian Westphal <fw@strlen.de>
---
 src/mnl.c | 27 ++++++++++++++-------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/src/mnl.c b/src/mnl.c
index 294e704bc87c..66644b0ad6bd 100644
--- a/src/mnl.c
+++ b/src/mnl.c
@@ -2559,20 +2559,21 @@ int mnl_nft_event_listener(struct mnl_socket *nf_sock, unsigned int debug_mask,
 		if (sigfd >= 0 && (pfd[1].revents & POLLIN))
 			check_signalfd(sigfd);
 
-		if (pfd[0].revents & POLLIN) {
-			ret = mnl_nft_recvmsg_kernel(nf_sock, buf, sizeof(buf),
-						     debug_fp);
-			if (ret < 0) {
-				if (errno == EPROTO)	/* not from kernel */
-					continue;
-				if (errno == ENOBUFS) {
-					nft_print(octx, "# ERROR: We lost some netlink events!\n");
-					continue;
-				}
-				nft_print(octx, "# ERROR: %s\n",
-					  strerror(errno));
-				break;
+		if (!(pfd[0].revents & POLLIN))
+			continue;
+
+		ret = mnl_nft_recvmsg_kernel(nf_sock, buf, sizeof(buf),
+					     debug_fp);
+		if (ret < 0) {
+			if (errno == EPROTO)	/* not from kernel */
+				continue;
+			if (errno == ENOBUFS) {
+				nft_print(octx, "# ERROR: We lost some netlink events!\n");
+				continue;
 			}
+			nft_print(octx, "# ERROR: %s\n",
+				  strerror(errno));
+			break;
 		}
 
 		if (debug_mask & NFT_DEBUG_MNL) {
-- 
2.56.1

