Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798822523;
	b=hWcJ6MpJohCempg4/l8FM1iY2cVFvWvjFuykvkn6ZLplcV27e2CJ5F9B7+lZmg8pjOgx
	 Tzbx5AAc5Mnxozyzosb6qI9t5jVyT/c98xk3+AFJGRB3ZhLA5XKz/wonzsXkNxsViVl7A
	 gwZosUBmuRXVRJ83+Izr7K7A2q5iOf6IUYHES7o8OShWmueUiYCq+elaz5GFPkcVKQ4ZT
	 DHJczAB7O7pPA9GzNN465lAcoMOEOcor6Ngj+PIM06oHVP3yuuf4WTM6ccncoBGyNHXGK
	 M1gvwGAS0uCewcimGN62zxKzoOnLKhZ3acsekqgc9JhQBcHuGwrc1PqWBYHrpOUlpzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798822523;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JmX+TN67eQ6pRxB9nAfqGsquIHgjQdmRNUTSQpD5M8A=;
	b=LPGtO1qmilMbn1oWfWpa5B9zZhju0rPO+cq8Fv8SJQAY4hiXNsMiIook+S9w9e7h6kYG
	 yJCfy09ylI3FGWcjfK0ubFkiuf7WBfYdjgrf2jJcy6nxDL/LIyomLUsNujuhYVzQKiIYy
	 4L7HqAgbjFu7RUf7lz6Lt60jzPH7/bEmPnko0Nlst7ViYDK43DUqF4cka51bTGD34TnxH
	 mTB5XJB39PxGVPSTvVgt9sgSxeVub/hApf8i8HQ+IUGVCJYFolYrpaVBS0JCr9+3o4tOn
	 kGmfsRA4mulpo4O6FYwOJ5sFLjgGH2YElu6/Gwe7EHphNgiJWf+eXZx8ZjiKnKJfNzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=offbydefault.org;
	spf=pass smtp.mailfrom=offbydefault.org;
	dkim=pass header.d=offbydefault.org header.i=@offbydefault.org header.a=rsa-sha256 header.s=fm3 header.b=D2nYCOzp;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=vRyS50F1;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B2CA606A683
	for <netfilter-devel@vger.kernel.org>; Fri,  1 Jan 2027 16:55:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B2CA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=offbydefault.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=offbydefault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=offbydefault.org header.i=@offbydefault.org header.a=rsa-sha256 header.s=fm3 header.b=D2nYCOzp;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=vRyS50F1
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 966787A00E1
	for <netfilter-devel@vger.kernel.org>; Fri,  1 Jan 2027 11:55:21 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Fri, 01 Jan 2027 11:55:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	offbydefault.org; h=cc:cc:content-transfer-encoding:content-type
	:date:date:from:from:in-reply-to:message-id:mime-version
	:reply-to:subject:subject:to:to; s=fm3; t=1798822521; x=
	1798908921; bh=JmX+TN67eQ6pRxB9nAfqGsquIHgjQdmRNUTSQpD5M8A=; b=D
	2nYCOzpV5R+qbqMVGmZZCdZ7174RaCCMwF8T/Ehf5kQG+Z/bFNnlRNwHr9lGmqO+
	KvzjmSXgTwWC1s7Ze1jbVn6gw29xqk8oEqYzAkHLDcjqTIXfPwpPifR67OAg0Yd+
	bYnY4Edd8KdkkQMzfUSiIkthN4kOXVpgOT7Vox2Fdty62EFsmg0YxTxFlYphuxS5
	yrGX75J36HAqUaCARrrJeorc1MVtYUG1etv+iQx5YPtgLk8645qn5KpVkFFQiNS/
	8gQqOK5BYVtgmQ0KF+p0AFu0xCH9qYxzdK5SFDj1WOkfJK6zCML7Lvuh4c0aG82u
	UkSEk78bLTseG1c1x86IQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798822521; x=1798908921; bh=JmX+TN67eQ6pRxB9nAfqGsquIHgjQdmRNUT
	SQpD5M8A=; b=vRyS50F1ft5Jd/aXoOLGyIDm1CZ5xqvP2ejETJxjPF6hKdw2EiV
	kBVteUm2nxLbNvi5gbCQxORrzojWpOYyqJWXP1SPLLqZrvekAIgrrRUIofV0nUFm
	31/tip+nJKPneG3PXbH6g6iGdHoj6zwRSLzxkwexLvdfHsldE0cclf13Afm5/nkb
	H4ynqU2CbLTN6NLHPxVgqonLXV+38qUV1U2fUFEiGF1QMKtE4rfHGeUyJ+dX5oje
	VR5A8i4LObxfLjYTptZ8P0MEiiCWj7dSEakhmHXFlZxpdvCWwV6PbmxRqHviEMYV
	fVC4v1r5tW3fmwAqT5VWRKfIBvO4GOG4uhA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=offbydefault.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798822521; d=offbydefault.org;
	mf=PHBhdWxAb2ZmYnlkZWZhdWx0Lm9yZz4=;
	rt=PG5ldGZpbHRlci1kZXZlbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:WhG9kRP8nBjYlSF4mGv3+R0g/0CqaQENSgQyJL2bwhnyak1
	FdZqPhdJ1y8xvJlkjSii8vG5GguaweknM/as6Z/7mobp/aaxbPOKeBuC0Os5dtLo
	CGq6RqP7xLyit2kPhKVETkkeJFF3TvbekDjDZ1leUR5IiEU7Jviy/9SF7MU6I033
	V1azNx64fZMtRd9fFnObKNlqdg+4b9bipD37jJruQZLtu8e3+YDJ7bWovNIdaacF
	tXpkzxa2yt0WYqv0vMFTNpxS2zMRhYPTV25Rre26n1WLg2PfHazH5D3v6XHkrJc8
	e9ABCI2Fo+X6y4quY4kj23Ir4ZdPP6jQ7esp0zw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:NEtoFSNFA147H3iLzkAFktYUuzLcO8VrDZLWIZnUxZ0=:s9gOe5XA1bt1jq5n3i4PaUb/GGBiayzW732yU2w2Ghg=;
