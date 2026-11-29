Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795910870;
	b=XKdCLicQMX9upy64HCAqMhOCyQ/3xe9wbiJn5p8bwpLraMSVxr/iJSQGtS9gFrPIFY9B
	 0tCEohJO4bLoW5OWvHSKlIsdgRz7pXVaQZ/F3HRy6WVpydGFI9RvA+mQRZujmP9lVMwwH
	 yiuondgN++C88DXhuwx7SsnGLd+fl1rRLp3odwhi4L2jvg7QRWNpDR/DmQ7tgIEylaMJC
	 ojEjrsG1I4Pd5W5UfQ0i05xLvqxU3lOAbgTRljF5v9glUUMmW3rXGZrzFHOX0fJrejl0G
	 MSLcfyrdngJTqHS91/eTTmhtmY+Anhi9NBhHtYc7bW6O+rz3rWwZOgtf22K5WdZPXgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795910870;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=kBGiScU/saKNsDrDwB2nVX7HaK1FjhlxMtcUmwuAY0A=;
	b=4HjMPPkdcqpenITfCAoU8raLWFK1XRWn+y1IHAYBrurxqEdcPDYj0UgfnugVn3Vh/U+W
	 FEcsR5JNsfce2EfF5/CLEd7OQbckAPrs/MOA2xhqKl4b9EUFBdF1h3gwxjI8zZcnSepZe
	 q0PaoInBarAaS+St40Lm7zXTbfO1bL4cChiwDaMZDZO0xG5oRfU9AbL/o9kOIdAvY+IVF
	 UQCx8AM9IWquW5EwnlE82TLRPNX9xrv/KfPCl7rLygQDVPqz+hqI5cIyF3ngTTplZMR5U
	 YQJ7O1rTRJ0vuU0WU++0zeujtWQzLhT30a0xX/JjJVL+jEWbFTG/JClI17iUewlZzKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=jYfRnm0q;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C66F606A33F;
	Sun, 29 Nov 2026 00:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C66F606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=jYfRnm0q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1795910868;
	bh=kBGiScU/saKNsDrDwB2nVX7HaK1FjhlxMtcUmwuAY0A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=jYfRnm0qx+cVHjVuu9aeGvkpkxzTryfFeqmj84aIavqbC5pJQTObK4vbZmFquvWtr
	 CkKGPps4egYZm6hQkFX2rXH/aRdCrRwCKHSLdKwf6B9aKCZrDd0TEJ9fJk4A7VPDUl
	 FnsIsK9M32lMVYSFd9u1pgLsltbGdqA+dD4bWawnpbVxFvHaI4nt6fhxUwV8Emyi/H
	 sJjUzcSMqnr7JQMLvLecspXHbLeMwWZW6sD2FZuWN8UUOQ05LukjxKUdw5C7otCHbZ
	 1x59ZkzuzdlyGU79L2LI6PFZ/XLeFJ6r/Gz8YpHYH8d5Q98eZAVFpVdin3e9RmeoGp
	 lh34N/Cza+NqA==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 2503A601B8;
	Sun, 29 Nov 2026 01:07:48 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Cc: davem@davemloft.net,
	netdev@vger.kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	horms@kernel.org,
	fw@strlen.de,
	ja@ssi.bg
Subject: [PATCH net 13/14] netfilter: nf_tables: flush destroy work from flowtable netdev event handler
Date: Sun, 29 Nov 2026 01:07:23 +0100
Message-ID: <20261129000724.797425-14-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129000724.797425-1-pablo@netfilter.org>
References: <20261129000724.797425-1-pablo@netfilter.org>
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

Sashiko reports that the following race is possible while dismantling
the flowtable with hardware offload:

CPU0                                  CPU1 (kworker)
nf_tables_commit()
  list_del_rcu(&flowtable->list)
  nft_unregister_flowtable_net_hooks()
nf_tables_commit_release()
  schedule_work(&destroy_work)
  mutex_unlock(&commit_mutex)
                                      nf_tables_trans_destroy_work()
                                        synchronize_rcu()
                                        ...
unregister_netdevice()
  nf_tables_flowtable_event()
    /* flowtable not in
     * table->flowtables, ops->dev
     * stays on flowtable->hook_list
     */
  free_netdev(dev)
                                        nf_tables_flowtable_destroy()
                                          nft_flowtable_hooks_destroy()
                                            ...
                                            flowtable->data.type->setup(
                                              ..., ops->dev,
                                              FLOW_BLOCK_UNBIND)
                                              <-- use-after-free

A netdevice event could happen in between the commit and commit_release.
After commit, the flowtable has been removed from the table list,
therefore, it is not reachable by the flowtable netdevice handler so the
hook cannot be unregistered and a stale reference to the netdevice
remains in place, leading to possible UaF from the commit_release path
when accessing the netdevice.

Fix this by flushing the pending destroy work before handling netdevice
events.

Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
 net/netfilter/nf_tables_api.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/netfilter/nf_tables_api.c b/net/netfilter/nf_tables_api.c
index 0189375e4063..9ea8789f5664 100644
--- a/net/netfilter/nf_tables_api.c
+++ b/net/netfilter/nf_tables_api.c
@@ -9929,6 +9929,8 @@ static int nf_tables_flowtable_event(struct notifier_block *this,
 	nft_net = nft_pernet(net);
 	mutex_lock(&nft_net->commit_mutex);
 
+	nf_tables_trans_destroy_flush_work(net);
+
 	if (event == NETDEV_CHANGENAME) {
 		if (__nf_tables_flowtable_event(NETDEV_REGISTER, dev, true)) {
 			ret = NOTIFY_BAD;
-- 
2.47.3

