Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639738;
	b=lMMLnwL6Lf/Lz19XBe4B//gX8Pvex7ROZDHIhvDlbnx5IO3GpUv3Wk7e3BXd9BmgxOKh
	 wDSjpQGR5cx5sIBg076U47cQvo6ZIIscNNcUu/Wse4FOzEbgnc/5uhgInXZbRcfk1DbJ+
	 Yupb4SM+/gVLaB0BpLY/E7ergH/XDHwXKCZDcQUWls4GE7A2afY9zH8esS62NXe70eVFr
	 QtW+kkYdOObqNc8dvwFd0H9w3PscDeJBn+AIUWusnDdByqLEpCHSpEas+kQ5PdDDVK/xx
	 WE2orGerrEh7UMijyIBzUJCk90c64qo+ticUnbpFWTeEIkqtIFPNtuZqq8bLvkKS4Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639738;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=TldnRf1ft5WIyenqIKeOpYqU0w6DkMkRn9ZaBunxIjk=;
	b=rwuKx8cLmH10AP1sdj3SgQOC4eNiAJ8HXffs+pMMFXa1FnD5hoCKQDDR5IUPphI5jAQB
	 /BrVj/HJqDTexNiN+C9fACPNMgVW5A2pGyXsLyBdLgsg0DZul6qLWeJts/t4V2zGCp2Ax
	 Y0MnjAA6nzYcvXWirIvCwd8f7064AahZLzSD1vJzdzczpZnkQ/AZfd7hsjqhcIKEchj+Y
	 gqBHkkaF8jubexTX+mKu+9vNizzAeirYQCKlSwf/E7mrfkznlIzg9O+9BR2/7TKGVPe8i
	 msDfxqHX+fgp1rDlPxAdxjVDSERfWKGNnQrCt5pFc+9IOUTq0dWWNx8oX2n6lL7SxKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=AojZGpZs;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90061606A689
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 14:08:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90061606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=AojZGpZs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1798639735;
	bh=TldnRf1ft5WIyenqIKeOpYqU0w6DkMkRn9ZaBunxIjk=;
	h=From:To:Cc:Subject:Date:From;
	b=AojZGpZsZAZwfG5FhTlILRroGYx8UMhD9FAACsp9RaaFCZfqf/FJvVu1gc0u2nhvj
	 4ve5eWKv2tEups6yVOM+ta36oMAKzysCbptInOwIRdceLyYY0DwtfPWRwxvU1cR1hw
	 wZKbLV+tOE7dEmnie0EkwKB8LyTVOG/bEXpHR+erzouJj7x0IBWA4JjJ35Zw+/9zfp
	 hOpE41FS2p5V6q0I1YMyRVs6aMmkSKeo1MHS7n1SU0XdXnY0IAN24vNcQgRJFe159z
	 4nRBKoNL0eLzt/A9miURQzlFnI6xuzRl+KxgYkssSt0XiODwwIsMD/H4aW0DAZaeDK
	 wDAQg1i61Bc+g==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id E427C603B0;
	Wed, 30 Dec 2026 15:08:54 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Cc: fw@strlen.de
Subject: [PATCH libmnl] socket: restrict user-to-user communication to NETLINK_USERSOCK
Date: Wed, 30 Dec 2026 15:08:51 +0100
Message-ID: <20261230140851.1116896-1-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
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

Netlink allows process-to-process communication over an existing kernel
bus for historical reasons. However, NETLINK_USERSOCK bus was originally
defined for this purpose. Restrict message reception to the kernel,
otherwise, message spoofing is possible for a listener expecting
messages from the kernel.

Reported-by: Florian Westphal <fw@strlen.de>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
 src/socket.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/src/socket.c b/src/socket.c
index 60ba2cdfcb89..edbe3af60bcf 100644
--- a/src/socket.c
+++ b/src/socket.c
@@ -68,6 +68,7 @@
 
 struct mnl_socket {
 	int 			fd;
+	bool			usersock;
 	struct sockaddr_nl	addr;
 };
 
@@ -115,6 +116,9 @@ static struct mnl_socket *__mnl_socket_open(int bus, int flags)
 		return NULL;
 	}
 
+	if (bus == NETLINK_USERSOCK)
+		nl->usersock = true;
+
 	return nl;
 }
 
@@ -283,6 +287,11 @@ EXPORT_SYMBOL ssize_t mnl_socket_recvfrom(const struct mnl_socket *nl,
 		errno = EINVAL;
 		return -1;
 	}
+	if ((!nl->usersock && addr.nl_pid != 0) ||
+	    (nl->usersock && addr.nl_pid == 0)) {
+		errno = EPROTO;
+		return -1;
+	}
 	return ret;
 }
 
-- 
2.47.3

