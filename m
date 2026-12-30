Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.101.248.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620081;
	b=i0EP/PDU9lMJE4N1Ow9kNC37ZeS1yznS3IQuqogr+yv5lIJhbAo4p0jSZv5xyqGKlTJY
	 Z2pCGNbBtuvmq5/5CJv6cr8GH04gs+U2OyHVsRRxervpn2r9GJIwQulGVfS3mFcMKCQCg
	 9Q+CiyD8y8Hqq253h2JU34rbGRgY6039vVKvMac5hkj8/b2CVTSoD3VsMfknFb1Kc3xUT
	 J21rtNS6aDxU6ICXFMm4VCHkqy2lL4r4Jm41DG+CIdEt4/8T67dDBJJO2yEWHoHRz73ug
	 4RnhdreYAWAS74w2KbHPvCH8etN8lqNuHQio/Ywk0w3HcGj1IL7+WYX4RAcrFD3wDxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620081;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=R6MITaxwOLivpLuYrIoPIPyDQj2UQ+58apLZfqI2pOY=;
	b=S7O1H14oCQMfSZluyzk0QS7kRfUGlRbfFCqaS/1i1By+Z0N9lDlLhuCR2MX454zhra7u
	 WT/+GdW12eJxvv9l82+L/rjYMap2efJQksvZFQecpbXex0EzqwnlJzC55UkTZ6aorXbmy
	 CMqDB+bwR8bN/MCc9fyZ25NUO/Ex9qQ1zR2Axx5uc+za3/Mb1VRaXRW4mJJML3qWbxCh2
	 KV75q97Gr1Y1UUFDKtWmpsGOUNQl5zEWjr1/kOA24yBanumSyxQYLn5sYUGbZCqqlgel5
	 QbdrQIc8G1xxQ6O7LvhxTsu0AUETnxBgxJerHULpuvtvsRtigZ4vC6QvJewrxWkpDLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=D7JSUzh1;
	arc=none smtp.remote-ip=46.101.248.176
Received: from zg8tndyumtaxlji0oc4xnzya.icoremail.net (zg8tndyumtaxlji0oc4xnzya.icoremail.net [46.101.248.176])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9D05D606A683;
	Wed, 30 Dec 2026 08:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D05D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=D7JSUzh1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=R6MITaxwOLivpLuYrIoPIPyDQj2UQ+58ap
	LZfqI2pOY=; b=D7JSUzh1PuR46+9d4EoeM2JGr+GyxuWz6JJcoa7VHAlu5sVJGW
	MBV6d6CF5hh3XMey8AndBkco4FpuYnh6aZRUqRz5UB3PGgj6ODsudYzRyNUz1+2u
	g7GsA1U1fZT9Cd3K7cYwcWQbhRr7VV52JTBzZhtVoI+O5GHlUV/cHc0jk=
Received: from localhost.localdomain (unknown [101.52.241.91])
	by web2 (Coremail) with UTF8SMTPA id yQQGZQBXtrujwzRr4lwvAA--.5742S4;
	Wed, 30 Dec 2026 16:41:09 +0800 (CST)
From: Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Shuah Khan <shuah@kernel.org>,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf-next v2 2/2] selftests: netfilter: add packetdrill test for right-edge FIN
Date: Wed, 30 Dec 2026 16:41:08 +0800
Message-Id: <20261230084108.816457-3-yangyx22@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261230084108.816457-1-yangyx22@mails.tsinghua.edu.cn>
References: <20261230084108.816457-1-yangyx22@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:yQQGZQBXtrujwzRr4lwvAA--.5742S4
X-Coremail-Antispam: 1UD129KBjvJXoWxurykurWxWrWDXrW7trW8WFg_yoW5uFy8pa
	1rC34rJr1jqF1ak3sFk34UAFyUXFs3Zr1fZryrtFy0vws3tw1Sga18Kay7WasrWayUtw4f
	Aa4j9ryUAF4rJr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmSb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUXwA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26rxl6s0DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEnc
	xIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17McIj6I8E
	87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7CjxV
	Aaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCj
	c4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4
	CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1I6r4U
	MIIF0xvE2Ix0cI8IcVCY1x0267AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r
	1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBI
	daVFxhVjvjDU0xZFpf9x07ja4E_UUUUU=
