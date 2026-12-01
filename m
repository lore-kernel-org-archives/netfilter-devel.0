Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796149385;
	b=ZPJCJrKkKH+IzG8RH2lbWchhzmg4uTsBfYUwlSdgPwtzCsyC1q0SL3W9MG1F2KMi5elc
	 77Cz7J/yMXjjGULhspffBbTFS8fVJGmZwIs5NSbvFl2cYgJN+gNzWtWy2u0QYuAC+hSQh
	 FHyAV1+MErXCef2mGNDI8C4BjjFbn1jwGeNAutbwphSQiENLUZNtHsoOjgzL5yNhmAvnc
	 yhzqNC4mt3u1YNQRSn+g8ST2SzKYiIqihCbfJnKliDRdfBjK7MSu7dFmp4rLaELnlvDcf
	 73q8Iqy3zJhRcfJcekoYKPhht3ycenL6jxthx58Q7PJ5mdoY1So4Vi6jmh0P9RMq/jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149385;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=7vga46llHS/qOlvJMWHzJC/k9UpGoDDhmSf6+WYKnps=;
	b=tDopR1y/EScDA5IMQmh4ARDFvnY/dmx3ojPRkdHuCDIjiNkYVXdZgSxgTXksawnqmeAI
	 keb5ejVb/mqzpJcIxocyfd++RJR9xRoGxN40t0Hw+4flAamVGVju3nt7JCLoxhSEMwFar
	 KN5zoIHEnPMi8wQ3hTOKkJMBjAPdEHLL4J1TwFTroy6ZczzcQojkHUBw5BaATUPbDTxNZ
	 xwwarozc87euJ1DULwdljLzojmHbHrzdlWeWAO5xtZ6DaoahHUV0fOjzY0pdZDxKBzi74
	 NY6XKMS7RbK4Cbr8K50FjXQXYVFZLLwEu3w0nAlKbJaP7jrQ1fFei/PNwjKIQK11TQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=b33ioE8s;
	arc=none smtp.remote-ip=209.85.214.227
