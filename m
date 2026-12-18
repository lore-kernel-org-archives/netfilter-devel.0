Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628493;
	b=5AKFKYEPGr+wBrLHXSeyKMPr5RxHxNjT3V3RsA3dwhN3fLLfBLAcIB5rkgbGxb6VfupU
	 Jr66xK0+UkhPKocx6pFwpJW+7Z7bYrK9a/uQSIayDanXULjZlr3/OuLIhUzZDVj4rZL4v
	 g+lmtBZ+mQ3l2BoY1AqaM/6pOC7xs4mD8CQGWOmnZQ5IYNXqUpzJ31kg+GOKhQNgCrsYQ
	 88aufvKDs+pGv5T6azuDcesKygMplQQ8Y0yO3lqbNH7z2DJSGvldmNhNGFRQg873cbWtC
	 XK4e5zFLbD2FfM8fTTbPOqbf7pZEPDQsm0pAcmz4W1zOeYXS3KAcuC1au5G2fZeq8ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VCOCGzfAGGHfJLTPAYBx/PiBzD9Vc7devKo6iSoUpPk=;
	b=DHFOZRvRxSPJ/AQC9Md3k9oMAHM595qzGMQAAkROjpTgCo86exeCvhXED+BrqqTW1b7N
	 yeWj8+83Jph4jD7WKQMzgZs7Io1cnTIJWJW+y8BEQcWCnqGT+ghqlPmzlvbDxOwSO2/YC
	 7/zMqzU+espzZQul47o/DBUfHVBHncV6JJQgYBEKUJsQziKHNGca46fukY2qd6gxmljRR
	 h5tmT2zFnpohlgJHC7xs6AEY7IEHYyn2gh1olV/JXCFFQSPRZoiO6kXqsweKaxRHO7i1Z
	 4J1W8nP/AibEXk0Z3PpoUR8/sJVowm03nIyLaKqWbhf8wVRnStURnGhHcgartCkJXAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SodIBtuw;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCC03606A337
	for <netfilter-devel@vger.kernel.org>; Fri, 18 Dec 2026 21:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCC03606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SodIBtuw
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1820475f8f.1
        for <netfilter-devel@vger.kernel.org>; Fri, 18 Dec 2026 13:14:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797628491; x=1798233291; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VCOCGzfAGGHfJLTPAYBx/PiBzD9Vc7devKo6iSoUpPk=;
        b=SodIBtuwMabeWiJrcD30Vp+22NIVdBmtowkVn2CGk5jDT3QBpLumTmuKRXG5yPMh+q
         V41o1h98XS5u/s/wsHkVpYTu9kE5MLDv1lhf3A5Gek0lJbmCyx5nQERgjes6q4ubFPCn
         NZet8nsGPUZXafz/4dRiVRLbK6dQNUrNKH0/zbkJB5lIxsyQR68nLBCm7jothVpCCNw8
         xHXAjkNp2F6nvZUy/f6l+nPTC+XXKihlx2tSepBaqhavOQkOB4yCgzC+PjjEiTMXLJMC
         0hSLb7rrTOlI9Hg0T4m9/q7FwmFkGMT9no+/eVoG+/bv4nxjKEvaDjXwlZV/OHrF6o8r
         EH4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797628491; x=1798233291;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VCOCGzfAGGHfJLTPAYBx/PiBzD9Vc7devKo6iSoUpPk=;
        b=bLOSBZ6A0Qq7dcEmcoNycC8rSx4OgFwGrOeJa3hdqkO72m0s0FU2e+zQ+CiKqs/8Sg
         RiZIUbBD3oqUYRBMjJOTRyAxkFulysmwqySZf/o2GVG061gAoCuqnV9dopHT0Qmm7lnP
         XHNpWcgGGY8tdxa9Gx1mXAHBukTaKATmoMgU/0BgsMksfMH7KOGtHwaaBE6w4VVf8EXZ
         S7I2+YSHPu0aQzdivLdUvqMHtBsDn+9SDtq95aHP7auxIUEuuyAoxIHd2TDMsUEaAbUv
         atNrX36uFBSgAvHhpGmkqMzhcvQ9JIExNGQlEXWT2l38GgBmzWDNxXs7sr1rtLajm51q
         E4ug==
X-Forwarded-Encrypted: i=1; AL+hErG0VoAiL+VBsuSVi64Aa3yrslrL1rea5M5suDnWaW31bGDx6sb+IbIuQpky6prMfugXiEARMzko3TY3Huo79SE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJq5RforyPYVMAWvl+ZzLS4YCKFIUWqNKliOaCiV/XAZs4fe0W
	MgmNk5tCWtX/RahYbeDf1Gyfh8x8X2lbSAmkVk9TVNlMXO1chEhXXII=
