Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.90.191
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458175;
	b=wDayFc7EZfYRvPMv0r0R3gdscz7hEwgLb0yXz3s9g+2dsE9EghaExMBKB/xMLbr9he4J
	 1eDhW8qAMF7juPgVc8KHKvLt+2eApxCa+8FZJ6sLDT4lLzcJbClRHmHYMzZOXtZaRjab+
	 09ICJh7y2NmxAotcqb34oXaPVa42zizEzKR61WxP6hMioeSiak46p30LeYNEo+k2bpXsk
	 6WOvjdrGVBgbtzn90YFCZJJd3DR7Why/JM/XOYBCtUxzM5NwmBPiOeMmwz4srX39hz1NZ
	 ECRcyi+gUTegkWqLEATgG+jIoKVmJd1hAPWFA9z4+q5PBgrf3KUPnCodMy5XFGCHjFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458175;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-JNJ;
	bh=FzuzxOkJf84s8NtBEk97G8+q0uo9SHHY0+jyrLzbOno=;
	b=MtiX72ZcZXxML6Xv13jaxoIIQCpmur7KzdVgCDH7waiuElRtX4bOeDghE52dptSmj288
	 vGnbX3T/fdZOgKGPPRwxbFmDG6XF2N+1q+Ffx2b7ihQGFMHvT/sCJxkdAOh4qPrM+iGuY
	 DCcU50s2gQBRUVX+Im8yEnv07NT2U7cCezBOfnF/IV883S3GDTJ28sDNSjPYi8CgFY3wr
	 bsHafjrffI8EgFUFu4KXvVeLsOdmXFohhWhTGlqwTiltjZZF8BAJ8r83JQaYfe239hpGD
	 vnvpvb4VT9i/5ieB9scAM0gwXQNIJL77wwgs2kccy3jQfvqq4IJ5/WrB+47FZylPqTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=verdict.gg;
	spf=pass smtp.mailfrom=verdict.gg;
	dkim=pass header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b="laX0/nb/";
	arc=none smtp.remote-ip=57.103.90.191
Received: from outbound.ci.icloud.com (ci-2006f-snip4-11.eps.apple.com [57.103.90.191])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D663606A68F
	for <netfilter-devel@vger.kernel.org>; Mon, 28 Dec 2026 11:42:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D663606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=verdict.gg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=verdict.gg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=laX0/nb/
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-100-percent-8 (Postfix) with ESMTPS id D37F018004BF;
	Mon, 28 Dec 2026 11:42:52 +0000 (UTC)