Received: from mail-pl1-f227.google.com (mail-pl1-f227.google.com [209.85.214.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1074B606A333
	for <netfilter-devel@vger.kernel.org>; Tue,  1 Dec 2026 18:23:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1074B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=b33ioE8s
Received: by mail-pl1-f227.google.com with SMTP id d9443c01a7336-2f04b676219so65618415ad.0
        for <netfilter-devel@vger.kernel.org>; Tue, 01 Dec 2026 10:23:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796149383; x=1796754183;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7vga46llHS/qOlvJMWHzJC/k9UpGoDDhmSf6+WYKnps=;
        b=aYIWCN8gBmDaAoxV1mOSnkVm+R4M+at6XlzjH62oMz0WdQiM49fdFpGgGyG8xIr43m
         lSY1/o1eLkSj+4OSzTbv9lpXYeui3ihyMoq8uOukC8fFUc8EPmjC5rKQcWCYqyzsWqkK
         OmjDr58uEBkFg6QMDb6cT+Mf4WgK+Q+OK1D12XSC9P8AXBlzr39jraOHOQ4p0L9FWAEJ
         Qy/H4/wXCrBtWHglZcUip1/2pIZHp72lsWMh2XbHs3wVKVik+V3y6J8XeaEvB5Eu/hvs
         InBlW8MTn6aG1vz6XvbKfpCDU+YAVEP+HGKJAQhYELjXxIDv5PtBFUSOP4Q/RI4drUPh
         Q2Wg==
X-Forwarded-Encrypted: i=1; AL+hErHvAV2UzYRcdfufFC5lXnFYJ/Omxpu56PpKXdpc1Wv/aJ1kWW7wuytKre3K86cuk5+SInjPkbYuHmCaZlzk12M=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Sm/oxsC320z/i3ka4cZq60aGK0HZrpuHUV2Y0WPYefQq6i05K
	p5G/s9d//kgEtznqmzj+OJyg5tmLjZnT2U4ZJWLCrRwU3SAFC9G6NmQXH/1soh082g1JerF3ZMG
	paFGPiadhkwG+/y1LyCbrOFhUgmQzipJouXdvF/VroTuWefe8qnL/RUpBlBGBT9WUsiaYYK0riG
	y/gPrceAzcgCQuZt11hjc7SvRs/D0Wr/CiZ9FaXvkEaq3/zrUbOOrsIRce81ImMgPJh3ZqElTW6
	jGRSjm4PAe9Bn0VwHKBaqhFElkV
X-Gm-Gg: AZFdTZd2FZ9W2Q+b16qbmXhkL+3oHRKfgBQujRca30dxQaW8afcguKbEBSopzggi5KZ
	Qy7pVlBrar7T5y96gfRKrbiLxBna/XJT5O9/L2PypvQf59V3UtBMpdIMCdqXDQKoqGvx2lDPZqh
	niH6f1trl8QzFRcWOx4gxZIFN0CzxImJ7uXGG/l3WGmpQCSl/DIt6dfGpqfXIlU1J/GVDIE+o47
	DCrFzn+TfeskBR9arUECgd8ZFr/0dteDtnS4CpTfpmQqX35FdQ/5hSU/ufmQMxyd5boZuBh8XNL
	wppO3uJduOXNAdfELiJqCyb3nosbmlGFjDo4RVuvRFFb0TGWfhfdSoKZdmkdCaQhfN9zWv0xj3i
	qRsO2ONX+uV8Srgr/uUIzvnXMOXlBTrPGICxIdAW+/48pczs8Jjf3aYgkIJvc8f0NxOoLWxkJyS
	OkPPUvUyVuBUPvoygB3c5FA6PIQpaORAut3vG0F1pHGoQ=
X-Received: by 2002:a17:902:fc46:b0:2df:9057:8bf4 with SMTP id d9443c01a7336-2f03f1aa0f8mr374163025ad.43.1796149382916;
        Tue, 01 Dec 2026 10:23:02 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f1448f0e8bsm445845ad.34.2026.12.01.10.23.02
        for <netfilter-devel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 10:23:02 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8d3a6306dadso2915136b3a.3
        for <netfilter-devel@vger.kernel.org>; Tue, 01 Dec 2026 10:23:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796149381; x=1796754181; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7vga46llHS/qOlvJMWHzJC/k9UpGoDDhmSf6+WYKnps=;
        b=b33ioE8sMqfWbsoMkr0MNIYbO0XUYQfDbYUvM443z9l7L94Q6wYylpExe06geW9G1f
         qnvHq9FhrDZlUUIe8BVGfDta1NTrgw08bKG2fLXhi9RQf1lGbDKfAiYTLNTiDn6CA185
         ygSIh+532oE8fAffHwV9+CjBcL7ACY+ymbBnI=
X-Forwarded-Encrypted: i=1; AL+hErEw8J5DdBwriwo5YWE4VnsjBJqfZsqSVyeEWfii+NsP8EX4e/PSXtlHUZcUqol+M80uMoUYzwglBptRIz/Mh/U=@vger.kernel.org
X-Received: by 2002:a05:6a00:2e93:b0:89c:6b2e:8413 with SMTP id d2e1a72fcca58-8c87cd3cf48mr37099686b3a.40.1796149379707;
        Tue, 01 Dec 2026 10:22:59 -0800 (PST)
X-Received: by 2002:a05:6a00:2e93:b0:89c:6b2e:8413 with SMTP id d2e1a72fcca58-8c87cd3cf48mr37099664b3a.40.1796149378892;
        Tue, 01 Dec 2026 10:22:58 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87392d408sm20225242b3a.44.2026.12.01.10.22.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 10:22:58 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	andrew@lunn.ch,
	coreteam@netfilter.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	fw@strlen.de,
	horms@kernel.org,
	jonas.gorski@gmail.com,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	olteanv@gmail.com,
	pabeni@redhat.com,
	pablo@netfilter.org,
	phil@nwl.cc,
	willemb@google.com
Subject: [PATCH net-next v2 5/6] net: add KUnit coverage for FA and flowtable path validation
Date: Tue,  1 Dec 2026 10:22:26 -0800
Message-ID: <20261201182227.3990791-6-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201182227.3990791-1-florian.fainelli@broadcom.com>
References: <20261201182227.3990791-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Exercise Northstar NAT fields, byte order, protocol-aware hash learning,
TCP control identity, lookup gating, MTU tracking and owner
invalidation. Check B53 UDF layout and every IPv4 packet length, failed-
guard readiness, and FA/ordinary switch tags.

Test cached-route owner validation with route-cookie expiry, changed or
invalid neighbours, absent route context and unsupported stacked paths.
Require explicit owner validation to detect an expired validation-only
dst even though the generic packet/GC helper ignores that reference.

Add seven scenarios using real route initialization and the private GC
step: ordinary direct software forwarding, validation-only references,
direct tunnels with and without hardware requested, neighbour routes
with and without hardware requested, and XFRM. Check legacy validation
policy, GC teardown and balanced dst references. The validation-only
scenario fails both packet and GC expectations before the policy fix.

The independent netfilter prerequisite already carries its lifetime
tests and standalone configuration. Extend that test configuration's
help for these path cases, embed private tests in their parent units,
and keep the combined FA configuration beside the backend.

Cover bridge path movement, missing FDB entries, owner-derived ingress
peers, software cache invalidation during lookup, GC and construction,
pending hardware admission, source-guard sharing and exhaustion, RCU-
only STP access, auxiliary forwarding marks and the ninth CFP UDF valid
bit.

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
Changes in v2:
  - Cover missing-neighbour and unsupported-family validation, exact TCP
    control identity in both directions, and all-port bridge guards.
  - Give each negative NAT-action case an independent valid starting rule,
    refresh checksums when changing test protocols, and provide a working
    dummy netdevice transmit callback.
  - Skip direct-register cases with indirect MMIO accessors, such as UML.
    Update the combined suite help for standalone lifetime tests.
  - Add bridge movement and generation tests for construction, packet
    lookup, GC and pending hardware admission; cover source-guard
    sharing/exhaustion, RCU STP access, auxiliary forwarding marks and the
    ninth CFP UDF validity bit. The combined QEMU suite has 37 cases.

 MAINTAINERS                                   |   3 +
 drivers/net/dsa/b53/Kconfig                   |  11 +
 drivers/net/dsa/b53/b53_common.c              |   4 +
 drivers/net/dsa/b53/b53_fa_test.c             | 124 +++
 drivers/net/ethernet/broadcom/.kunitconfig    |  24 +
 drivers/net/ethernet/broadcom/Kconfig         |  13 +
 .../net/ethernet/broadcom/bcm-ns-fa-test.c    | 795 ++++++++++++++++++
 drivers/net/ethernet/broadcom/bcm-ns-fa.c     |   4 +
 net/dsa/Kconfig                               |  11 +
 net/dsa/tag_brcm.c                            |   4 +
 net/dsa/tag_brcm_test.c                       | 200 +++++
 net/netfilter/Kconfig                         |  15 +-
 net/netfilter/nf_flow_table_core_test.c       | 203 +++++
 net/netfilter/nf_flow_table_offload.c         |   4 +
 net/netfilter/nf_flow_table_offload_test.c    | 242 ++++++
 15 files changed, 1650 insertions(+), 7 deletions(-)
 create mode 100644 drivers/net/dsa/b53/b53_fa_test.c
 create mode 100644 drivers/net/ethernet/broadcom/.kunitconfig
 create mode 100644 drivers/net/ethernet/broadcom/bcm-ns-fa-test.c
 create mode 100644 net/dsa/tag_brcm_test.c
 create mode 100644 net/netfilter/nf_flow_table_offload_test.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 80969b91af402..c05ac2258889e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5305,6 +5305,7 @@ F:	drivers/net/dsa/bcm_sf2*
 F:	include/linux/dsa/brcm.h
 F:	include/linux/platform_data/b53.h
 F:	net/dsa/tag_brcm.c
+F:	net/dsa/tag_brcm_test.c
 
 BROADCOM BCM2711/BCM2835 ARM ARCHITECTURE
 M:	Florian Fainelli <florian.fainelli@broadcom.com>
@@ -5671,6 +5672,8 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/net/brcm,amac.yaml
 F:	Documentation/devicetree/bindings/net/brcm,bcm4708-fa.yaml
 F:	Documentation/devicetree/bindings/net/brcm,bcm5301x-gmac.yaml
+F:	drivers/net/dsa/b53/b53_fa_test.c
+F:	drivers/net/ethernet/broadcom/.kunitconfig
 F:	drivers/net/ethernet/broadcom/bcm-ns-fa*
 F:	drivers/net/ethernet/broadcom/bgmac*
 F:	drivers/net/ethernet/broadcom/unimac.h
diff --git a/drivers/net/dsa/b53/Kconfig b/drivers/net/dsa/b53/Kconfig
index 8e2a8c20bc4ac..5a03bacef2e55 100644
--- a/drivers/net/dsa/b53/Kconfig
+++ b/drivers/net/dsa/b53/Kconfig
@@ -13,6 +13,17 @@ menuconfig B53
 	  BCM5325E, BCM5365, BCM539x, BCM53115 and BCM53125 as well as BCM63XX
 	  integrated switches.
 
+config B53_FA_KUNIT_TEST
+	bool "KUnit tests for B53 FA exception guards" if !KUNIT_ALL_TESTS
+	depends on KUNIT=y && B53
+	default KUNIT_ALL_TESTS
+	help
+	  Tests are compiled into the parent driver and require built-in KUnit.
+	  Verify the original FA classifier field layout and complete packet
+	  length range used to divert unsafe packets around the accelerator.
+	  Check cross-word destination MAC encoding and every 16-bit IPv4
+	  packet length against the standard MTU without accessing hardware.
+
 config B53_SPI_DRIVER
 	tristate "B53 SPI connected switch driver"
 	depends on B53 && SPI
diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index 234c6a2905e26..1a6fcb9b9a710 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -3893,6 +3893,10 @@ int b53_switch_register(struct b53_device *dev)
 }
 EXPORT_SYMBOL(b53_switch_register);
 
+#if IS_ENABLED(CONFIG_B53_FA_KUNIT_TEST)
+#include "b53_fa_test.c"
+#endif
+
 MODULE_AUTHOR("Jonas Gorski <jogo@openwrt.org>");
 MODULE_DESCRIPTION("B53 switch library");
 MODULE_LICENSE("Dual BSD/GPL");
diff --git a/drivers/net/dsa/b53/b53_fa_test.c b/drivers/net/dsa/b53/b53_fa_test.c
new file mode 100644
index 0000000000000..9e0e7936da925
--- /dev/null
+++ b/drivers/net/dsa/b53/b53_fa_test.c
@@ -0,0 +1,124 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <kunit/test.h>
+
+static int b53_fa_test_write16(struct b53_device *dev, u8 page, u8 reg, u16 value)
+{
+	u16 *control = dev->priv;
+
+	if (page != B53_CFP_PAGE || reg != B53_CFP_CTRL)
+		return -EINVAL;
+	*control = value;
+	return 0;
+}
+
+static void b53_fa_test_port_guards(struct kunit *test)
+{
+	static const struct b53_io_ops ops = { .write16 = b53_fa_test_write16 };
+	struct b53_device *dev = kunit_kzalloc(test, sizeof(*dev), GFP_KERNEL);
+	struct dsa_switch_tree tree = {};
+	struct dsa_switch ds = { .dst = &tree };
+	struct dsa_port control = {
+		.ds = &ds, .index = 5, .type = DSA_PORT_TYPE_CPU,
+		.conduit_admin_up = true, .conduit_oper_up = true,
+	};
+	u16 map = 0;
+
+	KUNIT_ASSERT_NOT_NULL(test, dev);
+	INIT_LIST_HEAD(&tree.ports);
+	list_add(&control.list, &tree.ports);
+	dev->ds = &ds;
+	dev->ops = &ops;
+	dev->priv = &map;
+	dev->fa_cfp_enabled = true;
+	dev->fa_cfp_ports = BIT(0) | BIT(1);
+	dev->fa_user_ports = BIT(0) | BIT(1);
+	mutex_init(&dev->reg_mutex);
+
+	/* Bridge changes must not resurrect incomplete or failed guards. */
+	KUNIT_ASSERT_EQ(test, b53_fa_update(dev, true), 0);
+	KUNIT_EXPECT_EQ(test, map, (u16)0);
+	dev->fa_guards_ready = true;
+	KUNIT_ASSERT_EQ(test, b53_fa_update(dev, true), 0);
+	KUNIT_EXPECT_EQ(test, map, (u16)(BIT(0) | BIT(1)));
+	/* Incomplete router-domain guards keep every port disabled. */
+	dev->fa_cfp_ports &= ~BIT(1);
+	KUNIT_ASSERT_EQ(test, b53_fa_update(dev, true), 0);
+	KUNIT_EXPECT_EQ(test, map, (u16)0);
+	dev->fa_cfp_ports |= BIT(1);
+	KUNIT_ASSERT_EQ(test, b53_fa_update(dev, true), 0);
+	KUNIT_EXPECT_EQ(test, map, (u16)(BIT(0) | BIT(1)));
+	dev->fa_guards_failed = true;
+	KUNIT_ASSERT_EQ(test, b53_fa_update(dev, true), 0);
+	KUNIT_EXPECT_EQ(test, map, (u16)0);
+	KUNIT_ASSERT_EQ(test, b53_fa_update(dev, true), 0);
+	KUNIT_EXPECT_EQ(test, map, (u16)0);
+	KUNIT_EXPECT_EQ(test, dev->fa_cfp_ports, (u16)(BIT(0) | BIT(1)));
+	dev->fa_guards_failed = false;
+	control.conduit_oper_up = false;
+	KUNIT_ASSERT_EQ(test, b53_fa_update(dev, false), 0);
+	KUNIT_EXPECT_EQ(test, map, (u16)0);
+}
+
+static void b53_fa_test_length_range(struct kunit *test)
+{
+	unsigned int length, i;
+
+	for (length = 0; length <= U16_MAX; length++) {
+		bool trap = false;
+
+		for (i = 0; i < ARRAY_SIZE(b53_fa_lengths); i++)
+			if ((length & b53_fa_lengths[i][1]) == b53_fa_lengths[i][0])
+				trap = true;
+		KUNIT_ASSERT_EQ_MSG(test, trap, length > ETH_DATA_LEN, "length %u", length);
+	}
+}
+
+static void b53_fa_test_udf_layout(struct kunit *test)
+{
+	u32 data[8] = {}, mask[8] = {};
+
+	b53_fa_udf(data, mask, 2, 1501, 0xffff);
+	KUNIT_EXPECT_EQ(test, data[1], 0x0005dd00U);
+	KUNIT_EXPECT_EQ(test, mask[1], 0x00ffff00U);
+	KUNIT_EXPECT_EQ(test, mask[5], (u32)BIT(26));
+	memset(data, 0, sizeof(data));
+	memset(mask, 0, sizeof(mask));
+	b53_fa_udf(data, mask, 3, 0x0200, 0xffff);
+	b53_fa_udf(data, mask, 4, 0x0000, 0xffff);
+	b53_fa_udf(data, mask, 5, 0x0101, 0xffff);
+	KUNIT_EXPECT_EQ(test, data[1], 0U);
+	KUNIT_EXPECT_EQ(test, data[2], 0x01000002U);
+	KUNIT_EXPECT_EQ(test, data[3], 1U);
+	KUNIT_EXPECT_EQ(test, mask[1], 0xff000000U);
+	KUNIT_EXPECT_EQ(test, mask[2], 0xffffffffU);
+	KUNIT_EXPECT_EQ(test, mask[3], 0x000000ffU);
+	KUNIT_EXPECT_EQ(test, mask[5], (u32)(BIT(27) | BIT(28) | BIT(29)));
+}
+
+static void b53_fa_test_source_udf(struct kunit *test)
+{
+	u32 data[8] = {}, mask[8] = {};
+
+	/* The ninth UDF validity bit crosses from DATA5 into DATA6. */
+	b53_fa_udf(data, mask, 8, 0xabcd, 0xffff);
+	KUNIT_EXPECT_EQ(test, data[4], 0x00abcd00U);
+	KUNIT_EXPECT_EQ(test, mask[4], 0x00ffff00U);
+	KUNIT_EXPECT_EQ(test, data[5], 0U);
+	KUNIT_EXPECT_EQ(test, data[6], 1U);
+	KUNIT_EXPECT_EQ(test, mask[6], 1U);
+}
+
+static struct kunit_case b53_fa_cases[] = {
+	KUNIT_CASE(b53_fa_test_port_guards),
+	KUNIT_CASE(b53_fa_test_length_range),
+	KUNIT_CASE(b53_fa_test_udf_layout),
+	KUNIT_CASE(b53_fa_test_source_udf),
+	{}
+};
+
+static struct kunit_suite b53_fa_suite = {
+	.name = "b53-fa-guards",
+	.test_cases = b53_fa_cases,
+};
+
+kunit_test_suite(b53_fa_suite);
diff --git a/drivers/net/ethernet/broadcom/.kunitconfig b/drivers/net/ethernet/broadcom/.kunitconfig
new file mode 100644
index 0000000000000..6ef784dfce24b
--- /dev/null
+++ b/drivers/net/ethernet/broadcom/.kunitconfig
@@ -0,0 +1,24 @@
+CONFIG_KUNIT=y
+CONFIG_DEBUG_KERNEL=y
+CONFIG_NET_DEV_REFCNT_TRACKER=y
+CONFIG_COMPILE_TEST=y
+CONFIG_NET=y
+CONFIG_INET=y
+CONFIG_NETDEVICES=y
+CONFIG_NET_VENDOR_BROADCOM=y
+CONFIG_NETFILTER=y
+CONFIG_NF_CONNTRACK=y
+CONFIG_NF_TABLES=y
+CONFIG_NF_FLOW_TABLE=y
+CONFIG_NF_FLOW_TABLE_KUNIT_TEST=y
+CONFIG_NET_DSA=y
+CONFIG_OF=y
+CONFIG_BCM_NS_FA=y
+CONFIG_BCM_NS_FA_KUNIT_TEST=y
+CONFIG_NET_DSA_TAG_BRCM_FA=y
+CONFIG_NET_DSA_TAG_BRCM_FA_KUNIT_TEST=y
+CONFIG_B53=y
+CONFIG_B53_FA_KUNIT_TEST=y
+CONFIG_VLAN_8021Q=y
+CONFIG_BRIDGE=y
+CONFIG_BRIDGE_VLAN_FILTERING=y
diff --git a/drivers/net/ethernet/broadcom/Kconfig b/drivers/net/ethernet/broadcom/Kconfig
index bb86e73757ee1..6f132061253fb 100644
--- a/drivers/net/ethernet/broadcom/Kconfig
+++ b/drivers/net/ethernet/broadcom/Kconfig
@@ -192,6 +192,19 @@ config BCM_NS_FA_FAULT_INJECTION
 	  reprobe and leaves forwarding to software. Intended for driver testing.
 	  Injection is disabled by default and can be armed through debugfs.
 
+config BCM_NS_FA_KUNIT_TEST
+	bool "KUnit tests for the Northstar flow accelerator" if !KUNIT_ALL_TESTS
+	depends on KUNIT=y && BCM_NS_FA
+	default KUNIT_ALL_TESTS
+	help
+	  Test NAT action validation, table field encoding, and RX hash learning.
+	  Exercise upper-device inspection under RCU with real netdevices.
+	  Tests are compiled into the parent driver and require built-in KUnit.
+	  These tests run without an accelerator and do not simulate table I/O.
+	  The few cases which access registers use plain memory instead, and
+	  are skipped where MMIO is emulated, such as on UML.
+	  Use the hardware validation plan to check actual forwarding.
+
 config BGMAC_BCMA
 	tristate "Broadcom iProc GBit BCMA support"
 	depends on BCM_NS_FA || !BCM_NS_FA
diff --git a/drivers/net/ethernet/broadcom/bcm-ns-fa-test.c b/drivers/net/ethernet/broadcom/bcm-ns-fa-test.c
new file mode 100644
index 0000000000000..8a3858699dcd6
--- /dev/null
+++ b/drivers/net/ethernet/broadcom/bcm-ns-fa-test.c
@@ -0,0 +1,795 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Included in bcm-ns-fa.c to exercise private table formats and validation. */
+#include <kunit/test.h>
+#include <net/lwtunnel.h>
+#include <net/nexthop.h>
+#include <linux/rtnetlink.h>
+#include <linux/panic.h>
+
+static netdev_tx_t fa_test_xmit(struct sk_buff *skb, struct net_device *dev)
+{
+	dev_kfree_skb_any(skb);
+	return NETDEV_TX_OK;
+}
+
+static const struct net_device_ops fa_test_netdev_ops = {
+	.ndo_start_xmit = fa_test_xmit,
+};
+
+/* Cases which read and write registers cannot run where MMIO is emulated
+ * with indirect accessors, as on UML: they reject plain memory addresses.
+ */
+#define FA_TEST_REQUIRE_DIRECT_MMIO(test)					\
+	do {									\
+		if (IS_ENABLED(CONFIG_INDIRECT_IOMEM))				\
+			kunit_skip(test, "needs direct MMIO accesses");		\
+	} while (0)
+
+static void fa_test_free_netdev(void *data)
+{
+	struct net_device *dev = data;
+
+	if (dev->reg_state == NETREG_REGISTERED)
+		unregister_netdev(dev);
+	free_netdev(dev);
+}
+
+static void fa_test_upper_device_rcu(struct kunit *test)
+{
+	struct net_device *lower, *upper;
+	bool has_upper;
+	int err;
+
+	lower = alloc_etherdev(0);
+	KUNIT_ASSERT_NOT_NULL(test, lower);
+	err = kunit_add_action_or_reset(test, fa_test_free_netdev, lower);
+	KUNIT_ASSERT_EQ(test, err, 0);
+	upper = alloc_etherdev(0);
+	KUNIT_ASSERT_NOT_NULL(test, upper);
+	err = kunit_add_action_or_reset(test, fa_test_free_netdev, upper);
+	KUNIT_ASSERT_EQ(test, err, 0);
+	lower->netdev_ops = &fa_test_netdev_ops;
+	upper->netdev_ops = &fa_test_netdev_ops;
+	eth_hw_addr_random(lower);
+	eth_hw_addr_random(upper);
+	KUNIT_ASSERT_EQ(test, register_netdev(lower), 0);
+	KUNIT_ASSERT_EQ(test, register_netdev(upper), 0);
+
+	/* Rule workers inspect topology under RCU without taking RTNL. */
+	rcu_read_lock();
+	has_upper = fa_has_upper_dev_rcu(lower);
+	rcu_read_unlock();
+	KUNIT_EXPECT_FALSE(test, has_upper);
+
+	rtnl_lock();
+	err = netdev_upper_dev_link(lower, upper, NULL);
+	rtnl_unlock();
+	KUNIT_ASSERT_EQ(test, err, 0);
+	rcu_read_lock();
+	has_upper = fa_has_upper_dev_rcu(lower);
+	rcu_read_unlock();
+	KUNIT_EXPECT_TRUE(test, has_upper);
+
+	rtnl_lock();
+	netdev_upper_dev_unlink(lower, upper);
+	rtnl_unlock();
+	rcu_read_lock();
+	has_upper = fa_has_upper_dev_rcu(lower);
+	rcu_read_unlock();
+	KUNIT_EXPECT_FALSE(test, has_upper);
+}
+
+static void fa_test_bridge_state_rcu(struct kunit *test)
+{
+	struct net_device *dev;
+	int tainted;
+	u8 state;
+
+	dev = alloc_etherdev(0);
+	KUNIT_ASSERT_NOT_NULL(test, dev);
+	tainted = test_taint(TAINT_WARN);
+	/* FA rule workers hold RCU, not RTNL. A device outside a bridge must
+	 * be rejected without requiring an unrelated global configuration lock.
+	 */
+	rcu_read_lock();
+	state = br_port_get_stp_state(dev);
+	rcu_read_unlock();
+	KUNIT_EXPECT_EQ(test, state, (u8)BR_STATE_DISABLED);
+	KUNIT_EXPECT_EQ(test, test_taint(TAINT_WARN), tainted);
+	free_netdev(dev);
+}
+
+static u64 fa_test_bits(const u32 *data, unsigned int low, unsigned int width)
+{
+	u64 val = 0;
+	unsigned int i;
+
+	for (i = 0; i < width; i++)
+		if (data[(low + i) / 32] & BIT((low + i) % 32))
+			val |= BIT_ULL(i);
+	return val;
+}
+
+static void fa_test_encode(struct kunit *test)
+{
+	struct fa_rule rule = {
+		.tuple = { cpu_to_be32(0xc0000202), cpu_to_be32(0xc6336402),
+			   cpu_to_be16(0x1234), cpu_to_be16(0xabcd) },
+		.remap_ip = 0xcb007109,
+		.remap_port = 0x5678,
+		.action = FA_ACT_REMAP_IP | FA_ACT_REMAP_PORT,
+		.direction = FA_DIR_DNAT,
+	};
+	u32 data[8] = {};
+
+	fa_encode(&rule, 3, 127, 4, data);
+	/* Compare against the bit ranges in the hardware table definition,
+	 * including fields that straddle words and host/network byte order.
+	 */
+	KUNIT_EXPECT_EQ(test, fa_test_bits(data, 0, 35), 0ULL);
+	KUNIT_EXPECT_EQ(test, fa_test_bits(data, 35, 2), 3ULL);
+	KUNIT_EXPECT_EQ(test, fa_test_bits(data, 37, 1), 0ULL);
+	KUNIT_EXPECT_EQ(test, fa_test_bits(data, 38, 2), 3ULL);
+	KUNIT_EXPECT_EQ(test, fa_test_bits(data, 40, 7), 127ULL);
+	KUNIT_EXPECT_EQ(test, fa_test_bits(data, 47, 32), 0xcb007109ULL);
+	KUNIT_EXPECT_EQ(test, fa_test_bits(data, 79, 16), 0x5678ULL);
+	KUNIT_EXPECT_EQ(test, fa_test_bits(data, 95, 16), 0xabcdULL);
+	KUNIT_EXPECT_EQ(test, fa_test_bits(data, 111, 16), 0x1234ULL);
+	KUNIT_EXPECT_EQ(test, fa_test_bits(data, 127, 1), 0ULL);
+	KUNIT_EXPECT_EQ(test, fa_test_bits(data, 128, 32), 0xc6336402ULL);
+	KUNIT_EXPECT_EQ(test, fa_test_bits(data, 160, 32), 0xc0000202ULL);
+	KUNIT_EXPECT_EQ(test, fa_test_bits(data, 192, 1), 1ULL);
+	KUNIT_EXPECT_EQ(test, fa_test_bits(data, 193, 10), 16ULL);
+	KUNIT_EXPECT_EQ(test, fa_test_bits(data, 209, 3), 1ULL);
+	KUNIT_EXPECT_EQ(test, fa_test_bits(data, 212, 1), 1ULL);
+	KUNIT_EXPECT_EQ(test, fa_test_bits(data, 255, 1), 1ULL);
+}
+
+static void fa_test_mac_encode(struct kunit *test)
+{
+	const u8 addr[ETH_ALEN] = { 0xfe, 0xdc, 0xba, 0x98, 0x76, 0x54 };
+	u32 data[8] = {};
+
+	fa_mac_encode(addr, true, false, data);
+	KUNIT_EXPECT_EQ(test, fa_test_bits(data, 0, 1), 1ULL);
+	KUNIT_EXPECT_EQ(test, fa_test_bits(data, 1, 48), 0xfedcba987654ULL);
+	KUNIT_EXPECT_EQ(test, fa_test_bits(data, 49, 15), 0ULL);
+	memset(data, 0, sizeof(data));
+	fa_mac_encode(addr, false, false, data);
+	KUNIT_EXPECT_EQ(test, fa_test_bits(data, 0, 1), 0ULL);
+	KUNIT_EXPECT_EQ(test, fa_test_bits(data, 1, 48), 0xfedcba987654ULL);
+	memset(data, 0, sizeof(data));
+	fa_mac_encode(addr, false, true, data);
+	KUNIT_EXPECT_EQ(test, fa_test_bits(data, 0, 1), 0ULL);
+	KUNIT_EXPECT_EQ(test, fa_test_bits(data, 1, 2), 2ULL);
+	KUNIT_EXPECT_EQ(test, fa_test_bits(data, 3, 16), 0ULL);
+	KUNIT_EXPECT_EQ(test, fa_test_bits(data, 19, 48), 0xfedcba987654ULL);
+	KUNIT_EXPECT_EQ(test, fa_test_bits(data, 67, 29), 0ULL);
+	/* Hit-count bits must exclude the adjacent timestamp and action bits. */
+	data[0] = U32_MAX;
+	data[1] = U32_MAX;
+	KUNIT_EXPECT_EQ(test, fa_hits(data), U32_MAX);
+	data[0] = 7;
+	data[1] = ~7U;
+	KUNIT_EXPECT_EQ(test, fa_hits(data), 0U);
+}
+
+static void fa_test_nat_actions(struct kunit *test)
+{
+	struct fa_rule rule = { .direction = FA_DIR_UNSET, .l4proto = IPPROTO_UDP };
+	struct flow_action_entry act = {
+		.mangle = {
+			.htype = FLOW_ACT_MANGLE_HDR_TYPE_IP4,
+			.offset = offsetof(struct iphdr, saddr),
+			.val = (__force u32)cpu_to_be32(0xc0000201),
+		},
+	};
+
+	KUNIT_ASSERT_EQ(test, fa_mangle(&rule, &act), 0);
+	KUNIT_EXPECT_EQ(test, rule.remap_ip, 0xc0000201U);
+	KUNIT_EXPECT_EQ(test, rule.direction, 0);
+	act.mangle.htype = FLOW_ACT_MANGLE_HDR_TYPE_UDP;
+	act.mangle.offset = 0;
+	act.mangle.mask = (__force u32)cpu_to_be32(0x0000ffff);
+	act.mangle.val = (__force u32)cpu_to_be32(0xabcd0000);
+	KUNIT_ASSERT_EQ(test, fa_mangle(&rule, &act), 0);
+	KUNIT_EXPECT_EQ(test, rule.remap_port, (u16)0xabcd);
+	KUNIT_EXPECT_EQ(test, rule.action, (u8)3);
+	/* Every negative case starts from its own rule, so that only the check
+	 * under test can reject it.
+	 */
+	rule = (struct fa_rule){ .direction = FA_DIR_UNSET, .l4proto = IPPROTO_UDP };
+	act.mangle.htype = FLOW_ACT_MANGLE_HDR_TYPE_IP4;
+	act.mangle.offset = offsetof(struct iphdr, saddr);
+	act.mangle.mask = 0;
+	KUNIT_ASSERT_EQ(test, fa_mangle(&rule, &act), 0);
+	/* Opposite-side rewrites cannot share a hardware entry. */
+	act.mangle.htype = FLOW_ACT_MANGLE_HDR_TYPE_UDP;
+	act.mangle.offset = 0;
+	act.mangle.mask = (__force u32)cpu_to_be32(0xffff0000);
+	KUNIT_EXPECT_EQ(test, fa_mangle(&rule, &act), -EOPNOTSUPP);
+	/* A second rewrite of the same field is rejected. */
+	rule = (struct fa_rule){ .direction = FA_DIR_UNSET, .l4proto = IPPROTO_UDP };
+	act.mangle.mask = (__force u32)cpu_to_be32(0x0000ffff);
+	KUNIT_ASSERT_EQ(test, fa_mangle(&rule, &act), 0);
+	KUNIT_EXPECT_EQ(test, fa_mangle(&rule, &act), -EOPNOTSUPP);
+	/* Partial IPv4 masks and arbitrary offsets must not be accepted. */
+	rule = (struct fa_rule){ .direction = FA_DIR_UNSET, .l4proto = IPPROTO_UDP };
+	act.mangle.htype = FLOW_ACT_MANGLE_HDR_TYPE_IP4;
+	act.mangle.offset = offsetof(struct iphdr, daddr);
+	act.mangle.mask = 1;
+	KUNIT_EXPECT_EQ(test, fa_mangle(&rule, &act), -EOPNOTSUPP);
+	rule = (struct fa_rule){ .direction = FA_DIR_UNSET, .l4proto = IPPROTO_UDP };
+	act.mangle.mask = 0;
+	act.mangle.offset = offsetof(struct iphdr, ttl);
+	KUNIT_EXPECT_EQ(test, fa_mangle(&rule, &act), -EOPNOTSUPP);
+}
+
+static void fa_test_ethernet_actions(struct kunit *test)
+{
+	const u8 expected[12] = { 0x02, 1, 2, 3, 4, 5, 0x02, 6, 7, 8, 9, 10 };
+	struct fa_rule rule = {};
+	struct flow_action_entry act = {
+		.mangle.htype = FLOW_ACT_MANGLE_HDR_TYPE_ETH,
+	};
+	int i;
+
+	for (i = 0; i < sizeof(expected); i += 4) {
+		act.mangle.offset = i;
+		memcpy(&act.mangle.val, expected + i, 4);
+		KUNIT_ASSERT_EQ(test, fa_mangle(&rule, &act), 0);
+	}
+	KUNIT_EXPECT_MEMEQ(test, rule.eth, expected, sizeof(expected));
+	KUNIT_EXPECT_PTR_EQ(test, memchr_inv(rule.eth_mask, 0xff, 12), NULL);
+	act.mangle.offset = 9;
+	KUNIT_EXPECT_EQ(test, fa_mangle(&rule, &act), -EOPNOTSUPP);
+}
+
+static void fa_test_rx_learning(struct kunit *test)
+{
+	struct bcm_ns_fa *fa = kunit_kzalloc(test, sizeof(*fa), GFP_KERNEL);
+	struct sk_buff *skb;
+	struct ethhdr *eth;
+	struct iphdr *ip;
+	struct udphdr *udp;
+	u8 *tag;
+
+	KUNIT_ASSERT_NOT_NULL(test, fa);
+	fa->learned = kunit_kcalloc(test, FA_SLOTS, sizeof(*fa->learned), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, fa->learned);
+	spin_lock_init(&fa->learn_lock);
+	INIT_LIST_HEAD(&fa->entries);
+	skb = alloc_skb(64, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	tag = skb_put_zero(skb, 4 + ETH_HLEN + sizeof(*ip) + sizeof(*udp));
+	tag[0] = FA_MISS_OPCODE << 5;
+	tag[1] = 0xfe;
+	tag[3] = 3;
+	eth = (void *)(tag + 4);
+	eth->h_proto = htons(ETH_P_IP);
+	eth->h_dest[0] = 2;
+	ip = (void *)(eth + 1);
+	ip->version = 4;
+	ip->ihl = 5;
+	ip->protocol = IPPROTO_UDP;
+	ip->tot_len = htons(sizeof(*ip) + sizeof(*udp));
+	ip->saddr = htonl(0xc0000201);
+	ip->daddr = htonl(0xc6336402);
+	udp = (void *)(ip + 1);
+	udp->source = htons(1234);
+	udp->dest = htons(5678);
+	ip->check = ip_fast_csum(ip, ip->ihl);
+	bcm_ns_fa_rx(fa, skb);
+	KUNIT_EXPECT_EQ(test, fa->learn_next, 1U);
+	KUNIT_EXPECT_TRUE(test, fa->learned[0].valid);
+	KUNIT_EXPECT_EQ(test, fa->learned[0].hash, (u8)0xfe);
+	KUNIT_EXPECT_EQ(test, fa->learned[0].port, (u8)3);
+	KUNIT_EXPECT_EQ(test, fa->learned[0].tuple.src, htonl(0xc0000201));
+	KUNIT_EXPECT_EQ(test, fa->learned[0].tuple.dport, htons(5678));
+	/* Preserve metadata for the brcm-fa DSA tagger. */
+	KUNIT_EXPECT_EQ(test, tag[0], (u8)(FA_MISS_OPCODE << 5));
+	ip->frag_off = htons(IP_MF);
+	ip->check = 0;
+	ip->check = ip_fast_csum(ip, ip->ihl);
+	bcm_ns_fa_rx(fa, skb);
+	KUNIT_EXPECT_EQ(test, fa->learn_next, 1U);
+	ip->frag_off = 0;
+	ip->check = 0;
+	ip->check = ip_fast_csum(ip, ip->ihl);
+	tag[2] = 1;
+	bcm_ns_fa_rx(fa, skb);
+	KUNIT_EXPECT_EQ(test, fa->learn_next, 1U);
+	tag[2] = 0;
+	ip->protocol = IPPROTO_TCP;
+	ip->check = 0;
+	ip->check = ip_fast_csum(ip, ip->ihl);
+	bcm_ns_fa_rx(fa, skb);
+	KUNIT_EXPECT_EQ(test, fa->learn_next, 1U);
+	ip->protocol = IPPROTO_UDP;
+	ip->check = 0;
+	ip->check = ip_fast_csum(ip, ip->ihl);
+	eth->h_proto = htons(ETH_P_8021Q);
+	bcm_ns_fa_rx(fa, skb);
+	KUNIT_EXPECT_EQ(test, fa->learn_next, 1U);
+	skb_trim(skb, 3);
+	bcm_ns_fa_rx(fa, skb);
+	KUNIT_EXPECT_EQ(test, fa->learn_next, 1U);
+	kfree_skb(skb);
+}
+
+static void fa_test_tcp_encode_and_mangle(struct kunit *test)
+{
+	struct fa_rule rule = { .l4proto = IPPROTO_TCP, .direction = FA_DIR_UNSET };
+	struct flow_action_entry act = {
+		.mangle = {
+			.htype = FLOW_ACT_MANGLE_HDR_TYPE_TCP,
+			.mask = (__force u32)cpu_to_be32(0xffff0000),
+			.val = (__force u32)cpu_to_be32(0x00001234),
+		},
+	};
+	u32 data[8] = {};
+
+	KUNIT_ASSERT_EQ(test, fa_mangle(&rule, &act), 0);
+	KUNIT_EXPECT_EQ(test, rule.remap_port, (u16)0x1234);
+	KUNIT_EXPECT_EQ(test, rule.direction, 1);
+	act.mangle.htype = FLOW_ACT_MANGLE_HDR_TYPE_UDP;
+	KUNIT_EXPECT_EQ(test, fa_mangle(&rule, &act), -EOPNOTSUPP);
+	fa_encode(&rule, 1, 2, 3, data);
+	KUNIT_EXPECT_EQ(test, fa_test_bits(data, 127, 1), 1ULL);
+	rule.l4proto = IPPROTO_UDP;
+	fa_encode(&rule, 1, 2, 3, data);
+	KUNIT_EXPECT_EQ(test, fa_test_bits(data, 127, 1), 0ULL);
+}
+
+static void fa_test_tcp_identity(struct kunit *test)
+{
+	struct fa_rule rule = {
+		.tuple = { cpu_to_be32(0xc0000202), cpu_to_be32(0xc6336402),
+			   cpu_to_be16(40000), cpu_to_be16(5001) },
+		.l4proto = IPPROTO_TCP,
+		.remap_ip = 0xcb007101,
+		.remap_port = 45000,
+		.action = FA_ACT_REMAP_IP | FA_ACT_REMAP_PORT,
+	};
+	struct fa_flow entry = { .l4proto = IPPROTO_TCP, .in_port = 3 };
+	struct fa_learned learn = { .valid = true, .l4proto = IPPROTO_UDP };
+	struct fa_tuple reply, control;
+
+	fa_reply_tuple(&rule, &reply);
+	KUNIT_EXPECT_EQ(test, reply.src, rule.tuple.dst);
+	KUNIT_EXPECT_EQ(test, reply.dst, htonl(rule.remap_ip));
+	KUNIT_EXPECT_EQ(test, reply.sport, rule.tuple.dport);
+	KUNIT_EXPECT_EQ(test, reply.dport, htons(rule.remap_port));
+	rule.direction = FA_DIR_DNAT;
+	fa_reply_tuple(&rule, &reply);
+	KUNIT_EXPECT_EQ(test, reply.src, htonl(rule.remap_ip));
+	KUNIT_EXPECT_EQ(test, reply.dst, rule.tuple.src);
+	KUNIT_EXPECT_EQ(test, reply.sport, htons(rule.remap_port));
+	KUNIT_EXPECT_EQ(test, reply.dport, rule.tuple.sport);
+
+	entry.tuple = rule.tuple;
+	entry.reply = reply;
+	entry.out_port = 4;
+	control = rule.tuple;
+	KUNIT_EXPECT_TRUE(test, fa_control_match(&entry, &control, 3));
+	KUNIT_EXPECT_FALSE(test, fa_control_match(&entry, &control, 2));
+	control.sport++;
+	KUNIT_EXPECT_FALSE(test, fa_control_match(&entry, &control, 3));
+	/* The reply direction retires the entry too, on its own ingress port. */
+	control = reply;
+	KUNIT_EXPECT_TRUE(test, fa_control_match(&entry, &control, 4));
+	KUNIT_EXPECT_FALSE(test, fa_control_match(&entry, &control, 3));
+	entry.l4proto = IPPROTO_UDP;
+	KUNIT_EXPECT_FALSE(test, fa_control_match(&entry, &control, 4));
+
+	/* Equal TCP/UDP four-tuples must never share a learned hash. A TCP
+	 * control packet also invalidates observations from the old lifetime.
+	 */
+	learn.tuple = rule.tuple;
+	KUNIT_EXPECT_FALSE(test, fa_learn_matches(&learn, &rule, 0));
+	learn.l4proto = IPPROTO_TCP;
+	KUNIT_EXPECT_TRUE(test, fa_learn_matches(&learn, &rule, 0));
+	KUNIT_EXPECT_FALSE(test, fa_learn_matches(&learn, &rule, 1));
+	rule.l4proto = IPPROTO_UDP;
+	learn.l4proto = IPPROTO_UDP;
+	/* UDP uses the route/neighbour epoch, independent of TCP controls. */
+	KUNIT_EXPECT_TRUE(test, fa_learn_matches(&learn, &rule, 0));
+	KUNIT_EXPECT_FALSE(test, fa_learn_matches(&learn, &rule, 1));
+}
+
+static void fa_test_tcp_rx_control(struct kunit *test)
+{
+	struct bcm_ns_fa *fa = kunit_kzalloc(test, sizeof(*fa), GFP_KERNEL);
+	struct sk_buff *skb;
+	struct ethhdr *eth;
+	struct iphdr *ip;
+	struct tcphdr *tcp;
+	u8 *tag;
+
+	KUNIT_ASSERT_NOT_NULL(test, fa);
+	fa->learned = kunit_kcalloc(test, FA_SLOTS, sizeof(*fa->learned), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, fa->learned);
+	INIT_LIST_HEAD(&fa->entries);
+	spin_lock_init(&fa->learn_lock);
+	skb = alloc_skb(128, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	tag = skb_put_zero(skb, FA_TAG_LEN + ETH_HLEN + sizeof(*ip) + sizeof(*tcp));
+	tag[0] = FA_MISS_OPCODE << 5;
+	tag[1] = 0xab;
+	tag[3] = 2;
+	eth = (void *)(tag + FA_TAG_LEN);
+	eth->h_proto = htons(ETH_P_IP);
+	ip = (void *)(eth + 1);
+	ip->version = 4;
+	ip->ihl = 5;
+	ip->protocol = IPPROTO_TCP;
+	ip->tot_len = htons(sizeof(*ip) + sizeof(*tcp));
+	ip->saddr = htonl(0xc0000202);
+	ip->daddr = htonl(0xc6336402);
+	ip->check = ip_fast_csum(ip, ip->ihl);
+	tcp = (void *)(ip + 1);
+	tcp->doff = 5;
+	tcp->source = htons(40000);
+	tcp->dest = htons(5001);
+	tcp->syn = 1;
+	bcm_ns_fa_rx(fa, skb);
+	KUNIT_EXPECT_EQ(test, fa->learn_next, 0U);
+	KUNIT_EXPECT_EQ(test, fa->control_generation, 1UL);
+	tcp->syn = 0;
+	tcp->ack = 1;
+	bcm_ns_fa_rx(fa, skb);
+	KUNIT_EXPECT_EQ(test, fa->learn_next, 1U);
+	KUNIT_EXPECT_EQ(test, fa->learned[0].l4proto, (u8)IPPROTO_TCP);
+	KUNIT_EXPECT_EQ(test, fa->learned[0].hash, (u8)0xab);
+	KUNIT_EXPECT_EQ(test, fa->learned[0].generation, 1UL);
+	/* Opcode-zero switch traps contain no hash, but still retire TCP. */
+	tag[0] = 0;
+	tag[1] = 1;
+	tag[2] = BIT(3);
+	tcp->fin = 1;
+	bcm_ns_fa_rx(fa, skb);
+	KUNIT_EXPECT_EQ(test, fa->learn_next, 1U);
+	KUNIT_EXPECT_EQ(test, fa->control_generation, 2UL);
+	tcp->fin = 0;
+	tcp->rst = 1;
+	bcm_ns_fa_rx(fa, skb);
+	KUNIT_EXPECT_EQ(test, fa->control_generation, 3UL);
+	tcp->doff = 4;
+	bcm_ns_fa_rx(fa, skb);
+	KUNIT_EXPECT_EQ(test, fa->control_generation, 3UL);
+	kfree_skb(skb);
+}
+
+static void fa_test_tcp_control_readiness(struct kunit *test)
+{
+	struct bcm_ns_fa *fa = kunit_kzalloc(test, sizeof(*fa), GFP_KERNEL);
+
+	FA_TEST_REQUIRE_DIRECT_MMIO(test);
+	KUNIT_ASSERT_NOT_NULL(test, fa);
+	fa->regs = (void __iomem *)kunit_kzalloc(test, 0xc0, GFP_KERNEL);
+	fa->learned = kunit_kcalloc(test, FA_SLOTS, sizeof(*fa->learned), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, fa->regs);
+	KUNIT_ASSERT_NOT_NULL(test, fa->learned);
+	mutex_init(&fa->lock);
+	spin_lock_init(&fa->learn_lock);
+	fa_control_state_change(fa, true);
+	KUNIT_EXPECT_TRUE(test, fa->tcp_ready);
+	fa_control_state_change(fa, false);
+	KUNIT_EXPECT_FALSE(test, fa->tcp_ready);
+	fa->stopping = true;
+	fa_control_state_change(fa, true);
+	KUNIT_EXPECT_FALSE(test, fa->tcp_ready);
+}
+
+static void fa_test_lookup_gate_preserves_tags(struct kunit *test)
+{
+	struct bcm_ns_fa *fa = kunit_kzalloc(test, sizeof(*fa), GFP_KERNEL);
+	u32 *regs = kunit_kzalloc(test, 0xc0, GFP_KERNEL);
+	u32 control = FA_CTL_CRC_OVERWRITE | FA_CTL_NO_DA_CHECK;
+	u32 header = FA_BRCM_HW | FA_BRCM_RX | FA_BRCM_TX | FA_BRCM_PARSE_EXCEPTIONS;
+
+	FA_TEST_REQUIRE_DIRECT_MMIO(test);
+	KUNIT_ASSERT_NOT_NULL(test, fa);
+	KUNIT_ASSERT_NOT_NULL(test, regs);
+	fa->regs = (void __iomem *)regs;
+	writel(control, fa->regs + FA_CTL);
+	writel(header, fa->regs + FA_BRCM_HDR);
+	fa->enabled = true;
+	fa->tcp_ready = true;
+	fa->route_mtu_ok = true;
+	fa_lookup_update(fa);
+	KUNIT_EXPECT_EQ(test, readl(fa->regs + FA_L2_ETHERTYPE),
+			(u32)(ETH_P_IP | ETH_P_IPV6 << 16));
+	fa->control_pending = true;
+	fa_lookup_update(fa);
+	KUNIT_EXPECT_EQ(test, readl(fa->regs + FA_L2_ETHERTYPE), 0U);
+	fa->control_pending = false;
+	fa_lookup_update(fa);
+	KUNIT_EXPECT_NE(test, readl(fa->regs + FA_L2_ETHERTYPE), 0U);
+	fa->route_mtu_ok = false;
+	fa_lookup_update(fa);
+	KUNIT_EXPECT_EQ(test, readl(fa->regs + FA_L2_ETHERTYPE), 0U);
+	fa->route_mtu_ok = true;
+	fa->tcp_ready = false;
+	fa_lookup_update(fa);
+	KUNIT_EXPECT_EQ(test, readl(fa->regs + FA_L2_ETHERTYPE), 0U);
+	fa->tcp_ready = true;
+	fa->enabled = false;
+	fa_lookup_update(fa);
+	KUNIT_EXPECT_EQ(test, readl(fa->regs + FA_L2_ETHERTYPE), 0U);
+	KUNIT_EXPECT_EQ(test, readl(fa->regs + FA_CTL), control);
+	KUNIT_EXPECT_EQ(test, readl(fa->regs + FA_BRCM_HDR), header);
+}
+
+static void fa_test_mtu_cleanup(void *ptr)
+{
+	struct bcm_ns_fa *fa = ptr;
+
+	fa_fib_reset(&fa->fib_nb);
+}
+
+static void fa_test_route_mtu(struct kunit *test)
+{
+	struct bcm_ns_fa *fa = kunit_kzalloc(test, sizeof(*fa), GFP_KERNEL);
+	struct dst_metrics metrics = {};
+	struct fib_info fi = { .fib_metrics = &metrics };
+	struct fib_entry_notifier_info entry = {
+		.info.family = AF_INET, .fi = &fi, .tb_id = RT_TABLE_MAIN,
+		.dst = 0xc0000200, .dst_len = 24,
+	};
+
+	KUNIT_ASSERT_NOT_NULL(test, fa);
+	spin_lock_init(&fa->learn_lock);
+	hash_init(fa->mtu_routes);
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, fa_test_mtu_cleanup, fa), 0);
+
+	fa_mtu_route_update(fa, FIB_EVENT_ENTRY_REPLACE, &entry);
+	KUNIT_EXPECT_TRUE(test, fa->route_mtu_ok);
+	metrics.metrics[RTAX_MTU - 1] = 1500;
+	fa_mtu_route_update(fa, FIB_EVENT_ENTRY_REPLACE, &entry);
+	KUNIT_EXPECT_TRUE(test, fa->route_mtu_ok);
+	metrics.metrics[RTAX_MTU - 1] = 1200;
+	fa_mtu_route_update(fa, FIB_EVENT_ENTRY_REPLACE, &entry);
+	KUNIT_EXPECT_FALSE(test, fa->route_mtu_ok);
+	KUNIT_EXPECT_EQ(test, fa->nr_mtu_routes, 1U);
+	/* Replays/replacements are idempotent; tables and prefixes are distinct. */
+	fa_mtu_route_update(fa, FIB_EVENT_ENTRY_REPLACE, &entry);
+	KUNIT_EXPECT_EQ(test, fa->nr_mtu_routes, 1U);
+	entry.tb_id++;
+	fa_mtu_route_update(fa, FIB_EVENT_ENTRY_REPLACE, &entry);
+	entry.dst_len++;
+	fa_mtu_route_update(fa, FIB_EVENT_ENTRY_REPLACE, &entry);
+	KUNIT_EXPECT_EQ(test, fa->nr_mtu_routes, 3U);
+	fa_mtu_route_update(fa, FIB_EVENT_ENTRY_DEL, &entry);
+	entry.dst_len--;
+	metrics.metrics[RTAX_MTU - 1] = 1500;
+	fa_mtu_route_update(fa, FIB_EVENT_ENTRY_REPLACE, &entry);
+	KUNIT_EXPECT_FALSE(test, fa->route_mtu_ok);
+	entry.tb_id--;
+	fa_mtu_route_update(fa, FIB_EVENT_ENTRY_REPLACE, &entry);
+	KUNIT_EXPECT_EQ(test, fa->nr_mtu_routes, 0U);
+	KUNIT_EXPECT_TRUE(test, fa->route_mtu_ok);
+	/* A registration retry must discard a partial replay before starting over. */
+	metrics.metrics[RTAX_MTU - 1] = 1000;
+	fa_mtu_route_update(fa, FIB_EVENT_ENTRY_REPLACE, &entry);
+	fa_fib_reset(&fa->fib_nb);
+	KUNIT_EXPECT_TRUE(test, hash_empty(fa->mtu_routes));
+	KUNIT_EXPECT_TRUE(test, fa->route_mtu_ok);
+}
+
+static void fa_test_route_mtu_capacity(struct kunit *test)
+{
+	struct bcm_ns_fa *fa = kunit_kzalloc(test, sizeof(*fa), GFP_KERNEL);
+	struct dst_metrics metrics = {};
+	struct fib_info fi = { .fib_metrics = &metrics };
+	struct fib_entry_notifier_info entry = {
+		.info.family = AF_INET, .fi = &fi, .tb_id = RT_TABLE_MAIN, .dst_len = 32,
+	};
+	unsigned int i;
+
+	KUNIT_ASSERT_NOT_NULL(test, fa);
+	spin_lock_init(&fa->learn_lock);
+	hash_init(fa->mtu_routes);
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, fa_test_mtu_cleanup, fa), 0);
+	/* Ordinary routes consume no tracking memory, regardless of FIB size. */
+	for (i = 0; i < 10000; i++) {
+		entry.dst = i;
+		fa_mtu_route_update(fa, FIB_EVENT_ENTRY_REPLACE, &entry);
+	}
+	KUNIT_EXPECT_EQ(test, fa->nr_mtu_routes, 0U);
+	KUNIT_EXPECT_TRUE(test, fa->route_mtu_ok);
+	metrics.metrics[RTAX_MTU - 1] = 1200;
+	for (i = 0; i <= FA_MTU_ROUTES_MAX; i++) {
+		entry.dst = i;
+		fa_mtu_route_update(fa, FIB_EVENT_ENTRY_REPLACE, &entry);
+	}
+	KUNIT_EXPECT_EQ(test, fa->nr_mtu_routes, (unsigned int)FA_MTU_ROUTES_MAX);
+	KUNIT_EXPECT_TRUE(test, fa->mtu_tracking_failed);
+	for (i = 0; i < FA_MTU_ROUTES_MAX; i++) {
+		entry.dst = i;
+		fa_mtu_route_update(fa, FIB_EVENT_ENTRY_DEL, &entry);
+	}
+	KUNIT_EXPECT_EQ(test, fa->nr_mtu_routes, 0U);
+	KUNIT_EXPECT_FALSE(test, fa->route_mtu_ok);
+	fa_fib_reset(&fa->fib_nb);
+	KUNIT_EXPECT_TRUE(test, fa->route_mtu_ok);
+}
+
+static void fa_test_route_suitability(struct kunit *test)
+{
+	struct dst_metrics metrics = {};
+	struct fib_info fi = { .fib_metrics = &metrics, .fib_nhs = 1 };
+	struct fib_nh_common nhc = {};
+	struct fib_result res = { .fi = &fi, .nhc = &nhc, .type = RTN_UNICAST };
+	struct fa_rule rule = {};
+
+	rule.out = kunit_kzalloc(test, sizeof(*rule.out), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, rule.out);
+	nhc.nhc_dev = rule.out;
+	rule.out_l3 = rule.out;
+	KUNIT_EXPECT_EQ(test, fa_route_supported(&rule, &res), 0);
+	/* A partial driver-side lookup cannot establish a stale owner. */
+	fi.fib_nhs = 2;
+	KUNIT_EXPECT_EQ(test, fa_route_supported(&rule, &res), -EOPNOTSUPP);
+	fi.fib_nhs = 1;
+	fi.nh = kunit_kzalloc(test, sizeof(*fi.nh), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, fi.nh);
+	KUNIT_EXPECT_EQ(test, fa_route_supported(&rule, &res), -EOPNOTSUPP);
+	fi.nh = NULL;
+	nhc.nhc_lwtstate = kunit_kzalloc(test, sizeof(*nhc.nhc_lwtstate), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, nhc.nhc_lwtstate);
+	KUNIT_EXPECT_EQ(test, fa_route_supported(&rule, &res), -EOPNOTSUPP);
+	nhc.nhc_lwtstate = NULL;
+	metrics.metrics[RTAX_MTU - 1] = 1200;
+	KUNIT_EXPECT_EQ(test, fa_route_supported(&rule, &res), -EOPNOTSUPP);
+	metrics.metrics[RTAX_MTU - 1] = 0;
+	nhc.nhc_gw_family = AF_INET6;
+	KUNIT_EXPECT_EQ(test, fa_route_supported(&rule, &res), -EOPNOTSUPP);
+	nhc.nhc_gw_family = 0;
+	nhc.nhc_dev = NULL;
+	KUNIT_EXPECT_EQ(test, fa_route_supported(&rule, &res), -EOPNOTSUPP);
+	nhc.nhc_dev = rule.out;
+	res.type = RTN_BLACKHOLE;
+	KUNIT_EXPECT_EQ(test, fa_route_supported(&rule, &res), -EOPNOTSUPP);
+}
+
+struct fa_test_owner {
+	struct bcm_ns_fa *fa;
+	unsigned int calls;
+	bool lookup_stopped;
+};
+
+static void fa_test_owner_invalidate(unsigned long cookie)
+{
+	struct fa_test_owner *owner = (struct fa_test_owner *)cookie;
+
+	owner->calls++;
+	owner->lookup_stopped = !readl(owner->fa->regs + FA_L2_ETHERTYPE);
+}
+
+static void fa_test_empty_work(struct work_struct *work)
+{
+}
+
+static void fa_test_invalidation(struct kunit *test)
+{
+	struct bcm_ns_fa *fa = kunit_kzalloc(test, sizeof(*fa), GFP_KERNEL);
+	struct fa_test_owner owner = { .fa = fa };
+	struct fa_flow entry = {
+		.cookie = (unsigned long)&owner,
+		.invalidate = fa_test_owner_invalidate,
+	};
+
+	FA_TEST_REQUIRE_DIRECT_MMIO(test);
+	KUNIT_ASSERT_NOT_NULL(test, fa);
+	fa->regs = (void __iomem *)kunit_kzalloc(test, 0xc0, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, fa->regs);
+	spin_lock_init(&fa->learn_lock);
+	INIT_WORK(&fa->control_work, fa_test_empty_work);
+	INIT_LIST_HEAD(&fa->entries);
+	list_add(&entry.list, &fa->entries);
+	fa->enabled = true;
+	fa->tcp_ready = true;
+	fa->route_mtu_ok = true;
+	fa_lookup_update(fa);
+	fa_invalidate(fa);
+	flush_work(&fa->control_work);
+	KUNIT_EXPECT_EQ(test, owner.calls, 1U);
+	KUNIT_EXPECT_TRUE(test, owner.lookup_stopped);
+	KUNIT_EXPECT_TRUE(test, test_bit(FA_FLOW_CLOSING, &entry.flags));
+	KUNIT_EXPECT_TRUE(test, fa->control_pending);
+	KUNIT_EXPECT_TRUE(test, fa->route_mtu_ok);
+	KUNIT_EXPECT_EQ(test, fa->invalidate_generation, 1UL);
+}
+
+struct fa_test_guards {
+	unsigned int adds, deletes;
+};
+
+static int fa_test_set_guard(void *priv, unsigned int slot, const u8 *addr, unsigned int port)
+{
+	struct fa_test_guards *guards = priv;
+
+	if (addr)
+		guards->adds++;
+	else
+		guards->deletes++;
+	return 0;
+}
+
+static void fa_test_unregister_switch(void *priv)
+{
+	brcm_fa_switch_unregister(priv);
+}
+
+static void fa_test_client_guards(struct kunit *test)
+{
+	struct bcm_ns_fa *fa = kunit_kzalloc(test, sizeof(*fa), GFP_KERNEL);
+	struct fa_test_guards *guards = kunit_kzalloc(test, sizeof(*guards), GFP_KERNEL);
+	struct brcm_fa_switch *sw = kunit_kzalloc(test, sizeof(*sw), GFP_KERNEL);
+	u8 addr[ETH_ALEN] = { 2, 0, 0, 0, 0, 1 };
+	int first, shared, i;
+
+	KUNIT_ASSERT_NOT_NULL(test, fa);
+	KUNIT_ASSERT_NOT_NULL(test, guards);
+	KUNIT_ASSERT_NOT_NULL(test, sw);
+	/* The opaque conduit identity need not be registered for the registry. */
+	fa->conduit = kunit_kzalloc(test, sizeof(*fa->conduit), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, fa->conduit);
+	sw->conduit = fa->conduit;
+	sw->set_guard = fa_test_set_guard;
+	sw->priv = guards;
+	brcm_fa_switch_register(sw);
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, fa_test_unregister_switch, sw), 0);
+	first = fa_client_get_port(fa, addr, 0);
+	KUNIT_ASSERT_GT(test, first, 0);
+	shared = fa_client_get_port(fa, addr, 0);
+	KUNIT_EXPECT_EQ(test, shared, first);
+	KUNIT_EXPECT_EQ(test, guards->adds, 1U);
+	/* A move cannot silently replace the guard of another live owner. */
+	KUNIT_EXPECT_EQ(test, fa_client_get_port(fa, addr, 1), -EAGAIN);
+	fa_client_put(fa, shared);
+	KUNIT_EXPECT_EQ(test, guards->deletes, 0U);
+	fa_client_put(fa, first);
+	KUNIT_EXPECT_EQ(test, guards->deletes, 1U);
+
+	for (i = 0; i < BRCM_FA_BRIDGE_GUARDS; i++) {
+		addr[5] = i;
+		KUNIT_ASSERT_GT(test, fa_client_get_port(fa, addr, 0), 0);
+	}
+	addr[4]++;
+	KUNIT_EXPECT_EQ(test, fa_client_get_port(fa, addr, 0), -ENOSPC);
+	for (i = 1; i <= BRCM_FA_BRIDGE_GUARDS; i++)
+		fa_client_put(fa, i);
+	KUNIT_EXPECT_EQ(test, guards->adds, guards->deletes);
+	KUNIT_EXPECT_EQ(test, brcm_fa_bridge_guard(fa->conduit, BRCM_FA_BRIDGE_GUARDS,
+						   addr, 0), -EINVAL);
+}
+
+static struct kunit_case fa_test_cases[] = {
+	KUNIT_CASE(fa_test_upper_device_rcu),
+	KUNIT_CASE(fa_test_bridge_state_rcu),
+	KUNIT_CASE(fa_test_client_guards),
+	KUNIT_CASE(fa_test_encode),
+	KUNIT_CASE(fa_test_mac_encode),
+	KUNIT_CASE(fa_test_nat_actions),
+	KUNIT_CASE(fa_test_ethernet_actions),
+	KUNIT_CASE(fa_test_rx_learning),
+	KUNIT_CASE(fa_test_tcp_encode_and_mangle),
+	KUNIT_CASE(fa_test_tcp_identity),
+	KUNIT_CASE(fa_test_tcp_rx_control),
+	KUNIT_CASE(fa_test_tcp_control_readiness),
+	KUNIT_CASE(fa_test_lookup_gate_preserves_tags),
+	KUNIT_CASE(fa_test_route_mtu),
+	KUNIT_CASE(fa_test_route_mtu_capacity),
+	KUNIT_CASE(fa_test_route_suitability),
+	KUNIT_CASE(fa_test_invalidation),
+	{}
+};
+
+static struct kunit_suite fa_test_suite = {
+	.name = "bcm-ns-fa",
+	.test_cases = fa_test_cases,
+};
+
+kunit_test_suite(fa_test_suite);
diff --git a/drivers/net/ethernet/broadcom/bcm-ns-fa.c b/drivers/net/ethernet/broadcom/bcm-ns-fa.c
index 800381a828ef5..c39de5d4a0106 100644
--- a/drivers/net/ethernet/broadcom/bcm-ns-fa.c
+++ b/drivers/net/ethernet/broadcom/bcm-ns-fa.c
@@ -2210,5 +2210,9 @@ struct bcm_ns_fa *bcm_ns_fa_init(struct net_device *dev)
 }
 EXPORT_SYMBOL_GPL(bcm_ns_fa_init);
 