X-ME-Sender: <xms:eNo3a_T1RGEiTyYcP4vVbp7ZQH0O_Jdkk7ODTxPDISPrqxLuP4kS2-k>
    <xme:eNo3a8rDKqssCwCwL1Vpu2Jy1QwZDSX_dH0ZDV6zu1WOdIUXcjzRsvFlbtON-2uNr
    vh5-HLMlQrEWyf16Lqu_Z-dQ2H54WTR4rR23s5iTxMGVBFPRYE>
X-ME-Received: <xmr:eNo3ax30H8d9n8ikoi5wHiv4ZHetUjVXZuUt3vOweD42ss2h3yTASJMZvBDplKRMtDsz>
X-ME-Proxy-Cause: dmFkZTFfj/mATLFYaZFHWXbopRS3+WUVYD6xrHwWS/PgFXQNbqYmkISiZfmv+Bipwcj8yg
    LANnFjzmd5zO95VVdKrlOo9DBQu4LS0U3OXlyBDcP3/by4mxbg65pDQEk5dfnDSnQ9VPHK
    vDdA1+69r5AKnnsIzK954FeM2QksM/l5ANsVPkmyBJ0g8Y9dTxl0tVheOkLMAY0c+6ONcf
    eEjwaoNjz7M4ZNqsNTzB4RzUGNjXtnJekEtcUJgi9QoAMeSGe3hOEL2yZSgOPYm4BFAxE0
    6+EsZd4/5mnU6oF7F9/qFAB9TChd74IlAum2Lumnp8CkUV9c45UMCcL7RTTFZtiSq8W4EI
    8CdKNLsrUzfB5aMUayc7dLV5QxZZlctOS/unlnISCEx81FiLVdclHQJL4lPNy0tTDPXK04
    Yimj1hE3UgWrv1FopO4rtDAnDjE9uvOfl4oKU36MrsNoyZvYlCDJkMk6dKxh9jteITcaU3
    mWQ4VGCFVDgWT/HU+ONj9Rz3G+B/SoWFuYyV/AffQfs7f7VIFDrsq6BYqNZkfZ97PLY/BB
    XxDPKtuyJvvLs+erPjC8K2w5toDeDnXHnX4E4QdHGrbz84hcMqMKMEIiegM55k1T8Xr4vZ
    7wPduf4KVszHaD3PUtFJokdzesHrtKNXQ1U0r3W3eAq7qQpsgVwT0PsjSzcg
