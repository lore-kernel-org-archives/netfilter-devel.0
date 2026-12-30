Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798633972;
	b=zoLcN/JYrilh5G+whNnuBV2bJ7tPq1CWWoJB/KekjfPyWVF1u7S4fs4hRaQIpKrMuwaT
	 DyVKvyL69qGWyHzpRIdCA2uX/TpOIX/0c7mBqrYFeySK/NDdIUW4sSzGlJEh7fqj4wQAS
	 UMY0aPsdfxyCGJiBe1tDSNCsehJKeVDL65xEEC1mNGbtyroR171aB3wwRYFVAjU2R801N
	 P6DPVu7FAunRF4XwuzPg0posSHI4PGWHlIWQNDXSO9C8+hey8v3jRAq0AzXFYJ9TAvfxp
	 tAnzL3hBhTgX/fJcb+DbKMlYgpeQddLJlvvNYfaWtIbMGcRpXRddcL/Z+RCaDwKTW2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633972;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zmQx1z/5myyfsCoYDf+tiG6MIcVTKN/Sva8TXzFa9Ic=;
	b=fEW/Vr/+Dy/Lq1fsc954uMYVURwd/AlS+oilIGp1UELo3c4LHgFuB2cFm/R1cH/1/3C7
	 D8P2YO0CQGzHE11w6f4gXmupF4+3NK3kv3OAn+qrjF8DmGKHaMhoKl/8TeE20DVwkPBnR
	 4sMQPOJsRlSNwDwc8LZaJFseIEZUPFUBr7jcZTYy7azMJSiOyk56Q56aubppk+SI4Vj31
	 Q2aKXDqsG/Tt6IkruCPvWR8nB31fmS27IE7mr05Rt3tVQZ6XvPtxmYW8Ba+KHntjoqKqQ
	 BvSF0ouFzLdgcezOQ9PLrsXFTw5BCNWiGcjuVLKR3Y1QQN9QNxQkMj19YN2lz3TqnHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FFF6606A31F
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 12:32:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FFF6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 8C2E0603D9; Wed, 30 Dec 2026 13:32:50 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nft 4/8] mnl: verify that received netlink messages came from the kernel
Date: Wed, 30 Dec 2026 13:32:19 +0100
Message-ID: <20261230123223.19004-5-fw@strlen.de>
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

Netlink also allows userspace-to-userspace communication: a process
with CAP_NET_ADMIN over the network namespace can deliver arbitrary
messages to the netfilter socket, and nft parses them as if they came
from the kernel.  The event listener in particular dispatches them
without any sequence number correlation, and the request/reply paths
only check the sequence number and port id stored in the message
header, which a userspace sender can forge freely.