+#if IS_ENABLED(CONFIG_BCM_NS_FA_KUNIT_TEST)
+#include "bcm-ns-fa-test.c"
+#endif
+
 MODULE_DESCRIPTION("Broadcom Northstar IPv4 TCP/UDP NAT flow accelerator");
 MODULE_LICENSE("GPL");
diff --git a/net/dsa/Kconfig b/net/dsa/Kconfig
index d62de6f716cd9..16adbe4d54f7a 100644
--- a/net/dsa/Kconfig
+++ b/net/dsa/Kconfig
@@ -81,6 +81,17 @@ config NET_DSA_TAG_BRCM_FA
 	  The B53 driver selects this tagger and uses it only for a switch
 	  explicitly connected to an accelerator.
 
+config NET_DSA_TAG_BRCM_FA_KUNIT_TEST
+	bool "KUnit tests for Broadcom FA tags" if !KUNIT_ALL_TESTS
+	depends on KUNIT=y && NET_DSA_TAG_BRCM_FA
+	default KUNIT_ALL_TESTS
+	help
+	  Tests are compiled into the parent driver and require built-in KUnit.
+	  Verify FA miss demultiplexing, parser-status handling, and rejection
+	  of unsupported opcodes without changing ordinary Broadcom tagging.
+	  Exercise source-port demultiplexing and consumption of the metadata
+	  tag through the receive path, without requiring a physical switch.
+
 config NET_DSA_TAG_HELLCREEK
 	tristate "Tag driver for Hirschmann Hellcreek TSN switches"
 	help
