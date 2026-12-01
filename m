Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160870;
	b=BQXhoHR8FMEgfkJXFwCBTHn2dTdqOhG5Ycoxznz5Il32AdAMAcYHI4BBL2QJTv6Rtply
	 Nr/k1mPCsLDpJO4SoBHx+X6GXiflRHznsmx4bhyllQNPLbxBe4BEFFVlviw6VXE8NUiVa
	 NKkcbqTe4anyy6kBxrGB/ajEtxdUodNzj9peAm+TwWFfpa6Cqui6osTZ6d50l3QgKUkU/
	 /gQJp8TELwDZmjVdH8SAK+J2I5ySWJNpV88A9Ec4kI1DMgxqaMs83uvYV3013Q2Hct9ct
	 fVKW4cgIjWPtFlH9MYBM0DxmNSb5pRRxC8ScgEs4HeIoHspIaWQz4WlQnwBf68Uuuaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vv8Jb8FNN1vY7UDr8OKDK2Pszq9WbuPJ+zhBjXrSVRM=;
	b=i1Evu1+Udf5edYfcBDrp27ggL9kP6QQxv/ki/ve4/tP8RI+5eufoo4ax8rsbvt2JCqiI
	 jO8BW9jgh53IEEkacI0ti864vsOfCz8pwQK5Afi/h68JQ9HmXpI913pMTSBGk49he+i+O
	 LrLnC5MjhDPz+qrx0UkSgmVOg33LC8BKkSU8sHzV1rpq1m+AmRbWctTtXTYh7pmWchFLE
	 kPMpRR+dwUR+3/MTTCKg8deRU2FLVb/1WLW3Q3/qGnWSG23Eodv2YTAm2D0bTBNnmGQDy
	 XsAk/ZU4fcrXo3701XIMyX1MTNWkd9S6iVznTSWTXAYJVDy0UJDCx0gQmja7Qu+MHaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xe8qmkeJ;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 738AB606A32D
	for <netfilter-devel@vger.kernel.org>; Tue,  1 Dec 2026 21:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 738AB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xe8qmkeJ
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a357b1c649so6980956f8f.3
        for <netfilter-devel@vger.kernel.org>; Tue, 01 Dec 2026 13:34:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160869; x=1796765669; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vv8Jb8FNN1vY7UDr8OKDK2Pszq9WbuPJ+zhBjXrSVRM=;
        b=xe8qmkeJeY5Jh0IzPUwaDxFzGwzsd5hLoi7uMz3er9yoqPvlf67I3xq8wi0xZ10tiQ
         x+FJS9nWmzHijOrEH+WF8Jk5rZoT7C+I5FB2m54Ie+LHh1zIhuRMDkv/j3qipyvqBYHk
         x13G7y5E/Jai0c4lrz1sQnzzmDYYAJyvZvQT1y091ZwoHXTstPUwoVDf9TUDJvkEiUAH
         BJLzgCifG8WsTvQOx5B31kLhHDUwJnz1mXoYU6ZrnlwC4F1Fe39uLUQWTb62VQbSD+kC
         hy1JTZ4y/d9Y16LxsCpqqjeZuZ16OCP6EevR+f/3adsdiwgQrNyGdP93Q4V/zOzmP/tk
         zyUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160869; x=1796765669;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vv8Jb8FNN1vY7UDr8OKDK2Pszq9WbuPJ+zhBjXrSVRM=;
        b=x2tNWy0A8ZmxqbPg9+QkLPW7649JdkHyKE8h12ORSAC8OjMDuDA/29T1Y/WD669lY9
         MpCxWN4HsDtMbAgqzL3ZQC8ewdhBIg9h+kMpWH7n3c6bzag7hhc97w0YpGfjeD584l6h
         X9CCLTZl6Kr6KqO1YHks7JX6en0xNalKCKYwTjlWB3KKAW5ojBjk2qKdaQi+/rsBoUjK
         DeEBloGBPs6uSDYOSwGVaCmteRVihLuGaaT0tBik8rh/FnsRXloMAKtfgZqzJZaFM6lU
         Sahz3jjlAL1bRJx4gYWMpsC9k2G2LM5TeaJNIpEdEPpPuJofs/rynLeT/VsveflgmVr8
         cKuQ==
