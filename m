Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796969257;
	b=AUy4P1Vt8JWgtEYg+VplFMghGDR4FH0QRAb1ppHGkRj6PGzOQxelcQKrM+Ub/6KlldY1
	 VPh5WCymbbyS7rkI1wIWqrJX69SM4ZkIbOtdZH5EsNzvg3RPYvYAr0MTjaSGpIgVy+DGo
	 WNMjaKdvjNWsdETet1CTuiVj+AjSENcxtCt8BqmbijIztEIYvU+jwt8MD8jD0L03/pfhh
	 V1CdnTwTycGRJTTrLBC81XRJk6Zn315pF09hbVl1byKKdj/sYHf/UF7TugiQoLtTJ5KLb
	 +Of3vycDouummDNFBVNg9A3z+RGqV7wauWjmD9qdeyTfLihNRNWr2c6ztBmJ1sOjpQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969257;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=C7mrrxAtcJWvxYj+7bS4uirT/2dMR+d9nMheOj4diXU=;
	b=FYFc/oTGfEMGnuEf57YzuDHZL/nP/4yZ5x/7I5vOtaQ6gD3X8EXZiD6oKYh6MCO7qovJ
	 YkmZLlemt22VejtZapwFgSnXuMGN+9NjXJqWGmNKjz5nmYgsZdDwcgkpkFaT1aurSJcfn
	 VZLSY61hQtlcP0DmiHtIgeEx11bMB5oGy3vL/aGr+IHqJMz88sjLjqTNtPei3rKQPH7uQ
	 Y08mgHXe8+W8iCm1iT+nm81mNt0rWAtM1E8gt4ZnUthnW36d8qhBzPwX1haRZ9Tt/K1CI
	 ByE4sJTzz//1hz/4oJTZHuFkNYGVOqidkaJYaftxYQSppxP27sOcj7TjEP/WN3nro+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="N3/wkWX4";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29169606A695;
	Fri, 11 Dec 2026 06:07:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N3/wkWX4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796969256;
	b=KBpIEvBeane5KYP68krP7/vPRLkQzVZC3vN2X29ckFRL0q9tTm0tSZt6tTiQdMq4l9ht
	 PT/KAFc4WxBKz3OVj/bFpECp/0HBqlamrv/bHfg7E7NcO90JNk+SZwmkVfgHZjIIxpvcl
	 TxTDbZ0+vsGZOltjwYoDeGRXKiqYy+zdz84U12M0XZn4+f9qfGe81oJvvssLzMQ7xvlXA
	 /OKkRQgQSxWQHUfATU/oxObOqbPP5pVhIhLQcJXSXGT2ijgai5ISQ46Ht/Kd2fGjyjsXu
	 DcdmdwNnQfoK1JredQzlhSGkmJqaNEHujFmcqSzYn+RdSy8IPdTDXY6JlM4/FqcmOXw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796969256;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=C7mrrxAtcJWvxYj+7bS4uirT/2dMR+d9nMheOj4diXU=;
	b=aqOms6zf45OS9OlE4NIVjdz40NESkNTkD3AimB4Ha5rW1PHn0LcHpqlsmgGUzI8Z4yal
	 N1+3UtEranA5jExpC6ZAYp2nmMAfACkAycfrb1BYaDgViGgnNCwBmRTRihQmf7LUExKCj
	 pi17+u5rARCXNYlPccAaVJEbi5xNjyptrbFaDxvM4EmE4XrnUdj8BoNJ7qGaphTHKNb/1
	 RKfB6Q2iM6ENEIbFVHeX+ygV46o/M90XaF8aU5SfMM5qPEpMIkHTrF0rFGOLtyQX8c+Iz
	 ePcy8UvpiJZlkfOTTtNzptdmjgM0lbgSm5Q8VCaSor87uU/x9CBcRjsYp+Q/GADmt4A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EB7591F00A15;
	Fri, 11 Dec 2026 06:07:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796969256;
	bh=C7mrrxAtcJWvxYj+7bS4uirT/2dMR+d9nMheOj4diXU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=N3/wkWX4rc+2AdKYfvNAwCa592LZ39I7RAjCwnTJ9VsjoUDsmuJ2jTIdFvEqoIDBV
	 V61YL9S6OLDvBi9ZB7S5ER67qL9SpUQrxnmS13G26AEFYHZ6a/psgNl8EO3exqAIRT
	 aN0CU7PbNZUqtIA3LzwzzUJ7eqqted7nUe+h4SarbVo4WmfxLUdjL6u0LN8TlGQo1e
	 EJBsRS+/Q/cH+Y/rzhL3f+mgtcZgVvS6z9BVeIl8u1lpAhYkyDt3o8cFKlzeTnQRea
	 W7PccbPIDn6Z+V/85whWHRRswuNibCLCTsgCJx+m4viiemCP+A+zSASF+7iaHWfZe0
	 ZATybIFRGymvA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6FE3B52546;
	Fri, 11 Dec 2026 06:07:35 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Fri, 11 Dec 2026 05:46:07 +0000