diff --git a/net/dsa/tag_brcm.c b/net/dsa/tag_brcm.c
index df1e43f8b11a9..e41b409400be7 100644
--- a/net/dsa/tag_brcm.c
+++ b/net/dsa/tag_brcm.c
@@ -577,5 +577,9 @@ static struct dsa_tag_driver *dsa_tag_driver_array[] =	{
 
 module_dsa_tag_drivers(dsa_tag_driver_array);
 
+#if IS_ENABLED(CONFIG_NET_DSA_TAG_BRCM_FA_KUNIT_TEST)
+#include "tag_brcm_test.c"
+#endif
+
 MODULE_DESCRIPTION("DSA tag driver for Broadcom switches using in-frame headers");
 MODULE_LICENSE("GPL");
diff --git a/net/dsa/tag_brcm_test.c b/net/dsa/tag_brcm_test.c
new file mode 100644
index 0000000000000..e9c71e29a3781
--- /dev/null
+++ b/net/dsa/tag_brcm_test.c
@@ -0,0 +1,200 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Included in tag_brcm.c: test the real receive path with a minimal DSA tree. */
+#include <kunit/test.h>
+
+struct brcm_fa_test_ctx {
+	struct dsa_switch_tree tree;
+	struct dsa_switch ds;
+	struct dsa_port cpu, user;
+	struct net_device *conduit, *port;
+};
+
+static void brcm_fa_test_free_netdev(void *ptr)
+{
+	free_netdev(ptr);
+}
+
+static int brcm_fa_test_init(struct kunit *test)
+{
+	struct brcm_fa_test_ctx *ctx;
+	struct dsa_user_priv *priv;
+	int err;
+
+	ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ctx);
+	ctx->conduit = alloc_etherdev(0);
+	KUNIT_ASSERT_NOT_NULL(test, ctx->conduit);
+	err = kunit_add_action_or_reset(test, brcm_fa_test_free_netdev, ctx->conduit);
+	if (err)
+		return err;
+	ctx->port = alloc_etherdev(sizeof(*priv));
+	KUNIT_ASSERT_NOT_NULL(test, ctx->port);
+	err = kunit_add_action_or_reset(test, brcm_fa_test_free_netdev, ctx->port);
+	if (err)
+		return err;
+	INIT_LIST_HEAD(&ctx->tree.ports);
+	ctx->ds.dst = &ctx->tree;
+	ctx->cpu.index = 8;
+	ctx->cpu.type = DSA_PORT_TYPE_CPU;
+	ctx->cpu.ds = &ctx->ds;
+	ctx->cpu.dst = &ctx->tree;
+	ctx->user.ds = &ctx->ds;
+	ctx->user.dst = &ctx->tree;
+	ctx->user.index = 3;
+	ctx->user.type = DSA_PORT_TYPE_USER;
+	ctx->user.user = ctx->port;
+	list_add(&ctx->user.list, &ctx->tree.ports);
+	ctx->conduit->dsa_ptr = &ctx->cpu;
+	priv = netdev_priv(ctx->port);
+	priv->dp = &ctx->user;
+	test->priv = ctx;
+	return 0;
+}
+
+static struct sk_buff *brcm_fa_test_skb(u8 opcode, u8 status, u8 port)
+{
+	struct sk_buff *skb = alloc_skb(64, GFP_KERNEL);
+	u8 *data;
+
+	if (!skb)
+		return NULL;
+	data = skb_put_zero(skb, 64);
+	data[0] = opcode << BRCM_OPCODE_SHIFT;
+	data[1] = 0xff; /* Hash: not a classification identifier. */
+	data[2] = status;
+	data[3] = port;
+	/* Reproduce eth_type_trans(): the tagger gets data after ETH_HLEN. */
+	skb_reset_mac_header(skb);
+	skb_pull(skb, ETH_HLEN);
+	return skb;
+}
+
+static void brcm_fa_test_miss(struct kunit *test)
+{
+	struct brcm_fa_test_ctx *ctx = test->priv;
+	struct sk_buff *skb, *result;
+	u8 *start;
+
+	/* A parser failure is for the software IP stack to handle; it must
+	 * not be confused with the reserved bits in a normal switch reason.
+	 */
+	skb = brcm_fa_test_skb(BRCM_FA_OPCODE_MISS, 0xff, 3);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	start = skb->data;
+	result = brcm_fa_tag_rcv(skb, ctx->conduit);
+	KUNIT_ASSERT_NOT_NULL(test, result);
+	KUNIT_EXPECT_PTR_EQ(test, result->dev, ctx->port);
+	KUNIT_EXPECT_PTR_EQ(test, result->data, start + BRCM_TAG_LEN);
+	KUNIT_EXPECT_EQ(test, result->len, 64U - ETH_HLEN - BRCM_TAG_LEN);
+	kfree_skb(result);
+}
+
+static void brcm_fa_test_opcodes(struct kunit *test)
+{
+	struct brcm_fa_test_ctx *ctx = test->priv;
+	struct sk_buff *skb, *result;
+	int opcode;
+
+	for (opcode = 0; opcode < 8; opcode++) {
+		skb = brcm_fa_test_skb(opcode, 0, 3);
+		KUNIT_ASSERT_NOT_NULL(test, skb);
+		result = brcm_fa_tag_rcv(skb, ctx->conduit);
+		if (!opcode || opcode == BRCM_FA_OPCODE_MISS) {
+			KUNIT_ASSERT_NOT_NULL(test, result);
+			kfree_skb(result);
+		} else {
+			KUNIT_EXPECT_PTR_EQ(test, result, NULL);
+		}
+	}
+}
+
+static void brcm_fa_test_strict_normal_tag(struct kunit *test)
+{
+	struct brcm_fa_test_ctx *ctx = test->priv;
+	struct sk_buff *skb;
+
+	skb = brcm_fa_test_skb(BRCM_FA_OPCODE_MISS, 0, 3);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	KUNIT_EXPECT_PTR_EQ(test, brcm_tag_rcv_ll(skb, ctx->conduit, ETH_HLEN, false), NULL);
+	skb = brcm_fa_test_skb(0, BRCM_EG_RC_RSVD, 3);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	KUNIT_EXPECT_PTR_EQ(test, brcm_fa_tag_rcv(skb, ctx->conduit), NULL);
+	skb = brcm_fa_test_skb(BRCM_FA_OPCODE_MISS, 0, 7);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	KUNIT_EXPECT_PTR_EQ(test, brcm_fa_tag_rcv(skb, ctx->conduit), NULL);
+}
+
+struct brcm_fa_control_test {
+	unsigned int calls, port;
+	__be16 protocol;
+};
+
+static void brcm_fa_test_receive(void *priv, struct sk_buff *skb, unsigned int port)
+{
+	struct brcm_fa_control_test *state = priv;
+
+	state->calls++;
+	state->port = port;
+	state->protocol = eth_hdr(skb)->h_proto;
+}
+
+static void brcm_fa_test_auxiliary_control(struct kunit *test)
+{
+	struct brcm_fa_test_ctx *ctx = test->priv;
+	struct brcm_fa_control_test state = {};
+	struct brcm_fa_control control = {
+		.conduit = ctx->port,
+		.receive = brcm_fa_test_receive,
+		.priv = &state,
+	};
+	struct dsa_port *data_cpu;
+	struct sk_buff *skb, *result;
+	u8 *data;
+
+	data_cpu = kunit_kzalloc(test, sizeof(*data_cpu), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, data_cpu);
+	data_cpu->ds = &ctx->ds;
+	data_cpu->type = DSA_PORT_TYPE_CPU;
+	data_cpu->index = 8;
+	data_cpu->conduit = ctx->port;
+	list_add(&data_cpu->list, &ctx->tree.ports);
+	ctx->cpu.index = 5;
+	skb = alloc_skb(64, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	data = skb_put_zero(skb, 64);
+	data[0] = 2;
+	data[6] = 2;
+	data[13] = 1; /* Classification ID. */
+	data[14] = BRCM_EG_RC_PROT_TERM;
+	data[15] = 3;
+	put_unaligned_be16(ETH_P_IP, data + 16);
+	skb_reset_mac_header(skb);
+	skb_pull(skb, ETH_HLEN);
+	brcm_fa_control_register(&control);
+	result = brcm_fa_tag_rcv(skb, ctx->conduit);
+	brcm_fa_control_unregister(&control);
+	KUNIT_ASSERT_NOT_NULL(test, result);
+	KUNIT_EXPECT_PTR_EQ(test, result->dev, ctx->port);
+	KUNIT_EXPECT_EQ(test, result->len, 64U - ETH_HLEN - BRCM_TAG_LEN);
+	KUNIT_EXPECT_FALSE(test, result->offload_fwd_mark);
+	KUNIT_EXPECT_EQ(test, state.calls, 1U);
+	KUNIT_EXPECT_EQ(test, state.port, 3U);
+	KUNIT_EXPECT_EQ(test, state.protocol, htons(ETH_P_IP));
+	kfree_skb(result);
+}
+
+static struct kunit_case brcm_fa_test_cases[] = {
+	KUNIT_CASE(brcm_fa_test_miss),
+	KUNIT_CASE(brcm_fa_test_auxiliary_control),
+	KUNIT_CASE(brcm_fa_test_opcodes),
+	KUNIT_CASE(brcm_fa_test_strict_normal_tag),
+	{}
+};
+
+static struct kunit_suite brcm_fa_test_suite = {
+	.name = "brcm-fa-tag",
+	.init = brcm_fa_test_init,
+	.test_cases = brcm_fa_test_cases,
+};
+
+kunit_test_suite(brcm_fa_test_suite);
diff --git a/net/netfilter/Kconfig b/net/netfilter/Kconfig
index 952724e462043..b80c568cc5da9 100644
--- a/net/netfilter/Kconfig
+++ b/net/netfilter/Kconfig
@@ -719,16 +719,17 @@ config NF_FLOW_TABLE
 	  To compile it as a module, choose M here.
 
 config NF_FLOW_TABLE_KUNIT_TEST
-	bool "KUnit tests for flowtable ownership" if !KUNIT_ALL_TESTS
+	bool "KUnit tests for flowtable ownership and cached paths" if !KUNIT_ALL_TESTS
 	depends on KUNIT=y && NF_FLOW_TABLE
 	default KUNIT_ALL_TESTS
 	help
-	  Test conntrack offload ownership during flowtable teardown.
-	  Check that GC keeps ownership until the flow is removed from the
-	  hash tables, after a pending hardware deletion has run, and that
-	  late teardown notifications cannot release a replacement owner.
-	  Check that GC does not extend a conntrack timeout repaired by teardown.
-	  These private tests are embedded in the flowtable core.
+	  Test that flowtable GC keeps conntrack ownership until the flow is
+	  removed from the hash tables, after a pending hardware deletion has
+	  run, that repeated teardown notifications cannot release a
+	  replacement owner, and that GC does not extend a timeout repaired by
+	  teardown. Also validate cached forwarding paths.
+	  Tests cover route expiry, neighbour changes and unsupported contexts.
+	  The tests are embedded in their parent translation units.
 
 config NF_FLOW_TABLE_PROCFS
 	bool "Supply flow table statistics in procfs"
diff --git a/net/netfilter/nf_flow_table_core_test.c b/net/netfilter/nf_flow_table_core_test.c
index 9bc7338add82d..faaedf671f648 100644
--- a/net/netfilter/nf_flow_table_core_test.c
+++ b/net/netfilter/nf_flow_table_core_test.c
@@ -110,10 +110,213 @@ static void nf_flow_test_extend_after_teardown(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, refcount_read(&ct->ct_general.use), 2);
 }
 