The kernel fills in the source address of every message it delivers:
a message that originated in the kernel has nl_pid == 0, and this
cannot be forged, the kernel overwrites the source address with the
port id of the sending socket.  libmnl discards the source address,
so add a recvmsg() wrapper that rejects messages not originated in
the kernel with -1 and errno = EPROTO, and use it in all receive
paths.  The monitor loop, the dump loops and the xt compat revision
check skip such messages and keep going, the poll()-driven batch
acknowledgment path fails the operation.  Messages that did not fit
into the receive buffer are rejected as well (-1, errno = ENOSPC, as
libmnl's mnl_socket_recvfrom()): the receive buffers are large enough
for every message the kernel generates, so this indicates a protocol
violation.

This also means that known parser bugs in libnftnl, e.g. the set
element attribute type confusion (NFTA_SET_MAX vs. NFTA_SET_ELEM_MAX),
which lets a crafted NFT_MSG_NEWSETELEM message write past the end of
a stack array in nftnl_set_elems_parse2(), can no longer be reached
by a local userspace sender, even with an unfixed library.

Signed-off-by: Florian Westphal <fw@strlen.de>
---
 include/mnl.h |   9 +++++
 src/iface.c   |   5 ++-
 src/mnl.c     | 106 ++++++++++++++++++++++++++++++++++++++++++++++++--
 src/xt.c      |   3 +-
 4 files changed, 116 insertions(+), 7 deletions(-)

diff --git a/include/mnl.h b/include/mnl.h
index f50ac644ccb9..b7052360e6c9 100644
--- a/include/mnl.h
+++ b/include/mnl.h
@@ -1,6 +1,8 @@
 #ifndef _NFTABLES_MNL_H_
 #define _NFTABLES_MNL_H_
 
+#include <stdio.h>
+
 #include <list.h>
 #include <netlink.h>
 #include <rule.h>
@@ -103,4 +105,11 @@ int nft_mnl_talk(struct netlink_ctx *ctx, const void *data, unsigned int len,
 		 int (*cb)(const struct nlmsghdr *nlh, void *data),
 		 void *cb_data);
 
+/* Receive the next netlink message that originated in the kernel,
+ * messages from userspace senders are discarded.  Diagnostics about
+ * discarded messages are printed to debug_fp, if not NULL.
+ */
+ssize_t mnl_nft_recvfrom_kernel(struct mnl_socket *nl, void *buf,
+				size_t bufsiz, FILE *debug_fp);
+
 #endif /* _NFTABLES_MNL_H_ */
diff --git a/src/iface.c b/src/iface.c
index a85341a1703a..d2803aeaef1f 100644
--- a/src/iface.c
+++ b/src/iface.c
@@ -15,6 +15,7 @@
 
 #include <libmnl/libmnl.h>
 #include <linux/rtnetlink.h>
+#include <mnl.h>
 
 #include <nftables.h>
 #include <list.h>
@@ -78,7 +79,7 @@ static int iface_mnl_talk(struct mnl_socket *nl, uint32_t portid)
 	if (mnl_socket_sendto(nl, nlh, nlh->nlmsg_len) < 0)
 		return -1;
 
-	ret = mnl_socket_recvfrom(nl, buf, sizeof(buf));
+	ret = mnl_nft_recvfrom_kernel(nl, buf, sizeof(buf), NULL);
 	while (ret > 0) {
 		ret = mnl_cb_run(buf, ret, seq, portid, data_cb, NULL);
 		if (ret == 0)
@@ -90,7 +91,7 @@ static int iface_mnl_talk(struct mnl_socket *nl, uint32_t portid)
 			/* process all pending messages before reporting EINTR */
 			eintr = true;
 		}
-		ret = mnl_socket_recvfrom(nl, buf, sizeof(buf));
+		ret = mnl_nft_recvfrom_kernel(nl, buf, sizeof(buf), NULL);
 	}
 
 	if (eintr) {
diff --git a/src/mnl.c b/src/mnl.c
index 18c070a691cc..294e704bc87c 100644
--- a/src/mnl.c
+++ b/src/mnl.c
@@ -88,6 +88,97 @@ uint32_t mnl_seqnum_inc(unsigned int *seqnum)
  */
 #define NFT_NLMSG_MAXSIZE (UINT16_MAX + getpagesize())
 
+/*
+ * Receive a single netlink message and check that it originated from
+ * the kernel.
+ *
+ * Netlink also allows userspace-to-userspace communication: a process
+ * with CAP_NET_ADMIN over the network namespace can deliver crafted
+ * messages to this socket, and nft parses them as if they came from
+ * the kernel.
+ *
+ * The kernel fills in the source address of every message it delivers:
+ * a message that originated in the kernel has nl_pid == 0, and this
+ * cannot be forged, the kernel overwrites the source address with the
+ * port id of the sending socket.  libmnl discards the source address,
+ * so this recvmsg() wrapper rejects messages that did not originate
+ * in the kernel with -1 and errno = EPROTO.
+ *
+ * Messages that did not fit into the receive buffer are rejected with
+ * -1 and errno = ENOSPC, as libmnl's mnl_socket_recvfrom(): the
+ * receive buffers are large enough for every message the kernel
+ * generates, so this indicates a protocol violation.
+ */
+static ssize_t mnl_nft_recvmsg_kernel(struct mnl_socket *nl, void *buf,
+				      size_t bufsiz, FILE *debug_fp)
+{
+	struct sockaddr_nl nladdr = {};
+	struct iovec iov = {
+		.iov_base	= buf,
+		.iov_len	= bufsiz,
+	};
+	struct msghdr msg = {
+		.msg_name	= &nladdr,
+		.msg_namelen	= sizeof(nladdr),
+		.msg_iov	= &iov,
+		.msg_iovlen	= 1,
+	};
+	ssize_t ret;
+
+	ret = recvmsg(mnl_socket_get_fd(nl), &msg, 0);
+	if (ret < 0)
+		return -1;
+
+	if (msg.msg_flags & MSG_TRUNC) {
+		if (debug_fp)
+			fprintf(debug_fp,
+				"# nft: netlink: discarding truncated message from the kernel, receive buffer is %zu bytes\n",
+				bufsiz);
+		errno = ENOSPC;
+		return -1;
+	}
+
+	if (msg.msg_namelen != sizeof(nladdr) || nladdr.nl_pid != 0) {
+		if (debug_fp)
+			fprintf(debug_fp,
+				"# nft: netlink: ignoring message from userspace port id %u\n",
+				nladdr.nl_pid);
+		errno = EPROTO;
+		return -1;
+	}
+
+	return ret;
+}
+
+/*
+ * Receive the next netlink message that originated from the kernel.
+ *
+ * Messages that did not originate in the kernel are discarded and the
+ * receive operation is retried, so this does not fail with errno =
+ * EPROTO.  Callers that must not block waiting for the next message,
+ * e.g. poll()-drained loops, must use mnl_nft_recvmsg_kernel()
+ * instead.
+ */
+ssize_t mnl_nft_recvfrom_kernel(struct mnl_socket *nl, void *buf,
+				size_t bufsiz, FILE *debug_fp)
+{
+	ssize_t ret;
+
+	do {
+		ret = mnl_nft_recvmsg_kernel(nl, buf, bufsiz, debug_fp);
+	} while (ret < 0 && errno == EPROTO);
+
+	return ret;
+}
+
+static FILE *mnl_nft_debug_fp(const struct netlink_ctx *ctx)
+{
+	if (ctx->nft->debug_mask & NFT_DEBUG_MNL)
+		return ctx->nft->output.output_fp;
+
+	return NULL;
+}
+
 static int
 nft_mnl_recv(struct netlink_ctx *ctx, uint32_t portid,
 	     int (*cb)(const struct nlmsghdr *nlh, void *data), void *cb_data)
@@ -96,7 +187,8 @@ nft_mnl_recv(struct netlink_ctx *ctx, uint32_t portid,
 	bool eintr = false;
 	int ret;
 
-	ret = mnl_socket_recvfrom(ctx->nft->nf_sock, buf, sizeof(buf));
+	ret = mnl_nft_recvfrom_kernel(ctx->nft->nf_sock, buf, sizeof(buf),
+				      mnl_nft_debug_fp(ctx));
 	while (ret > 0) {
 		ret = mnl_cb_run(buf, ret, ctx->seqnum, portid, cb, cb_data);
 		if (ret == 0)
@@ -112,7 +204,8 @@ nft_mnl_recv(struct netlink_ctx *ctx, uint32_t portid,
 			/* process all pending messages before reporting EINTR */
 			eintr = true;
 		}
-		ret = mnl_socket_recvfrom(ctx->nft->nf_sock, buf, sizeof(buf));
+		ret = mnl_nft_recvfrom_kernel(ctx->nft->nf_sock, buf, sizeof(buf),
+					      mnl_nft_debug_fp(ctx));
 	}
 	if (eintr) {
 		ret = -1;
@@ -447,7 +540,8 @@ int mnl_batch_talk(struct netlink_ctx *ctx, struct list_head *err_list,
 		if (ret == 0)
 			break;
 
-		ret = mnl_socket_recvfrom(nl, rcv_buf, sizeof(rcv_buf));
+		ret = mnl_nft_recvmsg_kernel(nl, rcv_buf, sizeof(rcv_buf),
+					     mnl_nft_debug_fp(ctx));
 		if (ret == -1) {
 			/* Too many errors, not all errors are displayed. */
 			if (errno == ENOBUFS)
@@ -2450,6 +2544,7 @@ int mnl_nft_event_listener(struct mnl_socket *nf_sock, unsigned int debug_mask,
 		},
 	};
 	int ret;
+	FILE *debug_fp = debug_mask & NFT_DEBUG_MNL ? octx->output_fp : NULL;
 
 	ret = mnl_set_rcvbuffer(nf_sock, bufsiz);
 	if (ret < 0)
@@ -2465,8 +2560,11 @@ int mnl_nft_event_listener(struct mnl_socket *nf_sock, unsigned int debug_mask,
 			check_signalfd(sigfd);
 
 		if (pfd[0].revents & POLLIN) {
-			ret = mnl_socket_recvfrom(nf_sock, buf, sizeof(buf));
+			ret = mnl_nft_recvmsg_kernel(nf_sock, buf, sizeof(buf),
+						     debug_fp);
 			if (ret < 0) {
+				if (errno == EPROTO)	/* not from kernel */
+					continue;
 				if (errno == ENOBUFS) {
 					nft_print(octx, "# ERROR: We lost some netlink events!\n");
 					continue;
diff --git a/src/xt.c b/src/xt.c
index c3a8c47621cb..4d36743e81aa 100644
--- a/src/xt.c
+++ b/src/xt.c
@@ -21,6 +21,7 @@
 #include <libmnl/libmnl.h>
 #include <linux/netfilter/nfnetlink.h>
 #include <linux/netfilter/nf_tables_compat.h>
+#include <mnl.h>
 #include <linux/netfilter_ipv4/ip_tables.h>
 #include <linux/netfilter_ipv6/ip6_tables.h>
 #include <linux/netfilter_arp/arp_tables.h>
@@ -337,7 +338,7 @@ static int nft_xt_compatible_revision(const char *name, uint8_t rev, int opt)
 	if (mnl_socket_sendto(nl, nlh, nlh->nlmsg_len) < 0)
 		goto err;
 
-	ret = mnl_socket_recvfrom(nl, buf, sizeof(buf));
+	ret = mnl_nft_recvfrom_kernel(nl, buf, sizeof(buf), NULL);
 	if (ret == -1)
 		goto err;
 
-- 
2.56.1