X-CM-SenderInfo: 51dqw5r0ssqzpdlo2hxwvl0wxkxdhvlgxou0/

Add conntrack_right_edge_fin.pkt under
tools/testing/selftests/net/netfilter/packetdrill/ to verify over IPv4
and IPv6 that a bare FIN+ACK starting at sender->td_maxend does not
transition an assured ESTABLISHED entry to FIN_WAIT / CLOSE_WAIT, while
a subsequent in-window FIN+ACK transitions conntrack to CLOSE_WAIT
normally.

Signed-off-by: Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
---
 .../net/netfilter/nf_conntrack_packetdrill.sh |  1 +
 .../packetdrill/conntrack_right_edge_fin.pkt  | 34 +++++++++++++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 tools/testing/selftests/net/netfilter/packetdrill/conntrack_right_edge_fin.pkt

diff --git a/tools/testing/selftests/net/netfilter/nf_conntrack_packetdrill.sh b/tools/testing/selftests/net/netfilter/nf_conntrack_packetdrill.sh
index c6fdd2079..8c4d316af 100755
--- a/tools/testing/selftests/net/netfilter/nf_conntrack_packetdrill.sh
+++ b/tools/testing/selftests/net/netfilter/nf_conntrack_packetdrill.sh
@@ -20,6 +20,7 @@ conntrack_syn_challenge_ack.pkt
 conntrack_synack_old.pkt
 conntrack_synack_reuse.pkt
 conntrack_rst_invalid.pkt
+conntrack_right_edge_fin.pkt
 "
 
 if ! packetdrill --dry_run --verbose "packetdrill/conntrack_ack_loss_stall.pkt";then
diff --git a/tools/testing/selftests/net/netfilter/packetdrill/conntrack_right_edge_fin.pkt b/tools/testing/selftests/net/netfilter/packetdrill/conntrack_right_edge_fin.pkt
new file mode 100644
index 000000000..d620e07a9
--- /dev/null
+++ b/tools/testing/selftests/net/netfilter/packetdrill/conntrack_right_edge_fin.pkt
@@ -0,0 +1,34 @@
+// Check that a bare FIN+ACK starting at the tracked receive-window right
+// edge (seq == sender->td_maxend) does not move ESTABLISHED to FIN_WAIT /
+// CLOSE_WAIT, while an in-window FIN closes the connection normally.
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
+// No wscale in SYN+ACK -> unscaled window 65535, td_maxend == 1 + 65535 == 65536.
++0.05 < S. 0:0(0) ack 1 win 65535 <mss 1460>
++0 > . 1:1(0) ack 1 win 65535
+
++0 `conntrack -f $NFCT_IP_VERSION -L -p tcp --dport 8080 2>/dev/null | grep ASSURED | grep -q ESTABLISHED`
+
+// Right-edge bare FIN+ACK at seq == 65536 (== td_maxend):
+// client drops it and sends dup-ACK; conntrack must remain ESTABLISHED.
++0.01 < F. 65536:65536(0) ack 1 win 65535
++0 > . 1:1(0) ack 1 win 65535
+
++0 `conntrack -f $NFCT_IP_VERSION -L -p tcp --dport 8080 2>/dev/null | grep ASSURED | grep -q ESTABLISHED`
+
+// Legitimate in-window FIN+ACK at seq == 1: transitions to CLOSE_WAIT.
++0.01 < F. 1:1(0) ack 1 win 65535
++0 > . 1:1(0) ack 2 win 65535
+
++0 `conntrack -f $NFCT_IP_VERSION -L -p tcp --dport 8080 2>/dev/null | grep -q CLOSE_WAIT`
++0 `$xtables -v -S INPUT  | grep INVALID | grep -q -- "-c 0 0"`
++0 `$xtables -v -S OUTPUT | grep INVALID | grep -q -- "-c 0 0"`
-- 
2.25.1