X-ME-Proxy: <xmx:eNo3az5p2muXS8s2kPBFlKmLie3DLNAm02tcK4G0LOPomvjbi3Z-Bw>
    <xmx:eNo3a9S8BbhOiuEPiam1XAwy7JMwn3WMBinO7lG7DXAYaYjj8EZa1Q>
    <xmx:eNo3a4UbNqANkPMmwJI2WMLxSU9jaRLSKLxkxjlhhAeDkocYckYeEw>
    <xmx:eNo3ayHM6c5EdDW27XDx6xhwe_qobWIVMCpK3qq5OT8iP1LZg8Mh-Q>
    <xmx:edo3a9TFSlxO9LpmfjKyHJWm9i-ddi4sN__WFVgwcvlTIOHLX2bt54Dv>
Feedback-ID: ibdbe4ae6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 1 Jan 2027 11:55:19 -0500 (EST)
From: Paul Ammann <paul@offbydefault.org>
To: netfilter-devel@vger.kernel.org,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>,
	Brendan Higgins <brendan.higgins@linux.dev>,
	David Gow <david@davidgow.net>,
	Rae Moar <raemoar63@gmail.com>,
	coreteam@netfilter.org,
	kunit-dev@googlegroups.com,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH nf-next] netfilter: conntrack: add KUnit tests for masked tuple matching
Date: Fri,  1 Jan 2027 11:55:18 -0500
Message-ID: <20270101165518.47800-1-paul@offbydefault.org>
X-Mailer: git-send-email 2.50.1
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

FTP and TFTP expectations specify the source address but leave the
source port open. Exercise both outcomes for the same pair of tuples
by changing only the source port mask.

Check that a wildcard source still requires the destination, protocol
and address family to match. Compare IPv4 addresses inside and outside
a /24 to test a mask with both set and clear bits in the same word.
Include an IPv6 pair that differs only in the last address word.

Enable Netfilter and conntrack in the KUnit all_tests.config so that
the suite runs with the other networking tests.

Signed-off-by: Paul Ammann <paul@offbydefault.org>
---
Tested against nf-next at 52ea7895c537 with GCC 15.2.0.

All 12 tests passed on arm64 under QEMU, both built into the kernel
and as a loadable module.

The full x86-64 UML KUnit run completed with 9,918 tests passed,
55 skipped and no failures. All 12 conntrack tuple tests passed.

Sparse reported no warnings for the new test file.

 net/netfilter/Kconfig                         |  15 ++
 net/netfilter/Makefile                        |   1 +
 .../tests/nf_conntrack_tuple_kunit.c          | 158 ++++++++++++++++++
 tools/testing/kunit/configs/all_tests.config  |   2 +
 4 files changed, 176 insertions(+)
 create mode 100644 net/netfilter/tests/nf_conntrack_tuple_kunit.c

diff --git a/net/netfilter/Kconfig b/net/netfilter/Kconfig
index 09874c26fd13..80aeb8ba155f 100644
--- a/net/netfilter/Kconfig
+++ b/net/netfilter/Kconfig
@@ -108,6 +108,21 @@ config NF_LOG_SYSLOG
 	  by means of per-address-family sysctl tunables.
 
 if NF_CONNTRACK
+config NF_CONNTRACK_TUPLE_KUNIT_TEST
+	tristate "KUnit tests for conntrack tuples" if !KUNIT_ALL_TESTS
+	depends on KUNIT
+	default KUNIT_ALL_TESTS
+	help
+	  Use the KUnit testing framework to check masked tuple matching
+	  for connection tracking expectations. The tests cover exact
+	  and wildcard source addresses and ports, and verify that the
+	  destination, protocol and address family must still match.
+	  They require no network traffic.
+
+	  See Documentation/dev-tools/kunit/ for more information.
+
+	  If unsure, say N.
+
 config NETFILTER_CONNCOUNT
 	tristate
 
