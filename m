Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535545;
	b=XuteaFNkTp0cqDZKiTo/CBEuVDHlx4gCdyoBFwWzUnP4/kZzHHNF0BaZoVuuPBmmUj91
	 TGyECq3DdXK7FwWcOMVAVEHcJmfPZkBZCjC/s4PJP5PLiBwwtG3SvkyBTrB1yifnvBI4w
	 fRsyp/X8YXGednb+JqaPLFuKn+wBnbTkKn6SPQ29glUQ83aW5ON5jT5MIy9JSaPwGF41d
	 POMhs+QM2f6oOHvyVXALX5M/9ho1C4nS+RntxYaEkUPnA8BbREZVlIYhb1vwIFRNAlthv
	 A87Qu+iXoztxUI2xy/BgVLVVgJM4jFR+flcZiQTaado03y7/PH7Ve2FExP+DcFDrupw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535545;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=sGuGJm7KCuOIWdmej7euuL1cLjg2kDM9EkjU6DJO4+8=;
	b=WmlrVE6Hlwt2jbjRgtIi6WZPU47UxZ6aBCSQGhBk0PRDkUQf5OG8iQaItxP7EDNBwxCg
	 L5Flq2EklmR7RFOZK/GkJ2VK8fmnIWl6NLA75VpfgY0ChBFc4bB71tbRxHeW4eLorRJT4
	 qHPjF/FMgbjgIOQafTSYATs6SGmBMcE++buOlD4oCsuuZkrw5GET+hz7PZFymzXak3yUp
	 oT4GQ2482JdaV2/Fo6vlqpoBQ8AcGTIrknqvYfJO66FKu1q7hYSEYOH+QhRSzRC27410e
	 95UUS3epuma0+LNgfcXDlzinyEd1wTHn9URinU28AUraqYEiVfHqLBParAw0mvj2pUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=D65Xl5gr;
	arc=none smtp.remote-ip=74.125.82.225
