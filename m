Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798553534;
	b=nbViVUjWcHLFN1z1yA/mCAvAnWpar4Oybxh3CkgSsriaMgmzo8SUDxXvlNVcnQcs7s5i
	 KZtTVm7hG4zk5YAWUo2R99xKIsymUtcGL/z2MOyG8qCgnJMjqrBtQsG83uLgbsJr4vgjS
	 SeVnF7hsIhzSzI1RLbpD2VXZJ/xCxMdqr+Pe7C2UXYQf4DdkQA3voEjKYM5JwUG/viEGr
	 BTtrxSChUBYc0xonO2gAW0XJecu7O4BHsIWT9yQT28xpGn3qCmnMn4Lnup8WCQTAzQ8cx
	 fIdjBdiV8zcqB0udPkdNrtde6SAApx/RNFk6DwwSt5/kZBf7hJZuQlj7jM7p6/sX3jw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553534;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=BUk/hux6XGiXU4imK7KJ2S0WoBLBxl+Pg7dQiAK4DdA=;
	b=Zx7+2Y9u6+Wht80baT1T2NN6m042yJc32fXKrBhJiYFgg1S/xMyYCsSKrgSX0z5ya79Q
	 HGY3q3SRkGFih4/4MJvwbdlezf3OX4N7jChk/+/YubB6+9+IrWLJJj0SIKjp+x2Jjn0u8
	 48VCjl84szqRxUHMDOXQfHaxwHkp8EiTWIQfUo8zbisq4KO2Llic+7/kfcVf+qkgdhQqz
	 y0MFfbod+WJT1bKTyT09d70WYfFzqI6meegAZUtZmlZy8b43X5ztEN2JKipa4eTuHmW47
	 55fO1ygXsJXCZChqQY2o69mnruMn0IWypOcciK0HUn8Qk5ei3zlMF97M1xEiAmFOwiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=FMnzemfs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03513606A31F;
	Tue, 29 Dec 2026 14:12:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03513606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=FMnzemfs
ARC-Seal: i=1; a=rsa-sha256; t=1798553523; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=E7YRx1YJnVhvCq3CyZyeq7vfcEt5iDkTEFVEwtMqRyTMheGWFBzh+EejsBOdm/ENcGNmvaDFRUvBqvG2w0BOP4devr/T/0Q5/GnoKIyhtiE5B+7942ftud8T1RYdtJheFYHE0zE05CREP2I51vAn4u9tcBgtlWzL4QuSrh3mM58=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798553523; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=BUk/hux6XGiXU4imK7KJ2S0WoBLBxl+Pg7dQiAK4DdA=; 
	b=XNxqHvgBHPO9U3CgGJ0grIrYLpNeifTNubwzLDdA3U4CfV703+Sb+rketruzsrfRCkg/Pg0nvqxe8FbtVUAnC0yEjkuZ0mroDCq1OgCANh5zvI8LpBmtbB9HI3HMixrjlM/3MfsM7IZ94XuyMLu+ODwZ1I1cq79mxfYbTBIidtg=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=FMnzemfs9aqU8xygAd37ZBJDbEWXqjIWBqrstwrWRtMTrG1WxjdWganI0ir2SilZAeHbTZTwGzqfPBjQuA9vAcJIMfIaZpQJ1l9IW1kIuZGlFZZqmAEhMuN2U6Fv4bm5qQWjIO/+ORdYzIqPBQ2dVUit978sl2yxwry2BNYKjTA=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=BUk/hux6XGiXU4imK7KJ2S0WoBLBxl+Pg7dQiAK4DdA=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798553519940405.664221014751;
	Tue, 29 Dec 2026 06:11:59 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	coreteam@netfilter.org,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Zhiling Zou <zhilinz@nebusec.ai>,
	Oxunjon Ubaydullayev <oxunjonub@gmail.com>
Subject: [PATCH nf 0/2] netfilter: nft_payload: fix "tcp flags set" being silently ignored
Date: Tue, 29 Dec 2026 06:11:55 -0800
Message-ID: <cover.1798268583.git.laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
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
X-ZohoMailClient: External

This patch series fixes a regression where "tcp flags set" is silently
ignored and the rest of the rule is skipped. Patch 1 is the fix and
patch 2 is a new selftest for it.

I used an LLM for this series.

Laveesh Bansal (2):
  netfilter: nft_payload: fix "tcp flags set" being silently ignored
  selftests: netfilter: add a test for nft tcp header writes

 net/netfilter/nft_payload.c                   |  16 ++-
 .../testing/selftests/net/netfilter/Makefile  |   1 +
 .../net/netfilter/nft_payload_tcp.sh          | 119 ++++++++++++++++++
 3 files changed, 133 insertions(+), 3 deletions(-)
 create mode 100755 tools/testing/selftests/net/netfilter/nft_payload_tcp.sh


base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
-- 
2.43.0

