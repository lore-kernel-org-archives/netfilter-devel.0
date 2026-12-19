Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797641894;
	b=1BEle7q+8+hZQ4RAvsmnzYVmPhorPxPf49kps1abY3fAwLvgrYEyqL648EFSDIPuTQxn
	 pmaaLl1zezXRTiaSW92xKlDlv+BTD7Kc0YJWzesckVxAueJeEBUm87O2cmVvc9tGFyhWi
	 9lHQdnTaLnY0qcp8IWf/WWMlDhUZmiJ86C9upq4lIoA5xBQXTiVjU2YSNAMN+ZlJMFHhn
	 Qd91727HOp/y5y1aO1s0oBUeq6K3Ehq0FetcFIEZJsTv60NG1bZdDeS1CSFoGpDzIHy1h
	 /LqGxVNS6U0BGwCTplyK5w5s0pHMoZmXjfCuIwct93wnm4WOKtDDpowKf3mxw/TwDJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797641894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=drQDFlwuF43A1HnS+wILTATCs1t8H3V+DTs/gbgdLNo=;
	b=RvX8OksQsHpDurqOYPhwyr6mddHKD0G9bLT8mOUaKsl0eEo38t8yYSD/qAVODMs9aDp3
	 GPPoX0uThNXjeHED37j+tZinzWQohndR40mfVIjr9+HJW7R3UovVUTO6m30u8xzYOZLMQ
	 dceGplCAZOTbXX9vXpVXhJ4ppZ47sfrPHSE3zTN9CFfl4KzOjJtBfKuovshMF+Xli7Xt7
	 pc1JEpLR6HmEdr2I36DucjM260aFubu4oEr+HXFL1XQydQKGoltygz8SWy7YXYnpTZL0N
	 FAcuQVCRG///DvBqUJA4Hf3NodpM8gDML1e2P5YNHNwlIBThlmFLMibY3msUVp+8N2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=whoG4glR;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB169606A32D
	for <netfilter-devel@vger.kernel.org>; Sat, 19 Dec 2026 00:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB169606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=whoG4glR
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-56030093250so36574611cf.2
        for <netfilter-devel@vger.kernel.org>; Fri, 18 Dec 2026 16:58:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797641892; x=1798246692; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=drQDFlwuF43A1HnS+wILTATCs1t8H3V+DTs/gbgdLNo=;
        b=whoG4glRT0tOtqvghC+L502stcB3kP24h8ZlAkfRAmFB/86ZKkxsiE5f0Jq/2gvF9w
         YDrB4Zi0Tyx0h4AH+DolwzTDWymOJqPWIJjKLCo20EVS3kM+moZmMmBQa7XJi4Mm+7uY
         6LOsULiFTav19DamCKDUHVxZk4ndsSQ8HOYyLyl2oioh5ULEte5MD/kvQeZG8UKCcxyY
         i/St7DQ6Nz0ROfYiWeaIQW70ZSy71YizciDbjNP6ZJstT65seLRYsP1ZY3k7KUgL7+Mp
         Xbvp7FA2J/JL9IpJ96+rv/JwsxD4KRQNG1Vzk2nc5A62LrNn9JYIlr00ldN32fK1SQcf
         2w5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797641893; x=1798246693;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=drQDFlwuF43A1HnS+wILTATCs1t8H3V+DTs/gbgdLNo=;
        b=v842zfHStWgupV5e24gAuvu4z19xmToTV5kKy62VPTm63whh/T05dQ1XJcR768UgOH
         IPFFo49AoJJFs/1EORuhrs/1YBYO8DyS0xeirem+Cd8AVK1ubKG7iIegRqYCU6INKR7C
         et2PqZJN45eCBt0UKdOtPw8LFVJpIXO044dELNu246m02CuTAmg0kMkCG9ZPwqpCRTYS
         5BllqJStEY8brtj5MvraCfmtOg8Kd90aBPwLk7fjQvv2tesdrGS4dOH+odtfQ9S0sNyL
         0cUTpqHDK8EKbv10pxaXkrtVNawJgYDbn7bRyC8yfCphpjMP50bngn7NZ/Px3EYXxWpu
         a4TQ==
X-Forwarded-Encrypted: i=1; AL+hErFWykuS8YqDXl9PtcsPHAzwixZRv10Nh7teoB/u9CyT2JCy/5oiOEmYTEgMoei63D5Bi52ByVV+VUhTEzSuEFY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZ7zkvq+XN67NZYIaNPFH+VMnB2agnk083qgLmPIc7YG+a/ml8
	+5CHIk8uQ8PwpLD2iqkdNL930nFTdMBMGCQZpP++shCwgAcYbpH0Mh9e