diff --git a/net/netfilter/Makefile b/net/netfilter/Makefile
index 6bf74d488a29..f94fac0cda98 100644
--- a/net/netfilter/Makefile
+++ b/net/netfilter/Makefile
@@ -32,6 +32,7 @@ obj-$(CONFIG_NETFILTER_NETLINK_HOOK) += nfnetlink_hook.o
 
 # connection tracking
 obj-$(CONFIG_NF_CONNTRACK) += nf_conntrack.o
+obj-$(CONFIG_NF_CONNTRACK_TUPLE_KUNIT_TEST) += tests/nf_conntrack_tuple_kunit.o
 
 # netlink interface for nf_conntrack
 obj-$(CONFIG_NF_CT_NETLINK) += nf_conntrack_netlink.o
diff --git a/net/netfilter/tests/nf_conntrack_tuple_kunit.c b/net/netfilter/tests/nf_conntrack_tuple_kunit.c
new file mode 100644
index 000000000000..b451fcb52041
--- /dev/null
+++ b/net/netfilter/tests/nf_conntrack_tuple_kunit.c
@@ -0,0 +1,158 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* KUnit tests for masked conntrack tuple matching. */
+
+#include <kunit/test.h>
+#include <net/netfilter/nf_conntrack_tuple.h>
+
+static const struct nf_conntrack_tuple tuple = {
+	.src.l3num = NFPROTO_IPV4,
+	.src.u3.ip = cpu_to_be32(0xc0000201),
+	.src.u.tcp.port = cpu_to_be16(12345),
+	.dst.u3.ip = cpu_to_be32(0xc0000202),
+	.dst.u.tcp.port = cpu_to_be16(80),
+	.dst.protonum = IPPROTO_TCP,
+};
+
+static const struct nf_conntrack_tuple_mask exact = {
+	.src.u3.ip = cpu_to_be32(U32_MAX),
+	.src.u.all = cpu_to_be16(U16_MAX),
+};
+
+/* FTP and TFTP expectations leave the source port unspecified. */
+static const struct nf_conntrack_tuple_mask addr_only = {
+	.src.u3.ip = cpu_to_be32(U32_MAX),
+};
+
+static const struct nf_conntrack_tuple_mask wildcard;
+
+static const struct nf_conntrack_tuple_mask prefix24 = {
+	.src.u3.ip = cpu_to_be32(0xffffff00),
+	.src.u.all = cpu_to_be16(U16_MAX),
+};
+
+static void tuple_exact_match(struct kunit *test)
+{
+	struct nf_conntrack_tuple t = tuple;
+
+	KUNIT_EXPECT_TRUE(test, nf_ct_tuple_mask_cmp(&t, &tuple, &exact));
+}
+
+static void tuple_src_port_mismatch(struct kunit *test)
+{
+	struct nf_conntrack_tuple t = tuple;
+
+	t.src.u.tcp.port = htons(12346);
+	KUNIT_EXPECT_FALSE(test, nf_ct_tuple_mask_cmp(&t, &tuple, &exact));
+}
+
+static void tuple_src_port_wildcard(struct kunit *test)
+{
+	struct nf_conntrack_tuple t = tuple;
+
+	t.src.u.tcp.port = htons(12346);
+	KUNIT_EXPECT_TRUE(test, nf_ct_tuple_mask_cmp(&t, &tuple, &addr_only));
+}
+
+static void tuple_src_addr_mismatch(struct kunit *test)
+{
+	struct nf_conntrack_tuple t = tuple;
+
+	t.src.u3.ip = htonl(0xc0000203);
+	KUNIT_EXPECT_FALSE(test, nf_ct_tuple_mask_cmp(&t, &tuple, &addr_only));
+}
+
+static void tuple_dst_addr_mismatch(struct kunit *test)
+{
+	struct nf_conntrack_tuple t = tuple;
+
+	t.dst.u3.ip = htonl(0xc0000203);
+	KUNIT_EXPECT_FALSE(test, nf_ct_tuple_mask_cmp(&t, &tuple, &wildcard));
+}
+
+static void tuple_dst_port_mismatch(struct kunit *test)
+{
+	struct nf_conntrack_tuple t = tuple;
+
+	t.dst.u.tcp.port = htons(81);
+	KUNIT_EXPECT_FALSE(test, nf_ct_tuple_mask_cmp(&t, &tuple, &wildcard));
+}
+
+static void tuple_protocol_mismatch(struct kunit *test)
+{
+	struct nf_conntrack_tuple t = tuple;
+
+	t.dst.protonum = IPPROTO_UDP;
+	KUNIT_EXPECT_FALSE(test, nf_ct_tuple_mask_cmp(&t, &tuple, &wildcard));
+}
+
+static void tuple_family_mismatch(struct kunit *test)
+{
+	struct nf_conntrack_tuple t = tuple;
+
+	/* Keep the address bits identical to isolate the family check. */
+	t.src.l3num = NFPROTO_IPV6;
+	KUNIT_EXPECT_FALSE(test, nf_ct_tuple_mask_cmp(&t, &tuple, &wildcard));
+}
+
+static void tuple_ipv6_src_mismatch(struct kunit *test)
+{
+	struct nf_conntrack_tuple_mask mask = exact;
+	struct nf_conntrack_tuple v6 = tuple;
+	struct nf_conntrack_tuple t;
+
+	v6.src.l3num = NFPROTO_IPV6;
+	memset(&mask.src.u3, 0xff, sizeof(mask.src.u3));
+	t = v6;
+	t.src.u3.ip6[3] = htonl(1);
+	KUNIT_EXPECT_FALSE(test, nf_ct_tuple_mask_cmp(&t, &v6, &mask));
+}
+
+static void tuple_src_addr_wildcard(struct kunit *test)
+{
+	struct nf_conntrack_tuple t = tuple;
+
+	t.src.u3.ip = htonl(0xc0000301);
+	KUNIT_EXPECT_TRUE(test, nf_ct_tuple_mask_cmp(&t, &tuple, &wildcard));
+}
+
+static void tuple_src_prefix_match(struct kunit *test)
+{
+	struct nf_conntrack_tuple t = tuple;
+
+	t.src.u3.ip = htonl(0xc00002fe);
+	KUNIT_EXPECT_TRUE(test, nf_ct_tuple_mask_cmp(&t, &tuple, &prefix24));
+}
+
+static void tuple_src_prefix_mismatch(struct kunit *test)
+{
+	struct nf_conntrack_tuple t = tuple;
+
+	t.src.u3.ip = htonl(0xc0000301);
+	KUNIT_EXPECT_FALSE(test, nf_ct_tuple_mask_cmp(&t, &tuple, &prefix24));
+}
+
+static struct kunit_case nf_conntrack_tuple_cases[] = {
+	KUNIT_CASE(tuple_exact_match),
+	KUNIT_CASE(tuple_src_port_mismatch),
+	KUNIT_CASE(tuple_src_port_wildcard),
+	KUNIT_CASE(tuple_src_addr_mismatch),
+	KUNIT_CASE(tuple_dst_addr_mismatch),
+	KUNIT_CASE(tuple_dst_port_mismatch),
+	KUNIT_CASE(tuple_protocol_mismatch),
+	KUNIT_CASE(tuple_family_mismatch),
+	KUNIT_CASE(tuple_ipv6_src_mismatch),
+	KUNIT_CASE(tuple_src_addr_wildcard),
+	KUNIT_CASE(tuple_src_prefix_match),
+	KUNIT_CASE(tuple_src_prefix_mismatch),
+	{}
+};
+
+static struct kunit_suite nf_conntrack_tuple_suite = {
+	.name = "nf_conntrack_tuple",
+	.test_cases = nf_conntrack_tuple_cases,
+};
+
+kunit_test_suite(nf_conntrack_tuple_suite);
+
+MODULE_DESCRIPTION("KUnit tests for conntrack tuple matching");
+MODULE_LICENSE("GPL");
diff --git a/tools/testing/kunit/configs/all_tests.config b/tools/testing/kunit/configs/all_tests.config
index 31e930a0fb69..d17484354371 100644
--- a/tools/testing/kunit/configs/all_tests.config
+++ b/tools/testing/kunit/configs/all_tests.config
@@ -29,6 +29,8 @@ CONFIG_MCTP=y
 CONFIG_MCTP_FLOWS=y
 
 CONFIG_INET=y
+CONFIG_NETFILTER=y
+CONFIG_NF_CONNTRACK=y
 CONFIG_MPTCP=y
 
 CONFIG_NETDEVICES=y
