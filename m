Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321865;
	b=g+kxjpB/JHpnHegcgtrFYKkrqpPHDxKVq7RU3eHxlDLhTGhC9GABi6rd8sVeT8UZE7Gu
	 nFtgZLlbWVydzwS5gXSb8eDh7F8c/Ns2gM8j9e3WUfTDcAM+f5j2ZuSAudW6O7tBPh1oA
	 aYrH1jFfwfTG0E3TFR7FcKqpFWOBDwPJ8jjpDDhzgPsJB2B3fLnaRT3VIAgrQsKciA8uY
	 CyHY6kjNZzPq8w1j0RWQp6XWArfo8hmAB1GK3GUDzH1daog3Pjp/X6Fm/SLKVSFLl21xz
	 XjHW7xoCS7XAIwtdp4on0r5FtjAExSRfWeL/6yu/VsNflJwR7muCpyLwSgy/R+JApDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321865;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=wcuBeTaUG2EDSUwk7UHysqKiXpwnpOAVC6vpHeH83aU=;
	b=XaRDlw0MWBfzoqlE3J0XAV5/Ww0iH4Pv85VEXMGkvsBNMFpJtrD6SD6Oy+tY5TM8k4fT
	 TbkRMFSTeV1sj90EsRerOLquhPTl2IpMhoG+vNgC9OU2Lw8+TupIL0EDKYEe0N+nFplM9
	 dWZ9AR62oBdu6D2Jyx70X3kiqykih5Us0IRGog1V/gxXjqjqTfYj8t3RYN4W9NedMz10a
	 e+N/TqOCq8qQiqHqG9OqWC3TDbtECUh4bxrm7O3dIl9M+zorRB3+VUguLT0efkMxcnN52
	 lnZJuzfKdll3aAMCtT6qzPOjQTP2oykB98/LlxmPnCJcFNtMgGfVjoWHZHqL4k1eJpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=M6dVvP+s;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7FC0606A31D
	for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 08:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7FC0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=M6dVvP+s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=wc
	uBeTaUG2EDSUwk7UHysqKiXpwnpOAVC6vpHeH83aU=; b=M6dVvP+sKNk6/cC7vZ
	QzUkiUQdgMy3cSa22WNTXXKEFy6QsW0bzRSBf+4CzYWxzhW97axzg/oZfR3oSf91
	yA1FjvfHJ0fA/t4/dvEZkczGxmjKO97LBTLIutsiM7hNvOPfoxlLTAKP7mxQa98W
	ZYN4TPru7VSl8u15vB2jbJZ/E=
Received: from shaos.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgDnzI1U9CBrPtPeLw--.13570S2;
	Tue, 15 Dec 2026 16:03:33 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: pablo@netfilter.org,
	fw@strlen.de,
	netfilter-devel@vger.kernel.org
Cc: phil@nwl.cc,
	coreteam@netfilter.org
Subject: [PATCH net] netfilter: bound IPv6 extension-header logging
Date: Tue, 15 Dec 2026 08:03:32 +0000
Message-Id: <20261215080332.1617365-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:PygvCgDnzI1U9CBrPtPeLw--.13570S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ArykGFW7Ar1fXr1rGw47twb_yoW8Kr1xpa
	48KFW8Kr4xXr1fu397JF4I9rZ8Krs8C3W7urW8J34ayas5Gr1Yka4fKay7Ka4qgrs5Cr43
	Zryqgr4Yq3Z5AaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UN4SwUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8RU1Q2sg9FWpbAAA39

Review of the IPv6 syslog logger path found that dump_ipv6_packet() walks
extension headers without the count limit used by IPv6 protocol parsing. An
IPv6 LOG rule in PREROUTING can call it before protocol delivery rejects an
over-limit chain. This path requires an administrator-configured rule.

Stop logging extension headers after IP6_MAX_EXT_HDRS_CNT and add a marker to
the log record. KUnit and live ip6tables tests confirm that 12 headers still
reach UDP, while a 13-header chain stops at the configured limit.

Fixes: 3744b0964d52 ("ipv6: Implement limits on extension header parsing")
Link: https://gist.github.com/shaos26/7dfac8608aa505e9b8f2f9d3a39c90e8
Signed-off-by: Shawn Shao <shawnq1@163.com>

---

Tested: x86_64 QEMU/KVM baseline and fixed builds; nf-log-syslog-ipv6
KUnit test. A TAP/e1000 test installed a legacy ip6tables LOG rule in
mangle/PREROUTING and injected 25,000 181-header packets on each kernel.
All packets reached the rule; its counter increased by 25,000 packets and
37,400,000 bytes. A 12-header control also reached UDP logging. A focused
veth run measured median sender system CPU of 4.423566 seconds baseline and
2.628125 seconds fixed for 200,000 packets. The path requires an
administrator-configured IPv6 LOG rule; no memory corruption or
system-wide denial of service is claimed.

 net/netfilter/nf_log_syslog.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/netfilter/nf_log_syslog.c b/net/netfilter/nf_log_syslog.c
index c3fd398ffcd77..0c3f8651f67cb 100644
--- a/net/netfilter/nf_log_syslog.c
+++ b/net/netfilter/nf_log_syslog.c
@@ -555,6 +555,7 @@ dump_ipv6_packet(struct net *net, struct nf_log_buf *m,
 	unsigned int ptr;
 	u8 currenthdr;
 	int fragment;
+	int exthdr_cnt = 0;
 
 	if (info->type == NF_LOG_TYPE_LOG)
 		logflags = info->u.log.logflags;
@@ -584,6 +585,12 @@ dump_ipv6_packet(struct net *net, struct nf_log_buf *m,
 		struct ipv6_opt_hdr _hdr;
 		const struct ipv6_opt_hdr *hp;
 
+		if (currenthdr != IPPROTO_ESP &&
+		    unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT)) {
+			nf_log_buf_add(m, "TOO MANY IPV6 EXTENSION HEADERS ");
+			return;
+		}
+
 		hp = skb_header_pointer(skb, ptr, sizeof(_hdr), &_hdr);
 		if (!hp) {
 			nf_log_buf_add(m, "TRUNCATED");

