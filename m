Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.143.172.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232744;
	b=mXYOB7zY5y2I4Pm2bD+WIlpsYJnSzkBUyJA7DfvMKWoWY9fOAZX47jlqvg6t+5ook/nf
	 eSSE6DDq6T6USnHA3OVbonGifN6OKMRVyCiXk+8Qa9ELOr8bZCvpV1civcTJWCpY8il1v
	 +VF7W2Vl/OZxCUEOP2MF4xlHvhJtiTWstD4Ygv50A3B0RPGDTHweu9lPLloHoz+IP/1Te
	 lYu+tmqzYCW5uCdTK9Ury4MSVLfACM8RPQdhymTK7FTtuxLYJu1IVoXD2S4cn2b1Vw5wL
	 gc7AZMMt2fIDkArSXO7zMEOWWiy6sqMoDyFIHuTWbTNaB3+amefJFF7xZSRTYA2WxFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232744;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Bar:X-Rspamd-Report:X-Rspamd-Score:
	 DKIM-Signature;
	bh=DmerrrLC0N2PG6/O+dZcITqqYmuMw0y+I03Ph3SvPw4=;
	b=GqtfCc/ZH/o2amaOt0nYTC1cHRkMnZ9dGe8OGo7mP2dbtk63ctDVthU6r0RC7X8acjDk
	 TWF49m5mycvUjlSRtA1KM/PmDP5jnPnXMN1szknVO5Ra0a96w8zoKwGe6oLiex9dWNkwY
	 VjrgUfkKxNjsimh+1IBbALxNRg0ufQgCrBD3Bn+es5zZrtoUbZrJchkq4+ZevoLQ1rjpM
	 x5Eldf+jS2OR8hNBFSM9H3LtzOI4DgRx8vG9KkNCO7a9R8E9oglP1CtjfesE9g4mT11EZ
	 YIgUqYTG8PV2+pDuG+Esw/HhTVJoEM/p72AMbkI6eCukTkuawdwsWutvAwWIx95U8wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lausen.nl;
	spf=pass smtp.mailfrom=lausen.nl;
	dkim=pass header.d=lausen.nl header.i=@lausen.nl header.a=rsa-sha256 header.s=uberspace header.b=j6e+PM6h;
	arc=none smtp.remote-ip=95.143.172.20
