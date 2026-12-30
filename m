Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.46.229.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620074;
	b=nW2XINruWIzftoGwIb67hj93Sb6Nvf/utkeMyoEwsmkjRHJCiCJA+1dts71bDiuzcrWk
	 TYrJ5gIWmjGsv/npNGyjMHQtRvHh5t/PcYLGlgoxjknTFYkYnPKgitwRzz/j/+TQZAW/e
	 83/aPhLeWCuL62RqIKYE+UETBkfGwLEQY5yZLHJxi8b0KJ1Z18WF40Er3pHO6Gr4zhwrI
	 MABcEe/CJmGaqPycA0t1Eb+LjzJHVy7QHxoPfHRZ6YvaF5glKXka48n8bX4gn5pdKvPZM
	 u80pb5ZI4sofCvKVJdwio94xRggUmULCQnPnZ8nw7NJR39r20uAbXx+H3KU5zLa7gNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620074;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=67jyVfisYlMQzWyuguXlNVC+Uokrt2R/tb+RqF9XaM0=;
	b=W+e/Rsp8XppwERX9ZgT24tPDkEDSr5EXJh+kcXAaiFG/MpDjGxd3s25+oRMukQZ2vSuw
	 QrkABH5wgB8/NUOEUIaniWqa37SqsxN9lG6BPtRf1NpopspIj51tMeqKxAA+e4AjZRkZN
	 w9IQEU66IXun8xjA1faFxuulc6BNXyPNveNfRvnSm0t+5gRDdjxpjW69u38ExN9tlqDnP
	 JRe0yf8GvhBvk9Bb7CSyo1PNMJjEvl+dBC0LQiY2HRphdR8VR2k5LW10gixj+b2O2rtzE
	 iE2mEXwKBWsStc9veKZf9b1KD35pWdfuarLEWr9/6vQnSZv7M3cvK3L89JbUc0QL7QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b="Kkq/xeue";
	arc=none smtp.remote-ip=207.46.229.174
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [207.46.229.174])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 916CD606A6BA;
	Wed, 30 Dec 2026 08:41:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 916CD606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Kkq/xeue
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=67jyVfisYlMQzWyuguXlNVC+Uokrt2R/tb
	+RqF9XaM0=; b=Kkq/xeueTooUto+qHprIkBir5A1otcBBzYJIDCfLiUejHv4g9k
	NsxLiE+yYNuiYVIyvYHO20zxdRolKxJdDCkjrylr9mNDgREPTlrSf9lES4yCHubS
	+HM4HpuuV1W8+Kippwxfc5Km5pFDiuAziUnoyIijQdpZAIL7l9NEvY/GU=
Received: from localhost.localdomain (unknown [101.52.241.91])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQDXXrqcwzRrM0FaAA--.48101S4;
	Wed, 30 Dec 2026 16:41:02 +0800 (CST)
From: Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Shuah Khan <shuah@kernel.org>,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf-next v2 2/2] selftests: netfilter: add packetdrill test for stale FIN in ESTABLISHED
Date: Wed, 30 Dec 2026 16:41:00 +0800
Message-Id: <20261230084100.816037-3-yangyx22@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261230084100.816037-1-yangyx22@mails.tsinghua.edu.cn>
References: <20261230084100.816037-1-yangyx22@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:yAQGZQDXXrqcwzRrM0FaAA--.48101S4
X-Coremail-Antispam: 1UD129KBjvJXoWxAw1xCFykKr1DJr1DAFWDurg_yoW5uFWrpa
	1rC343Jr1UXFyYkw1jk34UtFy5tFs3uF1fZr98tFyFvwsayw1fKw4xKrZrWF9rWFW8tw4f
	Aa40vryUAF4rJw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmSb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUXwA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26rxl6s0DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEnc
	xIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E
	87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7CjxV
	Aaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCj
	c4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4
	CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1I6r4U
	MIIF0xvE2Ix0cI8IcVCY1x0267AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r
	1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBI
	daVFxhVjvjDU0xZFpf9x07jIZXOUUUUU=
X-CM-SenderInfo: 51dqw5r0ssqzpdlo2hxwvl0wxkxdhvlgxou0/