+static struct dst_entry *nf_flow_test_gc_dst_check(struct dst_entry *dst, u32 cookie)
+{
+	return dst->error ? NULL : dst;
+}
+
+static void nf_flow_test_gc_routes(struct kunit *test)
+{
+	static const struct {
+		const char *name;
+		enum flow_offload_xmit_type type;
+		bool keep_dst;
+		bool tunnel;
+		bool check;
+	} cases[] = {
+		{ "software direct", FLOW_OFFLOAD_XMIT_DIRECT, false, false, false },
+		{ "validation only", FLOW_OFFLOAD_XMIT_DIRECT, true, false, false },
+		{ "direct tunnel", FLOW_OFFLOAD_XMIT_DIRECT, false, true, true },
+		{ "HW direct tunnel", FLOW_OFFLOAD_XMIT_DIRECT, true, true, true },
+		{ "neighbour", FLOW_OFFLOAD_XMIT_NEIGH, false, false, true },
+		{ "HW neighbour", FLOW_OFFLOAD_XMIT_NEIGH, true, false, true },
+		{ "XFRM", FLOW_OFFLOAD_XMIT_XFRM, true, false, true },
+	};
+	static struct dst_ops ops = {
+		.family = AF_INET,
+		.check = nf_flow_test_gc_dst_check,
+	};
+	static struct nf_flowtable_type type;
+	unsigned int i, dir;
+
+	for (i = 0; i < ARRAY_SIZE(cases); i++) {
+		struct nf_flowtable table = { .type = &type };
+		struct nf_flow_route route = {};
+		struct flow_offload *flow;
+		struct net_device *dev;
+		struct rtable *rt;
+		struct nf_conn *ct;
+
+		flow = kunit_kzalloc(test, sizeof(*flow), GFP_KERNEL);
+		dev = kunit_kzalloc(test, sizeof(*dev), GFP_KERNEL);
+		rt = kunit_kcalloc(test, FLOW_OFFLOAD_DIR_MAX, sizeof(*rt), GFP_KERNEL);
+		ct = kunit_kzalloc(test, sizeof(*ct), GFP_KERNEL);
+		KUNIT_ASSERT_NOT_NULL(test, flow);
+		KUNIT_ASSERT_NOT_NULL(test, dev);
+		KUNIT_ASSERT_NOT_NULL(test, rt);
+		KUNIT_ASSERT_NOT_NULL(test, ct);
+		dev_net_set(dev, &init_net);
+		dev->mtu = 1500;
+		write_pnet(&ct->ct_net, &init_net);
+		ct->tuplehash[0].tuple.dst.protonum = IPPROTO_ICMP;
+		refcount_set(&ct->ct_general.use, 2);
+		flow->ct = ct;
+		flow->timeout = nf_flowtable_time_stamp + NF_FLOW_TIMEOUT;
+		/* Torn down flows are hardware flows with their deletion already
+		 * queued, so GC leaves them alone, rather than freeing the test
+		 * objects. Others are software flows: GC does nothing for them,
+		 * and cannot queue any STATS work, which would outlive the test.
+		 */
+		if (cases[i].check) {
+			set_bit(NF_FLOW_HW, &flow->flags);
+			set_bit(NF_FLOW_HW_DYING, &flow->flags);
+		}
+		set_bit(IPS_OFFLOAD_BIT, &ct->status);
+		for (dir = 0; dir < FLOW_OFFLOAD_DIR_MAX; dir++) {
+			struct dst_entry *dst = &rt[dir].dst;
+
+			dst->dev = dev;
+			dst->ops = &ops;
+			dst->obsolete = DST_OBSOLETE_FORCE_CHK;
+			dst_init_metrics(dst, dst_default_metrics.metrics, true);
+			/* One fixture reference and one transferred route reference. */
+			rcuref_init(&dst->__rcuref, 2);
+			flow->tuplehash[dir].tuple.l3proto = NFPROTO_IPV4;
+			route.tuple[dir].dst = dst;
+			route.tuple[dir].xmit_type = cases[i].type;
+			route.tuple[dir].in.num_tuns = cases[i].tunnel;
+		}
+		route.uses_bridge = i == 0;
+		route.bridge_genid = atomic_read(&init_net.ft.bridge_genid);
+		flow_offload_route_init(flow, &route, cases[i].keep_dst);
+		KUNIT_EXPECT_EQ(test, test_bit(NF_FLOW_BRIDGE, &flow->flags), route.uses_bridge);
+		/* Simulate the expired dst returned after an IPv4 generation change. */
+		rt[0].dst.error = ENETUNREACH;
+		KUNIT_EXPECT_EQ_MSG(test,
+				    !nf_flow_dst_check(&flow->tuplehash[0].tuple), cases[i].check,
+				    "packet path: %s", cases[i].name);
+		nf_flow_offload_gc_step(&table, flow, NULL);
+		KUNIT_EXPECT_EQ_MSG(test, test_bit(NF_FLOW_TEARDOWN, &flow->flags),
+				    cases[i].check, "GC path: %s", cases[i].name);
+		flow_offload_route_release(flow);
+		for (dir = 0; dir < FLOW_OFFLOAD_DIR_MAX; dir++)
+			KUNIT_EXPECT_EQ(test, rcuref_read(&rt[dir].dst.__rcuref), 1);
+	}
+}
+
+static void nf_flow_test_bridge_cache(struct kunit *test)
+{
+	static struct nf_flowtable_type type;
+	struct net_device *bridge;
+	struct net *net;
+	unsigned int i, dir;
+
+	net = kunit_kzalloc(test, sizeof(*net), GFP_KERNEL);
+	bridge = kunit_kzalloc(test, sizeof(*bridge), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, net);
+	KUNIT_ASSERT_NOT_NULL(test, bridge);
+	dev_net_set(bridge, net);
+
+	for (i = 0; i < 3; i++) {
+		struct nf_flowtable table = { .type = &type };
+		struct flow_offload_tuple_rhash *tuplehash;
+		struct flow_offload *flow;
+		struct nf_conn *ct;
+		bool bridged = i != 0;
+		int err;
+
+		ct = kunit_kzalloc(test, sizeof(*ct), GFP_KERNEL);
+		KUNIT_ASSERT_NOT_NULL(test, ct);
+		err = rhashtable_init(&table.rhashtable, &nf_flow_offload_rhash_params);
+		KUNIT_ASSERT_EQ(test, err, 0);
+		flow = kzalloc_obj(*flow);
+		if (!flow) {
+			rhashtable_destroy(&table.rhashtable);
+			KUNIT_FAIL(test, "flow allocation failed");
+			return;
+		}
+		write_pnet(&ct->ct_net, net);
+		ct->tuplehash[0].tuple.dst.protonum = IPPROTO_ICMP;
+		refcount_set(&ct->ct_general.use, 2);
+		set_bit(IPS_OFFLOAD_BIT, &ct->status);
+		flow->ct = ct;
+		flow->bridge_genid = atomic_read(&net->ft.bridge_genid);
+		if (bridged)
+			__set_bit(NF_FLOW_BRIDGE, &flow->flags);
+		for (dir = 0; dir < FLOW_OFFLOAD_DIR_MAX; dir++) {
+			flow->tuplehash[dir].tuple.dir = dir;
+			flow->tuplehash[dir].tuple.src_port = htons(10000 + dir);
+		}
+		err = flow_offload_add(&table, flow);
+		KUNIT_EXPECT_EQ(test, err, 0);
+		if (err) {
+			flow_offload_free(flow);
+			goto destroy;
+		}
+		rcu_read_lock();
+		tuplehash = flow_offload_lookup(&table, &flow->tuplehash[0].tuple);
+		KUNIT_EXPECT_NOT_NULL(test, tuplehash);
+		nf_flow_table_netevent(NULL, NETEVENT_BRIDGE_FDB_UPDATE, bridge);
+		KUNIT_EXPECT_EQ(test, nf_flow_bridge_stale(flow), bridged);
+		if (i == 1) {
+			/* A cached reply must miss immediately after a client move. */
+			tuplehash = flow_offload_lookup(&table, &flow->tuplehash[1].tuple);
+			KUNIT_EXPECT_PTR_EQ(test, tuplehash, NULL);
+			KUNIT_EXPECT_TRUE(test, test_bit(NF_FLOW_TEARDOWN, &flow->flags));
+		} else if (!bridged) {
+			tuplehash = flow_offload_lookup(&table, &flow->tuplehash[1].tuple);
+			KUNIT_EXPECT_NOT_NULL(test, tuplehash);
+			KUNIT_EXPECT_FALSE(test, test_bit(NF_FLOW_TEARDOWN, &flow->flags));
+		}
+		if (!bridged)
+			flow_offload_teardown(flow);
+		/* Also exercise GC without a packet-path lookup (i == 2).
+		 * Admission stays claimed until both hash entries are removed.
+		 */
+		KUNIT_EXPECT_TRUE(test, test_bit(IPS_OFFLOAD_BIT, &ct->status));
+		nf_flow_offload_gc_step(&table, flow, NULL);
+		KUNIT_EXPECT_FALSE(test, test_bit(IPS_OFFLOAD_BIT, &ct->status));
+		tuplehash = flow_offload_lookup(&table, &flow->tuplehash[0].tuple);
+		KUNIT_EXPECT_PTR_EQ(test, tuplehash, NULL);
+		rcu_read_unlock();
+destroy:
+		rcu_barrier();
+		KUNIT_EXPECT_EQ(test, refcount_read(&ct->ct_general.use), 1);
+		rhashtable_destroy(&table.rhashtable);
+	}
+}
+
+static void nf_flow_test_bridge_construction_race(struct kunit *test)
+{
+	struct nf_flowtable table = {};
+	struct flow_offload flow = {};
+	struct net_device *bridge;
+	struct nf_conn *ct;
+	struct net *net;
+
+	net = kunit_kzalloc(test, sizeof(*net), GFP_KERNEL);
+	bridge = kunit_kzalloc(test, sizeof(*bridge), GFP_KERNEL);
+	ct = kunit_kzalloc(test, sizeof(*ct), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, net);
+	KUNIT_ASSERT_NOT_NULL(test, bridge);
+	KUNIT_ASSERT_NOT_NULL(test, ct);
+	dev_net_set(bridge, net);
+	write_pnet(&ct->ct_net, net);
+	flow.ct = ct;
+	flow.bridge_genid = atomic_read_acquire(&net->ft.bridge_genid);
+	__set_bit(NF_FLOW_BRIDGE, &flow.flags);
+	nf_flow_table_netevent(NULL, NETEVENT_BRIDGE_FDB_UPDATE, bridge);
+	/* An FDB mutation between path lookup and publication prevents admission. */
+	KUNIT_EXPECT_EQ(test, flow_offload_add(&table, &flow), -ESTALE);
+}
+
 static struct kunit_case nf_flow_lifetime_cases[] = {
 	KUNIT_CASE(nf_flow_test_teardown_repeat),
 	KUNIT_CASE(nf_flow_test_hardware_retirement),
 	KUNIT_CASE(nf_flow_test_extend_after_teardown),
+	KUNIT_CASE(nf_flow_test_gc_routes),
+	KUNIT_CASE(nf_flow_test_bridge_cache),
+	KUNIT_CASE(nf_flow_test_bridge_construction_race),
 	{}
 };
 
