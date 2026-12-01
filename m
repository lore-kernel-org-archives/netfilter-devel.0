Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122761;
	b=K4PVgpEeDg4s8jvsXo3vy6BPmpEPt2lgQE6jPNPwso9dSIf+DsaJyrq2pNCSsFIm0D09
	 07qUDXlOoDhmlwQ2ufBPSW3iHRRy5qi9jZiERNPlvLpY+FYxaQMo1K3LBjl6I4Hh4WZQW
	 gXTjyFwTcaOY6hFBTMsaie15Xdlgg7QusGsu4To5iqAt2v+bVMoxKUrOc4D1EujhjtHfu
	 acREZup0Mb6n0zIUcOLNZJ6p3jMC/1MMVcKNCG9084PnViohiysbakoxMF06IP8LFtemF
	 3cHXefyoTXNtfHN/N9fFNV72gLONHFZSc1GCcNrGyteG9Q40LHtuONcZWX3iwKMePHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122761;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=xOKJJIUpmsiUErzFJAxEz/RGMFVcTwEljTY8kVfT5zI=;
	b=kZdF2+1YspKuuMLhiYdZXgMwCaqmzwpM2W3Chixf31u8kb1UajDgORVUfw2Eqq+NKu/Z
	 DR/7RfgvZH9oNa/giqf2LkbFDk5KFHHneMwrhwfYrT3YOukXd76sNIkZYYmt0nAR/JXw4
	 eaOO0IYUEp4/XEWGiO4+ne9Y4SMqSLe0bDxNfAUXS68j5ORPwE8PJ8sjC1Q6Lk2YrtneA
	 BJ7v7zirTCFPszu1mvCHKm0Ah5+/YipAbfXpfAuH705O+XU8EtO+dFeSeVFS+efdFIgpC
	 Gz12gU3vP6sJl7IHJHieFu8ExK2wLPH8LDhAaeGd50WAUrVJ2saaWYGcPr01IGJEuZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=laK+ER27;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6043F606A32E
	for <netfilter-devel@vger.kernel.org>; Tue,  1 Dec 2026 10:59:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6043F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=laK+ER27
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796122759;
	bh=xOKJJIUpmsiUErzFJAxEz/RGMFVcTwEljTY8kVfT5zI=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=laK+ER27e/x7wtSUWTsLXL+mytWbJNFi3Dnxh1iG3vjLclLYH7IiN30rLvbhMfdY3
	 GE53xUGe18mrV5/GU9g2uAjuqkgNiXkx7pdakNPoTsO4qbse/tnY9axl+zYWwqyshz
	 4kDIUqAN8urz2+QRXpVfcvIbmuDjGB4qr0a/+ZqCKkDzNBRz4ApPNexHDf/CpuZWsJ
	 oOFpbMozdoSBZx5M/SkKi0lvmgjfMQTNtDwMqFSbdu2Oa4+FZhei5ifO1Tb79kTAFx
	 hozN5+w+xaBka9+7eN0bZrZuSZ9O4jiPtJ45UDMRMqMDyWAySPW/5/W7nxDO7hz8UD
	 bADDIxu6iuYYw==
Received: from localhost.localdomain (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with ESMTPSA id 9E9C16007B
	for <netfilter-devel@vger.kernel.org>; Tue,  1 Dec 2026 11:59:19 +0100 (CET)
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: netfilter-devel@vger.kernel.org
Subject: [PATCH nf,v5 3/5] netfilter: nf_tables: flush destroy work from flowtable netdev event handler
Date: Tue,  1 Dec 2026 11:59:10 +0100
Message-ID: <20261201105912.1111000-3-pablo@netfilter.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201105912.1111000-1-pablo@netfilter.org>
References: <20261201105912.1111000-1-pablo@netfilter.org>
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

Fixes: 13210fc63f35 ("netfilter: nf_tables: imbalance in flowtable binding")
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
---
v5: no changes

 net/netfilter/nf_tables_api.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/netfilter/nf_tables_api.c b/net/netfilter/nf_tables_api.c
index 70ac5bbe7877..4f48a11aeb9f 100644
--- a/net/netfilter/nf_tables_api.c
+++ b/net/netfilter/nf_tables_api.c
@@ -9933,6 +9933,8 @@ static int nf_tables_flowtable_event(struct notifier_block *this,
 	nft_net = nft_pernet(net);
 	mutex_lock(&nft_net->commit_mutex);
 
+	nf_tables_trans_destroy_flush_work(net);
+
 	if (event == NETDEV_CHANGENAME) {
 		if (__nf_tables_flowtable_event(NETDEV_REGISTER, dev, true)) {
 			ret = NOTIFY_BAD;
-- 
2.47.3

