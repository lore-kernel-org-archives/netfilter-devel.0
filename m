Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628495;
	b=PVGHqjiB5m0TgVgYmlO4UD8ENUp0mSw44G+h92OTu/2V4ON6uvoB/S1utjgwNa5eMe7S
	 N0dV2pczGNWM+ODmV3QhPbwwCKeTuZ3TfyUj0/eXIHDh7nt2m+dR5p88dYRbOrKY+XaCL
	 sU4QXPZe+U859wOpFdnJWj6YTeGfeMaDi0/h/GKZfcrh36qzz3YCIapWX8QWKWIhQ4QXt
	 vSKHCObsi+iYlW982oLJdTnICBmE1ouUnRaM0acV+DHof+jIeqko1mN8W5+0kjawcGJ2L
	 Blzi69HiQ4b3kMcQb0MLQpRE7Ax5zwCRJtZUYT4mHzGdtNPFtLq19fyjYAridD8mgQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NNNAm08cP271N9LGBeQtlWF1JZeboJ/spw7PqlsPQ14=;
	b=HseWjaDJSciv0d9ngcYqz3J+f0KBEbrpYextMvgE8q8L/ipNRnBmwYr5njMGhoDNOjXY
	 IcOGnUPUXi5qvHpwVCH0N3PyD6YMYHN2MVakMAKorNkekktiEYG5qErYcARb7quUa4uWZ
	 5SOIzKK6gshM3LqRXboKmgMP+Wmav9Z4PynBDeNEjMSs4vxAYilHh0fz1O7yTqIyzOEMB
	 pGcgOcjB/fl1JmsvmT7VieThRsdKsITOiph/EZiOj3koPJZJvBXGbI93FnVhoK9cUwenr
	 x2DCB6j0cqROILidmw9DKG+UaYG26Ugto4if1Cn/VVIdIICBjWmH0E+yUv4W4cpxDmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kyq/iyug";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF4A606A6B2
	for <netfilter-devel@vger.kernel.org>; Fri, 18 Dec 2026 21:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAF4A606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kyq/iyug
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1178886f8f.2
        for <netfilter-devel@vger.kernel.org>; Fri, 18 Dec 2026 13:14:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797628493; x=1798233293; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NNNAm08cP271N9LGBeQtlWF1JZeboJ/spw7PqlsPQ14=;
        b=kyq/iyugwRsQalJxKggiq7B44XIZZw/w9jTdn0icjIg8qvXLqFFRaAwspyPP9GJJUN
         X4pj1h73LAoNPGmyV1Ikt6qrnlN2SA6eiaSjuusU5nKe0P8EanN9nxDxkS72URqeB1Ug
         +IfJ9jknvOdB7nmGjRQapM1zdtQ77cM3IevCQco37VjScD+C0xhnFGPF31dZah2P0BRo
         NKNtZpi87X3bsPi0LRS9WwaKrry0Av0TSrBzRKLy2D8JlWPfzirzjjSYKxWnFIK1QtT6
         KPcqx5eAUSO6izkc/Y2xaUaHKZSfaitnuNmB8mTMt48rMprBwVvbInJjTUxK9bShpku5
         nFzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797628493; x=1798233293;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NNNAm08cP271N9LGBeQtlWF1JZeboJ/spw7PqlsPQ14=;
        b=m2JtlORO7A8s57oE4hbAUwis6T2WIjIuC6hvJB+stI1jVrozmyNGJkqVfmfbxcM0gP
         FuWECKzfjU2dR6H1Q5ZI6+CbPEbUnuvHdaEAveBPuYBn7cRHyDLhofqTOxWJQ2Hv5bI2
         g9dVSWk98SHI/8TNEwki385CPtRyhe/uaS3VCB24yWFFKr3hPYB+9jmd4hXC67OGH4lk
         5qe4NDafufbjhjoKTblQNkIgOtAdp5IZFpf01jdrD7bm82tg6GEoERRwb6+xDjxBuEMo
         YMYY92nC8yAnp8Hg3OWfqUID6jiCi2K/tG6ZDzlZ7kCOxIixMTMnN2871FFY8a3S+0p2
         er9A==
X-Forwarded-Encrypted: i=1; AL+hErGHheAs71Z2K4KjLeUq6JsEIr1k2H0boyuFaY45lHf7UWipdrBy4yDya446SUTACXynNmwTwRkdFO7SIBtkVZk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlcdodf7/eemiqdRG0vNqSc+1BofB4xkN57tOVzda+TNu7s9YG
	+/ZcaCsLR5J5BVgptdlTfmObvGQSX0bMNj++QCH/x9pKs86G6O6Kixw=