X-Forwarded-Encrypted: i=1; AL+hErFj6o5ioVIKJ0bpn8wQhU4dejc4wvLcDyOS966NP+YSb3shx9gu4A+gXX9nXv+funWOpPvCNVmt/oe0R2mxmCg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/z34ZcOFeoi6WQvnMPjV/RN17ohFjjgOlTDTxsz6jIdNwvs9eI
	Ayq0qqaJWBA4r6CaE+r8sQ+7YhOWoj349zlF2Az3doIHVoDlKQdxajlT
X-Gm-Gg: AZFdTZf97kxhF4q+k6HJMzeudbTzvS3rmWrFH0HRiI0ZZTretzA0Kn3wCX4A/xGmStk
	fxnFTFWGz0NuhYqBjQ9QSE71TtewINBFcRBBP9YfiDmHm2UikHOWAVyN4mrqbF/Ount6G7ft1RJ
	fqzNQZwwFCUS1vzcwzVWoTKcLjc0tyD/r+l/hDDkuethsPGpl5CgV4LP0Rn01e7hRa29P474CCY
	eqpQm6qe2DPVhP1sW6dvtQGzFRoo2bikK5y/G4ISGUmFClfm/GNN8OKMb8KRKQ+/vBrd+/TyLJO
	jUaf3myuM8KSTqRHfRGEhrxKkjGcLfDeSXVbBeWO7TwaZUbHA9FmnWf5D7nymF/GEiotqk8qnCu
	V9VnYHE6FxEcY8qhHv8+mTW8DsFnAPD/PiFHd03LaY1BN+MqrT1W70JLsNqAZIzx3W+L8RqGNxo
	Tonrdjaj3yocyaC2Avh2PNDRfVgkqd2QSAvBNsJjn5JQrv9+OyeIuVvk8MgHmZCfiFjM19RukuA
	Rt1+Ymi12S7ZJfBi3IBdwXxadDMxm/Rmf8Qsjt96JFtX+oDtBNVHC/C7DhYyoKRPqN/K1jvpYpB
	7AUODjEnddfOk+8AkMT3aI1351wVhcP0WSj1
X-Received: by 2002:adf:e013:0:10b0:4a6:c3f:9d22 with SMTP id ffacd0b85a97d-4abb32a41fdmr52117525f8f.39.1796160868728;
        Tue, 01 Dec 2026 13:34:28 -0800 (PST)
Received: from localhost ([2a02:1210:8229:bc00:9511:142f:efae:66ff])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61f558sm75099624f8f.58.2026.12.01.13.34.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:34:27 -0800 (PST)
From: =?UTF-8?q?Bj=C3=B6rn=20B=C3=A4rtschi?= <linuxsatellite@gmail.com>
To: syzbot+5a8667f002726fc59f88@syzkaller.appspotmail.com
Cc: coreteam@netfilter.org,
	davem@davemloft.net,
	edumazet@google.com,
	fw@strlen.de,
	horms@kernel.org,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	pabeni@redhat.com,
	pablo@netfilter.org,
	phil@nwl.cc,
	syzkaller-bugs@googlegroups.com
Subject: Re: [syzbot] [netfilter?] kernel BUG in nf_ip6_checksum
Date: Tue,  1 Dec 2026 22:32:43 +0100
Message-ID: <20261201213251.1072561-1-linuxsatellite@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <6ab80da4.e548f532.1ca396.0032.GAE@google.com>
References: <6ab80da4.e548f532.1ca396.0032.GAE@google.com>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#syz fix: ipv6: do not let ipv6_find_hdr() return an offset past the packet end

The bad thoff passed to nf_ip6_checksum() comes from ipv6_find_hdr(),
which commit ee319bd3a0e9 fixed in v7.3-rc5 (as Pablo noted in the
synproxy patch thread). syzbot has not seen this crash since then.

I checked it with the C reproducer on v7.4-rc5 (CONFIG_DEBUG_NET=y):

- with ee319bd3a0e9 reverted, synproxy_tg6() is reached with thoff=1400
  for a 60-byte skb and skb_checksum() warns at net/core/skbuff.c:3627
  (the former BUG_ON became DEBUG_NET_WARN_ON_ONCE in 20ddd0fd2fcd),
  call trace nf_ip6_checksum <- synproxy_tg6 <- ip6t_do_table;
- with ee319bd3a0e9 applied, 3 of 3 runs are clean.

The synproxy hardening patch ("netfilter: synproxy: check TCP header
before verifying checksum") is unaffected by this; Pablo already
suggested it for nf-next.

The analysis was done with the help of an AI assistant (Claude); I
reviewed the results.

Björn