diff --git a/net/netfilter/nf_flow_table_offload.c b/net/netfilter/nf_flow_table_offload.c
index daf42db2b31cf..acb4ea90688e8 100644
--- a/net/netfilter/nf_flow_table_offload.c
+++ b/net/netfilter/nf_flow_table_offload.c
@@ -1463,3 +1463,7 @@ void nf_flow_table_offload_exit(void)
 	destroy_workqueue(nf_flow_offload_del_wq);
 	destroy_workqueue(nf_flow_offload_stats_wq);
 }
+
+#if IS_ENABLED(CONFIG_NF_FLOW_TABLE_KUNIT_TEST)
+#include "nf_flow_table_offload_test.c"
+#endif
diff --git a/net/netfilter/nf_flow_table_offload_test.c b/net/netfilter/nf_flow_table_offload_test.c
new file mode 100644
index 0000000000000..c6393e6cf74d8
--- /dev/null
+++ b/net/netfilter/nf_flow_table_offload_test.c
@@ -0,0 +1,242 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <kunit/test.h>
+
+struct nf_flow_test_path {
+	struct dst_entry dst;
+	struct neighbour neigh;
+	bool no_neigh;
+};
+
+struct nf_flow_test_ctx {
+	struct flow_offload flow;
+	struct nf_flow_test_path paths[FLOW_OFFLOAD_DIR_MAX];
+	struct net_device *dev;
+	struct net_device bridge;
+	struct net_device *bridge_port;
+	bool bridge_vlan;
+};
+
+static int nf_flow_test_bridge_path(struct net_device_path_ctx *ctx,
+				    struct net_device_path *path)
+{
+	struct nf_flow_test_ctx *test_ctx = container_of(ctx->dev, struct nf_flow_test_ctx, bridge);
+
+	if (!test_ctx->bridge_port)
+		return -ENOENT;
+	path->type = DEV_PATH_BRIDGE;
+	path->dev = ctx->dev;
+	path->bridge.vlan_id = test_ctx->bridge_vlan;
+	path->bridge.vlan_mode = DEV_PATH_BR_VLAN_KEEP;
+	ctx->dev = test_ctx->bridge_port;
+	return 0;
+}
+
+static const struct net_device_ops nf_flow_test_bridge_ops = {
+	.ndo_fill_forward_path = nf_flow_test_bridge_path,
+};
+
+static const struct net_device_ops nf_flow_test_port_ops;
+
+static struct dst_entry *nf_flow_test_dst_check(struct dst_entry *dst, u32 cookie)
+{
+	return !dst->error && cookie == 42 ? dst : NULL;
+}
+
+static struct neighbour *nf_flow_test_neigh(const struct dst_entry *dst,
+					    struct net_device *dev,
+					    const struct flow_offload_tuple *other)
+{
+	struct nf_flow_test_path *path = container_of(dst, struct nf_flow_test_path, dst);
+
+	return path->no_neigh ? NULL : &path->neigh;
+}
+
+static int nf_flow_test_init(struct kunit *test)
+{
+	static struct dst_ops ops = {
+		.family = AF_INET,
+		.check = nf_flow_test_dst_check,
+	};
+	const u8 mac[ETH_ALEN] = { 2, 0, 0, 0, 0, 1 };
+	struct nf_flow_test_ctx *ctx;
+	unsigned int dir;
+
+	ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
+	if (!ctx)
+		return -ENOMEM;
+	ctx->dev = kunit_kzalloc(test, sizeof(*ctx->dev), GFP_KERNEL);
+	if (!ctx->dev)
+		return -ENOMEM;
+	ctx->dev->ifindex = 10;
+	ctx->dev->addr_len = ETH_ALEN;
+	ctx->dev->netdev_ops = &nf_flow_test_port_ops;
+	for (dir = 0; dir < FLOW_OFFLOAD_DIR_MAX; dir++) {
+		struct flow_offload_tuple *tuple = &ctx->flow.tuplehash[dir].tuple;
+		struct nf_flow_test_path *path = &ctx->paths[dir];
+
+		path->dst.dev = ctx->dev;
+		path->dst.ops = &ops;
+		path->dst.obsolete = DST_OBSOLETE_FORCE_CHK;
+		path->neigh.dev = ctx->dev;
+		path->neigh.nud_state = NUD_REACHABLE;
+		refcount_set(&path->neigh.refcnt, 1);
+		seqlock_init(&path->neigh.ha_lock);
+		ether_addr_copy(path->neigh.ha, mac);
+		tuple->dir = dir;
+		tuple->dst_cache = &path->dst;
+		tuple->dst_cookie = 42;
+		tuple->dst_validation_only = true;
+		tuple->l3proto = NFPROTO_IPV4;
+		tuple->xmit_type = FLOW_OFFLOAD_XMIT_DIRECT;
+		tuple->out.ifidx = ctx->dev->ifindex;
+		ether_addr_copy(tuple->out.h_dest, mac);
+	}
+	kunit_activate_static_stub(test, nf_flow_offload_neigh, nf_flow_test_neigh);
+	test->priv = ctx;
+	return 0;
+}
+
+static void nf_flow_test_cached_path(struct kunit *test)
+{
+	struct nf_flow_test_ctx *ctx = test->priv;
+	unsigned long cookie = (unsigned long)&ctx->flow.tuplehash[0].tuple;
+
+	/* Validation uses the selected dst and its cookie, without a new FIB
+	 * lookup that could omit mark/DSCP/oif from the owner's routing context.
+	 */
+	KUNIT_EXPECT_EQ(test, nf_flow_offload_validate(cookie, NULL), 0);
+	ctx->paths[1].dst.error = ENETUNREACH;
+	/* On-demand validation still checks a driver-only reference. */
+	KUNIT_EXPECT_TRUE(test, nf_flow_dst_check(&ctx->flow.tuplehash[1].tuple));
+	KUNIT_EXPECT_EQ(test, nf_flow_offload_validate(cookie, NULL), -ESTALE);
+	ctx->paths[1].dst.error = 0;
+	ctx->flow.tuplehash[1].tuple.dst_cookie = 41;
+	KUNIT_EXPECT_EQ(test, nf_flow_offload_validate(cookie, NULL), -ESTALE);
+	KUNIT_EXPECT_EQ(test, refcount_read(&ctx->paths[0].neigh.refcnt), 1);
+}
+
+static void nf_flow_test_neighbour_change(struct kunit *test)
+{
+	struct nf_flow_test_ctx *ctx = test->priv;
+	unsigned long cookie = (unsigned long)&ctx->flow.tuplehash[1].tuple;
+
+	ctx->paths[0].neigh.ha[5]++;
+	KUNIT_EXPECT_EQ(test, nf_flow_offload_validate(cookie, NULL), -ESTALE);
+	ctx->paths[0].neigh.ha[5]--;
+	ctx->paths[0].neigh.nud_state = NUD_FAILED;
+	KUNIT_EXPECT_EQ(test, nf_flow_offload_validate(cookie, NULL), -ESTALE);
+	/* A missing entry, such as one which was garbage collected, does not
+	 * prove the path stale, and validation must not create one.
+	 */
+	ctx->paths[0].neigh.nud_state = NUD_REACHABLE;
+	ctx->paths[0].no_neigh = true;
+	KUNIT_EXPECT_EQ(test, nf_flow_offload_validate(cookie, NULL), -EOPNOTSUPP);
+	KUNIT_EXPECT_EQ(test, refcount_read(&ctx->paths[0].neigh.refcnt), 1);
+}
+
+static void nf_flow_test_unsupported_context(struct kunit *test)
+{
+	struct nf_flow_test_ctx *ctx = test->priv;
+	unsigned long cookie = (unsigned long)&ctx->flow.tuplehash[0].tuple;
+	struct dst_entry *dst = ctx->flow.tuplehash[0].tuple.dst_cache;
+
+	ctx->flow.tuplehash[0].tuple.dst_cache = NULL;
+	KUNIT_EXPECT_EQ(test, nf_flow_offload_validate(cookie, NULL), -EOPNOTSUPP);
+	ctx->flow.tuplehash[0].tuple.dst_cache = dst;
+	ctx->flow.tuplehash[0].tuple.out.ifidx++;
+	KUNIT_EXPECT_EQ(test, nf_flow_offload_validate(cookie, NULL), -EOPNOTSUPP);
+	ctx->flow.tuplehash[0].tuple.out.ifidx--;
+	ctx->flow.tuplehash[0].tuple.l3proto = NFPROTO_IPV6;
+	KUNIT_EXPECT_EQ(test, nf_flow_offload_validate(cookie, NULL), -EOPNOTSUPP);
+}
+
+static void nf_flow_test_bridge_validation(struct kunit *test)
+{
+	struct nf_flow_test_ctx *ctx = test->priv;
+	struct flow_offload_tuple *tuple = &ctx->flow.tuplehash[0].tuple;
+	unsigned long cookie = (unsigned long)tuple;
+	const u8 mac[ETH_ALEN] = { 2, 0, 0, 0, 0, 2 };
+
+	ctx->bridge.priv_flags = IFF_EBRIDGE;
+	ctx->bridge.ifindex = 20;
+	ctx->bridge.addr_len = ETH_ALEN;
+	ctx->bridge.netdev_ops = &nf_flow_test_bridge_ops;
+	ctx->bridge_port = ctx->dev;
+	/* dev_addr is normally initialized by alloc_netdev(). */
+	ctx->bridge.dev_addr = mac;
+	ether_addr_copy(tuple->out.h_source, mac);
+	ctx->paths[0].dst.dev = &ctx->bridge;
+	KUNIT_EXPECT_EQ(test, nf_flow_offload_validate(cookie, NULL), 0);
+
+	/* Moving to another wired or wireless port invalidates the old cache. */
+	tuple->out.ifidx++;
+	KUNIT_EXPECT_EQ(test, nf_flow_offload_validate(cookie, NULL), -ESTALE);
+	tuple->out.ifidx--;
+	ctx->bridge_port = NULL;
+	KUNIT_EXPECT_EQ(test, nf_flow_offload_validate(cookie, NULL), -ESTALE);
+	ctx->bridge_port = ctx->dev;
+	ctx->bridge_vlan = true;
+	KUNIT_EXPECT_EQ(test, nf_flow_offload_validate(cookie, NULL), -EOPNOTSUPP);
+	ctx->bridge_vlan = false;
+	tuple->out.h_source[5]++;
+	KUNIT_EXPECT_EQ(test, nf_flow_offload_validate(cookie, NULL), -ESTALE);
+}
+
+static void nf_flow_test_ingress_mac(struct kunit *test)
+{
+	struct nf_flow_test_ctx *ctx = test->priv;
+	struct flow_offload_tuple *tuple = &ctx->flow.tuplehash[0].tuple;
+	u8 mac[ETH_ALEN];
+	unsigned long cookie = (unsigned long)tuple;
+
+	/* The ingress peer comes from the reverse cached route, not the last
+	 * observed packet, which might have a different Ethernet source.
+	 */
+	ctx->paths[1].neigh.ha[5] = 7;
+	ctx->flow.tuplehash[1].tuple.out.h_dest[5] = 7;
+	KUNIT_ASSERT_EQ(test, nf_flow_offload_validate(cookie, mac), 0);
+	KUNIT_EXPECT_EQ(test, mac[5], 7);
+	cookie = (unsigned long)&ctx->flow.tuplehash[1].tuple;
+	KUNIT_ASSERT_EQ(test, nf_flow_offload_validate(cookie, mac), 0);
+	KUNIT_EXPECT_EQ(test, mac[5], 1);
+	tuple->xmit_type = FLOW_OFFLOAD_XMIT_NEIGH;
+	KUNIT_EXPECT_EQ(test, nf_flow_offload_validate(cookie, mac), -EOPNOTSUPP);
+}
+
+static void nf_flow_test_bridge_generation(struct kunit *test)
+{
+	struct nf_flow_test_ctx *ctx = test->priv;
+	unsigned long cookie = (unsigned long)&ctx->flow.tuplehash[0].tuple;
+	struct nf_conn *ct;
+	struct net *net;
+
+	net = kunit_kzalloc(test, sizeof(*net), GFP_KERNEL);
+	ct = kunit_kzalloc(test, sizeof(*ct), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, net);
+	KUNIT_ASSERT_NOT_NULL(test, ct);
+	write_pnet(&ct->ct_net, net);
+	ctx->flow.ct = ct;
+	__set_bit(NF_FLOW_BRIDGE, &ctx->flow.flags);
+	KUNIT_EXPECT_EQ(test, nf_flow_offload_validate(cookie, NULL), 0);
+	atomic_inc(&net->ft.bridge_genid);
+	/* A pending hardware add must not use the pre-move software owner. */
+	KUNIT_EXPECT_EQ(test, nf_flow_offload_validate(cookie, NULL), -ESTALE);
+}
+
+static struct kunit_case nf_flow_path_cases[] = {
+	KUNIT_CASE(nf_flow_test_cached_path),
+	KUNIT_CASE(nf_flow_test_neighbour_change),
+	KUNIT_CASE(nf_flow_test_unsupported_context),
+	KUNIT_CASE(nf_flow_test_bridge_validation),
+	KUNIT_CASE(nf_flow_test_ingress_mac),
+	KUNIT_CASE(nf_flow_test_bridge_generation),
+	{}
+};
+
+static struct kunit_suite nf_flow_path_suite = {
+	.name = "nf-flow-path",
+	.init = nf_flow_test_init,
+	.test_cases = nf_flow_path_cases,
+};
+
+kunit_test_suite(nf_flow_path_suite);
