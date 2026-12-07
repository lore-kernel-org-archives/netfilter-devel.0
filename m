Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675711;
	b=4fXUTb0CC0EGrZt5ntBn/bZrtMMcfcA6fNZdL4BMEEfNHJIpgCVAn66gYa46g8c6qCM8
	 i0RtzyXHL582jreQTujEV32j8aChwWuUafzX/2dNafMjqWbgcsuXliIofiUAZxSMwAziG
	 Rx+ZPJWGemDGB9J2YHtRB17/NLGRacgSwpA4jeyRFMJU6G5ZeJFBpmWv7qD28AnHHnFuJ
	 C8/04KCG/OHkn01Igz5+xwTrsSWzC29Ke5KOssHcYLLON8H0Qh0V05/FTWec+8A4CuNqH
	 eFFS13Hl7FWbbItYZnOdwsylTVmyecx1cMKvoij5ve7XMsciKPBph5ce6jPc2x71G7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DAd2pFfvAiD6FP7Vc5D7Szx5KRWf2FQBUJHG/4AaHhc=;
	b=msMVjBP6zL2ce4MAAN7XRmm41BKJRfIrUS1mkoNgJHg/GVtF7vRn1AtxgaTlvlrtXknR
	 Mt8Kz603c09KH2dhDyRsOP+hHaLncY/ZBcPkmgNwGjDrp9jWFR10OoQDrY+RFimvivEaJ
	 rIDT2T2WwPMOE626J7NYfv4fB/X1ldp3dSr27ZAvfx0BI6jV9bS0XuS5FVWT3LdVcy+/6
	 ZIUun18RpuK3H1iwq2TiZm5gon7Uk7QQV+kIXnGX9Zpycp2+5YOpq/8Jf+l7W5+w+Yp9S
	 A4/qJEoS2rnmovI4rdNxw3HRNKFwuoO9LntcQeCiXB0+JK8jk8lsWZH4sHDJrRQKR7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G+QB2dvI;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43151606A31D
	for <netfilter-devel@vger.kernel.org>; Mon,  7 Dec 2026 20:35:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43151606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G+QB2dvI
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so2579635e9.1
        for <netfilter-devel@vger.kernel.org>; Mon, 07 Dec 2026 12:35:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796675710; x=1797280510; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DAd2pFfvAiD6FP7Vc5D7Szx5KRWf2FQBUJHG/4AaHhc=;
        b=G+QB2dvI22Dxl1XR59QuAMJBllFY3GcEDb1qok2miU2tWZLTlaA7ADqlDSN7+3e2Zy
         76PAG/yRtiqrMlwbkYp4WOEYzm+uzp7E3Ku3W9PmLu14ipXy5HW0A3Ai6mF9eXQ09B7/
         +sdOg5bJB8wS7bWwklHHEFEG0JeeMin1LFBfV0jfM/RdJB+Ro/hR9Z8ghjzAuHfypCoG
         zL66E+glz2h0gR5AbOaqWgf+EWf3nfmWgdANnc+s52FBi3FqvuG2dCDVRRwtqbZ3whms
         5iLw5BSZ2bP1kd+pahRyJLaoDxvyOxDgPOPSh1nnPGCmhukJx+0lUTycXjy+uyhTjU3O
         lbsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675710; x=1797280510;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DAd2pFfvAiD6FP7Vc5D7Szx5KRWf2FQBUJHG/4AaHhc=;
        b=0XmGqUZMVLxjkv9sp4SNziEgewt+d5aDw0YrvOL9k/JFc80KVlqeZs718prgPzh1fE
         Fz+kK6g59X21XY1ci4B/ZL6Me4+GEGIadoE3LSYFYAsEL3/nc3JdE00hH1Y9He7j1peG
         anPAOt+Xx9DOlWGlHCVjspdcwuXwSQ9FpX8gmgL1SSAE9hfkzIQd4yghscgj4MWDJTMq
         jMb+wN+miwopkcRGAkJ/92yOAGSIehKva+sed+fPKPZ79QgVeivATSu7o90zpH1yoH6O
         rDaj7NvMMe0KPaJfLKqd69CXUjToMRoaVQ0Ai/nsidd8Wib6pgiZuO8To/m3yznETRQ7
         9sXg==
