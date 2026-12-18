Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628493;
	b=ZG4VmRHaP8tPG1Zu6+szFgFNd7e76itk6DDXl63jo01RV1FRtxhwwK2iIl/OSq92oLux
	 PWkO+huLuf2c13D6tzK4jVyljvRhob0t3ePk6/+eXkQhElt+whuPK8CVFNdLy3Ci4f2Wm
	 Dl3u+JZqrwV42CQhaVEmwHOckzpG6rUzkohlAQslTwA6nwz3aRYn49TEc2v0kDu3oNqAk
	 8lUl64ulx5ygiSeQLnTkGFCpIt326GG5uz9URXfrUDSB0eSBdP0kKdzuiaUQgxgKoxzEw
	 0PlWJj5fdJJvWhTTD6Cq/SRaBUAl85DqNkZA5r63s4djtxd4EOVq8ttDY4VY74EJEag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xdDKLSO9dYdV/U9XN/3uemXkwiSsiggmJoYXVNqv6/o=;
	b=Ub2JRQRVBi9XgCuZwWv53HAp1b1f3yD8Szs4Ov/QJ3cQpz4lapomZucpLbVFLoW4dH2N
	 6UAqoxxcMwSGU5oM0I+pmlgn665YnwdfYGm8oBHldaHTx9NBzDzU6gOpiwBbTyRzzHGKe
	 xnqQsrhfSbLSB9gm8JS9DE5xufRvu9Dh50zkC4MYAx8e9f4rU071Vqvp1u5BdMykc6MBu
	 sxbSF+gMe16dbFheb2qAuoWUZoEhP7PZRFiGLWzxT81G9UAKXP/C3MD+jlqLAqqD+2LeE
	 YafhMzi0BeXk5lR1ZVz7RgPTOTuJqt5yz7nmHe//KzBS5+nwkbaWlpacaNLr1atzvCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GgRciX7S;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A38C3606A331
	for <netfilter-devel@vger.kernel.org>; Fri, 18 Dec 2026 21:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A38C3606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GgRciX7S
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd999df950so17716735e9.3
        for <netfilter-devel@vger.kernel.org>; Fri, 18 Dec 2026 13:14:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797628491; x=1798233291; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xdDKLSO9dYdV/U9XN/3uemXkwiSsiggmJoYXVNqv6/o=;
        b=GgRciX7S1PaZzKQngWW9LNd6xNX0UE0UQ+sREOjy+hKt1ixhcJYye9mGKhq0ql+Gzc
         NzMGJQWeEdb8SIosnlagZLc6teafap8y/FzVGSn91+rvQJY61pzwkN9aC+ef2VYDbTJC
         f39fr1Pe2NSfPHH+ETe1HJiLjxr9F7mAbP5uG/4Oj/mXSaovWg5OzezssKM+UFKvAfsc
         p39vLf3qA1VV3PjpMjLQozsty+vNqILKeNFePE/VJzviRasnB6wjwTULVNbp0SLkEYfI
         Fak0Ght/h4t4Yhbv/Ifz9FYu5FQoAlRa31I3QGQr0IyF204SAdXjZErlCzNhvdUpT56X
         vIyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797628491; x=1798233291;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xdDKLSO9dYdV/U9XN/3uemXkwiSsiggmJoYXVNqv6/o=;
        b=P37BbGCOGzCc5VaQvSARmMFFisYu6+Fdq968AIgMyrfnGJyFGZGbbbBa1JN5393IZW
         B5H+SznD4ZiI9WeCqMhmkbYMuAtWmEm0AocG4o1BadFeXyBp//JbcsUk+eKPq6VxvyCP
         OmIMLC4h5dxUjNi9VPAXJOLpgbqQMzcYhF4Nj478ixB4lEp97DK/rTYKaQUNb/WLBeBi
         S8STwQydR3CygPsKzPLaMG6weap/TqQnj50TboCPidZUQtknqR8ibdlffYRXjk5VH/BS
         DmLD5sh7G0QgGtQNJZ5Oh1pGD+ENMfp5k7s5+UNC2/qLXIJK72eKFG/egHpsH5T1xYQP
         GioQ==
X-Forwarded-Encrypted: i=1; AL+hErHmi29xot5vD/rJCdWfXw/JFi8gvbpxvyWi3//MsISmzyeRSiGhG0zhaTGXiCmRXasWgRiX0ynaCn7nJbK1GLQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzxC8ZixniPNRbzfb9CBCvuQBKugRy601ab6Dg8VAmqhm91oF1
	Z0b8PH18pYway4vlOHnLUy2PDV2LL/L3GxL2ejt2Hvh/22JYJ8U8ly4=