Received: from mailgate01.uberspace.is (mailgate01.uberspace.is [95.143.172.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42083606A682
	for <netfilter-devel@vger.kernel.org>; Wed,  2 Dec 2026 17:32:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42083606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lausen.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lausen.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=lausen.nl header.i=@lausen.nl header.a=rsa-sha256 header.s=uberspace header.b=j6e+PM6h
Received: from devico.uberspace.de (devico.uberspace.de [185.26.156.185])
	by mailgate01.uberspace.is (Postfix) with ESMTPS id A110A610B6
	for <netfilter-devel@vger.kernel.org>; Wed, 02 Dec 2026 18:32:14 +0100 (CET)
Received: (qmail 20704 invoked by uid 990); 2 Dec 2026 17:32:14 -0000
Authentication-Results: devico.uberspace.de;
	auth=pass (plain)
Received: from unknown (HELO unknown) (::1)
	by devico.uberspace.de (Haraka/3.1.1) with ESMTPSA; Wed, 02 Dec 2026 18:32:14 +0100
From: Leonard Lausen <leonard@lausen.nl>
To: netdev@vger.kernel.org
Cc: leonard@lausen.nl,
	David Ahern <dsahern@kernel.org>,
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
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next 2/2] selftests: netfilter: cover IPv6 prefix suppression with a PMTU exception
Date: Wed,  2 Dec 2026 17:30:22 +0000
Message-ID: <20261202173023.17220-3-leonard@lausen.nl>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261202173023.17220-1-leonard@lausen.nl>
References: <20261202173023.17220-1-leonard@lausen.nl>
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
X-Rspamd-Bar: -----
X-Rspamd-Report: REPLY(-4) BAYES_HAM(-2.999999) MID_CONTAINS_FROM(1) MIME_GOOD(-0.1) R_MISSING_CHARSET(0.5)
X-Rspamd-Score: -5.599999
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lausen.nl; s=uberspace;
	h=from:to:cc:subject:date;
	bh=x8bm/fPaBX3yCPqU8Bj16u8dF3tAscTDs+7C6bRDjVQ=;
	b=j6e+PM6huq24471XkgSjsL/WGHNarZvZ0rZCb/nSUqihLwtneTVhAdFn36+B4nzKVgj7v3AV0E
	wESjQvVRQRvhllB2GU8cViz9gvT1db6aD04ZpoUSNNM/3UF+Atyt2Ywusx7UCqAuHK/C7LUhzsgW
	nZSaWXbecTG96DE9B6KFJdhiC7iVZTdDIs4FDLe/IICp7VBCNqp25t7DWXjNeGf+70nmSJjGfc2y
	1gIZm2my+0cMf5Yz4ALJ4Knfw6JfuQDsFLf3UP4oBvpnrn9olSs8/E2wRZgmh95njx4a7Ykhx0VT
	MDzIk2VpzLozJz8+fVx7krZIO1f/1RYxdnKXipsiMdgTKplkwt8mPhHuqplBCCDe057YdtFsqfFF
	CWVO6PyWXU0oszqtcR2d9YBWBI0EGkb4bQ/hX2Wo32l81k9PY3tz4/5Opug7K5nCqlmLTE14/1Zk
	CRLIyrcs+F0ZZeLJK7IStyaxLAFPp18QSTSHUK4YHJDe+PJn2/Cw7GnFK4JQSwAfssrfapnjoicW
	SvjOFAwVgu+W0WEoC4rLfszXxyMJRvIh1Lw24a/f8k2ZTDl1QAZF0ZRGK9nBwiYVaX959hOj8UO6
	TxcjQGtSFsEBY6nj0if+UGsTS5obrWPi6vERxL5QIrABqv3XU/WpqfvMzaXfisXHAv75YMlo2EC/
	A=

Create a PMTU exception for the first table's default route using the
existing peer namespace and an MTU-1280 route. Temporarily bypass
suppression while sending an oversized echo request, and require an
ordinary route lookup to show the resulting MTU before removing the
bypass rule.

Reuse test_fib_suppress() to check that both nftables and an ordinary
route lookup then select the later table. On the pre-fix kernel, this
new case fails while the other six suppression checks pass.

Signed-off-by: Leonard Lausen <leonard@lausen.nl>
---
This adds the PMTU case deferred from the earlier series, using the
suppression helper and six checks already merged in a0bf14e17fb2.

 .../selftests/net/netfilter/nft_fib.sh        | 21 ++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/net/netfilter/nft_fib.sh b/tools/testing/selftests/net/netfilter/nft_fib.sh
index 25e13197f057..175bdfa825c9 100755
--- a/tools/testing/selftests/net/netfilter/nft_fib.sh
+++ b/tools/testing/selftests/net/netfilter/nft_fib.sh
@@ -893,7 +893,8 @@ ip netns exec "$nsrouter" nft delete table ip6 filter
 # The router's logging RPF rules have already been removed here.
 if ip -net "$nsrouter" -6 rule add pref 100 to dead:1::99 table 128 \
 	suppress_prefixlength 0; then
-	ip -net "$nsrouter" -6 route add table 128 default dev veth1 || exit 1
+	ip -net "$nsrouter" -6 route add table 128 default \
+		via dead:2::99 dev veth1 || exit 1
 	ip -net "$nsrouter" -6 route add table 129 dead:1::/64 \
 		dev veth0 || exit 1
 	ip -net "$nsrouter" -6 rule add pref 101 to dead:1::99 \
@@ -907,6 +908,24 @@ if ip -net "$nsrouter" -6 rule add pref 100 to dead:1::99 table 128 \
 	ip -net "$nsrouter" -6 route del table 128 dead:1::/64 \
 		dev veth1 || exit 1
 
+	# Seed a PMTU exception while bypassing suppression of its parent route.
+	ip -net "$ns2" -6 route add dead:1::99/128 via dead:2::1 \
+		dev eth0 mtu 1280 || exit 1
+	ip netns exec "$ns2" sysctl -qw net.ipv6.conf.all.forwarding=1
+	ip -net "$nsrouter" -6 rule add pref 99 to dead:1::99 \
+		table 128 || exit 1
+	ip netns exec "$nsrouter" ping -6 -I dead:2::1 -M do -s 1400 -c 1 -W 1 \
+		dead:1::99 > /dev/null 2>&1
+	if ! ip -net "$nsrouter" -6 route get dead:1::99 from dead:1::1 |
+		grep -q 'mtu 1280'; then
+		echo "FAIL: could not create PMTU exception"
+		exit 1
+	fi
+	ip -net "$nsrouter" -6 rule del pref 99
+	test_fib_suppress "suppress cached default route" veth0 || ret=1
+	ip -net "$ns2" -6 route del dead:1::99/128
+	ip netns exec "$ns2" sysctl -qw net.ipv6.conf.all.forwarding=0
+
 	for type in blackhole unreachable prohibit; do
 		ip -net "$nsrouter" -6 route replace "$type" default \
 			table 128 || exit 1
-- 
2.55.0