X-Forwarded-Encrypted: i=1; AL+hErEj5o18QQQoIKeNmvCv9GQXYOAKKB3IsY/wPKT1NtqOwnC7CMHrm4ZtmbN92YEbojSwbYmmKU0JJn/J/h7dWQM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zlYft5ZgOs266UUdKYWwEjbA2OpZYhq4NwUCKY21clTONf+M0
	5WxMPqtgnri+NmnyFhKF9AGRn7TTCVa272Rs4d9IIvdUfFeT5p70O5JODQj44ciA6Me5latC
X-Gm-Gg: AZFdTZeiG/8cwXmCleOFbGGyPdTTYf7XKMfbKHNTkxZ61jgsS73TxDe3oUNePOvMhCK
	uO8nvgN7G+jITf2w5ikbOdtSkFKiZ8DmHrRyzO2LkI9EJMX4rajiPhNqotxYJOmf6ZDdZqB0b4H
	sIspsvA/ynd5kkcdEPBo/14mpsZxU+IjZzLj/NYRyGiJm1HmQ1yDAgPpqY939EZFj45L0GcT8Pi
	Dm+nTw626hqCLhVLEUplQ/X9IHzYmiFeZwi0Y0t/2FCzYYdRN7GmRXCGA/703I+pH5LiAKKlCIs
	nlo8s63DQEqkIBz7HZxbeKm7Nnv3Ec1F8bic84yhMWj0To3iq0XOuHqwtEbn63Vwjyz9cliAhhu
	pwpsQlIkFY+5tbTO9RTd40e+bjWWcFIQKfkN2tP0Xfd1Ld8PnXfwt3xPaIc5zPGXHqe97S09Odw
	XjE0wHIp5v4QF7z0v012Np17AG1ia4YtI124P5krdMdYQ6AwlfMqEPmNHAn/chebQNkQVYKwon9
	W6uiepnGzgUJPMhDtr3MzGKKk6eda42CV0PNQYdFD8GfR0buUKStgqR7/fK8/uL+NKvd4KPh5EP
	hHTsWAAIzltYwB+/+r5Pzc9UW0utMIaP1IOb2ztpdfDYOmQ=
X-Received: by 2002:a05:600c:6206:b0:4a1:c27d:e1a8 with SMTP id 5b1f17b1804b1-4bc06bc10f7mr13258505e9.10.1796675709605;
        Mon, 07 Dec 2026 12:35:09 -0800 (PST)
Received: from nixos.tail416d29.ts.net ([46.56.66.94])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07e63626sm1678625e9.3.2026.12.07.12.35.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:35:09 -0800 (PST)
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
Subject: [PATCH net 0/2] ipv6: Honor throw routes in fib6_lookup()
Date: Mon,  7 Dec 2026 22:34:36 +0200
Message-ID: <20261207203438.433842-1-mathewkastrama@gmail.com>
X-Mailer: git-send-email 2.56.1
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

