Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.101.248.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620075;
	b=EzDdzaKOnGI0PHRWKqJDaq2nOCFU4hF6piBKzMZuVWl1fyRmTGOG4burXdc/21mwW8qh
	 qM9OL7D824knwlZnfSJy4Mdn25A1OKOkJ2TSaQ7to/FR7qTkfg5zXrOnPPHLhPjBsS1mj
	 +VDWFtaUug559Mxnem/zrofnD1xDPIFWvPhYzCoXTEXfszCuNiIqJ1YPZ0/tJOThRwVB2
	 yiv8JSfI9JPHGnnzbreUEpej6wHrIiqti3XFa12GtB+NUURzyLcegAxmjl4k4JOlI1UYg
	 Hm0p+8UW4VIHFYbGRYaf+dX4FjS1LC/hBVR3qt+MrmJEOaxn49QotB3MPSYKn2hR3tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620075;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=NGIkgErETKbIbv2T7rF7clbjy0EpAGBMooHB+bRZsww=;
	b=JmKN5NgeaMr8sBXcNIbn4e87NCQeCYrzA+Uu1rZUjpGEdwIkT9z9RN/rRVBKZOPAzT+2
	 dAp250BSY+4z+B1LhDInnIp3c7D//9aF1p2nJ3zw2vC+EORBxv1jHaPnTSj4eG4QFqqmt
	 wb4RFLRZbjXSRA+jIKZQrZsDjDhukJz9OqorYNqdwbrwNJHKQT7foLKIIRaZh6r1q5XNv
	 n3Vei5m7SPsrBWIETPuAoUWu79+uuq4FL0ngnQXMNAfA6vv0UmyN2dhqFFlLBIfsPhl9C
	 SAwV4I6UD6xeL1WvnnWcD5LdSyCvBLxRZwYgbR0oUZ+ua5XYSDlOhtcu6Xiy+6/C+DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=VnO8cPub;
	arc=none smtp.remote-ip=46.101.248.176
Received: from zg8tndyumtaxlji0oc4xnzya.icoremail.net (zg8tndyumtaxlji0oc4xnzya.icoremail.net [46.101.248.176])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58E3D606A692;
	Wed, 30 Dec 2026 08:41:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58E3D606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=VnO8cPub
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-Id:MIME-Version:Content-Transfer-Encoding; bh=NGIkg
	ErETKbIbv2T7rF7clbjy0EpAGBMooHB+bRZsww=; b=VnO8cPubLh9UhzINfXCmi
	Xo8fdq584u5HFouwzFu64gYZiMCYlVeXYSWAGh8NCudryZqmxsIrSw8mSzKZefh0
	/pGhI6cg6xKSeQYWu7VGv9LqvDo8Nt2Mc+g3Be4X+DrGvrTmn9ENnyz+HxIUQtjq
	hAj8FHRvbGeZcuYBrtBCSE=
Received: from localhost.localdomain (unknown [101.52.241.91])
	by web2 (Coremail) with UTF8SMTPA id yQQGZQBXtrujwzRr4lwvAA--.5742S2;
	Wed, 30 Dec 2026 16:41:08 +0800 (CST)
From: Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Shuah Khan <shuah@kernel.org>,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf-next v2 0/2] netfilter: conntrack: tcp: do not accept right-edge FIN as in-window
Date: Wed, 30 Dec 2026 16:41:06 +0800
Message-Id: <20261230084108.816457-1-yangyx22@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:yQQGZQBXtrujwzRr4lwvAA--.5742S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Cw4ruF17Zw1kCFWrur1rZwb_yoW8KF4Dp3
	9Y93s8Xw18Xw1Skws2k348AFy5Xrs3Gr1fu347AFyrCwsIqa4aka13Kw47Zas8GwnrJw4I
	yF18ur1rAF4kA3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9qb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_tr0E3s1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwV
	C2z280aVCY1x0267AKxVW0oVCq3wAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x0
	82IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWUAw
	Av7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48J
	MxkF7I0En4kS14v26r126r1DMxkIecxEwVAFwVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxV
	CFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r10
	6r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxV
	WUCVW8JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UMIIF0xvE42xK8VAvwI8IcIk0
	rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r
	4UJbIYCTnIWIevJa73UjIFyTuYvjxUx1xRUUUUU
X-CM-SenderInfo: 51dqw5r0ssqzpdlo2hxwvl0wxkxdhvlgxou0/

Retargeted from nf to nf-next per Pablo's feedback on the companion TCP
conntrack series, with the Fixes tag dropped and a packetdrill
regression test added.

Patch 1/2 stops treating a FIN starting at the tracked receive window
right edge (seq == sender->td_maxend) as in-window and guards the
overshot branch's sender->td_end assignment with after(end,
sender->td_end) so a redirected FIN cannot move an already-higher
td_end backward (while keeping the existing overshot path, including
the possible 300-second UNACK timeout on advancing FINs, unchanged).
Patch 2/2 adds an IPv4/IPv6 packetdrill regression test verifying both
the right-edge FIN case and a subsequent legitimate in-window FIN
transition to CLOSE_WAIT.

Discovery and testing:
Found via manual code inspection of
net/netfilter/nf_conntrack_proto_tcp.c and local packetdrill/netns
testing on nf-next/main (Linux 7.4.0, base 52ea7895c537).  Verified in a
KVM guest with strict conntrack settings (nf_conntrack_tcp_loose=0,
nf_conntrack_tcp_be_liberal=0, "ct state invalid drop"): all 6
pre-existing plus conntrack_right_edge_fin.pkt (14/14 IPv4/IPv6 runs)
pass on the patched kernel, conntrack_right_edge_fin.pkt reproduces the
bug on unpatched nf-next/main, and standalone 3-netns forwarding tests
confirm both pre-fix failure, post-fix behavior, and legitimate
zero-window bare FIN acceptance.

Changes since v1:
- Retargeted from nf to nf-next and dropped the Fixes tag.
- Wrapped commit message lines to 80 columns and included discovery,
  pre-fix symptoms, and post-fix verification details.
- Added Patch 2/2 with conntrack_right_edge_fin.pkt verified over IPv4
  and IPv6.

v1: https://lore.kernel.org/netfilter-devel/20261225105330.1995918-1-yangyx22@mails.tsinghua.edu.cn/

Yuxiang Yang (2):
  netfilter: conntrack: tcp: do not accept right-edge FIN as in-window
  selftests: netfilter: add packetdrill test for right-edge FIN

 net/netfilter/nf_conntrack_proto_tcp.c        | 15 ++++++--
 .../net/netfilter/nf_conntrack_packetdrill.sh |  1 +
 .../packetdrill/conntrack_right_edge_fin.pkt  | 34 +++++++++++++++++++
 3 files changed, 47 insertions(+), 3 deletions(-)
 create mode 100644 tools/testing/selftests/net/netfilter/packetdrill/conntrack_right_edge_fin.pkt

-- 
2.25.1

