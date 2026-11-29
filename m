Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795954023;
	b=mafNKbuf6TRj36pagMF9LOwHxHmr/3M2DnOaBdmAvQXEWi2/3dD6LH/qzZXpzCcF40Nf
	 r+3QbzHoqlzZu3vuVrOsgD5q48aS9IPyxGMgapC6qmZgXm1HodLUEpcuBvSfrgbipOP5p
	 dAugpoopwVF9g0PllSBPeQ67dl9BKipo+bTdI7T07+Gugw2MpGKUEtWNv3cZpmJtWyRbN
	 tznonL2xUK/+HsB9vDqy8g0go24Yrw0EuI3eSFyuO8++6Jv7a2495SpUe3AMsOQ2S32EC
	 7vl3C9GNz259waeuFicWMrI2egKUB8CfSfKEQdbSKcewAmxRg2NLISkYCxiwbL3QO2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795954023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=V+x1Kvw7eP5aDUFMkhaLUJQ5wgmZVc5D+gsF5ltuZiI=;
	b=RICm82NGJqQ/fIBDv3Qox3eM8Cu52DplkCgm9LGwGt6H6c3t3m5VQ/N0tB7UEleOMlRg
	 LbDqQHO7r/T1qeNGNpVne/LqFSW3LszgUxejxFwlEmwUzbzp4Gzbst97DcSGvrtRFtUfF
	 e8DjsGjSGpee4z7ND9lDuD2brMEhwcjQoi587PyAwXfI81tgUOXDCiq2GBtam/ds4IxGu
	 n1MDTZ5Zknr7Ql+KKwOF+v+kpFPZ9Cpfr5i76wBn38rUhROyWmY9wtWzba5KdGyGVJvuA
	 6IVKVAKlsRBAoTX+UFwN2KbpFrtlAR5XdtHTzR6dD2Etd6biLBU1/0OdnmOJTsQv+fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Fr417qCB;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0086B606A327
	for <netfilter-devel@vger.kernel.org>; Sun, 29 Nov 2026 12:07:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0086B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Fr417qCB
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c513a854320so601901266b.0
        for <netfilter-devel@vger.kernel.org>; Sun, 29 Nov 2026 04:07:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795954020; x=1796558820; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V+x1Kvw7eP5aDUFMkhaLUJQ5wgmZVc5D+gsF5ltuZiI=;
        b=Fr417qCBCGQNu5f+5PffW8Q+2I0qsXPidzKafL3PJsRx4gy1rLDVkdX9dY7yhV/xi0
         PqauOp0kuZxVtLa6/WD6PR5LSQ81qOwQjRHh3STtUyQo3oFq0pSlJZypKJEqwTnB54FF
         EaPjEsxGaM+bAz4Rg9q8IVdDRZ+dJqkr6NFabvgOQAAGVDfyCkSrNY3P8vfa2XZsvCAM
         qAESKCmdaDAQ/5wMrbRA2QjjM0MtHQuAT9AVG+okJ2aMD5uK0xddDxHl099f2nYAd61j
         pT0EEl6mCdmCJpRMcycFLVX+dUKemCc+sg3Bjstogwzsq188n7CON87AAmv5XWsQOmT/
         64BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795954020; x=1796558820;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V+x1Kvw7eP5aDUFMkhaLUJQ5wgmZVc5D+gsF5ltuZiI=;
        b=2SqCb5sO6+53v6h7y2ngL9+Hni1wYAW7fnlxbPSVxxuV8L4clA+p03sZM48szYvMCP
         OcHRZhc+AHhUDsResw3+N2ODyMcXErkSxfQsa9AdWtV5VYXr0Sz8Ok7LfXwjzvJv3FXO
         BUHQvvpVzVO6zeUFA6nAitdodxA+LSk1wsD1+69JCSQVNpdNRNyDiaQ+dVU+6WITm67T
         2dDUciOmD4LvLqXT38H8mMKwSVNyflld5At1zf5lI+eMFoxRrlhWOdsiL9iKF0p/NEhg
         y3URSAZ1fM9yHFlpUy3LzTHIbXRLlvdDfD3OLiR1BiGwCQNtFBqTo0akfT3JYSMZUhCX
         DVDg==
X-Gm-Message-State: APuU4Z9XziYEDTBexDPjAylIZbUXtNkSfr3gyDhvWebg/qdei78yAV9L
	Q81OPSC64wOE6AVNbjoa0dHre85okdEqgXp8vmHs4U0ZR1QLUtT6IbR+pAXAZw+dMzOBNVjG6sY
	3MGzP96zP