X-Gm-Gg: AZFdTZfxgx/+oeur5YgMDRsnTRPLLsm/isff5SIwH+wFgVJlSl0r/S91l7/oyPP9jsu
	2oSewOQwdRBsZqyyIxHdFuYMSMUigWaCjVxBmkyae4O3/ESouSNW0mp3dJqX/CP9dnEAxpWcxv3
	QBmH7pzuEmzETv/ZgRkh0TIzXM3bx5I8+cJRSo4McG9oPii06ejrMBRWu6imkC/cmwQmH4ntcr1
	x49S4G3k4uXNnnSigl4m+s75QpKf5sqpuSno35ZunrIk/UAqG6xE2LP2U8kt+s8Eq8o6Tn8KSKl
	OHDKlOkzvecVKQeAldcFm6nMUpY5KLM3LLPA127Yws9YH4eTUfciRdm/EVeGFEFTmdrBnG49dQR
	WOthYykRILhhoLDX4l2k9lBImmBUcpp2InKA8mhlz0m5jlJOFffKSemUKdVt9fzSjDHHxfCXFY1
	pXPjCC5jpnhRP0emGD2PnOQrT0qzGrT7+BHTWL3Y0Bi1O6v/jTWyTkzybMSfTgbUF4IyZowmYoO
	nD591dUDQbjsoDKDvhgDMd7S9aZRdtMXPScUSA3n1p0KIvHixO5a43rdmlc7hoju1axxeqx+Fzy
	rYRC6ka+zFezrvNBqXArQuDYA+GVlHcapD5MtNuvdWho+kS0q4jvRtagrAm61eJV+w+b3gdI5hy
	T8dd+06NNA8ZLKUWtePxdBvHxxHD0iacZi4nN789Kd4mFZbsKuYmxGx/I
X-Received: by 2002:ac8:570f:0:b0:560:2dfc:148d with SMTP id d75a77b69052e-5606a50c8d2mr5693161cf.20.1797641892652;
        Fri, 18 Dec 2026 16:58:12 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a68193fsm2276331cf.24.2026.12.18.16.58.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 16:58:12 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	stable@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH nf] netfilter: nf_nat_masquerade: use ifa_local when an address is removed
Date: Fri, 18 Dec 2026 16:58:07 -0800
Message-Id: <20261219005807.91220-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

masq_inet_event() drops the conntrack entries that were masqueraded to
an IPv4 address when that address is removed from the interface.  It
takes the address from ifa_address.  For an address with a peer,
ifa_address is the peer and ifa_local is the address of the interface,
which is what inet_select_addr() gave to MASQUERADE:

  # ip addr add 10.2.0.1 peer 10.2.0.2 dev eth0
  (a flow is masqueraded to 10.2.0.1)
  # ip addr del 10.2.0.1 peer 10.2.0.2 dev eth0
  # ip addr add 10.2.0.9 peer 10.2.0.2 dev eth0

The entry is not dropped and the flow keeps leaving with the source
address 10.2.0.1.

Use ifa_local.  Without a peer the two fields are equal.

Several addresses of an interface can have the same local address:
10.2.0.1/24 and 10.2.0.1/16, or 10.2.0.1/24 and 10.2.0.1 peer
10.2.0.7.  Removing one of them leaves the address on the interface,
so keep the entries until the last of them is removed.

Fixes: 097f95d319f8 ("netfilter: masquerade: don't flush all conntracks if only one address deleted on device")
Cc: stable@vger.kernel.org
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
On nf (6902a2bb708c). Tested in QEMU (arm64): a router that masquerades
with nftables between two network namespaces, one UDP flow per case.
27 steps remove and add addresses on the outgoing interface (with and
without a peer, the same local address in two entries, a secondary,
link down, a new address set with SIOCSIFADDR) and check which
conntrack entries are left and which source address the next datagram
has: the base is right in 19, this patch in 27, and no step that is
right on the base is wrong with it. KASAN, lockdep and kmemleak: no
report.
One thing changes besides the fix: SIOCSIFDSTADDR, SIOCSIFNETMASK and
SIOCSIFBRDADDR remove the entry and add it again. For an address with a
peer they now drop the entries of the local address, as the last two
already do for an address without a peer.
With a masquerade rule loaded, deleting a primary address that takes
40000 secondaries with it takes 13.7 s on the base and 22.7 s with this
patch (QEMU without KVM): every removed secondary walks the address
list once more, as fib_del_ifaddr() already does.
Found and written with the help of an AI coding assistant.

 net/netfilter/nf_nat_masquerade.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/net/netfilter/nf_nat_masquerade.c b/net/netfilter/nf_nat_masquerade.c
index c2a85bd84af1..dfa0e09f7930 100644
--- a/net/netfilter/nf_nat_masquerade.c
+++ b/net/netfilter/nf_nat_masquerade.c
@@ -183,6 +183,7 @@ static int masq_inet_event(struct notifier_block *this,
 			   void *ptr)
 {
 	const struct in_ifaddr *ifa = ptr;
+	const struct in_ifaddr *other;
 	const struct in_device *idev;
 	const struct net_device *dev;
 	union nf_inet_addr addr;
@@ -199,9 +200,14 @@ static int masq_inet_event(struct notifier_block *this,
 	if (idev->dead)
 		return NOTIFY_DONE;
 
+	in_dev_for_each_ifa_rtnl(other, idev) {
+		if (other->ifa_local == ifa->ifa_local)
+			return NOTIFY_DONE;
+	}
+
 	memset(&addr, 0, sizeof(addr));
 
-	addr.ip = ifa->ifa_address;
+	addr.ip = ifa->ifa_local;
 
 	dev = idev->dev;
 	nf_nat_masq_schedule(dev_net(idev->dev), &addr, dev->ifindex,

base-commit: 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2
-- 
2.39.3 (Apple Git-146)

