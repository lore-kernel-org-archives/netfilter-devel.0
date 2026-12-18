Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628494;
	b=Zv/2WnafZA1Bhxyp0207Rxl8bUaovkOU/6ugmzJuQZrY80lPH9RiQiZEKo/UqUIrIowZ
	 u6tG+05CbcY05Gzk6PpobI4cUYQoUAzzJHHqa68L8YRitW6YVJN++A7Rehr4+9cxpQZQ9
	 eJmWzYiYU/viRQXKC6zYuz1yy0+Ma6638oYNN/exp3qDNKU2P+N3HhtipUeOPYhczvf/e
	 5v66EqAv5gYkDN34HWT0oM091iYTNRm8QiFHEETJ9GmWtM5dlmZ1bh8ufvT5yInSd05nd
	 NXvxy4LlQSs8NtfsXsBMns/ixOj8TChZGyCJRYPEEFEKa43AQNV+76JxZjYxTh5a1Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0AW015VPgNaA4NsHVeaCCcWTxehdFcTK3sQIdiXlafc=;
	b=1UZDX8e700OskH9+hQFus1aEggAcBBvFAmHIrkObuD4q7hFvKXvoC9jkcMTelxx/zfhm
	 7SGyFMNhoTp2OnW1GJloMzSZE6Ny73VA8efpUX+mD/37x+fn/XHby9Rjigtt2gdzeZ6hi
	 QFhd0Rp/rr1Nrmw81cYa0QO31roNxxFziwDlMEYItNlnpMgBEkKcga01QL3t0ZQRnYCK6
	 NlBP+wd4syD4skg46S4uWWG6w6XCPFrMs188BMyzZoYU88CjnXggkTV+5GQBFpRyoxAjM
	 1gB8A/7iSiGoUYCBWsruCFgDbcOYF7jForcqJUysvkjcHXcPgBmr/MQA0Loh59IH03w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=awtPLG48;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C210F606A68D
	for <netfilter-devel@vger.kernel.org>; Fri, 18 Dec 2026 21:14:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C210F606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=awtPLG48
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so24022975e9.3
        for <netfilter-devel@vger.kernel.org>; Fri, 18 Dec 2026 13:14:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797628492; x=1798233292; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0AW015VPgNaA4NsHVeaCCcWTxehdFcTK3sQIdiXlafc=;
        b=awtPLG48L6KeXH7JiAAQ+soZHz6kECyg7UDASxFJGES2gnTfyPSQivax7j1EJepTHR
         2oxT7BcRfiNt9n9yARtfWicW2xZZEoNvc7k2vDTydUbLr8XKSUaRD4aF6MdCaSx8pvcU
         BmKKEMitZdBkIBd4NbfR0QtneZnmRmqP4APonwTNzGySnDBlyOqyCs3POAQ7rMBfAEZv
         tN5wxYJCDFckUTHCY54Muc0tSIrGirnQFwVIe/Y1nmXPGJn7kkjuzVTbDPELf5fsYbpD
         5o4N2AIjVnVuTzB6mp7fd5j3bidpXp+LtgRL3cTR5O1FRiqvFxrm6UgGsGePnHynTxts
         PDgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797628492; x=1798233292;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0AW015VPgNaA4NsHVeaCCcWTxehdFcTK3sQIdiXlafc=;
        b=eqc/4Q0gmuIg2RZoNVfOpOlbHQuH1nwOpypA6DYgcOI0Z654+VsViVSZv2VGXbJdL3
         x9nqH+hVFXDqGogT16T+QD4d0UGXmfNxc+xeuyx3vQFqRpouZq7s4P13okz/mI5JBS5Q
         rs68zyNZNIbd8Zab83m4aE9PyIp0CepAciD0W0ZWs00Ik/ihLat6KJiWWGqoxUfZexAl
         XBW1pMh5wga9wzUqCpJDBnqB3hbsZUa/2ti0xjN5MzUCQVRwbJfYUK3elLz1jrgtE1Er
         CHST9plo3S0tvZc52+J/+8NhYuqZu1EZu5rDDjAWFxxhoS3bQ55aEFlFVh/hl3/RnuuI
         FrnQ==
X-Forwarded-Encrypted: i=1; AL+hErHcqqgleiNUDfAZ2hA2GnzqMgXuw9D+X0H68KOajuLvXlj9H73bRWoEnnmFQGXzXWCg91eufTZsxbfwQ6hE/JM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdnoaXBzkKFy/FBe1q1DULh7XCT3qoD+64RdnAe64qIjIK7M7u
	ur3zfmr1uFSPSoCGCi6pXkn/qe+5QUkLHEZb5X85dyVQBF22NVEGIPI=