X-Gm-Gg: AZFdTZeS2AfNLuTJI88lvcmTFcdfHhuG32jGSLpJ8/sGKla5yQu/rZBG9o9G9laQZQs
	/kL+tGBuaGdW4HTAHHaODp4AukQLw3eG3XEURGObzlmSxojSpSp3nAIk0SvFiQOh6ccCzrEN+XI
	oSquETSwl38e5gxWHQPCbnyL2jcP8Lj00fT+7yh0s3w8JVrngFyYL5MeX3JKZ22KzAEVT4AAWfB
	EWjHwUDlydxOK+a62BiBXNyGsEAScyE0EwkBbPtN7US4AXjZn4q5ZAbYXG1VqNK5qQ2c2Q5TWle
	CYFllBsospPzvBRCV7/hiquy/i93d/EYziq6Pu0pOwVZyvajbpTVIV4Y+WWjjzaEaogisHbj4L8
	voCc4pV1NMyj+w9mUUAa/7AJh4ZSUlSr4f5P15n3on7vlXwjLUVfB9Zz6YrpR9NHghc3OFI4723
	BCbXiaQF7YCXvZ3WEFL75gYYs40masqPcdrcWdUfAK1Ll8Vhz7I+W0NXGPwfxYbUz6foE9HKem4
	78YeE7KPkvhovv0LIwf1sJuhgqotsV1EtwloR9dH30NS+qTUFa/w+pj9Gd3L6dOwgHrImJCq3u1
	jHTCkoJmv85WLo/WS5pQMw+aoMLrqxhAQDV6SRg9AkC8xDEK3AWQy/ojqDVGij0qjqkRuLSNTQz
	AjKZXDed49C5vlfKNHisbSQGiYtl9qX4qq1ua0tZYsOnzyAE3aFwlk0zqcGcIvYTuv6Xdz3nPaf
	5tuCVVBZPQrK/WpUd2qowg/E8TyM4rToQiQ9vqFTn9mKKzq96KmaHdTcjc0NlFre/xMAKSEEDh0
	88juK6Q0m4nQuFtkLai4TEDcAcHBEEfRnv+zfVYOIeKD0qYvJU5jVpv9Own4kToBd6Q/zhgHIlQ
	VJcr3TmLNCTJAPoo6wiWiGD8ihmy3n/bz87s68m/ia2BjBdRZwiaGtUBMHfoqiJE
X-Received: by 2002:a17:906:6992:b0:c51:24ea:2bd with SMTP id a640c23a62f3a-c513ab00b56mr1805951666b.39.1795954019980;
        Sun, 29 Nov 2026 04:06:59 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff7aa.dip0.t-ipconnect.de. [84.175.247.170])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad026a4sm1071426566b.2.2026.11.29.04.06.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 04:06:58 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Shuah Khan <shuah@kernel.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	netdev@vger.kernel.org,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf-next 0/2] net: offload the flows an ingress shaper on ifb hands back
Date: Sun, 29 Nov 2026 13:07:01 +0100
Message-ID: <20261129120703.708338-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

Hi Pablo,

I know my flowtable series that keeps tc on the path of offloaded flows
has to wait behind the ones you have under review. I am sending this one
change from it ahead, because of a lot of feedback from OpenWrt users: many
report that offloading no longer works once SQM shapes their download. It
is independent of the series under review and applies to nf-next on its
own. If you prefer to keep it in the queue, I am happy to hold it.

sqm-scripts shapes the download with a tc ingress redirect to ifb. ifb
hands the packets back with tc_skip_classify set, which skips the
netfilter ingress hook too, so the flowtable never sees them and that
direction of every offloaded flow takes the classic path.

Patch 1 runs only the flowtables of the device's ingress hook on what ifb
hands back; the base chains still do not see it, so nft "fwd to ifb"
from a netdev chain does not loop. Patch 2 adds the nft_flowtable.sh
cases: an ifb shaper on veth1 (offload in both directions, ifb0 sees the
whole transfer, a netdev base chain sees none of it, IPv4 and IPv6) and
nft "fwd to ifb0" from a netdev base chain.

Tested in an x86_64 KVM guest on nf-next. nft_flowtable.sh passes all 68
checks in three runs, and in one run on a KASAN and lockdep kernel
without a report. Without patch 1, 4 checks fail in each of three runs:
the forward chain carries 2112016 to 2126392 bytes of the 2097152 byte
redirected direction. With the whole ingress hook run on the hand-back
in place of patch 1, the fwd case loops: ifb0 sent 8127783044 bytes for
the 2097152 byte file and the transfer failed (one run). No struct
changes.

On OpenWrt, this patch is in PR #26305 [1] together with the tc change
mentioned above, which a shaper on a PPPoE or VLAN device also needs.
There, on a Xiaomi AX3600 with PPPoE over VLAN and sqm-scripts' CAKE at
280 Mbit/s, the download ran at 268.9 Mbit/s with 16 of 16 flows
offloaded and 28.3 % router CPU, against 269.2 Mbit/s and 38.5 % with
offloading off (one run each).

I used Claude (Anthropic) to help write these patches.

[1] https://github.com/openwrt/openwrt/pull/26305

Julius Bairaktaris (2):
  net: pass the packets ifb hands back to the ingress flowtables
  selftests: netfilter: nft_flowtable.sh: shape the ingress through ifb

 drivers/net/ifb.c                             |   4 +-
 include/linux/netfilter_netdev.h              |  39 +++++
 net/core/dev.c                                |  25 ++-
 tools/testing/selftests/net/netfilter/config  |   5 +
 .../selftests/net/netfilter/nft_flowtable.sh  | 159 ++++++++++++++++++
 5 files changed, 230 insertions(+), 2 deletions(-)


base-commit: 994089a3fa3882f27f4bed9fc5815ee7df502e88
-- 
2.53.0