With custom IPv6 rules, fib6_lookup() stops at a throw route and returns
it as a reject result instead of continuing with the next rule, as
ip6_route_output() and IPv4 do. Since commit 1c32b24c234b ("netfilter: nft_fib_ipv6: switch to
fib6_lookup") in v7.1 this affects the nftables FIB expression, so an
rpfilter like "fib saddr . iif oif exists" drops IPv6 traffic from
prefixes that Tailscale (exit node) excludes with throw routes.

Patch 1 makes fib6_rule_action_alt() return -EAGAIN for RTN_THROW.
Patch 2 adds a check to nft_fib.sh next to the suppress_prefixlength
checks added by Leonard Lausen.

Reproducer (run as root, uses two throwaway network namespaces):

  #!/usr/bin/env bash
  # Run as root. Works in two throwaway network namespaces, the host network is untouched.
  # Prints PASS when the IPv6 FIB lookup skips a throw route like IPv4 does.
  set -u
  r=fib6throw-r a=fib6throw-a
  trap 'ip netns del $r 2>/dev/null; ip netns del $a 2>/dev/null' EXIT
  ip netns add $r
  ip netns add $a
  ip -n $r link add veth0 type veth peer name veth0 netns $a
  for ns in "$r" "$a"; do ip -n "$ns" link set lo up; ip -n "$ns" link set veth0 up; done
  ip -n $r addr add 192.0.2.1/24 dev veth0
  ip -n $a addr add 192.0.2.2/24 dev veth0
  ip -n $r -6 addr add 2001:db8:1::1/64 dev veth0 nodad
  ip -n $a -6 addr add 2001:db8:1::2/64 dev veth0 nodad

  ping4() { ip netns exec $a ping -c 3 -W 1 192.0.2.1 >/dev/null; }
  ping6() { ip netns exec $a ping -6 -c 3 -W 1 2001:db8:1::1 >/dev/null; }

  ip netns exec $r nft -f - <<'NFT'
  table inet rpf {
  	chain pre {
  		type filter hook prerouting priority -1;
  		fib saddr . iif oif exists accept
  		meta l4proto { icmp, ipv6-icmp } counter drop
  	}
  }
  NFT
  # Baseline: the reverse path filter passes both families without custom rules.
  if ! ping4 || ! ping6; then
  	echo "baseline ping failed, setup problem" >&2
  	exit 1
  fi

  # A throw route for the local prefix in a table consulted before main.
  ip -n $r route add throw 192.0.2.0/24 table 100
  ip -n $r -6 route add throw 2001:db8:1::/64 table 100
  ip -n $r rule add pref 100 lookup 100
  ip -n $r -6 rule add pref 100 lookup 100

  v4=FAIL v6=FAIL
  ping4 && v4=PASS
  ping6 && v6=PASS
  echo "kernel $(uname -r)"
  echo "ip -6 route get: $(ip -n $r -6 route get 2001:db8:1::2 2>&1 | head -1)"
  echo "IPv4 rpfilter with throw: $v4"
  echo "IPv6 rpfilter with throw: $v6"

Output:

  kernel 7.3.7
  ip -6 route get: 2001:db8:1::2 from :: dev veth0 proto kernel src 2001:db8:1::1 metric 256 pref medium
  IPv4 rpfilter with throw: PASS
  IPv6 rpfilter with throw: FAIL

  kernel 7.3.7 + patch 1 (and 94df5595e31b)
  ip -6 route get: 2001:db8:1::2 from :: dev veth0 proto kernel src 2001:db8:1::1 metric 256 pref medium
  IPv4 rpfilter with throw: PASS
  IPv6 rpfilter with throw: PASS

Testing: on unpatched 7.3.7 the reproducer gives the output above and
nft_fib.sh with patch 2 reports "FAIL: continue after throw route".
On 7.3.7 with 94df5595e31b ("ipv6: Honor suppress_prefixlength in
fib6_lookup()", which 7.3.7 lacks) and patch 1, the reproducer passes
and nft_fib.sh reports "PASS: continue after throw route" and "PASS:
suppress default route". The fibif4/fibtype4 checks and "address types
match (iif not in vrf)" fail in the same way with and without patch 1
in my VM, so they look unrelated.

The analysis, both patches and this letter were drafted with an AI
coding assistant (Claude, Anthropic). I reviewed them and ran the tests
above.

Mathew Kastrama (2):
  ipv6: Honor throw routes in fib6_lookup()
  selftests: netfilter: cover IPv6 FIB throw routes

 net/ipv6/fib6_rules.c                            | 3 ++-
 tools/testing/selftests/net/netfilter/nft_fib.sh | 5 +++++
 2 files changed, 7 insertions(+), 1 deletion(-)

-- 
2.56.1