X-Gm-Gg: AZFdTZcr91b5kedhVOouQX0o1jOFCPQ0M0KF5/bM6/BdwwztfbVZjxODAuKB7C3g+Gj
	SjyqFcF/XNT5v7u2CeuPGgbYptOYdk/tC8ISuDiP7eg6tOI4ksVPTmX+0ShaMMfiyC9JxiwdsXD
	PaBgTm7wn+xPPonk9Pczw70aC/fj3OMIA90rTpixaohmZBX5N1+W9PAd/D/pN1tXVM7Pt8PhaRX
	sMxdNrasyzjUjkfqf24UyPwNuYFRM9Tl0YRYxUrPawa73AsxChgBLCCh9KZlMbkaKmT7QeM9YDO
	LETWNYTGJPzLNVIGGm+MiF1NXk9LdbCK4vAN/D7DZ2pU/QnuIylF+QKqq0HpE0ZcLzx4Jy55qgD
	VCQ8G506wN0JsiednFe8/aOz1KLQT94CsP/g2rsWKLE3UMSqriZX4RadJoPDLZNxsBd7lnVO9ej
	oHS3dwXSI66G3Rubp8Nz6YOduAZ/8w+S5xuPhpJcUPSYR03kFiXi4TxY4Nio12JBUw36JSwosyX
	2pZCXV5BI4A5AJlrX5JCAYAhrW/xX3PK/1BgWkc1VYQ/tojsqEFAPo7YxmNmC+HhVCAhBfcAawh
	Wqoyhh8RS3ggbXrjeGTBO0Mux8vDaSVWzBTSfE2mWCIUmotS7tCYC7vyVw==
X-Received: by 2002:a05:600c:871a:b0:4bd:8c0a:3193 with SMTP id 5b1f17b1804b1-4bd9e0a5ed6mr123663785e9.9.1797628492016;
        Fri, 18 Dec 2026 13:14:52 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm13550916f8f.55.2026.12.18.13.14.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:14:51 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>,
	Eric Dumazet <edumazet@google.com>,
	Christian Brauner <brauner@kernel.org>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	linux-kernel@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 nf 3/5] netfilter: nfnetlink_log: pin file with get_file_active before reading f_cred
Date: Fri, 18 Dec 2026 21:14:39 +0000
Message-ID: <20261218211441.2833814-4-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218211441.2833814-1-tristmd@gmail.com>
References: <20261218211441.2833814-1-tristmd@gmail.com>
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

From: Tristan Madani <tristan@talencesecurity.com>

__build_packet_message() reads sk->sk_socket->file->f_cred without
holding a reference to the file. Since the file slab uses
SLAB_TYPESAFE_BY_RCU, a concurrent close() may free and recycle the
file object, causing stale credential data to be read through f_cred.

Pin the file with get_file_active() before accessing its credentials
and release with fput() afterwards.

Found by manual code inspection; not triggered at runtime.

Fixes: b297aaefc648b ("netfilter: nfnetlink_log: no longer acquire sk_callback_lock")
Cc: stable@vger.kernel.org
Acked-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 net/netfilter/nfnetlink_log.c | 35 +++++++++++++++++------------------
 1 file changed, 17 insertions(+), 18 deletions(-)

diff --git a/net/netfilter/nfnetlink_log.c b/net/netfilter/nfnetlink_log.c
index d923f2cb13980..d4fe9a12088f4 100644
--- a/net/netfilter/nfnetlink_log.c
+++ b/net/netfilter/nfnetlink_log.c
@@ -28,6 +28,7 @@
 #include <linux/spinlock.h>
 #include <linux/sysctl.h>
 #include <linux/proc_fs.h>
+#include <linux/fs.h>
 #include <linux/security.h>
 #include <linux/list.h>
 #include <linux/slab.h>
@@ -632,25 +633,23 @@ __build_packet_message(struct nfnl_log_net *log,
 	/* UID */
 	sk = skb->sk;
 	if (sk && sk_fullsock(sk)) {
-		const struct socket *sock;
-		const struct file *file;
-
-		/* The sk pointer remains valid as long as the skb is.
-		 * The sk_socket and file pointer may become NULL
-		 * if the socket is closed.
-		 * Both structures (including file->cred) are RCU freed
-		 * which means they can be accessed within a RCU read section.
-		 */
+		struct socket *sock;
+		struct file *file;
+
 		sock = READ_ONCE(sk->sk_socket);
-		file = sock ? READ_ONCE(sock->file) : NULL;
-		if (file) {
-			const struct cred *cred = file->f_cred;
-			struct user_namespace *user_ns = inst->peer_user_ns;
-			__be32 uid = htonl(from_kuid_munged(user_ns, cred->fsuid));
-			__be32 gid = htonl(from_kgid_munged(user_ns, cred->fsgid));
-			if (nla_put_be32(inst->skb, NFULA_UID, uid) ||
-			    nla_put_be32(inst->skb, NFULA_GID, gid))
-				goto nla_put_failure;
+		if (sock) {
+			file = get_file_active(&sock->file);
+			if (file) {
+				const struct cred *cred = file->f_cred;
+				struct user_namespace *user_ns = inst->peer_user_ns;
+				__be32 uid = htonl(from_kuid_munged(user_ns, cred->fsuid));
+				__be32 gid = htonl(from_kgid_munged(user_ns, cred->fsgid));
+
+				fput(file);
+				if (nla_put_be32(inst->skb, NFULA_UID, uid) ||
+				    nla_put_be32(inst->skb, NFULA_GID, gid))
+					goto nla_put_failure;
+			}
 		}
 	}
 
-- 
2.47.3

