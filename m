Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.75.44.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798217998;
	b=DULpu8+lV/lSfKdj02on90atOG+qNCpexN/iQ5a/64bs99kAkt9aazvrz7D9UnvrBkQ+
	 TOelAVO3ZCHkI0PUcM/DbPwr8BcC7SkwGRAcqeRARIOvkObca+IJOfU6RX0YrtetkCwYD
	 RUtORE8purvQUBWGV3qicQUkHI+CPD0I67jAOHceFjk8wtnQPebwUq9CGYzGrrcNB6lXW
	 pnrirJYw+li+U6BUqpW6zaw3VczSRBHE8bq9UyTyfd1m6W33/z/l2NPd+AhOgA4V2txUS
	 0mSxNYQxQ9cGJDdf0EQ6P+FRunHJFtJpGOhLue35oGfZIurf1RQOmFktJddo6vja/fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798217998;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=ZhZbkKKCez6aVv8W/i8GU+SX1LjHh/x50wN6vg7IdXo=;
	b=1ds+u2LtLBonlkJYMDj5jd5Phob7YNTLfvbv/q1G5JjzqOsXXYuvzfFz3NqGBs9RnI0Q
	 brXSl+rb2mlDSmp/KDS4Kw9c7ZCxlW3TyIPyMVStaITZzbMoHR6vJy5aMsR5Ug08RPH3N
	 KOkCD5ax6+fCy2TtLLEbdNA1F3KtS7B+wlweMutXxZZ5CmGG5Atta1+cxlA6V412r5EVc
	 Hk/j77S7oXg0rFDeO3uAUFARttcP8nKbf15AgkYbyuPi0jSs5z8FVsGVihtt1ciAr2leF
	 gNiX2HAkgBCTuA9iTcUBdPeZpGF/MrbkoEA4Yx5Aa2ubWyQGFN11Rm2SHoFsoCjosfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=FiPxXfzF;
	arc=none smtp.remote-ip=13.75.44.102
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8496E606A31F;
	Fri, 25 Dec 2026 16:59:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8496E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=FiPxXfzF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=ZhZbkKKCez6aVv8W/i8GU+SX1LjHh/x50w
	N6vg7IdXo=; b=FiPxXfzFxurKJfXE+/CMtfwE78y9Qq4cboIeJnpcFO9r11drGl
	VyCs35qi4wv1BEzaZxsWFYq8isVodpyINljB8LbWkIx5QGsj2SessdGhtR4QGZIb
	oF4vq39rB8RE51SOAt5AHN6dPwefiiphtfUFEHS8BY/XgHXj9DCcvJjIg=
Received: from localhost.localdomain (unknown [101.52.241.91])
	by web4 (Coremail) with UTF8SMTPA id ywQGZQDXqT3@oC5rbjs6AA--.8012S2;
	Sat, 26 Dec 2026 00:59:43 +0800 (CST)
From: Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
To: netdev-bot+sinfo@kernel.org
Cc: netfilter-devel@vger.kernel.org,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
Subject: Re: [PATCH nf] netfilter: conntrack: tcp: do not enter FIN_WAIT on already-ACKed FIN
Date: Sat, 26 Dec 2026 00:59:44 +0800
Message-Id: <20261225165944.2712156-1-yangyx22@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <179819617331.3287.4870792051569218905@kernel.org>
References: <20261225105310.1995168-1-yangyx22@mails.tsinghua.edu.cn> <179819617331.3287.4870792051569218905@kernel.org>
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
X-CM-TRANSID:ywQGZQDXqT3@oC5rbjs6AA--.8012S2
X-Coremail-Antispam: 1UD129KBjvdXoW7Gr4UJry7AF4rKw15Zr45Awb_yoWDJrc_Ka
	97Ka4DKF1UJrnFqF4FqFsFkF9rGFWakFySqw1UXF4Ska4kA3ykGr4DWFn3Za4xZFWjyF9r
	Zws8Zrsxuws29jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbT8FF20E14v26r4j6ryUM7CY07I20VC2zVCF04k26cxKx2IYs7xG
	6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8w
	A2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr0_
	Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r4UJV
	WxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xv
	F2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2jsIE14v26r1j6r
	4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I
	648v4I1lc7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r1l42xK82IYc2Ij64vIr41l4I
	8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AK
	xVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcV
	AFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8I
	cIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r
	4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjfUbvtCUUUUU
X-CM-SenderInfo: 51dqw5r0ssqzpdlo2hxwvl0wxkxdhvlgxou0/

Hi,

Here is the requested context for this patch:

- Discovery: Found via manual code inspection of
  net/netfilter/nf_conntrack_proto_tcp.c and local netns testing.

- Runtime reproduction: Triggered at runtime in a 3-netns forwarding
  setup (client -> middlebox with nf_conntrack_tcp_loose=0,
  nf_conntrack_tcp_be_liberal=0, and an nftables "ct state invalid drop"
  rule -> server) over an established Linux TCP connection:
  * Sending a bare FIN+ACK with seq == rcv_nxt - 1 (so end == rcv_nxt,
    already cumulatively acknowledged by the peer) moved conntrack from
    ESTABLISHED [ASSURED] (432000s timeout) to FIN_WAIT and, upon the
    peer's duplicate ACK, to CLOSE_WAIT (60s timeout) in `conntrack -L`,
    while both endpoints remained in TCP_ESTABLISHED (TCP_INFO state 1)
    and continued exchanging data.

I will include this information in the commit message if a v2 is posted,
and can share the standalone netns reproducer if helpful.

Thanks,
Yuxiang

