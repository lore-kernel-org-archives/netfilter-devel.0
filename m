Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798633985;
	b=P5R2V0FvFHdxF8LoSd6Uj43VfEiOp+p4T237OzNk6fw0lY1aKZO3lQ+uvyPCtWo4mypI
	 EO4G7COml5A/Buy7w19JmrNZUVMIO/IEiojxjq5dZrWZyQn7sAodziLVaIY3XHDPLErmI
	 rnUBGkKHRfL53d0nFbRgTucUuMfJpcmaIevc/Zxr6CmjKJT++ad2WH1VbwMbGwmiWOXBd
	 ETz9KeB4IpWX66BIeUF2v7p3Fkxje4Tb9tbs30qlzD1pZX7cOseLi1OuugcMu70JAk8MO
	 vfubRb+NPSayr9lyzd8q8aStNbByA2K9+qXXdUCzGY7ke8OgcYrRh81KFLwUGcTa9lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633985;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vUFt4v/g36QRhX5ExjbSSL385WUzA4nvJlT5bFlzDnc=;
	b=iFIF6V1Ym6eLHKf/B197jsOF0w1dwaBSySBui7rWgNtyxE5cUrKpF06xznjI+N5EXBx9
	 QEK/srk8lE0Cdxl75qi/CGSsA02I8Q0avxb3+Fn1DtiJmuml8YDDlNAJrYZ2mT422tCTa
	 Luz1vDau7TaIRg95FV99vug2KIVGga3W+JTs2Q48cymSGAzBX631pUsIsYR3eKoG3HUlq
	 yTePrewXLq6atD+UkyqcLmsaIOjNjqWXbq4TN6AakpDqrqkoehVJhQ9xHxEb0lg/fNEN/
	 GTOEYi1rY0aoj6HKY2QqVKWg6JNOQGFa+Yzu07ggPA9xKxF5BrQIHRTzFYh4iqzT/bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2DE1606A31F
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 12:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2DE1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 81AF3603D9; Wed, 30 Dec 2026 13:33:03 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nft 7/8] mnl: fix poll error handling in batch and monitor paths
Date: Wed, 30 Dec 2026 13:32:22 +0100
Message-ID: <20261230123223.19004-8-fw@strlen.de>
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

poll() can be interrupted by a signal (EINTR) - in that case the
operation should be retried, not aborted.  Handle EINTR in both
mnl_batch_talk() (poll with timeout 0) and mnl_nft_event_listener()
(poll with infinite timeout).

In the monitor path, receive when poll() reports POLLERR: the kernel
raises the socket error ENOBUFS when a multicast event had to be
dropped, and this pending error is only reported (and cleared) by a
recv() call that finds no more queued messages.  Without this, the
monitor spins on the socket error as soon as events were lost and no
further events arrive.  Only POLLHUP/POLLNVAL and unexpected receive
errors stop the monitor loop.

Signed-off-by: Florian Westphal <fw@strlen.de>
---
 src/mnl.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/src/mnl.c b/src/mnl.c
index db89dd0b9320..feb37bedb6e9 100644
--- a/src/mnl.c
+++ b/src/mnl.c
@@ -534,8 +534,11 @@ int mnl_batch_talk(struct netlink_ctx *ctx, struct list_head *err_list,
 	/* receive and digest all the acknowledgments from the kernel. */
 	while (true) {
 		ret = poll(&pfd, 1, 0);
-		if (ret == -1)
+		if (ret == -1) {
+			if (errno == EINTR)
+				continue;
 			return -1;
+		}
 
 		if (ret == 0)
 			break;
@@ -2553,13 +2556,24 @@ int mnl_nft_event_listener(struct mnl_socket *nf_sock, unsigned int debug_mask,
 
 	while (1) {
 		ret = poll(pfd, array_size(pfd), -1);
-		if (ret < 0)
+		if (ret < 0) {
+			if (errno == EINTR)
+				continue;
 			return -1;
+		}
 
 		if (sigfd >= 0 && (pfd[1].revents & POLLIN))
 			check_signalfd(sigfd);
 
-		if (!(pfd[0].revents & POLLIN))
+		if (pfd[0].revents & (POLLHUP | POLLNVAL))
+			break;
+
+		/* POLLERR is raised when the kernel dropped an event:
+		 * the pending ENOBUFS error is only reported and cleared
+		 * by the receive below, once the queued events have been
+		 * processed.
+		 */
+		if (!(pfd[0].revents & (POLLIN | POLLERR)))
 			continue;
 
 		ret = mnl_nft_recvmsg_kernel(nf_sock, buf, sizeof(buf),
-- 
2.56.1

