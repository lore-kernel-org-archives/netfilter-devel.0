Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=4.193.249.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437053;
	b=JpsIXKFPYQrr38G5AoCeti8acSJce0o0Q30VPRmuW1IpQ7fg1NA/yxUm+Yt2HrwfFV6/
	 x6Kg2ZnDTuVNy7duC9JKh8mm/gFAaS+rcMzgAGGPo/5zrLUR0v4M9unkO8ThlErpgTH1z
	 GhQvzH0fH0S4pMw8GM/Oh3r+k+5EUmRQ8Z+R2CS3ErYwNDtGkNvpWKxA7Feh/BF1dODjB
	 w4WywMRlU2BUC2JAYEc/t01ERNXUyVGNG1HsBvzfqJ6ypESqtI7NKNecU6fI/5vlscGzy
	 wnq7Zzu1IeOGnPx0S8+TwnU8LyrSOb9DxigMZZPileVGozY2RUo68rIA+RokCF4RrYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437053;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=XYkGQzExPLO5B82Jn2D5U7eHuXBo2iMCXiFLSfUDVbY=;
	b=t5jVW+6gqJwStJpGIk/jOoCl/bIPXErRkODGXTmKEn6YHT9tga2OLiiz4yED9ojghNgQ
	 ENq67EBk6Uts06YJSofz8AgntCLryDOK3OEYiP3ivj+enP8Qcwg1eFzliUtdZzctv9CDd
	 Gs3PEZ1rHbzQE1xp9ORexd63sKhkRjpteNY/GX+DWyH+xIam7Up0OpEhyXKAjs/UP3ppo
	 kX4d6M8PI2BVBsXi2ZTDk5bFB5oMV5Idhzo6S6R3Ywmxry/abgeoHFoah9inpTxeVWIXq
	 olLP5jL1wR8zs6QdgUiLCMokTEt3Ab24ezcV3uNTviQc/wOvOUm4Hjnmh6jsgC38V+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b="bmp/BCKl";
	arc=none smtp.remote-ip=4.193.249.245
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [4.193.249.245])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E68C0606A31F
	for <netfilter-devel@vger.kernel.org>; Mon, 28 Dec 2026 05:50:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E68C0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=bmp/BCKl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=XYkGQ
	zExPLO5B82Jn2D5U7eHuXBo2iMCXiFLSfUDVbY=; b=bmp/BCKlKRv66yovAQcjT
	bJi90tdXsF0bdioTxyjGczuQF0hTJ5LxCDGbiinnj0RpXINGA13I7j9vBuVd/q6h
	5jKpO8cI+i4uKsFvSAIBjWnfvIav0ThnAfcHRZYe7DldUKd3w8tgXj1C/DxtAIkG
	+Upk8dHD4mOt1SU0Lbuxoo=
Received: from Mac-mini.lan (unknown [166.111.237.36])
	by web3 (Coremail) with UTF8SMTPA id ygQGZQAH7Pez@DFrRjoQAA--.45809S2;
	Mon, 28 Dec 2026 13:50:43 +0800 (CST)
From: Yizhou Zhao <zhaoyz24@mails.tsinghua.edu.cn>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Yizhou Zhao <zhaoyz24@mails.tsinghua.edu.cn>,
	Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org
Subject: [PATCH nf] netfilter: nft_flow_offload: do not offload from ICMP errors
Date: Sun, 27 Dec 2026 21:50:30 -0800
Message-ID: <20261228055032.65612-1-zhaoyz24@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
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
X-CM-TRANSID:ygQGZQAH7Pez@DFrRjoQAA--.45809S2
X-Coremail-Antispam: 1UD129KBjvJXoWxCw1kWrWktw4kJFyrZF13urg_yoW5Xw4Upa
	y5K395GFs7Gr13t34I9ay0gFy5Jrs5Xr4a9ryrC3y2y3Z0qrWkKFZ3K3yUWa47Gryvq34r
	tFZ09ry5CFn8ZaUanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9G14x267AKxVWUJVW8JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4U
	JVWxJr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gc
	CE3s1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xv
	F2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2jsIE14v26r4j6F
	4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I
	648v4I1lc7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r4rMxAIw28IcxkI7VAKI48JMx
	C20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAF
	wI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20x
	vE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v2
	0xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxV
	W8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7VUjVMN5UUUUU==
X-CM-SenderInfo: 52kd05r2suqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAgIPAWsxjrB9cQABsn

nft_flow_offload_eval() picks the case to run from the protocol of the
conntrack entry, not from the protocol of the packet. An ICMP or ICMPv6
error shares the entry of the connection it is about, so with a rule
such as

  ct state established,related flow add @ft

an error about a TCP connection reaches the IPPROTO_TCP case, which
reads a struct tcphdr at nft_thoff(). That is the ICMP header: the byte
tested for FIN and RST is byte 5 of the quoted IP header, the low byte
of the IPv4 identification or of the IPv6 payload length. Its value
decides whether the error adds the TCP connection to the flowtable. An
error about a UDP connection adds it too. In both cases the entry is set
up with the route of the ICMP packet.

This happens while the connection is not in the flowtable, for example
after an idle flow entry has expired. With such a rule the next data
packet of the connection would add it anyway; what is wrong is that an
ICMP error does, and that for TCP a byte which is not a flags field
decides.

Only let a packet whose transport protocol is the one of the connection
add the flow, as other expressions test pkt->tprot before they read a
transport header. IPv6 packets carrying an AH header no longer add an
entry either; the flowtable fast path does not match them anyway.

Reproduced on v7.4 with veth devices between network namespaces, with no
kernel change or error injection. With this patch ICMP and ICMPv6 errors
no longer add the flow, while TCP and UDP packets still do.
nft_flowtable.sh and nft_flowtable_udp.sh pass, with socat replaced by a
small script and one anonymous chain written as two rules.

Fixes: a3c90f7a2323 ("netfilter: nf_tables: flow offload expression")
Fixes: dfe42be15fde ("netfilter: nft_flow_offload: skip tcp rst and fin packets")
Cc: stable@vger.kernel.org
Signed-off-by: Yizhou Zhao <zhaoyz24@mails.tsinghua.edu.cn>
---
This patch was assisted by Claude Code:Claude Sonnet 5.6.

 net/netfilter/nft_flow_offload.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/netfilter/nft_flow_offload.c b/net/netfilter/nft_flow_offload.c
index 530e20c7fd45..e37e99594471 100644
--- a/net/netfilter/nft_flow_offload.c
+++ b/net/netfilter/nft_flow_offload.c
@@ -73,6 +73,12 @@ static void nft_flow_offload_eval(const struct nft_expr *expr,
 	if (!ct)
 		goto out;
 
+	/* An ICMP error shares the conntrack entry of the flow it is about, but
+	 * does not have that flow's transport header at nft_thoff().
+	 */
+	if (pkt->tprot != nf_ct_protonum(ct))
+		goto out;
+
 	switch (ct->tuplehash[IP_CT_DIR_ORIGINAL].tuple.dst.protonum) {
 	case IPPROTO_TCP:
 		tcph = skb_header_pointer(pkt->skb, nft_thoff(pkt),

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.34.1

