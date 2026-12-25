Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=4.193.249.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798217999;
	b=GyCYpk/QGklLLA4faRwrNghpEeebwL3rLDSSuxvjpYgV5eMZtnqF9QajFKEShr+N5ULF
	 ySr3fYR2/JwQVQ3z8Ak8RrsLIXNJsrg1UKNgYLWiLX++aXyM9A5RWyNhfymk6R5VNCUEf
	 8uyeDWWxAFheai09/ta0GYx0BkF2nXO6m8xwMcNhkh+GFEfvUzMZoOqcv/zZgUxo162iC
	 U+QXwXyuNdzmI2woFoflbYVM2N7cIAgNS5A4Xa7+A8xXel9EzKCcI8D50JTZhej1kJfqs
	 9QQrXlMDMLz3mHf2LNb021GL6Qwy1vJXfD9SiQbA5N/iT6rrypqVKkpqNdlPQFBMUnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798217999;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=G92eNLeAfXd9GGvjLhW3HuVwR/LFC8t+CTUPyHD4DVw=;
	b=IsxoBAW05IKbY5ZhoToO3WQ0VNEDjh0w0ShRPxoMqJ4bDV8YTcXbbgBT8CYOmsCwSlDG
	 2DsSwo7VYmYR9xq/bbxYS+k/+PEsjziYYu2q4HJplW1UqH1N9rzo/YBB+4C/pX0EQbHTJ
	 sy3aXV1ZRFg8fHhLTQ6Z/I1llN2Dnk/lyfFDo/QmiH4FNZ81Gei3dT7kTEL2Svx8cdE1K
	 +z8ZNujeIrJ2S/kCWvW6R9RW7dxl0M4sfJ1mzckD2Nq/45pwRkNu8GjtdOUYuOyciSuCQ
	 K3YWnavhbu2MkK6A0Lk1hCkwYn+6Z9tOjqF7BvuEY8pdru/9W5t+6cGnAAeESa/td2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=mi2vY+iP;
	arc=none smtp.remote-ip=4.193.249.245
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [4.193.249.245])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 65358606A324;
	Fri, 25 Dec 2026 16:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65358606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=mi2vY+iP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=G92eNLeAfXd9GGvjLhW3HuVwR/LFC8t+CT
	UPyHD4DVw=; b=mi2vY+iPvOcTI2T7W9ywNyikhJwNRdqeU4chSG81sinAGqRpIg
	8F1PFty3/xt0/n/U8D31UJuNbVMoX2FaTrZZbEJ7IsUTYhnoK9YvHhfhtMlsL/49
	WSojTb9So5QFo3PwDtQQS/AhXhNJ/650SzdT4oWRaSm1mAIDVqCvpBRKU=
Received: from localhost.localdomain (unknown [101.52.241.91])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQD3fLgBoS5rPtVHAA--.20825S2;
	Sat, 26 Dec 2026 00:59:46 +0800 (CST)
From: Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
To: netdev-bot+sinfo@kernel.org
Cc: netfilter-devel@vger.kernel.org,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
Subject: Re: [PATCH nf] netfilter: conntrack: tcp: do not accept right-edge FIN as in-window
Date: Sat, 26 Dec 2026 00:59:46 +0800
Message-Id: <20261225165946.2712531-1-yangyx22@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <179819618072.3287.12738574359223768721@kernel.org>
References: <20261225105330.1995918-1-yangyx22@mails.tsinghua.edu.cn> <179819618072.3287.12738574359223768721@kernel.org>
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
X-CM-TRANSID:yAQGZQD3fLgBoS5rPtVHAA--.20825S2
X-Coremail-Antispam: 1UD129KBjvdXoW7Gr4UJry7AF4rKw15Zr45Awb_yoWDXrgEg3
	92ga4Dtr4UJrnFqFs0qF4qkr9xKFWSkFyIqr18XF4Ika4kX3ykGr4DWFnavayIyF4jkF9r
	Xrn8Zr43ur4xujkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbT8FF20E14v26r4j6ryUM7CY07I20VC2zVCF04k26cxKx2IYs7xG
	6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8w
	A2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr0_
	Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r4UJV
	WxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xv
	F2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jrv_JF1lYx0Ex4A2jsIE14v26r1j6r
	4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I
	648v4I1lc7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r1l42xK82IYc2Ij64vIr41l4I
	8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AK
	xVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcV
	AFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8I
	cIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r
	4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjfUUuc_UUUUU
X-CM-SenderInfo: 51dqw5r0ssqzpdlo2hxwvl0wxkxdhvlgxou0/

Hi,

Here is the requested context for this patch:

- Discovery: Found via manual code inspection of
  net/netfilter/nf_conntrack_proto_tcp.c and local netns testing.

- Runtime reproduction: Triggered at runtime in a 3-netns forwarding
  setup (client -> middlebox with nf_conntrack_tcp_loose=0,
  nf_conntrack_tcp_be_liberal=0, and an nftables "ct state invalid drop"
  rule -> server) over an established Linux TCP connection:
  * Sending a bare FIN+ACK right at the peer's advertised window right
    edge (seq == rcv_nxt + scaled_window == sender->td_maxend) was
    accepted as in-window by conntrack, moving the entry from
    ESTABLISHED [ASSURED] (432000s timeout) to FIN_WAIT and, upon the
    peer's duplicate ACK, to CLOSE_WAIT (60s timeout) in `conntrack -L`,
    while both endpoints remained in TCP_ESTABLISHED (TCP_INFO state 1).

I will include this information in the commit message if a v2 is posted,
and can share the standalone netns reproducer if helpful.

Thanks,
Yuxiang

