Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675714;
	b=YA/JKa0ARneN/hv1g/AbgdOmCStQDYK726pjAJ3j5olcPpBPtLxNzoezAAjoaME6nia3
	 uGIc0bWN0wwOAeVcOVc15U8+N6IIwfeHZAbs+H7OMfJ3HRcTsEtC3y/0M+rrPlV2nwNiW
	 Qv2DaEmbUuERrUhRRI7vq5i/58OKo3zwG67dUjY7fYgzBDrRfgygOHlX6KGn+dOdQdxlW
	 wpi8azBbXeRnZs5unq+W5MFEAQVRtLqH4bV3u4BtxAM/oC2Pu6YfMCT1sqNKA1KGS7ayJ
	 hQT82ryWYxmVj8A0mrLgCJjhX/1FT6EUvZJtekQwDToBjIgBATAX18OsbA+EUqBYkyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QRj9M0iWftM5uXabSUni2wrOwflwZweV+BHuFzyrYao=;
	b=XYDrk2Pq2tNQNec7ps9SPm8cLbv9z9FB0rqZHs0MHlI/nh0kZ7FvLhB+FdoGQ/wqhalI
	 nA0bEjBAxHZnLU1cp6haF3gnClKpVctIUiPT5S4ty8HB5Nr0kib6EnZeDs+pxlk9072KE
	 yTo2RDHiye/LFy0e9mfmWnVEeyo2M3aHaIDQFz7GdAK665u9ggr2rQsxfzce1C/ofxXHR
	 z/G5P4YmKE6FEq9WHKAlJFoTl1Frsh6GbPio/NvSl7baQ6Rj1uN1dojMntM9OUGFxzfME
	 xp3QqmJMt6LSKhYxnQlbZm3p6iiqa2AH5qPkF8tuSm06I7q3vejZwzPqV2AG/rfv/Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wM4ZpoBV;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC6C606A684
	for <netfilter-devel@vger.kernel.org>; Mon,  7 Dec 2026 20:35:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DC6C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wM4ZpoBV
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so2580155e9.1
        for <netfilter-devel@vger.kernel.org>; Mon, 07 Dec 2026 12:35:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796675712; x=1797280512; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QRj9M0iWftM5uXabSUni2wrOwflwZweV+BHuFzyrYao=;
        b=wM4ZpoBVpNxK363GT2rsp1vMoIQTmqecfMfnaGcFgCLgifJJOP9RDc7zFjnIUHMi3q
         BYImDIcAnt2znLeMgQPbU3bwZLJhNxeot+g+kDet+W0+SRefT1BuDOsoFQmoEK6RES6w
         EWmHHnUaw5A8oT2TVwbIYsqvCUC7VAtexYmmQUOA6KaTPvZLnK8+r1HwA/OqbxDaN8FV
         iAitjR7svrJznCLjOorIbkHix1uAcEjCz6UepHQ8Z3vK9yN6dQ5EO+Gya5rRIORlfAs7
         k0xMBnUqZz/SEZCuNT1DE8elcku7bXzQwbGPLzaNSCnMbZr9I+dEjg7YkHR2YenRabzI
         nXwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675712; x=1797280512;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QRj9M0iWftM5uXabSUni2wrOwflwZweV+BHuFzyrYao=;
        b=PPScaabY/AqSNpII+FtXUbY7mVvRjLGdw0KwPG01SyDp8iaTdOK2zwwCYU5yKXuk+3
         WFAax2rqpK1AodrjZvbBNSBo5O2+0p6WIz6TNyS8dEiOE5nNJzBsEgrNAYzM+f4dtmk2
         DCneTLcmwkaaZqTR2QuILFIhefRAxXn1TUWaW9aY/zhVjtCqxQTbJ+5Ly8JdTz7WXid4
         KzfXl+eh1i87mFhrYnarcqNLanWzLdD9Sa5q1F977IfsW92KykV/V5NZZKKnbeQYFfwO
         jWQfAJCtmEew/J04OuntWiGrCG8BNfavfbTgNkhKNu/Oh7ZbmpxYO+nBRKuyGeuX/9yZ
         YY7A==
X-Forwarded-Encrypted: i=1; AL+hErFXcCa7WfYviEnJ+mzL4+a90lhkGqGQxb9mbqrpKgtHaPRkTsXtupxqctePwH/5Ig5YsHBORDUnFEGo8OTxL0I=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/M5vrQzYywTgxXRcd+o9vDMlG9fRvzi1mIBnkknUBow8XN4WS
	Fhicv/7l/k+ZvSHff2ibLFqprnZGyGqYHcdpqBvc8/+4Ph13DaG21DQv