X-ICL-RepId: 01a2bc75-e527-7027-8d2b-95d8bcf67d35
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=verdict.gg; s=sig1; t=1798458173; x=1829994173; bh=FzuzxOkJf84s8NtBEk97G8+q0uo9SHHY0+jyrLzbOno=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=laX0/nb/e5hsYczK8RB4OxEoXF683VqiOFUm+c0PfA1KzwNVJV63GCsEf7EPZ0raTvh+KMGB3Qri3iGqk1jSS6/klvrmXgzGU039jHwRJIJoiz4D5RuNsadtLaV6fJ7OQLvfM/okazjPXTRTSblT80XV8SDXGpXuvc2Ejo1pfeLhJq0ohjAnaDWGg7pBdykOcvk3XPu7hDvsiDg/gCGnFMH54CDKqTNbO7MaQalMs7TGNPFCvf9a+Hf4AuV+OltFtRrK7M6pog1znnjToVXlnS6NfJJSUjYntpa/GcYcmUFv8tSe8VRJRT/d6J5caSU5OaUsVEZJfIhYu+Msb7bUJA==
mail-alias-created-date: 1621344842221
Received: from DelNac.mail.msk (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-100-percent-8 (Postfix) with ESMTPSA id 20F9018001E3;
	Mon, 28 Dec 2026 11:42:48 +0000 (UTC)
From: Vladimir Vdovin <deliran@verdict.gg>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Aaron Conole <aconole@ovn.org>,
	Eelco Chaudron <echaudron@ovn.org>,
	Ilya Maximets <i.maximets@ovn.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	dev@openvswitch.org,
	linux-hardening@vger.kernel.org,
	fmancera@suse.de,
	jamessawyer@outlook.com,
	Vladimir Vdovin <deliran@verdict.gg>
Subject: [PATCH nf-next v2 0/4] netfilter: nf_conncount: reduce list_lock contention at the limit
Date: Mon, 28 Dec 2026 14:42:27 +0300
Message-ID: <20261228114231.35807-1-deliran@verdict.gg>
X-Mailer: git-send-email 2.56.0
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
X-Authority-Info-Out: v=2.4 cv=JqtkP84C c=1 sm=1 tr=0 ts=6b324b3d
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=wbbCu9YnSpm8ZdSLOl1R:22 a=__9QxtVTdCNDNBp0H-tI:22 a=VwQbUJbxAAAA:8
 a=UqCG9HQmAAAA:8 a=MqbSS0WUpPlG7bheQ7AA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0NSBTYWx0ZWRfX2uZ1YEi2t/zE
 cPkhYJ+UjO8QH2PbMUfMkmeIK4eRbXlPxvsjFhdpPXiTCOfeyhe2xGtmuuNH1jeyUkw18FtT0iP
 43p/BFjp3xomzn9XwVZXEPNYe/WMzbM=
X-Proofpoint-ORIG-GUID: tblMbCnO8w1af2tyv9pTK7Nr3clnwa-Z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0NSBTYWx0ZWRfX8+w5hWa4BhU2
 Fjz2DqtpnKAlFL4oY6+cYdLfDY5q+NIypy0eJdQnmWMJY74zmi50V+GBZF+AFr1qr8W09r6eAra
 FVisZsxgBuuK2L/1T8n7FsYgqsp6EgdWss6lkYkdUkui9CwWWT3XO76dPAV5Dy9J0Mz/haLmQEK
 4+sWgsdXyGzuabd3tYoag81HyREgmNFhwJyx4Z6CVVZoV3wBPTzOvFKFWwjNhRIcTOzyJH0SBRi
 v76empOZtS+1J8JvTPWtRa+KWbvOcNKqm1IRSpsyeBBHf+0Evr09iTyUAuZadTERNI0iJ7pauZz
 Cigv7aJcCa5d3rhhFTYcKDfgrzJZlbrDt48lbYqYaXYb4dfLwsFhgObm7XzVeI=
X-Proofpoint-GUID: tblMbCnO8w1af2tyv9pTK7Nr3clnwa-Z
X-JNJ: AAAAAAABUBgdGtFXtb+Oik71rx/CsZIoTTKe4kZPDDoKDn2iUd4qSHcJByhdpPENRilidy
 109NIYvt9CpysaYNIQPXrP956lBcWMAGaaEPBGMCTzNtpYy7tVjvCzlJ8G2OHEUmIIyRwa
 xV8N5Fpc9BQDT22YToDtJcl/iyF+iytnzc6Lkx4xRQj/XD7JsrVCr4M1OphtCC+QHeWbG3
 mSLYtSK/fHlG7Njvhtk5u79eHOFwb5IbOWwzBso0mD3lhq2BxO/jKYaO+84Zw/qqNv98c1
 qlhR/8frtOuZsr/4AZ8Z8kAf9F51SSsKLxYkqkkpAkWkzsIHOq1KQCE8ewuUwFHI9IVGdO
 9pRkAzjTonHIlwfHLFC4QXoUajW+05x5wHfnTp/DUGuokQK0a9xTo3lowVpatyJ6afAwHB
 xgloVJwm7fA5bTHP3sj7Op7FzlI2Hlte/nhLgsVHz8ijebPApfCQ1VuNUaRpeoj7BJUQ9i
 ops9l6pmzFk+CebGmxU3XOEY9oFQJoRogUaVUrV5p7zbF6JMHZet5XdZ5zVsSvtJDAPsxe
 IAzI4hGk/L6PdZ3Rl9vwPS2clWqGwQEGsglxgFVL7DuVEnRr1FKrYu0P3gK/AkrhljzWzT
 WkMb/5Egrpg88FhJ6jlAPXEknZ8aXXrdl2DWa0EzwQRrZhqD2yxfQ58p3+cZkCugU4vvlQ
 w9VXj3y7y2QOknL5pNuW0ykdohrSrGBNfrFNGew+G7phREMJo2xCGwFX5H/qiwiJ9bQoa3
 YhYQBiwSHEc3TPbfBquVxjtPqrWL607VUF0b4jfY56jXpOe2E0aIdqlTcAnrzMWfuCr09S
 7dainLXDzMlh26Z9goAIExngOhQF2xQQ8Z/8BUD31NAzpF+ymWFVbnXUePRzOpUlOa/hiM
 bVe3Cx1aFLH0muHerc0RU5ahKGDiBT1Fh8n0suWVIvBRnfevblfDkimcbhYFXDRvgJlqZ5
 zdAHk+qxHUui1Rrlj0C9pvl1B5R+QacPoFgzESrdXq9gqYHbBbww+gB5I5daUErJDqb3xW
 8xqgJbuUR6jnSXWTfqtTclaDxG/s3urWi5SY98VVXrap32FVJMf8s2vYGi1M1ehY+Dq++7
 FLMddAsVOVa6SeT6x3HaDM1Gju+1dfnMXATqaQ/dUpKoOfuOeatqJQPbJi3iMYc5X0EV9A
 uOUivjGfxYUBpFcVOqCYj+oABJEuhDiMaF+com/Lobzdg8q7eMF1W1yZ0uYOa2E/Xhlc/E
 JfPBLSScvHbhPkO+0OWxk62jqwSVxBc7gY8iO2qZrIdeZxZrabvRgLOmK7EomgPX/8Edoj
 WiqeMdMgU8VdW/YDnVw3qpJEYgE+/4yr8mMWJKnZrmyE1wx+K1KBnlpqCUYj3Lxd0jEhQm
 FPcEQA3PG9Wk+12sPvpNvYjCdS2IqSRhm3WjqA2bB/9CDOSoO8MMfVf2dtaMV+6sJI0DJB
 Ar

On a 128-CPU hypervisor with 64 RX queues, about 2 Mpps of TCP SYNs
to one VM filled an Open vSwitch zone limited to 500,000 connections.
The host became unreachable.

perf showed 96.82% of all cycles in native_queued_spin_lock_slowpath,
almost all through nf_conncount_count_skb(). With v2 this fell to
9.15%, mostly in the slab allocator.

All connections in a zone share one list_lock. Even at the limit,
OVS takes it to record connections it then rejects. GC can look up
all 500,000 live entries under that lock with BH disabled because
only evictions count towards the budget.

Limit GC to 128 entries per pass and skip the trylock if GC already
ran this jiffy. OVS checks the count before recording a connection
and again after insertion in case another CPU filled the zone.
Below the limit this costs one extra lookup. The nft and xt connlimit
matches still count connections above the limit since a match need
not result in a drop.

Sizing the slot array by CPU count, as Florian suggested [1], reduces
lock sharing between different keys. It does not help a single zone.

Changes since v1 [2]

 * Save the GC cursor separately to preserve insertion order.
   James Sawyer [3] found that rotating the list slowed down
   repeated packets of the oldest unreplied UDP flow.
 * Pair the lockless read of last_gc with WRITE_ONCE().
 * Use kvzalloc_flex() for the slot array.
 * Drop the OVS logging patch.

Testing

I compared v2 with nf-next at 52ea7895c537 on arm64 under KVM
(4 vCPUs, HZ=250, lockdep and CONFIG_DEBUG_LIST).

I used two netns connected by veth and this nftables input rule.

  ct state new udp dport 5060 ct count over 60000 counter drop

With 4,000 unreplied UDP flows, both kernels needed one lookup for
a repeat of the oldest flow and 4,000 for the newest. For each flow,
timings were similar across kernels.

I counted nf_conntrack_find_get() calls for the next new flow, then
timed nf_conncount_add_skb() for 200 more flows added 10 ms apart
so GC was due each time. Times include probe overhead.

  New flow, GC due              base       v2
  Conntrack lookups             4000      128
  Median time (us)              1009       66
  95th percentile (us)          1230      147

OVS admission delay

Expired entries still count until GC reaches them. In a full OVS
zone of 100,000 connections, I retried a new UDP flow every 1 ms.
After freeing one random entry, median admission time rose from
25.5 ms to 1.34 s. After freeing 1% at once, it fell from 2.86 ms
to 0.25 ms.

In a separate test I freed 10 entries and tried 10 flows every
10 ms for three seconds. The base kernel admitted 2,960 of 3,000
new flows and v2 admitted 632.

More frequent GC could increase contention when all entries are
live. I'd welcome feedback on this trade-off.

[1] https://lore.kernel.org/netfilter-devel/20260413123712.42993-1-deliran@verdict.gg/
[2] https://lore.kernel.org/netfilter-devel/20261117115308.95134-1-deliran@verdict.gg/
[3] https://lore.kernel.org/netfilter-devel/DU4P194MB2971BF001962DD268C485FB7A726A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM/

Vladimir Vdovin (4):
  netfilter: nf_conncount: bound the number of entries examined by GC
  netfilter: nf_conncount: check last_gc before taking list_lock
  netfilter: nf_conncount: size the slot array by CPU count
  openvswitch: conntrack: check the zone limit before recording a
    connection

 include/net/netfilter/nf_conntrack_count.h |   1 +
 net/netfilter/nf_conncount.c               | 101 ++++++++++++++++-----
 net/openvswitch/conntrack.c                |   9 ++
 3 files changed, 90 insertions(+), 21 deletions(-)


base-commit: 52ea7895c537e60cb3b6e15831ab729d3f9fac2e
-- 
2.56.0

