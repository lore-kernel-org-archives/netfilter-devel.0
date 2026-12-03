Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288795;
	b=PWSc3uNAdOwMj1dwvWiC8JleQViKLABO9LSVIH8EcveALaMFNJJSqL+DG9cTt1Q7/EmG
	 Oe93vxw3V1bm9sNPfAuzuOnw5EQscXTkuYJTRHOXHcBzYvqotFIz2209bQYC5I9+fDd/f
	 6eFcgTL9osGbK66h06138dKyw1SWLuF602AABIr15gi4WEa7OhfVjJX8SLUDJUeyQW6ud
	 KzsDP6yQVNHRDnABgIkQ8IZMC607V94bjVa2iDpF/sG8bwjQRxzMs1NED38l4LPQEnYMR
	 t1SCnqhIIj93K6mQBrujmskRC3ItrtAA4bWYsaHEmxs7OtmUSQvIyT8Y1LmcfF+5TPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288795;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D/FcfoGEwhFqZvDs8yCjH8gLSphF+RkyqwM2boZH3Jc=;
	b=sE/KfPG6aywWN4ZK+4pr7Z5BImOpH2GB2Cb2BMTAuoViq9PODOus0KzCEZFMzMVWvRAP
	 Z2Vq558y0j1Higlx97XHtUUAvEXW7RTZLX8yZ+kjAPncD2aYC1JAnVwjPDXWAcBkasAdG
	 KBRbOnmUhykdrmkadwi/dV5y3FtXeB36X/+GqbO5KiLLvNhIROwHdTBgHuzx8YZaXDBxo
	 5aziMU0zLnLXeSzXC9uLf6Pdcn1SRIusaRHVf86LpM3l/CkSDLbSgwFD5tMYDuwW2Kxow
	 6pUFDgBY7vQXV7pXFFintQbQHLugXvV2RRugwqkbwIr5lA3PfMFGUGHsvo/xphQ5jOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=Nr0IwmTx;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CD59E606A322;
	Thu,  3 Dec 2026 09:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD59E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=Nr0IwmTx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=Nr0IwmTxJLAT/KGR8/udRBbS6JcNnoSMiXdGl5VgoqS/zakxhGxlJtJlXleZFBlhkrvcrzOyTYPCT
	 rZbNbulTWvS597hpatM5dM5S3Dh37da2CYUvtADCYoerulOeb/yMcDrwjYRlT2nwtyYv0jH5HHQkgq
	 e41WlHAFQPmXAbLk=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app04-12004 (RichMail) with SMTP id 2ee46b113116455-3a272;
	Thu, 03 Dec 2026 17:06:30 +0800 (CST)
X-RM-TRANSID:2ee46b113116455-3a272
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr01-12001 (RichMail) with SMTP id 2ee16b11310a2f6-6529a;
	Thu, 03 Dec 2026 17:06:30 +0800 (CST)
X-RM-TRANSID:2ee16b11310a2f6-6529a
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: pablo@netfilter.org
Cc: fw@strlen.de,
	phil@nwl.cc,
	netfilter-devel@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	lvjunyu <lvjunyu@cmss.chinamobile.com>
Subject: [PATCH v4 0/2] netfilter: Fix stale outer UDP checksum on VXLAN encapsulated packets
Date: Thu,  3 Dec 2026 17:05:51 +0800
Message-ID: <20261203090554.158077-1-lvjunyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261008054228.752274-1-lvjunyu@cmss.chinamobile.com>
References: <20261008054228.752274-1-lvjunyu@cmss.chinamobile.com>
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

VXLAN and other UDP tunnels can carry locally generated packets whose
outer UDP header holds a complete checksum in the LCO (Local Checksum
Offload) state: the skb is CHECKSUM_PARTIAL and non-GSO, but csum_start
points at the inner transport header rather than at the outer udphdr.
When NAT rewrites the outer header of such a packet, the incremental
checksum helpers either update a value the NIC later recomputes from a
stale seed, or skip the update entirely, so the peer receives packets
with a bad outer checksum and drops them.

This series fixes both NAT paths such a VXLAN flow can take:

Patch 1 fixes the classic conntrack NAT path (__udp_manip_pkt()).
Patch 2 fixes the flowtable software fastpath, which a flow enters
once its conntrack entry is offloaded, and which would otherwise keep
corrupting the outer checksum of every packet after offload even with
patch 1 applied.

Testing (netns + veth + vxlan + iptables MASQUERADE --random-fully):
without the fix, the first TCP connection through the tunnel always
paid a ~1s SYN retransmit because the SYN-ACK was dropped for a bad
outer UDP checksum; with this series applied the first SYN succeeds
and no bad outer checksum is observed.

---
Changes in v4:
- Patch 2 is new: it extends the same LCO fixup to the flowtable
  fastpath (nf_flow_nat_ip_udp(), nf_flow_nat_ipv6_udp() and
  nf_flow_nat_port_udp()).
- Patch 1 is unchanged compared to v3.

v3: https://lore.kernel.org/netfilter-devel/20261008054228.752274-1-lvjunyu@cmss.chinamobile.com/
v2: https://lore.kernel.org/netfilter-devel/20260921130312.686493-1-lvjunyu@cmss.chinamobile.com/
v1: https://lore.kernel.org/netfilter-devel/20260920074543.525572-1-lvjunyu@cmss.chinamobile.com/

lvjunyu (2):
  netfilter: nf_nat: Fix stale outer UDP checksum on VXLAN encapsulated
    packets
  netfilter: nf_flow_table: Fix stale outer UDP checksum in the fastpath

 net/netfilter/nf_flow_table_core.c | 16 ++++++++++++++
 net/netfilter/nf_flow_table_ip.c   | 34 ++++++++++++++++++++++++++++++
 net/netfilter/nf_nat_proto.c       | 30 ++++++++++++++++++++++++++
 3 files changed, 80 insertions(+)

-- 
2.43.0



