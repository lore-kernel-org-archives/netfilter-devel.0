Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.75.44.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798195806;
	b=VzMOa+lx0dU2N/WWjHTOW1sMBawa2+Ogmhu9d/9b28Mubf6xVJCdZENsJbIrW8Pn1sTe
	 7BOetR8C3w7tmizcVby31+QGnD+3Ehd4mz7sPro1ic46uzL51PlSJ9VfmDkNllOK1YHVp
	 N1gEGvn420b5QA59dBMqQptgBbmFzI28cbvCA6EM3LCjGsqjyTwSs4KSI4zK/iN5bIPUP
	 e4b9C+NrlFbTQjHxE9CZRhEQ6Mnb//4C9FcJ2VwHgC/jJEK57+hbkZyDjGnBy0n5AJ6v0
	 RNxzGHLiaW2402tnMKqszJql5Mwj88VjBcI1hQvWchH+mfaTei2BvrdiOiw8Be6NPGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195806;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=lyBSCUmAU992HPuX4BBxicATSn2PENb2P9iXeVl6mVU=;
	b=oYGoUpGgGVI9gF6ReXbO8xXHlh4cwd4NT7uilewYRHKmoBjM4sWrDzm1G49hWzgLZ6Vl
	 Tvd6m+wyZDw09y0wNp+mWFxx7ZmCNNSBthT1X54pgocqE650/P1kWF64lvBLyUIITYPiR
	 X/lllxgaE2cJ0H/ngdA20Ubyfq322Aam5ij55IDPV4GWuhZ5Cg84NMNcTRxs6YHHG7jA/
	 mxfoQG7V5r7zjFIniMO1v/CyX43LubIEzU0Iw1cOaE99wB40Z6WE4ZCRDfS7Dc7ESR+gf
	 8xxCM7ZnF8sHp3u4bMAz5SFCuTU8x7qS/PU7kYmT6eOjF5Q7Z/0jiRVmm47Pjk0Ez3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=J6HBVeDB;
	arc=none smtp.remote-ip=13.75.44.102
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9235B606A31A;
	Fri, 25 Dec 2026 10:50:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9235B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=J6HBVeDB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-Id:MIME-Version:Content-Transfer-Encoding; bh=lyBSC
	UmAU992HPuX4BBxicATSn2PENb2P9iXeVl6mVU=; b=J6HBVeDBugt4JKt6OGq8G
	rzjxC6rr0L/Ts1Vn8Dy2qaHawx9BbMUurmo0WLj0O62KepqeL7oia/8/SEAnZRbD
	wUdCKhf0BZomoYYpr6lpGR8uGA/+q0n/Aj3S62sTg9WQOjKMpyuGF/zFKJORHl1O
	E9IpLZZSt+YzxJzac5Go6I=
Received: from localhost.localdomain (unknown [101.52.241.91])
	by web4 (Coremail) with UTF8SMTPA id ywQGZQA3CDxJSi5r7iA4AA--.15190S2;
	Fri, 25 Dec 2026 18:49:47 +0800 (CST)
From: Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
Subject: [PATCH nf 0/2] netfilter: conntrack: tcp: tighten pre-established RST validation
Date: Fri, 25 Dec 2026 18:49:37 +0800
Message-Id: <20261225104939.1986306-1-yangyx22@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:ywQGZQA3CDxJSi5r7iA4AA--.15190S2
X-Coremail-Antispam: 1UD129KBjvJXoW7tryrurWUCr4DXw1rtw1DZFb_yoW8ur4DpF
	ZYkw4F9r4xtrWaywsayw15ZFyYg39akr45Jr95W3sxCa15Kw45KF4fKrZxtasrGws5Aw17
	Zr4Yqw1UuF1DAaUanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9m14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j
	6r4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oV
	Cq3wAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWUAwAv7VC2z280aVAFwI0_Jr0_Gr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IE
	rcIFxwCY1x0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_Gw1l42xK82IYc2Ij64vIr41l4I
	8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AK
	xVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcV
	AFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8I
	cIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r
	1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x0JUPnYwUUUUU=
X-CM-SenderInfo: 51dqw5r0ssqzpdlo2hxwvl0wxkxdhvlgxou0/

These two patches close a pair of interacting gaps in pre-established
TCP conntrack RST handling on unassured / SYN_SENT entries:

1. Patch 1/2 tightens the two packet-correlated reset bypass exceptions
   in nf_conntrack_tcp_packet(): it factors last_dir != dir and th->ack
   across both arms of the ack_seq == last_end exception (completing
   commit bed6e04be8e6), excludes TCP_CONNTRACK_SYN_SENT and
   TCP_CONNTRACK_SYN_SENT2 from the ignored-SYN arm where accepted SYNs
   leave last_end stale, and requires dir == IP_CT_DIR_ORIGINAL on the
   SYN_SENT challenge-ACK reset path from commit c410cb974f2b.  This
   prevents unauthenticated resets (including same-direction resets and
   reply resets after an ignored reply ACK and SYN retransmission) from
   skipping tcp_in_window().

2. Patch 2/2 validates reply-direction RST segments arriving in
   TCP_CONNTRACK_SYN_SENT inside tcp_in_window() before
   seen[IP_CT_DIR_REPLY] initialization whenever original SYN history is
   present (receiver->td_maxwin != 0) and strict tracking is active,
   requiring tcph->ack and a NAT-adjusted ack inside
   (syn_seq, receiver->td_end] per RFC 9293 Section 3.10.7.3 (preserving
   TCP Fast Open SYN-with-data followed by plain-SYN retransmission and
   serial-number wraparound across zero).

Because Patch 1/2 ensures all SYN_SENT reply resets enter
tcp_in_window() and Patch 2/2 rejects reply resets with missing ACK
flags or unacceptable ACK numbers before seen[IP_CT_DIR_REPLY]
initialization, the two fixes work together in strict mode with retained
SYN history to prevent unauthenticated reply resets from closing
SYN_SENT or seeding seen[IP_CT_DIR_REPLY] before ACK validation.

Yuxiang Yang (2):
  netfilter: conntrack: tcp: tighten unassured RST bypass exceptions
  netfilter: conntrack: tcp: validate ACK range on reply RST in SYN_SENT

 include/linux/netfilter/nf_conntrack_tcp.h |  1 +
 net/netfilter/nf_conntrack_proto_tcp.c     | 61 ++++++++++++++++++----
 2 files changed, 51 insertions(+), 11 deletions(-)

-- 
2.25.1

