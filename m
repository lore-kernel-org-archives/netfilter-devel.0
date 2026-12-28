Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462709;
	b=JDoB1pvElRUKEf3dyA6PpH887Css29QR9ltcVu485/0pKpkC91ss5TJxpg6m/eCW/IOR
	 Lj/WSKAj49/e/rozQJAZRtnNZ2WrBipEZSjTcjSMnCE2W5bjYlD96GOWQR8pqPrL0L0ap
	 /Izua+2BEBBN6a0xY5GNCMCF6Oj10aP9NnbJ5tAGa/gnTifRyo/jKnbHACckTTX1gTPAu
	 HPm/24L5u67XQl1X7l7/858k1gFn74xlmoP670Be2oTUVLqw5jUh27TYjUHhlEEZedx2d
	 sB7UOwBwlACNt3rInMp4ftz2gQ+5RKTjkQ0IAXIKtE7pjwkHnVttyXH3EJgyI9WRWWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462709;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=o9mcu/LgiCI8B0Dcckwtx9vMPLMWwBhhnKfXipUzSNw=;
	b=Ze8BO28zfZA1CEgV+zQ0eVKUfoMT3cWm/2x4dxdOMb/iTrWq36KQuhWe2aw715+SRSpL
	 cbWeDFAGwm6LcQXKeg2z7VmEuzlQ7oIqbkBGzxvGinvIpfpSwG9gzTp11LIZ/Fsd223SY
	 WFjE4ErHVBl1jjwXF/IKzT7UipYfbteMrTGarooseSnqu6gS8Z+4wscidK40OBJzTzoC4
	 QQxkYrSDzVhWmLUNkjWbY8Xmv8zjg4XLRZJijmYbpNfiEAhpLe7zQYdWWAgA/OT2hRuJQ
	 G1sRl0hOK2W8IA9BlanDJurgK6PqjuVYXBqoIQ24PNp2Rgna6pYap8Hbk3+VdLNODBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=FkukXfEV;
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B380E606A689;
	Mon, 28 Dec 2026 12:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B380E606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=FkukXfEV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=o9mcu/LgiCI8B0Dcckwtx9vMPLMWwBhhnK
	fXipUzSNw=; b=FkukXfEVptRvdPrXUpLNcVLvJvihw0HT74UaREpCAVtV2rpWwV
	IMNQTuUYv4143wD7cF+a76i+mBH3qUWMzV6iNVb0AZf/AfNJDq34DkySfqTadcda
	S2SdNEFMlg6gerkWXW5j80vP5Mtw82AoqJn65CHJdDuQVdKRAbZ3tGDw8=
Received: from localhost.localdomain (unknown [101.52.241.91])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQDHTbnmXDJrV01RAA--.34771S2;
	Mon, 28 Dec 2026 20:58:15 +0800 (CST)
From: Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: netfilter-devel@vger.kernel.org,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	coreteam@netfilter.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH nf 1/2] netfilter: conntrack: tcp: tighten unassured RST bypass exceptions
Date: Mon, 28 Dec 2026 20:58:15 +0800
Message-Id: <20261228125815.1086040-1-yangyx22@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <azJPdXcc0HZzUVRb@chamomile>
References: <20261225104939.1986306-1-yangyx22@mails.tsinghua.edu.cn> <20261225104939.1986306-2-yangyx22@mails.tsinghua.edu.cn> <azJPdXcc0HZzUVRb@chamomile>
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
X-CM-TRANSID:yAQGZQDHTbnmXDJrV01RAA--.34771S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYd7k0a2IF6F4UM7kC6x804xWl14x267AK
	xVWUJVW8JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26w1j
	6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK6I8E87Iv67AKxV
	W0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1lnxkEFVAIw20F6cxK64vIFxWl
	e2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI
	8IcVAFwI0_JrI_JrylYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwAC
	jcxG0xvY0x0EwIxGrwCY02Avz4vE14v_Xr1l42xK82IYc2Ij64vIr41l4c8EcI0Ec7CjxV
	Aaw2AFwI0_JF0_Jw1l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWU
	GwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI4
	8JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4U
	MIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I
	8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07jYGQhUUUUU=
X-CM-SenderInfo: 51dqw5r0ssqzpdlo2hxwvl0wxkxdhvlgxou0/

Hi Pablo,

Understood, thanks for the clear feedback.  I will retarget these TCP
conntrack patches to nf-next instead of nf, drop the Fixes tags so they
do not get pulled into stable prematurely, and include packetdrill
regression tests under tools/testing/selftests/net/netfilter/packetdrill/
covering both the corner cases and normal/legitimate TCP flows (along
with verifying the existing nf_conntrack_packetdrill.sh suite) before
resending.

Thanks,
Yuxiang

