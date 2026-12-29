Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535584;
	b=shno8ozPF7qnOiMUCA5USV8mZ2m+9xAibx6dWhIEcVuvtv0RX5AVzhxxkDEHfE6dFNAa
	 9YzoEFWPNvVC94D80JzlqnY9AOGZBOO/E3N8zjqU0mCxB7yy9boiWwJUjKVeCERu0uQ/t
	 QoZ2uJ6ZaaApseXS7xJGZAqXrnztti3/MpCdFdevJ4EYVL+cd/W0UdmjzcwjivyIIoSXp
	 ulfUa4ms+sqWfkvJoKVdEMv+jnEWa8OEo+ULju0eMDEqadIKXxggOJwpYqF0uaZIlYXnG
	 XI9WRkAKQbB8VrmHbz12GgdTOuU/uL7jo7ZeYAqsB5J1l0vmYA6GNKRrj1YpvdMkVGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535584;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EpnQzRoNCMXlRkrY/6OlFOMKccdhspODVmf6/DWipnI=;
	b=H/Nk3rqUYa5LCtYCBceOgUatUh/T7pIUsfJ9vhh3aPGz0YVrFfyRCZRGfeeK75BRYPvu
	 Sbo1SFrIxWy35KI8b3TRihZLpztWL0byLxbGCm5rAxO1s0PkdTZnod1P54OdCntm8A8k7
	 2Qpa+kE3rdjFihDG4nHh4DlXEf0INeTwNkMsBvCGGZLeuoQJvr1yXDs3nPY+ezpjhByt8
	 N64XATSiLA5ClbnZ3mSXRBjeW5LuGMEgQKIQSYu5LZpANn5dn/MsX95X8MRpS8VXLFSZm
	 JUc/qDDAHWDLvQgXEXb1XO6A1RsI0ek3T4SyChhv06Q+lFqVCmXwsWougM66JP3kaEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=Pi+vBjD7;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 59EED606A683;
	Tue, 29 Dec 2026 09:13:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59EED606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=Pi+vBjD7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=Pi+vBjD7N9iThza/MKcgRXnbUDeHMy4yrkTeoaGgO0KOL36lDcgyE5fZ03OAC5EsWOb9Dm7NzINVI
	 JtHU9LAGf2I2shvSAvypscESpykYp6mrCvqBzVu0p9cv80kDREZoDw3fhwfx0kd7ii0yJxQ8YYZWcQ
	 NygrLdN5VO1skqks=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app09-12009 (RichMail) with SMTP id 2ee96b33799a278-883e3;
	Tue, 29 Dec 2026 17:12:59 +0800 (CST)
X-RM-TRANSID:2ee96b33799a278-883e3
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr07-12007 (RichMail) with SMTP id 2ee76b33799916d-a10b8;
	Tue, 29 Dec 2026 17:12:59 +0800 (CST)
X-RM-TRANSID:2ee76b33799916d-a10b8
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: ralf@mandelbit.com
Cc: lvjunyu <lvjunyu@cmss.chinamobile.com>,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	horms@kernel.org,
	pablo@netfilter.org,
	netfilter-devel@vger.kernel.org,
	bpf@vger.kernel.org,
	fw@strlen.de
Subject: Re: [PATCH RFC net-next v2 4/5] netfilter: nft_payload: fix L4 csum update for CHECKSUM_PARTIAL
Date: Tue, 29 Dec 2026 17:12:53 +0800
Message-ID: <20261229091254.1523129-1-lvjunyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228155146.742835-1-ralf@mandelbit.com>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com> <20261228024749.1312869-5-lvjunyu@cmss.chinamobile.com> <20261228155146.742835-1-ralf@mandelbit.com>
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

Hi Ralf,

Both nits are incorporated in v3: nft_pf(pkt) replaces pkt->state->pf,
and skb_ensure_writable() is pulled up so both branches operate on the
writable sum pointer directly, dropping skb_copy_bits() and
skb_store_bits() from this function.

I kept the !skb_csum_is_seed(skb, sum) guard on the CSUM_MANGLED_0
conversion as in your sketch, since nft_payload_l4csum_offset() covers
TCP, UDP, UDP-Lite and ICMPv6 rather than UDP alone.  The comment claiming
that a seed may legitimately be zero is removed, consistent with the
discussion on 3/5.

Thanks,
Lvjunyu


