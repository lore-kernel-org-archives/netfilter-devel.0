Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834614;
	b=WVPcSfCpEEG6cy4VbnVD1wrMmBWvFDIf1XnYJ45FXGLhFSQlmLUtR0E5bOnYqmQ3sjaH
	 ycjpSQCVAnj/RcJzNVzXvJA5vbntwQDiKUNVvSnHRi2d0f+NKPnM6NHb2HLPLHY4P6P3y
	 +sYkPiWT1PTNgGXs0D4tf/S75Ac4wcNMAKRYwBYU2uZf1gUyryzHazal9F+juQY5OJAUp
	 Xj7SS9XBRh/UPNmzl65sOaLeYAP9c8C53nzVDAoG9r/9qrUfRetzEL6Q5MasoiK1wF5/B
	 vzAGR58vFKYMhdrhJeFiFzUPU/BhuQG5o6kExHnxeKTeg0QjY6ukqEiV7aZgjGMKsLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=I6kb1Y4O8ofl5RarqKy59DAIipUl7w7yL5jSQButTPw=;
	b=T7CNdp2uFgEEtiRp7o6k0wT//BMHQWuEnuz79BoFTDFkcpfAjTrpBwKEeIOoDxOa6t24
	 yoHHKkk7JxKQSYmOQWIzxttYsOpA03b1PPCAoCngazXzw6JrvaAZaPKf5ncYG7mtbJAm+
	 J/avLO2AhDqw0js0JSlFjxqxkpqw9JGUnWbxTJvfr+Iv0o3Gm1vwcbznaXLbSEWVOsBQd
	 cAz7YxvlmaQARg0MHTmvqa/Lp4YzJouffbIYNZKzVrDi2JprEtcKWn8Q6FzVfZmMBuHgm
	 5uLVFZ8xxXi64Op5WWooc2PWpg5H214CwZnvfpv8FTt/Zxz5QTyNb2wk4+KmKeEWCuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XYKFtw5E;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F049C60A263C
	for <netfilter-devel@vger.kernel.org>; Wed,  9 Dec 2026 16:43:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F049C60A263C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XYKFtw5E
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3866a784546so1619912eec.0
        for <netfilter-devel@vger.kernel.org>; Wed, 09 Dec 2026 08:43:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796834612; x=1797439412; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=I6kb1Y4O8ofl5RarqKy59DAIipUl7w7yL5jSQButTPw=;
        b=XYKFtw5E4/C1aE0ufi5Ipoj7sbP6oSb5lZAggAJN2V+TFbQXyVEE49iLJ0rH17bDUB
         JAhavVNTR29u7qLN98YCBwcI8cXWyHaTuY+IW6OOCTPeTajTUsiCwNFuVyeyt4PgthwU
         xYMtfCYIbTCHSDCm1FEd5PiNsYA0+iVnzmP39BA3r6tn2kmvmH9CQMzbPxEEOyotNJPi
         O2VZ7IVuBnjLqMBN5aHyIIiqaIJ7wxUeoAOU4QEwRJRiBhKbXzYQSuX/zpVL72mFLP2+
         dYDlX2H1sHVksVlSC2ECyscCPs1GOvYDQ1ZbRQ7Fez3Bsd7MNpoWqYaDH8qTURXzyMDd
         CSeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834612; x=1797439412;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I6kb1Y4O8ofl5RarqKy59DAIipUl7w7yL5jSQButTPw=;
        b=cBOjxPgB+5PdFNEInBFfEOsRZ8V77sDdnXC+p48SYvyUUTyL6gLXgE4OmeHU/hRLI6
         3+QA1/VbtI1vABASkznhZDlYv2wAL+BeWlK4ulkQQog63+7sJ7qO/3fyyaiyCWmGKkPz
         uBvpOx/au571ZaAY3ZJdpC9KzK/GEFtttijHX0xMrKn77mX98Inj2H+U6nAgG8uEC7Or
         gzXZKw4NBlBfnyDSel+3r6hjDrcqXiFzue+/cD8xc6sKh8vxBTnSA30v8UByt6CQ0KcH
         4KzP3D5hXWsRabxoiqQx8WxgA03GTFl9KP+23agLatkgjQXDO0VRGbDFTRaO0Y5lutIr
         1GkQ==
X-Gm-Message-State: AB4q+uEXMH3tDNKYpK5gN1RvxfaY0e/HPS12ZSZ4JwUqkJqoFEaXHIMB
	sJbg6rSxfI3FPm1rEVs6gA+oVBTxerpCfKvGUKt04QDo0wp9AMmU46EQGBFbWnbO
