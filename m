Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.75.44.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620071;
	b=YZ7fP6kfO7001/bfGElRdlIxIUsJJJqQm6Mh/Os5W5IIPCDKsjoM4tOJVzRFykpQ4h1h
	 BpgIqq/ISr1WrxpRbSN3OSiItVEr/XPZA7ozmMuiHRUdRY+6yD3iehbeqtdBPJziGaMWg
	 qmiNOj1FbDxRhaOz3oasqT7ynMaYyrF9TC3B7im3cHP2Zx6CGl4YUkwCojin7Z0kGJg1i
	 h++OQ6lS/YkqVaew1kTGzfuntcNqfRtz6ocFUDhwF2h3zcE1pMU9DnDDjpiXtkOKKTep/
	 7wVbzixhONRCnYD0L7OERCMbi+fERyq31t4VfsO03az67wEwNf8YGcnIDikb8Cz6p+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620071;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=6m98kxlSwKFZngsFqJpU8OINZVWQMpfRQ5JOXmjT6V4=;
	b=mDGPI3hOAqcn00TLV0QkHiP7G6I0ft4VaNC+8XBtnT5fmCMQSkSgvp1vetRQ3FLVStOi
	 0U53eBKLZ4scBtCh3AS21Y80ZzGgWHGF+MN7wRHvRqOOcnlW+HcA0fXJWcSnb2amoMbhG
	 RuGav6Lx3+wba96oMPh5NIYcbYYRBCbg50xHZtw/tVq9UqH4wveX8PQ9FT3UHJmnkFEKu
	 UWpB1CqDgKUJlSMnyqIlKUMmRl2n966gVbr0FCCw5cvDsI28bCkgXQfOKt+BGTnw2TYuT
	 yFChcTVdNaB3XEEM2jpZD0y4shKSwuKRsiu653HcyglVTnqZEgOCsLHkKptuw9yp9kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=oBmaX8MO;
	arc=none smtp.remote-ip=13.75.44.102
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 29B72606A68A;
	Wed, 30 Dec 2026 08:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29B72606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=oBmaX8MO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-Id:MIME-Version:Content-Transfer-Encoding; bh=6m98k
	xlSwKFZngsFqJpU8OINZVWQMpfRQ5JOXmjT6V4=; b=oBmaX8MOyMMGiPSQUixui
	CBqZdmm4xzWgQ8sbZndnUDY8HYicdd3LM4xNuWrVIAFsB8hgCYsiXAUsAXZpmZsL
	T/r9HEJDePctTFW/Sk+/l9buDWsRl5iUdbXxh/zVzli3DsDoU1hHBW41jN+yE+Ai
	+qEWIISamMuldeltSdvRT4=
Received: from localhost.localdomain (unknown [101.52.241.91])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQDXW7eUwzRrJEFaAA--.8473S2;
	Wed, 30 Dec 2026 16:40:52 +0800 (CST)
From: Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Shuah Khan <shuah@kernel.org>,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf-next v2 0/3] netfilter: conntrack: tcp: tighten pre-established RST validation
Date: Wed, 30 Dec 2026 16:40:49 +0800
Message-Id: <20261230084052.815736-1-yangyx22@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:yAQGZQDXW7eUwzRrJEFaAA--.8473S2
X-Coremail-Antispam: 1UD129KBjvJXoWxWFW8tw4fGFyDurW7CrWUCFg_yoW5AFyfpa
	yFk345X3WUAFyakanIk348Ar15Jws5Cr15ur9xWFyfAa9xt345Kr4fKr43XasxC3Z8Zw47
	uFyq9FyrCFn5AaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9ab7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwV
	C2z280aVCY1x0267AKxVW0oVCq3wAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x0
	82IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGw
	Av7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48J
	MxkF7I0En4kS14v26r126r1DMxkIecxEwVAFwVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxV
	CFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r10
	6r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxV
	WUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG
	6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_Gr
	UvcSsGvfC2KfnxnUUI43ZEXa7IU0nSd3UUUUU==
X-CM-SenderInfo: 51dqw5r0ssqzpdlo2hxwvl0wxkxdhvlgxou0/

Retargeted from nf to nf-next per Pablo's feedback, with Fixes tags
dropped and packetdrill regression tests added.

Because Patch 1/3 ensures all SYN_SENT reply resets enter
tcp_in_window() and Patch 2/3 rejects reply resets with missing ACK
flags or unacceptable ACK numbers before seen[IP_CT_DIR_REPLY]
initialization, the two fixes work together in strict mode with retained
SYN history to prevent unauthenticated reply resets from closing
SYN_SENT or seeding seen[IP_CT_DIR_REPLY] before ACK validation.  Patch
3/3 adds IPv4/IPv6 packetdrill regression tests covering both the
SYN_SENT corner cases and legitimate closed-port reset behavior.

Discovery and testing:
Found via manual code inspection of
net/netfilter/nf_conntrack_proto_tcp.c and local packetdrill/netns
testing on nf-next/main (Linux 7.4.0, base 52ea7895c537).  Verified in a
KVM guest with strict conntrack settings (nf_conntrack_tcp_loose=0,
nf_conntrack_tcp_be_liberal=0, "ct state invalid drop"): all 6
pre-existing plus 3 new nf_conntrack_packetdrill.sh tests (18/18
IPv4/IPv6 runs) pass on the patched kernel, the new negative tests
reproduce the bugs on unpatched nf-next/main, and standalone 3-netns
forwarding tests confirm both the pre-fix failures (including non-zero
RST+ACK matching last_end and same-direction challenge-ACK matching
last_ack) and post-fix behavior.

Changes since v1:
- Retargeted from nf to nf-next and dropped Fixes tags per Pablo Neira
  Ayuso's review feedback.
- Included discovery, pre-fix symptoms, and post-fix verification
  details in all commit messages and the cover letter.
- Added Patch 3/3 with native packetdrill tests
  (conntrack_unassured_rst.pkt, conntrack_synsent_rst.pkt, and
  conntrack_synsent_rst_close.pkt) verified over IPv4 and IPv6.

v1: https://lore.kernel.org/netfilter-devel/20261225104939.1986306-1-yangyx22@mails.tsinghua.edu.cn/

Yuxiang Yang (3):
  netfilter: conntrack: tcp: tighten unassured RST bypass exceptions
  netfilter: conntrack: tcp: validate ACK range on reply RST in SYN_SENT
  selftests: netfilter: add packetdrill tests for SYN_SENT reply RSTs

 include/linux/netfilter/nf_conntrack_tcp.h    |  1 +
 net/netfilter/nf_conntrack_proto_tcp.c        | 61 +++++++++++++++----
 .../net/netfilter/nf_conntrack_packetdrill.sh |  3 +
 .../packetdrill/conntrack_synsent_rst.pkt     | 39 ++++++++++++
 .../conntrack_synsent_rst_close.pkt           | 25 ++++++++
 .../packetdrill/conntrack_unassured_rst.pkt   | 45 ++++++++++++++
 6 files changed, 163 insertions(+), 11 deletions(-)
 create mode 100644 tools/testing/selftests/net/netfilter/packetdrill/conntrack_synsent_rst.pkt
 create mode 100644 tools/testing/selftests/net/netfilter/packetdrill/conntrack_synsent_rst_close.pkt
 create mode 100644 tools/testing/selftests/net/netfilter/packetdrill/conntrack_unassured_rst.pkt

-- 
2.25.1