X-Gm-Gg: AZFdTZf927/2nR/6oiMOHbHcQ0xr+A0tLeYgFqQ7cyIVbr+SpEUpdcLtIg5xmlIHJ50
	4l9uqSC6xfxqerd5DeCte4j5dfWMAJvjJ45CRJnaYCPWbFsQM7ekZNebmFIbIYfd+js1VsjGHLX
	/bfyo116Ou0djr8O7TTdXxNEcJA1po60THoW0r4/v4kPoEKmfSZVNU+jjO/YFt/rRa/xFPDp9tN
	aIinHie4uPau1Pts4ovUCJGbga19D8fLY9+Zk/h9NR+pqhMbLNVnvD+7j5Bp15h7LtgqUhkhzja
	q/c0SyGgcB4pQ+FXYxGbgzypXdcSB0J02sw5D/Yd/NvgwBA1/LBdEXAx9MtidaNVeMiYiuybuSl
	EEeo17cnLyu6IiO8tkk8+XWRJvvIjeREprEGlmXWPlTgeNFkQSrDEEOHGd95442ZyX45OJr+SAz
	sG1TYT+ezLtGJXNE5vc9g6xT8Dou5PERCqp1Pb0uBu3CpoSObsRw5VorqQgf3NRRPMvrsrMH2cR
	y36YvbEE6tpS96W0VfIy0u3EEFv4l6AXDAf+yZ2FsA/CusBGJUq5uMpl6Ij9uCf3qw0sFqCaeLc
	/Sz76Aa3AUBtQ8KdMK6i+ILOm3Jz73hVB0nmF6EtaPVpX4c=
X-Received: by 2002:a05:600c:524d:b0:4bc:541:3765 with SMTP id 5b1f17b1804b1-4bc06bd562amr14866035e9.14.1796675712509;
        Mon, 07 Dec 2026 12:35:12 -0800 (PST)
Received: from nixos.tail416d29.ts.net ([46.56.66.94])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07e63626sm1678625e9.3.2026.12.07.12.35.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:35:12 -0800 (PST)
From: Mathew Kastrama <mathewkastrama@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Shuah Khan <shuah@kernel.org>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org,
	bpf@vger.kernel.org,
	Leonard Lausen <leonard@lausen.nl>,
	Mathew Kastrama <mathewkastrama@gmail.com>
Subject: [PATCH net 2/2] selftests: netfilter: cover IPv6 FIB throw routes
Date: Mon,  7 Dec 2026 22:34:38 +0200
Message-ID: <20261207203438.433842-3-mathewkastrama@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207203438.433842-1-mathewkastrama@gmail.com>
References: <20261207203438.433842-1-mathewkastrama@gmail.com>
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

Extend the IPv6 policy rule checks in nft_fib.sh with a throw route for
the probe prefix in table 128. The rule lookup must skip it and resolve
the source through table 129, like "ip -6 route get" does.

Without the fix, the FIB expression stops at the throw route, the
counter for the expected output device stays at zero and the check
fails.

The test was drafted with an AI coding assistant (Claude, Anthropic).

Signed-off-by: Mathew Kastrama <mathewkastrama@gmail.com>
---
 tools/testing/selftests/net/netfilter/nft_fib.sh | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/tools/testing/selftests/net/netfilter/nft_fib.sh b/tools/testing/selftests/net/netfilter/nft_fib.sh
index 25e13197f..a29596652 100755
--- a/tools/testing/selftests/net/netfilter/nft_fib.sh
+++ b/tools/testing/selftests/net/netfilter/nft_fib.sh
@@ -926,6 +926,11 @@ if ip -net "$nsrouter" -6 rule add pref 100 to dead:1::99 table 128 \
 		ip -net "$nsrouter" -6 route del table 128 default
 	fi
 
+	ip -net "$nsrouter" -6 route add throw dead:1::/64 \
+		table 128 || exit 1
+	test_fib_suppress "continue after throw route" veth0 || ret=1
+	ip -net "$nsrouter" -6 route del throw dead:1::/64 table 128
+
 	ip -net "$nsrouter" -6 rule del pref 100
 	ip -net "$nsrouter" -6 rule del pref 101
 	ip -net "$nsrouter" -6 route flush table 129
-- 
2.56.1