X-Gm-Gg: AZFdTZdikj0VXcY/yV1B/Bcy/8IhCTaVt4DisIHWbh83zXb/2xz1LNhuwiPjLBKoZEj
	F/Uvf9DQX9WAuwHhPVpwAKXm72aXFgDGIiYJP5r4P+LywAKbgnyWjDo7CT6a2lfFKQIg7TPyfgQ
	XXp4ebItE+JYMAMqGISHHKthTONUoPfnmc9biMewpcfBvenpzT6KKN/1HTrDE2Z/W9b9UP81wAV
	USYBfIZ/MLRESHiZX/w8mnUalieJC/T1kbDqNLz5zazXc0KLaw2u3gz6Uzi/UUKOzJjaaef52Vf
	hbNa+4Kd1FTChmIADzxekAQftPQWWOJFVl/f+BHMk+fdr0YyEYGspv/STAI7R7duRWkyMjsH0To
	0IKtPx1uKl+71N6Yg7Y6IonCiyReigFw6Z72yoYZtkB2byRpsMEJwdbGeLwF2tv1yelOjBqyqcQ
	O4hQb+a2jTIWftwXaQhmTtv077bo9Dlk6wrzl6wgjcL77uo+CMWc0MEzQw+14GyAS45D7XSk+MQ
	7tr/y3gURKJFZxI1g4aicUYyOnFo76fmTIJ9hHaBGqcB1j+bDEi4pxVpg8jLS+iCdDIvaDnUznY
	HzEgJgGWpGilrqC1NzkELYUpBoMGJjFvk/KqPrw2980FmC8i5ZwlCusNh6T1rYfqXfXosemCHlQ
	=
X-Received: by 2002:a05:7301:6188:10b0:389:9468:48c9 with SMTP id 5a478bee46e88-389bc129bd4mr2697977eec.0.1796834611730;
        Wed, 09 Dec 2026 08:43:31 -0800 (PST)
Received: from pragnesh-TP14s5AMD.. ([2405:201:1007:22d6:17a:66be:4af8:96ce])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef931a7sm10602240eec.15.2026.12.09.08.43.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:43:31 -0800 (PST)
From: pg.radadia@gmail.com
To: netfilter-devel@vger.kernel.org
Cc: coreteam@netfilter.org,
	pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	Pragnesh Radadiya <pg.radadia@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH nf] netfilter: xt_physdev: avoid module load deadlock under nft_compat
Date: Wed,  9 Dec 2026 22:13:03 +0530
Message-ID: <20261209164303.36486-1-pg.radadia@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Pragnesh Radadiya <pg.radadia@gmail.com>

physdev_mt_check() calls request_module("br_netfilter") from its
->checkentry() callback.  nft_compat runs that callback with the
nf_tables commit_mutex held, so this synchronous request waits for
modprobe while holding the mutex.

br_netfilter_init() registers a netdevice notifier, which takes
rtnl_lock().  A concurrent netdevice event, for example a device
rename, holds rtnl_lock() and calls nf_tables_netdev_event(), which
waits for the same commit_mutex.  The result is a three-way deadlock:

  iptables-nft: commit_mutex -> request_module -> wait for modprobe
  modprobe:     br_netfilter_init -> rtnl_lock -> wait for RTNL
  rename:       rtnl_lock -> nf_tables_netdev_event -> commit_mutex

Let nft_compat defer the module request.  struct xt_mtchk_param gains an
optional request_module_fn callback, set by nft_compat to a wrapper
around nft_request_module().  When it returns -EAGAIN, nfnetlink aborts
the batch with NFNL_ABORT_AUTOLOAD, which drops commit_mutex, runs
request_module() and replays the batch.  The rule therefore becomes
visible only after br_netfilter has been initialised.

The legacy ip_tables, ip6_tables and ebtables paths are unchanged:
they zero-initialise struct xt_mtchk_param, so request_module_fn is NULL
and the synchronous probe is kept.

Only -EAGAIN is propagated.  Other failures still let the rule be
inserted, matching the previous unchecked request_module() call; this
also covers CONFIG_MODULES=n, where nft_request_module() returns
-ENOENT and br_netfilter is built in.

Tested with a QEMU reproducer against 7.4.0-rc4 and netfilter/nf.git:
without the change three tasks deadlock, with it the batch replays and
commits once br_netfilter is live.  The legacy ip_tables path was also
tested.  CONFIG_MODULES=n was compile-tested only, and only the
NETDEV_CHANGENAME event was used to trigger the inversion.

