Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620077;
	b=UvzyGBNvv2FU3zf/RXIR15agtlhAcM3vHl2bv95BfokOC5gO+DVqRphjg9SRBw4vIlp1
	 DwSnceBxI65zs8sOwtLBaglZQ9exnePthkbqGy5xTmBBN4JFkAGHhNhICcA+f5k66zul0
	 NkS6SJ05qwOQ3kX/hAfzRQCQasz5JccV1yIVnFQrxsrcmj4fWwKPEoh+xzMex9pcjzfrI
	 ub61sP4E0aPrH5RYZYlPfip00RbrI0c6JwjWXZpBpK626cHtYiwuSNo5UhHPFCk6/UMTd
	 moyAaQQ/k9nd4gOqV/L6ktYFXIKx4d04gbVeIcvu8bcjo8xmBTQIE0x9v47KzsjsY/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620077;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=WRQQspANOUS2PgxtQqD9uu8XCsbHi4tih0zng61GvSM=;
	b=L1JPkwLUTY2kLhvjX5Tt07RcLovfirKLTo3yPxTSBeUHqu2r9c9RE+ju03kN75BZtygu
	 KU5bIQL/WHTet2B669jwvauGHK8owrxx27iTL9XF1OkhXPCyHbWXFzobsKnQ/QZ67NuvN
	 W77/PRxPuAOUlJMkwVJ5nxO2l1dFOaNO/uSWpEFxNhHKJb1FLK+0fPD+fB+ezNDR1bP/+
	 BhZRFfS8F9eABJiUkJyfIhYpZiz16YubIT2xBddciPzFIF6nw5AfEf6g+wxPbiqHlc/uW
	 PS/Ufs7Mqrq6Dpl5teeMJsZB1M6YzT345PuyCgJ1QepbUfVnN6u+ZTR6D1f6FhCh39g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=rNOT+kpl;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3CFE260A2615;
	Wed, 30 Dec 2026 08:41:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CFE260A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=rNOT+kpl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-Id:MIME-Version:Content-Transfer-Encoding; bh=WRQQs
	pANOUS2PgxtQqD9uu8XCsbHi4tih0zng61GvSM=; b=rNOT+kplFZ8W6f150YpDr
	A5RckbdGwufHUnPUzfuzeCzt1WwHkIKkV2iA0iiY7I+wIMp4OyACzz/TxkVa7d/k
	s93MQ5p35nN40rAMf4tQaasFULV9yCYmuRzWw0mWLO2jdXFThh4ESFWPN/LDky1G
	UPeiLqT5KiPk3bMbMgIcUI=
Received: from localhost.localdomain (unknown [101.52.241.91])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQDXXrqcwzRrM0FaAA--.48101S2;
	Wed, 30 Dec 2026 16:41:01 +0800 (CST)
From: Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Shuah Khan <shuah@kernel.org>,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf-next v2 0/2] netfilter: conntrack: tcp: do not enter FIN_WAIT on already-ACKed FIN
Date: Wed, 30 Dec 2026 16:40:58 +0800
Message-Id: <20261230084100.816037-1-yangyx22@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:yAQGZQDXXrqcwzRrM0FaAA--.48101S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Cw43Xw1DJF4fJr48XFy7Jrb_yoW8uF1kp3
	9Yv343XryUJF1Ika1Sk34xAFy5Jws5Cw13ur9xAFyrAwsIqF1fK3yfKw47ZF98CrnrJw42
	kFyjgF1UCa1kJw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Sb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_tr0E3s1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwV
	C2z280aVCY1x0267AKxVW0oVCq3wAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x0
	82IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXw
	Av7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48J
	MxkF7I0En4kS14v26r126r1DMxkIecxEwVAFwVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxV
	CFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r10
	6r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxV
	WUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG
	6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr
	1UYxBIdaVFxhVjvjDU0xZFpf9x07jrJ5OUUUUU=
X-CM-SenderInfo: 51dqw5r0ssqzpdlo2hxwvl0wxkxdhvlgxou0/

Retargeted from nf to nf-next per Pablo's feedback on the companion TCP
conntrack series, with the Fixes tag dropped and a packetdrill
regression test added.

Patch 1/2 prevents a FIN whose ending sequence has already been
cumulatively acknowledged by the peer from moving an assured
ESTABLISHED entry into FIN_WAIT / CLOSE_WAIT, while keeping closing
states and fresh FINs (including payload-carrying FINs) unaffected.
Patch 2/2 adds an IPv4/IPv6 packetdrill regression test verifying both
the stale-FIN case and a subsequent fresh FIN transition to CLOSE_WAIT.

Discovery and testing:
Found via manual code inspection of
net/netfilter/nf_conntrack_proto_tcp.c and local packetdrill/netns
testing on nf-next/main (Linux 7.4.0, base 52ea7895c537).  Verified in a
KVM guest with strict conntrack settings (nf_conntrack_tcp_loose=0,
nf_conntrack_tcp_be_liberal=0, "ct state invalid drop"): all 6
pre-existing plus conntrack_stale_fin.pkt (14/14 IPv4/IPv6 runs) pass on
the patched kernel, conntrack_stale_fin.pkt reproduces the bug on
unpatched nf-next/main, and standalone 3-netns forwarding tests confirm
both pre-fix failure and post-fix behavior.

Changes since v1:
- Retargeted from nf to nf-next and dropped the Fixes tag.
- Wrapped commit message lines to 80 columns and included discovery,
  pre-fix symptoms, and post-fix verification details.
- Added Patch 2/2 with conntrack_stale_fin.pkt verified over IPv4 and
  IPv6.

v1: https://lore.kernel.org/netfilter-devel/20261225105310.1995168-1-yangyx22@mails.tsinghua.edu.cn/

Yuxiang Yang (2):
  netfilter: conntrack: tcp: do not enter FIN_WAIT on already-ACKed FIN
  selftests: netfilter: add packetdrill test for stale FIN in
    ESTABLISHED

 net/netfilter/nf_conntrack_proto_tcp.c        | 16 ++++++++
 .../net/netfilter/nf_conntrack_packetdrill.sh |  1 +
 .../packetdrill/conntrack_stale_fin.pkt       | 37 +++++++++++++++++++
 3 files changed, 54 insertions(+)
 create mode 100644 tools/testing/selftests/net/netfilter/packetdrill/conntrack_stale_fin.pkt

-- 
2.25.1