Add conntrack_stale_fin.pkt under
tools/testing/selftests/net/netfilter/packetdrill/ to verify over IPv4
and IPv6 that a stale bare FIN+ACK ending at or before
seen[!dir].td_maxack leaves an assured ESTABLISHED entry in ESTABLISHED
(even after the peer's duplicate ACK), while a subsequent new FIN+ACK
transitions conntrack to CLOSE_WAIT normally.

Signed-off-by: Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
---
 .../net/netfilter/nf_conntrack_packetdrill.sh |  1 +
 .../packetdrill/conntrack_stale_fin.pkt       | 37 +++++++++++++++++++
 2 files changed, 38 insertions(+)
 create mode 100644 tools/testing/selftests/net/netfilter/packetdrill/conntrack_stale_fin.pkt

diff --git a/tools/testing/selftests/net/netfilter/nf_conntrack_packetdrill.sh b/tools/testing/selftests/net/netfilter/nf_conntrack_packetdrill.sh
index c6fdd2079..bb66a8d29 100755
--- a/tools/testing/selftests/net/netfilter/nf_conntrack_packetdrill.sh
+++ b/tools/testing/selftests/net/netfilter/nf_conntrack_packetdrill.sh
@@ -20,6 +20,7 @@ conntrack_syn_challenge_ack.pkt
 conntrack_synack_old.pkt
 conntrack_synack_reuse.pkt
 conntrack_rst_invalid.pkt
+conntrack_stale_fin.pkt
 "
 
 if ! packetdrill --dry_run --verbose "packetdrill/conntrack_ack_loss_stall.pkt";then
diff --git a/tools/testing/selftests/net/netfilter/packetdrill/conntrack_stale_fin.pkt b/tools/testing/selftests/net/netfilter/packetdrill/conntrack_stale_fin.pkt
new file mode 100644
index 000000000..38ca500d1
--- /dev/null
+++ b/tools/testing/selftests/net/netfilter/packetdrill/conntrack_stale_fin.pkt
@@ -0,0 +1,37 @@
+// Check that a stale FIN whose end has already been cumulatively ACKed
+// does not move an ESTABLISHED conntrack entry to FIN_WAIT / CLOSE_WAIT,
+// while a subsequent new FIN closes the connection normally.
+
+`packetdrill/common.sh`
+
++0 `$xtables -A INPUT -p tcp -m conntrack --ctstate INVALID -j DROP`
++0 `$xtables -A OUTPUT -p tcp -m conntrack --ctstate INVALID -j DROP`
+
++0 socket(..., SOCK_STREAM, IPPROTO_TCP) = 3
++0 fcntl(3, F_SETFL, O_RDWR|O_NONBLOCK) = 0
+
+0.1 connect(3, ..., ...) = -1 EINPROGRESS (Operation now in progress)
+0.1 > S 0:0(0) win 65535 <mss 1460,sackOK,TS val 1 ecr 0,nop,wscale 8>
++0.05 < S. 0:0(0) ack 1 win 65535 <mss 1460>
++0 > . 1:1(0) ack 1 win 65535
+
++0 < P. 1:1001(1000) ack 1 win 65535
++0 > . 1:1(0) ack 1001 win 65535
++0 read(3, ..., 1000) = 1000
+
++0 `conntrack -f $NFCT_IP_VERSION -L -p tcp --dport 8080 2>/dev/null | grep ASSURED | grep -q ESTABLISHED`
+
+// Stale bare FIN+ACK ending at 1001 (already cumulatively ACKed):
+// client drops it and sends dup-ACK; conntrack must remain ESTABLISHED.
++0.01 < F. 1000:1000(0) ack 1 win 65535
++0 > . 1:1(0) ack 1001 win 65535
+
++0 `conntrack -f $NFCT_IP_VERSION -L -p tcp --dport 8080 2>/dev/null | grep ASSURED | grep -q ESTABLISHED`
+
+// Legitimate new FIN+ACK (end == 1002 > td_maxack): transitions to CLOSE_WAIT.
++0.01 < F. 1001:1001(0) ack 1 win 65535
++0 > . 1:1(0) ack 1002 win 65535
+
++0 `conntrack -f $NFCT_IP_VERSION -L -p tcp --dport 8080 2>/dev/null | grep -q CLOSE_WAIT`
++0 `$xtables -v -S INPUT  | grep INVALID | grep -q -- "-c 0 0"`
++0 `$xtables -v -S OUTPUT | grep INVALID | grep -q -- "-c 0 0"`
-- 
2.25.1