AI assistance: the bug analysis, reproducer and patch draft were
produced with an AI coding assistant (DeepSeek V4.1 Flash Free via
OpenCode), starting from the Bugzilla report and the netfilter sources.
The submitter reviewed and tested the result.

Fixes: f102d66b335a ("netfilter: nf_tables: use dedicated mutex to guard transactions")
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=221013
Cc: stable@vger.kernel.org
Signed-off-by: Pragnesh Radadiya <pg.radadia@gmail.com>
---
 include/linux/netfilter/x_tables.h |  6 ++++++
 net/netfilter/nft_compat.c         |  6 ++++++
 net/netfilter/xt_physdev.c         | 24 +++++++++++++++++++++++-
 3 files changed, 35 insertions(+), 1 deletion(-)

diff --git a/include/linux/netfilter/x_tables.h b/include/linux/netfilter/x_tables.h
index 25062f4a0..63e3bc733 100644
--- a/include/linux/netfilter/x_tables.h
+++ b/include/linux/netfilter/x_tables.h
@@ -80,6 +80,11 @@ static inline u_int8_t xt_family(const struct xt_action_param *par)
  * @family:	actual NFPROTO_* through which the function is invoked
  *		(helpful when match->family == NFPROTO_UNSPEC)
  * @nft_compat:	running from the nft compat layer if true
+ * @request_module_fn:	optional non-blocking module request.  When set, the
+ *		checkentry callback must use it instead of request_module():
+ *		it queues the module request and returns -EAGAIN, so that
+ *		nf_tables can autoload the module after dropping the
+ *		commit_mutex and replay the batch.
  */
 struct xt_mtchk_param {
 	struct net *net;
@@ -90,6 +95,7 @@ struct xt_mtchk_param {
 	unsigned int hook_mask;
 	u_int8_t family;
 	bool nft_compat;
+	int (*request_module_fn)(struct net *net, const char *name);
 };
 
 /**
diff --git a/net/netfilter/nft_compat.c b/net/netfilter/nft_compat.c
index 88ddaf47f..4ea475fe3 100644
--- a/net/netfilter/nft_compat.c
+++ b/net/netfilter/nft_compat.c
@@ -481,6 +481,11 @@ static const struct nla_policy nft_match_policy[NFTA_MATCH_MAX + 1] = {
 };
 
 /* struct xt_mtchk_param and xt_tgchk_param look very similar */
+static int nft_compat_request_module(struct net *net, const char *name)
+{
+	return nft_request_module(net, "%s", name);
+}
+
 static void
 nft_match_set_mtchk_param(struct xt_mtchk_param *par, const struct nft_ctx *ctx,
 			  struct xt_match *match, void *info,
@@ -521,6 +526,7 @@ nft_match_set_mtchk_param(struct xt_mtchk_param *par, const struct nft_ctx *ctx,
 	}
 	par->family	= ctx->family;
 	par->nft_compat = true;
+	par->request_module_fn = nft_compat_request_module;
 }
 
 static void match_compat_from_user(struct xt_match *m, void *in, void *out)
diff --git a/net/netfilter/xt_physdev.c b/net/netfilter/xt_physdev.c
index a388881c6..cbec74c20 100644
--- a/net/netfilter/xt_physdev.c
+++ b/net/netfilter/xt_physdev.c
@@ -133,8 +133,30 @@ static int physdev_mt_check(const struct xt_mtchk_param *par)
 #undef X
 
 	if (!brnf_probed) {
+		/*
+		 * The nftables compat layer runs ->checkentry() with the
+		 * nf_tables commit_mutex held and hands us a non-blocking
+		 * module request helper.  Waiting for modprobe there
+		 * deadlocks: br_netfilter_init() takes rtnl_lock(), while a
+		 * concurrent netdevice event holds rtnl_lock() and waits for
+		 * the same commit_mutex.  Deferring the request lets
+		 * nf_tables load the module with the commit_mutex dropped
+		 * and replay the batch afterwards.
+		 */
+		if (par->request_module_fn) {
+			int err = par->request_module_fn(par->net, "br_netfilter");
+
+			/*
+			 * Only -EAGAIN asks for a replay.  Other failures
+			 * must not prevent the rule from being inserted,
+			 * same as the unchecked request_module() below.
+			 */
+			if (err == -EAGAIN)
+				return err;
+		} else {
+			request_module("br_netfilter");
+		}
 		brnf_probed = true;
-		request_module("br_netfilter");
 	}
 
 	return 0;
-- 
2.43.0

