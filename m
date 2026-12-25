Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798217998;
	b=CI9Ib5Q9mShk/ZH3EFC7o2VNzclemXfeYEbKCClzLQ5f3CPDjJnNT6Qje5UAm68xVrei
	 HSLA+UtZgYVIsApCawTTUgg4OkgJFjYqQTGUI14LprpNQ9TckCKG3ZjEWPYt77x+o4q43
	 NY2QB/NyVFNUYnwRhB0BKOvLymCzYS1FbCaXZQp9hsbHiS1JG3yIeetXBPWFP0DAyX6MH
	 MM/f4LTM4vBG8yewEIkHlfNCAkyXyg5uccEelCHqefXDHdwVOfmvXTL7Etztr92u5y1db
	 vSvAaT1xkV96Pxd8cxQAWNz2EIo++bQNi+WmhZum1j/swlzWS9h5HS9kdqjQtueyZ+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798217998;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=l8hIickg/tEXJePEMtOgSjbez7eToFPzPW3dsrEHBhc=;
	b=uxB1avIipjpzD0Q4+j2PHMf3SJ489zN1lekhASpWQ33l/j1IW4jF0wMlHxYqHrKjFF/O
	 6KmS4B1JbWKUyXf5NUsB8/kCdzvnHSUyGfGT3znI0P3q2mZA8HJcXFXi3bIFUBXV/7b3s
	 U4rHF8dz1cssPrSa8jeRWaAhc4XlrIdQeUhY2Xyq/c+tOIIVw1yCf3Oh7Kns7AeUjPP+d
	 ffaeGWfa19osWCgMZMi4O8/MBIxoqx4InuOeWDP3rZSX5UCFmqtJ6CP+V2Mg8Qc71LhLC
	 mXpQgxiSQGOvahokmRMXZhB49DlTj5HFxKFiTlWJgJlpWMCkEZPyE/KfDdoiRJdk+xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=en47rjkD;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9A01A606A31A;
	Fri, 25 Dec 2026 16:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A01A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=en47rjkD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=l8hIickg/tEXJePEMtOgSjbez7eToFPzPW
	3dsrEHBhc=; b=en47rjkDWGctoda0HaA9gmqIS2++5EdWlbXdDOkg7w9mBlNYoz
	7qtc+GgrA7LQPZwNyn0q1H9qR6xH/cdEJaQBSk9/tsTPn3YFqqak4Cg4EgT+D2un
	as9WUcSNUKClQ0ulGx7h+723mZ59vJ1YR317u9UDocjO+P873WwYkw5wc=
Received: from localhost.localdomain (unknown [101.52.241.91])
	by web3 (Coremail) with UTF8SMTPA id ygQGZQAnDPj9oC5roE0OAA--.39635S2;
	Sat, 26 Dec 2026 00:59:41 +0800 (CST)
From: Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
To: netdev-bot+sinfo@kernel.org
Cc: netfilter-devel@vger.kernel.org,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
Subject: Re: [PATCH nf 0/2] netfilter: conntrack: tcp: tighten pre-established RST validation
Date: Sat, 26 Dec 2026 00:59:42 +0800
Message-Id: <20261225165942.2711685-1-yangyx22@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <179819616571.3287.15877434911210550610@kernel.org>
References: <20261225104939.1986306-1-yangyx22@mails.tsinghua.edu.cn> <179819616571.3287.15877434911210550610@kernel.org>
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
X-CM-TRANSID:ygQGZQAnDPj9oC5roE0OAA--.39635S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Ww13Ary3Xw1DGw13Cw4DArb_yoW8Wry7p3
	9Yg3srGr4UGF1Ivwn2y3y8AFnxKrs3uw45WF1DJryxZanxKFs0krWftr9I9ry5Jwn3Aw1I
	9ryjg340vF1DCa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9l14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r4j6ryUM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVCY1x0267AKxVW8Jr
	0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVAC
	Y4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJV
	W8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI2
	0VAGYxC7MxkF7I0En4kS14v26r126r1DMxkIecxEwVAFwVWUMxAIw28IcxkI7VAKI48JMx
	C20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAF
	wI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20x
	vE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v2
	0xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxV
	WUJVW8JbIYCTnIWIevJa73UjIFyTuYvjfUUOzVUUUUU
X-CM-SenderInfo: 51dqw5r0ssqzpdlo2hxwvl0wxkxdhvlgxou0/

Hi,

Here is the requested context for this series:

- Discovery: Found via manual code inspection of
  net/netfilter/nf_conntrack_proto_tcp.c and local netns testing.

- Runtime reproduction: Triggered at runtime in a 3-netns forwarding
  setup (client -> middlebox with nf_conntrack_tcp_loose=0,
  nf_conntrack_tcp_be_liberal=0, and an nftables "ct state invalid drop"
  rule -> server) using standard Linux TCP client sockets in TCP_SYN_SENT
  and raw reply packets:
  * Patch 1/2: Sending a reply ACK followed by a same-direction reply
    RST+ACK with ack_seq == last_end (as well as sending a reply ACK, an
    original SYN retransmission, and a reply RST+ACK matching the stale
    last_end) skipped tcp_in_window() and moved conntrack from SYN_SENT
    to CLOSE (10s timeout) in `conntrack -E`/`conntrack -L`, while the
    client socket stayed in TCP_SYN_SENT (TCP_INFO state 2).  The
    adjacent SYN_SENT challenge-ACK reset direction check from commit
    c410cb974f2b was confirmed by code inspection on current nf.git.
  * Patch 2/2: Sending a reply bare RST, RST+ACK with ack == 0,
    RST+ACK with ack == ISN, or RST+ACK with ack == syn_end + 1 caused an
    immediate `[DESTROY]` event on the unreplied SYN_SENT conntrack entry
    via nf_ct_kill_acct(), while the client socket remained in
    TCP_SYN_SENT (state 2, SO_ERROR == 0).  A genuine closed-port reply
    RST+ACK still closed both conntrack and the client socket
    (ECONNREFUSED).

I will include this information in the cover letter and commit messages
if a v2 is posted, and can share the standalone netns reproducers if
helpful.

Thanks,
Yuxiang