X-Gm-Gg: AZFdTZef60r9nUChECuQdg/6DklT8Y5DniDyB4td2Rs52632iSQVEfzY6je4uoDLWf9
	SK6Rcykj6gisIh7esPWy4/m678z6ngLeSExNYLNpYTMPs8XekTYkPVlwaiHhqu9zfH0OkVd9u8Z
	fleolgZd6d9jfbA5Vx9ZELrKMJWlhJCbd5zTG1psfd4AFYjh44ijep5b5u2NmkqE9aokA0Xceum
	VPKK2vfO89AGlyhsA7x4l4AcS+Sqy43rHWasb6liDZbbwfQVKqGj4s9r9kybGEYvpAoDdSBvdTy
	s0JRVjfEkR7MyQJl8/79E9ippJSkklpWRnW7NJjn8MeFmsTbzpWANspSXGUFGm/8RsDNyMN0104
	4ZjoyW86GU3cVpegnaVSzjKWTVvNqhaQRuoQa780+NM+8YUVIgZ3XP6qBEoIAuvdvDZrBqzYyvW
	DE3wT7PhYuzdF1UFsttckX5Qy3xds+Q6A3cx5Jlm5W6V42t0PxnlEpENjoXzJHNTpyt5TPUcXw6
	dbvPPEOoOEoSIbK5mlW0DvzWjm2Uzqpb/gBZG2ziVhqHHDZpCM4IT8E21ukf/4kgR4Coljd9ott
	9tEI3MB3NLFZJrBwjD9YtXfoVkQMve+4dgPT
X-Received: by 2002:a05:6000:230a:b0:4dd:4e9b:95fb with SMTP id ffacd0b85a97d-4ec1edcc4c1mr11589000f8f.53.1797628493044;
        Fri, 18 Dec 2026 13:14:53 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm13550916f8f.55.2026.12.18.13.14.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:14:52 -0800 (PST)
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
Subject: [PATCH v3 nf 5/5] netfilter: nf_log_syslog: pin file with get_file_active before reading f_cred
Date: Fri, 18 Dec 2026 21:14:41 +0000
Message-ID: <20261218211441.2833814-6-tristmd@gmail.com>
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

nf_log_dump_sk_uid_gid() reads sk->sk_socket->file->f_cred without
holding a reference to the file. Since the file slab uses
SLAB_TYPESAFE_BY_RCU, a concurrent close() may free and recycle the
file object, causing stale credential data to be read through f_cred.

Pin the file with get_file_active() before accessing its credentials
and release with fput() afterwards.

Found by manual code inspection; not triggered at runtime.

Fixes: 5663ac3e54816 ("netfilter: nf_log_syslog: no longer acquire sk_callback_lock in nf_log_dump_sk_uid_gid()")
Cc: stable@vger.kernel.org
Acked-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 net/netfilter/nf_log_syslog.c | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/net/netfilter/nf_log_syslog.c b/net/netfilter/nf_log_syslog.c
index c3fd398ffcd77..dd15409100eba 100644
--- a/net/netfilter/nf_log_syslog.c
+++ b/net/netfilter/nf_log_syslog.c
@@ -6,6 +6,7 @@
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
 #include <linux/kernel.h>
+#include <linux/fs.h>
 #include <linux/module.h>
 #include <linux/spinlock.h>
 #include <linux/skbuff.h>
@@ -168,25 +169,24 @@ static struct nf_logger nf_arp_logger __read_mostly = {
 static void nf_log_dump_sk_uid_gid(struct net *net, struct nf_log_buf *m,
 				   struct sock *sk)
 {
-	const struct socket *sock;
-	const struct file *file;
+	struct socket *sock;
+	struct file *file;
 
 	if (!sk || !sk_fullsock(sk) || !net_eq(net, sock_net(sk)))
 		return;
 
-	/* The sk pointer remains valid as long as the skb is. The sk_socket and
-	 * file pointer may become NULL if the socket is closed. Both structures
-	 * (including file->cred) are RCU freed which means they can be accessed
-	 * within a RCU read section.
-	 */
 	sock = READ_ONCE(sk->sk_socket);
-	file = sock ? READ_ONCE(sock->file) : NULL;
-	if (file) {
-		const struct cred *cred = file->f_cred;
-
-		nf_log_buf_add(m, "UID=%u GID=%u ",
-			       from_kuid_munged(&init_user_ns, cred->fsuid),
-			       from_kgid_munged(&init_user_ns, cred->fsgid));
+	if (sock) {
+		file = get_file_active(&sock->file);
+		if (file) {
+			uid_t uid = from_kuid_munged(&init_user_ns,
+						    file->f_cred->fsuid);
+			gid_t gid = from_kgid_munged(&init_user_ns,
+						    file->f_cred->fsgid);
+
+			fput(file);
+			nf_log_buf_add(m, "UID=%u GID=%u ", uid, gid);
+		}
 	}
 }
 
-- 
2.47.3