Subject: [PATCH 6.12.y 4/5] netfilter: nf_nat: unregister and release hooks
 on error
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-net-612-v1-4-e8e468317c58@certik.com>
References: <20261211-net-612-v1-0-e8e468317c58@certik.com>
In-Reply-To: <20261211-net-612-v1-0-e8e468317c58@certik.com>
To: stable@vger.kernel.org
Cc: Alice Mikityanska <alice@isovalent.com>, 
 Andrea Mayer <andrea.mayer@uniroma2.it>, 
 Nikolay Aleksandrov <razor@blackwall.org>, Roopa Prabhu <roopa@nvidia.com>, 
 Pablo Neira Ayuso <pablo@netfilter.org>, 
 Jozsef Kadlecsik <kadlec@netfilter.org>, Eric Dumazet <edumazet@google.com>, 
 Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org, 
 bridge@lists.linux.dev, netfilter-devel@vger.kernel.org, 
 coreteam@netfilter.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796967964; l=2771;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=0jIiVKPAdgwez9IwI4y7GqXDeZyC01uSbnrmIQa3SNA=;
 b=tYu/EHa9k3C3JzFWDNAJZrvBihMJEQLURBMc4V+ooj2IZhLiykwAePE3O7L5PY4ifdxkVrMgU
 jblu+7yHO6qDMlB93fIYzTAsTBZR4JV3dxfZ+AS9nGDJG5QQkKe+l4V
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Pablo Neira Ayuso <pablo@netfilter.org>

commit cbdd39ce42530a193c56beb206a3356cb6d01016 upstream.

If nf_hook_entries_insert_raw() fails, the NAT hooks get never released,
resulting in a memleak.

Postpone setting nat_proto_net->nat_hook_ops when the hooks are
registered to simplify the error path to decide whether the nat hooks
need unwinding.

Fixes: 1cd472bf036c ("netfilter: nf_nat: add nat hook register functions to nf_nat")
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Clean cherry-pick.

Tested on v6.12.121: x86_64 W=1 build, base vs patched, no new
warnings; under QEMU/KVM the nftables NAT checks (IPv4, IPv6, inet,
masquerade, redirect, port rewrite, stateless NAT) pass on both
kernels. The hook registration failure path was not exercised.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

 net/netfilter/nf_nat_core.c | 46 +++++++++++++++++++++++++++++----------------
 1 file changed, 30 insertions(+), 16 deletions(-)

diff --git a/net/netfilter/nf_nat_core.c b/net/netfilter/nf_nat_core.c
index 109c12fdc57d..93d2cc79e11b 100644
--- a/net/netfilter/nf_nat_core.c
+++ b/net/netfilter/nf_nat_core.c
@@ -1245,31 +1245,45 @@ int nf_nat_register_fn(struct net *net, u8 pf, const struct nf_hook_ops *ops,
 		}
 
 		ret = nf_register_net_hooks(net, nat_ops, ops_count);
-		if (ret < 0) {
-			mutex_unlock(&nf_nat_proto_mutex);
-			for (i = 0; i < ops_count; i++) {
-				priv = nat_ops[i].priv;
-				kfree_rcu(priv, rcu_head);
-			}
-			kfree_rcu(nat_ops, rcu);
-			return ret;
-		}
-
-		nat_proto_net->nat_hook_ops = nat_ops;
+		if (ret < 0)
+			goto err_free_hooks;
+	} else {
+		nat_ops = nat_proto_net->nat_hook_ops;
 	}
 
-	nat_ops = nat_proto_net->nat_hook_ops;
 	priv = nat_ops[hooknum].priv;
 	if (WARN_ON_ONCE(!priv)) {
-		mutex_unlock(&nf_nat_proto_mutex);
-		return -EOPNOTSUPP;
+		ret = -EOPNOTSUPP;
+		goto err_unregister_hooks;
 	}
 
 	ret = nf_hook_entries_insert_raw(&priv->entries, ops);
-	if (ret == 0)
-		nat_proto_net->users++;
+	if (ret)
+		goto err_unregister_hooks;
+
+	if (!nat_proto_net->nat_hook_ops)
+		nat_proto_net->nat_hook_ops = nat_ops;
+
+	nat_proto_net->users++;
 
 	mutex_unlock(&nf_nat_proto_mutex);
+
+	return 0;
+
+err_unregister_hooks:
+	if (nat_proto_net->nat_hook_ops) {
+		mutex_unlock(&nf_nat_proto_mutex);
+		return ret;
+	}
+	nf_unregister_net_hooks(net, nat_ops, ops_count);
+err_free_hooks:
+	mutex_unlock(&nf_nat_proto_mutex);
+	for (i = 0; i < ops_count; i++) {
+		priv = nat_ops[i].priv;
+		kfree_rcu(priv, rcu_head);
+	}
+	kfree_rcu(nat_ops, rcu);
+
 	return ret;
 }
 

-- 
2.43.0


