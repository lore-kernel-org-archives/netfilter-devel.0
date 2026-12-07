Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644263;
	b=Xg7u6ZTgprZS9ngwWdHw4crp9heRLAiu21h//3McJ9JXzjmy8Zc81Dv+Ozs+SYtw9jRY
	 jPNxzFmy/Pzg4Th/tG8F2uub3tSsiCWVRaa0vxHGcGdoDaCodp4CWVzSMLJ40t/bbyKbs
	 WbSAzaQQ7Msi0BNHh6QY/qjU4X8AfctVOTSkoCFONucLgljcnoJBzgGuZCugyqM3xo0QC
	 3hZZmjIp0pHHSwybJx29PfwXAowV4KxyPmfpLa6RSYd1lQa6TAVtf5xSRds67ep7zxcBW
	 snIPurqihsZmKd11L9xEwNEFI130jjpPoMrg5KYoIYZmQDrWYmKFEI5Jt5jSvXwpCWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644263;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Status:X-Spam-Checker-Version;
	bh=KKuImG2KiSNbqD5PvNXENhkOQeMtDv2p5oHLVU+56tM=;
	b=U7bKsMAdIF+ufiDzrqTH1LENkFuIlFU0JT61099idUUUJf2cyVuQxve0NZiLKihUc9Rz
	 zQj2b42rwi+yKI7GAm+Dxjxu7+20YLruR8dxxzNxK47PbLNL3+kclNzxONbn7QwkRTGnk
	 cycC79/5F3mzz0XT3htWKV96+9Q3RUQ9gdP00t7AAyvEj+q+0aFe1HLuH1TZn5rPjCB0p
	 n04Ompl6A9BAzOB9b/FeOJt06dkp50EIcq1/TLPHbQQ/lm8JTFJRVLnj/NmHYLOrTOCLz
	 /QwOmUVQeQMQjQWsa1KPFlVkHbsH5G2ocGYBv1WTf9Sl3oibL6tDO2ALUNNLCyyPGBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=I4wDfK7e;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E0D40606A31D;
	Mon,  7 Dec 2026 11:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0D40606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=I4wDfK7e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796644260;
	bh=KKuImG2KiSNbqD5PvNXENhkOQeMtDv2p5oHLVU+56tM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=I4wDfK7elPro9Rz9UB9PvJG8HxvDtgkDDYCna8I9yIVESDStdFs7HFaP2rl9vJtu0
	 Vt/0QsfJkB6x+oq4TqvBkQIe5THEvWlI7AIP6RUP5JYzz+ZXMhu3C3IxT6Mp8oH4Dj
	 WDlQdW+YuW93+b218pQSfXB7X+Qck/qJAosZtWL0dkTY9Lrtie1n63DbLV++5nsQQZ
	 4JX09ArvRNKrNv4Ve5mOZng8Zw0plAN8dh9BNQuL4K8ellksnjMayknUz7ntrc4TNa
	 Ab/D7WmXFRmXJ2GYV/YJv18cP9+FsTwYUYe3IQH407TMNc5lAD3eILcL1vHyz8gqGt
	 gU+jtl8VBTFAg==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id AB4C86005F;
	Mon,  7 Dec 2026 12:51:00 +0100 (CET)
Date: Mon, 7 Dec 2026 12:50:57 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: dengzhouyan@mail.nwpu.edu.cn
Cc: fw@strlen.de, phil@nwl.cc, netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org, netdev@vger.kernel.org
Subject: Re: netfilter: conntrack: swin in tcp_in_window() can wrap signed
 window checks
Message-ID: <axadoZenyWc5mOvK@chamomile>
References: <db889fe.45166.1a250370de6.Coremail.dengzhouyan@mail.nwpu.edu.cn>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <db889fe.45166.1a250370de6.Coremail.dengzhouyan@mail.nwpu.edu.cn>

On Mon, Dec 07, 2026 at 07:15:15PM +0800, dengzhouyan@mail.nwpu.edu.cn wrote:
> Hi,
> 
> In net/netfilter/nf_conntrack_proto_tcp.c (reproduced on v7.3.6; unchanged in v7.4-rc4), tcp_in_window() updates sender->td_maxwin from a packet's SACK option without bounding ack or capping the resulting window size. A single ACK with a valid SACK block and a very old ack_seq can push td_maxwin to >= 0x80000000 (2 GiB), wrapping the signed 32-bit after() window checks. Because td_maxwin never decreases, conntrack permanently freezes window tracking and marks subsequent valid packets as INVALID, breaking stateful firewalling and NAT.

For hypothetical stuff like this, you better provide a patch for
nf-next for review.