X-Gm-Gg: AZFdTZd0j2bnCimoE6yYolAXZkKQUNwolY8zLCrtB813q5t4lZpyaAdbroQIj4hCB2I
	KRGtSZfxIgGbWHrPITxCfEwWX8yA3rKfIQDziVBpnsWntAwXujQEbeBqBhA7uIzWlowW3ATnd/r
	GlPxwcx5EQvSQorQjboDLz3H60gebbjKn7owZrSDFxosC+NlOec+YlKWdatQYdEQLTaU6vhlv/9
	oBAMp+5eC7Veo3PnkAclNdpDPKajJ/1RdazakAmynQ88iMpmZFQPZvxIqSfv8C4XEgtqOjgKJG2
	Xc1jEILYp+59DPR9pgB2fObOV/aIsr+ANp3zvMsfQPunQk8w59hLAQqxLw+4lrPmvN6YSI1YDmU
	qvOMjSiFKc07CKLioRAcMwtFQeSVDJ0JOGhWIxkEYeyrc+1K+TGXXAtrQCo3W9suGdPPfQJOrDD
	Ak3obxRcXUUlfoR1M3u0l+ETfUhHZCoAiQO6j8FVU4Q3J0vjE401v/DiCG1QD4fAZhifBZa+nKM
	vNwognnWdGB4HSGrqnX6FINPuSeWN/uF54zpMoSFsMlf5THxlgL7FZAT/6NlGS2AmtB6pDtGq9g
	guxork6Y7OthxIf31Gr4papiqTITrUUH306a
X-Received: by 2002:a05:600c:4ece:b0:4bd:9b82:b9d4 with SMTP id 5b1f17b1804b1-4bd9e0b0349mr130500585e9.8.1797628491017;
        Fri, 18 Dec 2026 13:14:51 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm13550916f8f.55.2026.12.18.13.14.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:14:50 -0800 (PST)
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
Subject: [PATCH v3 nf 1/5] netfilter: xt_owner: pin file with get_file_active before reading f_cred
Date: Fri, 18 Dec 2026 21:14:37 +0000
Message-ID: <20261218211441.2833814-2-tristmd@gmail.com>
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

owner_mt() reads sk->sk_socket->file->f_cred without holding a
reference to the file. Since the file slab uses SLAB_TYPESAFE_BY_RCU,
a concurrent close() may free and recycle the file object, causing
stale credential data to be read through f_cred.

Pin the file with get_file_active() before accessing its credentials
and release with fput() afterwards.

Found by manual code inspection; not triggered at runtime.

Fixes: cdec942ac2006 ("netfilter: xt_owner: no longer acquire sk_callback_lock in mt_owner()")
Cc: stable@vger.kernel.org
Acked-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 net/netfilter/xt_owner.c | 27 ++++++++++++++++-----------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/net/netfilter/xt_owner.c b/net/netfilter/xt_owner.c
index 8f2e57b2a5868..75fcff0ce21aa 100644
--- a/net/netfilter/xt_owner.c
+++ b/net/netfilter/xt_owner.c
@@ -10,6 +10,7 @@
 #include <linux/module.h>
 #include <linux/skbuff.h>
 #include <linux/file.h>
+#include <linux/fs.h>
 #include <linux/cred.h>
 
 #include <net/sock.h>
@@ -65,8 +66,8 @@ owner_mt(const struct sk_buff *skb, struct xt_action_param *par)
 	const struct xt_owner_match_info *info = par->matchinfo;
 	struct sock *sk = skb_to_full_sk(skb);
 	struct net *net = xt_net(par);
-	const struct socket *sock;
-	const struct file *filp;
+	struct socket *sock;
+	struct file *filp;
 
 	if (!sk || !READ_ONCE(sk->sk_socket) || !net_eq(net, sock_net(sk)))
 		return (info->match ^ info->invert) == 0;
@@ -77,14 +78,13 @@ owner_mt(const struct sk_buff *skb, struct xt_action_param *par)
 		 */
 		return false;
 
-	/* The sk pointer remains valid as long as the skb is. The sk_socket and
-	 * file pointer may become NULL if the socket is closed. Both structures
-	 * (including file->cred) are RCU freed which means they can be accessed
-	 * within a RCU read section.
-	 */
 	sock = READ_ONCE(sk->sk_socket);
-	filp = sock ? READ_ONCE(sock->file) : NULL;
-	if (filp == NULL)
+	if (!sock)
+		return ((info->match ^ info->invert) &
+		       (XT_OWNER_UID | XT_OWNER_GID)) == 0;
+
+	filp = get_file_active(&sock->file);
+	if (!filp)
 		return ((info->match ^ info->invert) &
 		       (XT_OWNER_UID | XT_OWNER_GID)) == 0;
 
@@ -94,8 +94,10 @@ owner_mt(const struct sk_buff *skb, struct xt_action_param *par)
 
 		if ((uid_gte(filp->f_cred->fsuid, uid_min) &&
 		     uid_lte(filp->f_cred->fsuid, uid_max)) ^
-		    !(info->invert & XT_OWNER_UID))
+		    !(info->invert & XT_OWNER_UID)) {
+			fput(filp);
 			return false;
+		}
 	}
 
 	if (info->match & XT_OWNER_GID) {
@@ -120,10 +122,13 @@ owner_mt(const struct sk_buff *skb, struct xt_action_param *par)
 			}
 		}
 
-		if (match ^ !(info->invert & XT_OWNER_GID))
+		if (match ^ !(info->invert & XT_OWNER_GID)) {
+			fput(filp);
 			return false;
+		}
 	}
 
+	fput(filp);
 	return true;
 }
 
-- 
2.47.3