X-Gm-Gg: AZFdTZcP31+B+nyYkJ2gOSg+jemfalNWbGDTrE5Jr81MOerdMD1AEzoU6qMH44r5kU7
	aUYAQu+r/1N87YYSM2Cji3xzgTDNpQbU5NASqFxFeHvJMIekFBp2xuIHuox1vhbA9Herd1nrGNr
	byHloxMOIAwbVbtM8PrAxD84onuvX3ytYAs01M8syUIdd5qD7rlLv/O3Rz22zMwHcG4wLNPmGhy
	phWLwKMn0xtg9k973cNSxT69s/IChakG5ZRtHwTSwpKLNKx6UeKcfGq5aLBh+l0T3imlxjFoU7R
	PsFz8rej0StY8WnNA5wMvA9q/piyxy2AofOZU13KwjbQQVqG0xskHk9IDbnz6QBVxJcjdJix3hL
	Fl9N309Ly1zUSCiWf78XMwQldz4fz5J8uSXcpZdvRHcizydTdBp+phd1is6rW8npoqVGgpGcVOo
	Jk4jiLtrnA4IYgqP1gzCZoJjNZEPI/0LL4rVW2nv/SDOr30cgFVn4Uk9CHjxq2C0Oca6EkUuJHy
	XnP/ls2VsNK0429avmyU0BpElzOJzECp0QnZ06K+6C+PQ/Mbmxm0BkG9Xar50f2r+x+FZlqC2tQ
	nRT0cFruj+847SK69r79txQlg4WAA/bP1O+W
X-Received: by 2002:a5d:5d0a:0:b0:4ec:c9bb:3842 with SMTP id ffacd0b85a97d-4ed71b4aa41mr5830124f8f.48.1797628491485;
        Fri, 18 Dec 2026 13:14:51 -0800 (PST)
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
Subject: [PATCH v3 nf 2/5] netfilter: nft_meta: pin file with get_file_active before reading f_cred
Date: Fri, 18 Dec 2026 21:14:38 +0000
Message-ID: <20261218211441.2833814-3-tristmd@gmail.com>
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

nft_meta_get_eval_skugid() reads sk->sk_socket->file->f_cred without
holding a reference to the file. Since the file slab uses
SLAB_TYPESAFE_BY_RCU, a concurrent close() may free and recycle the
file object, causing stale credential data to be read through f_cred.

Pin the file with get_file_active() before accessing its credentials
and release with fput() afterwards.

Found by manual code inspection; not triggered at runtime.

Fixes: afc2125de7414 ("netfilter: nft_meta: no longer acquire sk_callback_lock in nft_meta_get_eval_skugid()")
Cc: stable@vger.kernel.org
Acked-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 net/netfilter/nft_meta.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/net/netfilter/nft_meta.c b/net/netfilter/nft_meta.c
index 01cfbaa365250..abf0bbce9bfda 100644
--- a/net/netfilter/nft_meta.c
+++ b/net/netfilter/nft_meta.c
@@ -17,6 +17,7 @@
 #include <linux/random.h>
 #include <linux/smp.h>
 #include <linux/static_key.h>
+#include <linux/fs.h>
 #include <net/dst.h>
 #include <net/ip.h>
 #include <net/sock.h>
@@ -135,19 +136,17 @@ nft_meta_get_eval_skugid(enum nft_meta_keys key,
 			 const struct nft_pktinfo *pkt)
 {
 	const struct sock *sk = skb_to_full_sk(pkt->skb);
-	const struct socket *sock;
-	const struct file *file;
+	struct socket *sock;
+	struct file *file;
 
 	if (!sk || !sk_fullsock(sk) || !net_eq(nft_net(pkt), sock_net(sk)))
 		return false;
 
-	/* The sk pointer remains valid as long as the skb is. The sk_socket and
-	 * file pointer may become NULL if the socket is closed. Both structures
-	 * (including file->cred) are RCU freed which means they can be accessed
-	 * within a RCU read section.
-	 */
 	sock = READ_ONCE(sk->sk_socket);
-	file = sock ? READ_ONCE(sock->file) : NULL;
+	if (!sock)
+		return false;
+
+	file = get_file_active(&sock->file);
 	if (!file)
 		return false;
 
@@ -164,6 +163,7 @@ nft_meta_get_eval_skugid(enum nft_meta_keys key,
 		break;
 	}
 
+	fput(file);
 	return true;
 }
 
-- 
2.47.3