Received: from mail-dy1-f225.google.com (mail-dy1-f225.google.com [74.125.82.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B3460A3816
	for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 19:25:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00B3460A3816
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=D65Xl5gr
Received: by mail-dy1-f225.google.com with SMTP id 5a478bee46e88-386bd881d39so2242720eec.1
        for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 11:25:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535543; x=1798140343;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sGuGJm7KCuOIWdmej7euuL1cLjg2kDM9EkjU6DJO4+8=;
        b=ICE9LBf6v2WnpJp/hzVMY8JYH502D2UboL5B3ucyMxBGWNVsShNOggJ2Io4OTEtaBC
         rGs9QSAUwmxQ9FfT8NhkIi+E/5Ft+PMVWHTYbXaKa+BUkiQ8ATo1YL4Rl6ghHuavFl0Q
         KF5d20zCeZi4YO6NyAl1hm2Zb4qkzyBxK//7psGMRXkjsc1ojZqtOLFfXNm/Zu6BmNfx
         AtO/u1k3pg6u9OD8wLHyZtIh/B343jvJxLzcDRo0jQu3K2flmCWnbJleyTug4g8PeIrq
         Qx1I6qYLwDFqfcRZss7v/7bsRUQT0Pq0F0SVjbMLgXZjGjBxjOZziwCOu9Q5/Iu1spf1
         RWDg==
X-Forwarded-Encrypted: i=1; AL+hErExfcgEg9vBeUCBQx1l40VzK2DcL1uk7PvGdmIWcnVjOekGvaL412VQREN9mPga4koxLRrNbF2bDdSbgjTuhsA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGA9xUQWFecueWVABclfi0/argOBxUjHeMniHiC+TPBIwr7F/n3
	HU3amMzYJ17JcZVANkhW7T7ODd2AkLsOYYHe+pBwMGgS0AnSTjYD+J0bbphBodJTxPGdZZCt7PY
	UxzLyMCfvUEP7PmvJshHECWn00rQvAi9eDRC4WCQhtuPbsfUITNK49VLQMNQk8aIsbPjPpwPOLc
	vijJlUSmga36WqCc1l1vamHx+eSk0BgT+/I9/YrmYFyA7vTrvhhybEXoR1AKKCeNQWoCeStLJC9
	5otMNdq6oezGI8FMbNr72UpoHDk
X-Gm-Gg: AZFdTZfLixcRy/DBxLfHSjT46KpoPgGis6u6ClisyqA7hr/Rz2P6KpMqkhOQ/gcn5Xg
	Jbs1lZTIq08EVd/gZf05kRlTJBlXTuDutUUrlQdi0ksWCkfCdzAjbHxYTHB+uz/Wq+o5h8QXWQn
	oMMbKb6AxPnrvqidjeZOT+x75IcmJ8ATOGN7qkjMJJPFmFCqr1WRkBeTRVVpWhWgmL/tdp9dH5m
	+XGZrQDSNO99ynl6NwsB94AcMFneYmhaWxMTU1+9pAujZ+VSPnEa22BOjML/N2mOqzZ/jYv5NoK
	/zmbDMbfBE7mc4cCroD8QX19BWQgCSESL86dbf8EDmHFqWn9szAyrNfc6mxVLLolFaQh1h0TIe1
	9UvA5Bugds2Z4VErPqEk4wIMNf1JjarOszpywQUYXy3ej5x3jNGpq5LSa5I/mDYe6khsZeWqS/1
	tv2FTCvY6hZ/e2R8j7n8KI2/0XrDZt4uhSqoMyAiludcq83IyFpVk=
X-Received: by 2002:a05:7300:a943:b0:387:533f:71d7 with SMTP id 5a478bee46e88-38a72650fa7mr3416692eec.29.1797535542645;
        Thu, 17 Dec 2026 11:25:42 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id a92af1059eb24-1b783f76818sm124141c88.0.2026.12.17.11.25.41
        for <netfilter-devel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:25:42 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-923d5f78210so19627726d6.2
        for <netfilter-devel@vger.kernel.org>; Thu, 17 Dec 2026 11:25:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797535541; x=1798140341; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sGuGJm7KCuOIWdmej7euuL1cLjg2kDM9EkjU6DJO4+8=;
        b=D65Xl5grsgWDMjeejH+gVvBsQNEu+KpwsxbmVrZEFbwkjjP8HDhKACglX0Oa0GisYf
         02gtxeHfLkpD9OGjo1Qgz32tgYa4AdOCRbyqlQiORoH1M3xsGoMEOOerSR0srnDyJ8V5
         rAGxjutJIgLSXku6WskV6gRG1D2/yn5eYtc24=
X-Forwarded-Encrypted: i=1; AL+hErHRM6FPOuNsCbOEV8/blFnv+h6fXYAux9CoYyC34/g0AJKSoGo3KwETADRfbotTYqNX6k6z1olZxbK+KyNkz44=@vger.kernel.org
X-Received: by 2002:a05:6214:428f:b0:924:3110:4921 with SMTP id 6a1803df08f44-924533d92a3mr53575476d6.49.1797535539853;
        Thu, 17 Dec 2026 11:25:39 -0800 (PST)
X-Received: by 2002:a05:6214:428f:b0:924:3110:4921 with SMTP id 6a1803df08f44-924533d92a3mr53574296d6.49.1797535538767;
        Thu, 17 Dec 2026 11:25:38 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bea5bsm50486466d6.4.2026.12.17.11.25.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:25:38 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	andrew@lunn.ch,
	bcm-kernel-feedback-list@broadcom.com,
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
	rafal@milecki.pl,
	willemb@google.com,
	andrew+netdev@lunn.ch,
	bridge@lists.linux.dev,
	conor+dt@kernel.org,
	corbet@lwn.net,
	devicetree@vger.kernel.org,
	f.fainelli@gmail.com,
	idosch@nvidia.com,
	krzk+dt@kernel.org,
	linux-doc@vger.kernel.org,
	razor@blackwall.org,
	rdunlap@infradead.org,
	robh@kernel.org,
	skhan@linuxfoundation.org
Subject: [PATCH net-next v4 7/8] net: add KUnit coverage for FA and flowtable path validation
Date: Thu, 17 Dec 2026 11:24:56 -0800
Message-ID: <20261217192457.2164510-8-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217192457.2164510-1-florian.fainelli@broadcom.com>
References: <20261217192457.2164510-1-florian.fainelli@broadcom.com>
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
invalidation. Check B53 UDF layout, every IPv4 packet length, failed-
guard readiness, source-guard sharing and exhaustion, and FA/ordinary
switch tags.

Validate actual cached routes, expired cookies and neighbours, missing
context and the authoritative reverse peer MAC. Cover untagged bridge
path changes and queued hardware admission. The preceding bridge-cache
patch already tests software GC removal and ownership release.

Add seven route-initialization and GC scenarios for direct software and
validation-only routes, direct tunnels, neighbour routes and XFRM. Check
legacy automatic-validation policy and balanced dst references. Exercise
the RCU-only STP accessor, auxiliary forwarding marks and the ninth CFP
UDF validity bit. Keep private tests in their parent translation units
and the combined 39-case configuration beside the FA backend.

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
Changes in v4:
  - Merge the existing path/GC coverage with the prerequisite's synchronous
    table-destruction regression. The final combined QEMU suite has 39
    cases.

Changes in v3:
  - Replace namespace-generation expectations with per-flow FDB checks,
    including pending hardware admission. Keep focused GC tests in the
    bridge-cache patch. The final combined QEMU suite passes 38 cases.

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
 net/netfilter/nf_flow_table_core_test.c       |  92 ++
 net/netfilter/nf_flow_table_offload.c         |   4 +
 net/netfilter/nf_flow_table_offload_test.c    | 243 ++++++
 15 files changed, 1540 insertions(+), 7 deletions(-)
 create mode 100644 drivers/net/dsa/b53/b53_fa_test.c
 create mode 100644 drivers/net/ethernet/broadcom/.kunitconfig
 create mode 100644 drivers/net/ethernet/broadcom/bcm-ns-fa-test.c
 create mode 100644 net/dsa/tag_brcm_test.c
 create mode 100644 net/netfilter/nf_flow_table_offload_test.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 6c4b11637ef3e..a11ba000e49f0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5311,6 +5311,7 @@ F:	drivers/net/dsa/bcm_sf2*
 F:	include/linux/dsa/brcm.h
 F:	include/linux/platform_data/b53.h
 F:	net/dsa/tag_brcm.c
+F:	net/dsa/tag_brcm_test.c
 
 BROADCOM BCM2711/BCM2835 ARM ARCHITECTURE
 M:	Florian Fainelli <florian.fainelli@broadcom.com>
@@ -5677,6 +5678,8 @@ S:	Maintained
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
index f0c6937cff948..e8a4e55540d38 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -4022,6 +4022,10 @@ int b53_switch_register(struct b53_device *dev)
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
index 67bccb9d1d542..7d7930430a97b 100644
--- a/drivers/net/ethernet/broadcom/bcm-ns-fa.c
+++ b/drivers/net/ethernet/broadcom/bcm-ns-fa.c
@@ -2201,5 +2201,9 @@ struct bcm_ns_fa *bcm_ns_fa_init(struct net_device *dev)
 }
 EXPORT_SYMBOL_GPL(bcm_ns_fa_init);
 
+#if IS_ENABLED(CONFIG_BCM_NS_FA_KUNIT_TEST)
+#include "bcm-ns-fa-test.c"
+#endif
+
 MODULE_DESCRIPTION("Broadcom Northstar IPv4 TCP/UDP NAT flow accelerator");
 MODULE_LICENSE("GPL");
diff --git a/net/dsa/Kconfig b/net/dsa/Kconfig
index 54b578765907c..c117e1f80e418 100644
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
index d44ea3da40e2b..0bf164f261257 100644
--- a/net/netfilter/Kconfig
+++ b/net/netfilter/Kconfig
@@ -719,17 +719,18 @@ config NF_FLOW_TABLE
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
+	  Test that flowtable GC keeps conntrack ownership until the flow is
+	  removed from the hash tables, after a pending hardware deletion has
+	  run, that repeated teardown notifications cannot release a
+	  replacement owner, and that GC does not extend a timeout repaired by
+	  teardown. Also validate cached forwarding paths.
 	  Check that synchronous table destruction also releases ownership.
-	  These private tests are embedded in the flowtable core.
+	  Tests cover route expiry, neighbour changes and unsupported contexts.
+	  The tests are embedded in their parent translation units.
 
 config NF_FLOW_TABLE_PROCFS
 	bool "Supply flow table statistics in procfs"
diff --git a/net/netfilter/nf_flow_table_core_test.c b/net/netfilter/nf_flow_table_core_test.c
index 8366ee59b89d4..35eb6443828b6 100644
--- a/net/netfilter/nf_flow_table_core_test.c
+++ b/net/netfilter/nf_flow_table_core_test.c
@@ -150,6 +150,97 @@ static void nf_flow_test_table_purge(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, refcount_read(&ct->ct_general.use), 1);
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
+		flow_offload_route_init(flow, &route, cases[i].keep_dst);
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
 struct nf_flow_test_fdb {
 	struct net_device bridge;
 	struct net_device port[2];
@@ -333,6 +424,7 @@ static struct kunit_case nf_flow_lifetime_cases[] = {
 	KUNIT_CASE(nf_flow_test_hardware_retirement),
 	KUNIT_CASE(nf_flow_test_extend_after_teardown),
 	KUNIT_CASE(nf_flow_test_table_purge),
+	KUNIT_CASE(nf_flow_test_gc_routes),
 	KUNIT_CASE(nf_flow_test_bridge_cache),
 	KUNIT_CASE(nf_flow_test_bridge_construction_race),
 	KUNIT_CASE(nf_flow_test_bridge_validation_scope),
diff --git a/net/netfilter/nf_flow_table_offload.c b/net/netfilter/nf_flow_table_offload.c
index d55b83b80daa5..1b2b2ead5c330 100644
--- a/net/netfilter/nf_flow_table_offload.c
+++ b/net/netfilter/nf_flow_table_offload.c
@@ -1519,3 +1519,7 @@ void nf_flow_table_offload_exit(void)
 	destroy_workqueue(nf_flow_offload_del_wq);
 	destroy_workqueue(nf_flow_offload_stats_wq);
 }
+
+#if IS_ENABLED(CONFIG_NF_FLOW_TABLE_KUNIT_TEST)
+#include "nf_flow_table_offload_test.c"
+#endif
diff --git a/net/netfilter/nf_flow_table_offload_test.c b/net/netfilter/nf_flow_table_offload_test.c
new file mode 100644
index 0000000000000..47c4b9819f3bb
--- /dev/null
+++ b/net/netfilter/nf_flow_table_offload_test.c
@@ -0,0 +1,243 @@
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
+static void nf_flow_test_bridge_pending_add(struct kunit *test)
+{
+	struct nf_flow_test_ctx *ctx = test->priv;
+	struct flow_offload_tuple *tuple = &ctx->flow.tuplehash[0].tuple;
+	unsigned long cookie = (unsigned long)tuple;
+	const u8 mac[ETH_ALEN] = { 2, 0, 0, 0, 0, 2 };
+
+	ctx->bridge.priv_flags = IFF_EBRIDGE;
+	ctx->bridge.addr_len = ETH_ALEN;
+	ctx->bridge.netdev_ops = &nf_flow_test_bridge_ops;
+	ctx->bridge.dev_addr = mac;
+	ctx->bridge_port = ctx->dev;
+	ctx->paths[0].dst.dev = &ctx->bridge;
+	ether_addr_copy(tuple->out.h_source, mac);
+	__set_bit(NF_FLOW_BRIDGE, &ctx->flow.flags);
+	KUNIT_EXPECT_EQ(test, nf_flow_offload_validate(cookie, NULL), 0);
+	ctx->bridge_port = NULL;
+	/* A queued hardware add must revalidate its own FDB destination. */
+	KUNIT_EXPECT_EQ(test, nf_flow_offload_validate(cookie, NULL), -ESTALE);
+}
+
+static struct kunit_case nf_flow_path_cases[] = {
+	KUNIT_CASE(nf_flow_test_cached_path),
+	KUNIT_CASE(nf_flow_test_neighbour_change),
+	KUNIT_CASE(nf_flow_test_unsupported_context),
+	KUNIT_CASE(nf_flow_test_bridge_validation),
+	KUNIT_CASE(nf_flow_test_ingress_mac),
+	KUNIT_CASE(nf_flow_test_bridge_pending_add),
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
