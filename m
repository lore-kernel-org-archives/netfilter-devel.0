Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620072;
	b=LtZoHao0sj7ZxPjUHjPsiWL3BnvE+mvlTGwkCPWFkT8730aPHMj2Gyz0vYhfOdOQ70oF
	 GDkjZq8PX1VzLfqcMkrXIUjRlK6YUPw5KVB742jIDr1CUcHGI8YvKFsNT8JXargRM20jd
	 ifbM7I+nEG+UVQ+9RY9EXYDRldxpfYU6DMsDpaxk6oBwDDs5/q2EGG6JrkFtKJNweAUhN
	 5Ox0T+ZuRcqgc11OEXHLppVNjKgY3xIlhFUyFT+h1rEmokbvj4Ldey1GbAzWo2hC8R3L0
	 CFjIQS9IBs21+Jgcxd/hWmQNBIwwMjOrhbQoSi2XSkNECeePm1BCun+30BmNFaCphqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620072;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=kO99A8PszUY1mouSWufKQ9cF2Vkr82qSfahX6jBidQo=;
	b=vtowZoqhelAtS7DH9oxgFPUvn9VwRUA8VhxwVHJHbS5VkeElrnM4F5/+gLn5QFCVQuzh
	 iayaUnQu4VfjSFwdd9bY689y377mwIXOb2QdtWUFJCA29nhFwnSEXFU5RtwyqJCxgdtl5
	 G4jb2dfhMmpqlicRjvpycy36YFzyGbgSAC8Os60tDmknyocmpqmX9t3TP/kpIszXFe6d2
	 4YTwBR/4fNHj00HLz7QtNRKMCmwcSI8tSBD2gfJCghYjz2DhbOh3NL51Yr3R4y2cCb9sD
	 h0rp4zYCgkzY+Pzubi7wXlfkU0Dv/pNwcnCV5PSPGqk3vSjGLOGgLtvKomKDAY9tPvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=ig+t6Yvd;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 82B8C606A335;
	Wed, 30 Dec 2026 08:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82B8C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=ig+t6Yvd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=kO99A8PszUY1mouSWufKQ9cF2Vkr82qSfa
	hX6jBidQo=; b=ig+t6YvddyRGqGZuU+oM9nex9SM0ip9P545cushn696K6vIc3o
	hT76boq4ax3vaC7CTklVO257F4mgt/EiZHy+1AwJT6syV7r9cIxFOxtTGgQ8sxfk
	edhvag/TFT2qZQuk+R51RZP4GBSdS70COQBXoUra1rI+0l/kjt8Iinns8=
Received: from localhost.localdomain (unknown [101.52.241.91])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQDXW7eUwzRrJEFaAA--.8473S5;
	Wed, 30 Dec 2026 16:40:54 +0800 (CST)
From: Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Shuah Khan <shuah@kernel.org>,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf-next v2 3/3] selftests: netfilter: add packetdrill tests for SYN_SENT reply RSTs
Date: Wed, 30 Dec 2026 16:40:52 +0800
Message-Id: <20261230084052.815736-4-yangyx22@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261230084052.815736-1-yangyx22@mails.tsinghua.edu.cn>
References: <20261230084052.815736-1-yangyx22@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:yAQGZQDXW7eUwzRrJEFaAA--.8473S5
X-Coremail-Antispam: 1UD129KBjvJXoW3Gw45tF17trWUJw1UJF1UKFg_yoWftr1Dpa
	1rC348WF15tFyakwnFk3y0yFyUJFs3Ar15Xr98XFyfZwn7Jws3Kr4xKrsrJa47CFs8t3yf
	Z3s2qa47AFZ5AaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmab7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUWwA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26rxl6s0DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEnc
	xIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E
	87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7CjxV
	Aaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCj
	c4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4
	CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1x
	MIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF
	4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsG
	vfC2KfnxnUUI43ZEXa7IU0eHq5UUUUU==
X-CM-SenderInfo: 51dqw5r0ssqzpdlo2hxwvl0wxkxdhvlgxou0/

Add packetdrill tests under
tools/testing/selftests/net/netfilter/packetdrill/ covering
pre-established reply RST handling over IPv4 and IPv6:

- conntrack_unassured_rst.pkt verifies that bare reply RSTs (th->ack ==
  0, ack_seq == 0 == last_end) after an ignored reply ACK (wire seq 0)
  and after a subsequent accepted SYN retransmission with stale
  last_end == 0 do not bypass tcp_in_window() to CLOSE in SYN_SENT,
  allowing a later valid SYN+ACK to establish the connection.  (The
  non-zero RST+ACK matching last_end and same-direction challenge-ACK
  cases require matching the kernel's randomized ISN and were verified
  separately with 3-netns forwarding tests; the positive original-
  direction challenge-ACK bare RST remains covered by
  conntrack_syn_challenge_ack.pkt.)
- conntrack_synsent_rst.pkt verifies that bare reply RSTs and reply
  RST+ACKs with unacceptable ACK numbers (ack == syn_seq or
  ack == syn_end + 1) are classified as INVALID, leave the unreplied
  SYN_SENT entry intact without seeding seen[REPLY], and allow a
  subsequent valid SYN+ACK with a lower sequence number to complete the
  three-way handshake to ESTABLISHED [ASSURED].
- conntrack_synsent_rst_close.pkt verifies that a legitimate closed-port
  reply RST+ACK (ack == syn_end) is not marked INVALID, delivers
  ECONNREFUSED to the client socket, and deletes the unreplied SYN_SENT
  entry completely.

Signed-off-by: Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
---
 .../net/netfilter/nf_conntrack_packetdrill.sh |  3 ++
 .../packetdrill/conntrack_synsent_rst.pkt     | 39 ++++++++++++++++
 .../conntrack_synsent_rst_close.pkt           | 25 +++++++++++
 .../packetdrill/conntrack_unassured_rst.pkt   | 45 +++++++++++++++++++
 4 files changed, 112 insertions(+)
 create mode 100644 tools/testing/selftests/net/netfilter/packetdrill/conntrack_synsent_rst.pkt
 create mode 100644 tools/testing/selftests/net/netfilter/packetdrill/conntrack_synsent_rst_close.pkt
 create mode 100644 tools/testing/selftests/net/netfilter/packetdrill/conntrack_unassured_rst.pkt

diff --git a/tools/testing/selftests/net/netfilter/nf_conntrack_packetdrill.sh b/tools/testing/selftests/net/netfilter/nf_conntrack_packetdrill.sh
index c6fdd2079..96f533ff8 100755
--- a/tools/testing/selftests/net/netfilter/nf_conntrack_packetdrill.sh
+++ b/tools/testing/selftests/net/netfilter/nf_conntrack_packetdrill.sh
@@ -20,6 +20,9 @@ conntrack_syn_challenge_ack.pkt
 conntrack_synack_old.pkt
 conntrack_synack_reuse.pkt
 conntrack_rst_invalid.pkt
+conntrack_unassured_rst.pkt
+conntrack_synsent_rst.pkt
+conntrack_synsent_rst_close.pkt
 "
 
 if ! packetdrill --dry_run --verbose "packetdrill/conntrack_ack_loss_stall.pkt";then
diff --git a/tools/testing/selftests/net/netfilter/packetdrill/conntrack_synsent_rst.pkt b/tools/testing/selftests/net/netfilter/packetdrill/conntrack_synsent_rst.pkt
new file mode 100644
index 000000000..0e6a37547
--- /dev/null
+++ b/tools/testing/selftests/net/netfilter/packetdrill/conntrack_synsent_rst.pkt
@@ -0,0 +1,39 @@
+// Check that reply RST segments in SYN_SENT with missing or unacceptable ACK
+// numbers are marked INVALID without deleting the entry or poisoning
+// seen[REPLY] tracking, so a subsequent valid SYN+ACK completes the handshake.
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
+
++0 `conntrack -f $NFCT_IP_VERSION -L -p tcp --dport 8080 2>/dev/null | grep UNREPLIED | grep -q SYN_SENT`
+
+// Bare reply RST (no ACK flag): must be INVALID, keep SYN_SENT UNREPLIED.
++0.01 < R 500000:500000(0) win 0
++0 `conntrack -f $NFCT_IP_VERSION -L -p tcp --dport 8080 2>/dev/null | grep UNREPLIED | grep -q SYN_SENT`
+
+// Reply RST+ACK with ack == syn_seq (does not acknowledge SYN).
++0.01 < R. 500000:500000(0) ack 0 win 0
++0 `conntrack -f $NFCT_IP_VERSION -L -p tcp --dport 8080 2>/dev/null | grep UNREPLIED | grep -q SYN_SENT`
+
+// Reply RST+ACK with ack == syn_end + 1 (above acceptable range).
++0.01 < R. 500000:500000(0) ack 2 win 0
++0 `conntrack -f $NFCT_IP_VERSION -L -p tcp --dport 8080 2>/dev/null | grep UNREPLIED | grep -q SYN_SENT`
+
+// Legitimate SYN+ACK with wire seq lower than the rejected RSTs above:
+// succeeds only if seen[REPLY] was not seeded by the invalid RSTs.
++0.05 < S. 100:100(0) ack 1 win 65535 <mss 1460>
++0 > . 1:1(0) ack 1 win 65535
+
++0 `conntrack -f $NFCT_IP_VERSION -L -p tcp --dport 8080 2>/dev/null | grep ESTABLISHED | grep -q ASSURED`
+
+// Expect exactly three INVALID reply RSTs dropped in INPUT, zero in OUTPUT.
++0 `$xtables -v -S INPUT  | grep INVALID | grep -q -- "-c 3 "`
++0 `$xtables -v -S OUTPUT | grep INVALID | grep -q -- "-c 0 0"`
diff --git a/tools/testing/selftests/net/netfilter/packetdrill/conntrack_synsent_rst_close.pkt b/tools/testing/selftests/net/netfilter/packetdrill/conntrack_synsent_rst_close.pkt
new file mode 100644
index 000000000..d00fd8334
--- /dev/null
+++ b/tools/testing/selftests/net/netfilter/packetdrill/conntrack_synsent_rst_close.pkt
@@ -0,0 +1,25 @@
+// Check that a legitimate closed-port reply RST+ACK in SYN_SENT (with
+// acceptable ack == syn_end) is not marked INVALID and still closes the
+// connection and removes the unreplied conntrack entry.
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
+
++0 `conntrack -f $NFCT_IP_VERSION -L -p tcp --dport 8080 2>/dev/null | grep UNREPLIED | grep -q SYN_SENT`
+
+// Valid closed-port RST+ACK acknowledging the SYN.
++0.01 < R. 0:0(0) ack 1 win 0
++0.01 getsockopt(3, SOL_SOCKET, SO_ERROR, [ECONNREFUSED], [4]) = 0
+
+// Unreplied SYN_SENT entry must be deleted (empty listing) and no INVALID drops.
++0 `out=$(conntrack -f $NFCT_IP_VERSION -L -p tcp --dport 8080 2>/dev/null) && test -z "$out"`
++0 `$xtables -v -S INPUT  | grep INVALID | grep -q -- "-c 0 0"`
++0 `$xtables -v -S OUTPUT | grep INVALID | grep -q -- "-c 0 0"`
diff --git a/tools/testing/selftests/net/netfilter/packetdrill/conntrack_unassured_rst.pkt b/tools/testing/selftests/net/netfilter/packetdrill/conntrack_unassured_rst.pkt
new file mode 100644
index 000000000..ef8cbcc44
--- /dev/null
+++ b/tools/testing/selftests/net/netfilter/packetdrill/conntrack_unassured_rst.pkt
@@ -0,0 +1,45 @@
+// Check that bare reply RSTs (th->ack == 0, ack_seq == 0 == last_end) in
+// SYN_SENT cannot bypass tcp_in_window() to CLOSE after an ignored reply ACK
+// (wire seq 0) or after a subsequent accepted SYN retransmission with stale
+// last_end == 0, allowing a later valid SYN+ACK to establish the connection.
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
+
+// Reply ACK with wire seq 0 (ignored by SYN_SENT, sets last_index=TCP_ACK_SET,
+// last_dir=REPLY, last_end=0, IPS_SEEN_REPLY_BIT).  Client drops it silently
+// because ack == snd_nxt without SYN.
++0.01 < . 0:0(0) ack 1 win 65535
++0 `conntrack -f $NFCT_IP_VERSION -L -p tcp --dport 8080 2>/dev/null | grep -q SYN_SENT`
+
+// Same-direction bare reply RST (th->ack == 0, th->ack_seq == 0 == last_end):
+// must NOT bypass tcp_in_window() to CLOSE.
++0.01 < R 500000:500000(0) win 0
++0 `conntrack -f $NFCT_IP_VERSION -L -p tcp --dport 8080 2>/dev/null | grep -q SYN_SENT`
+
+// Client retransmits SYN: accepted in SYN_SENT (sets last_index=TCP_SYN_SET,
+// last_dir=ORIGINAL) while leaving last_end stale at 0.
+1.1 > S 0:0(0) win 65535 <mss 1460,sackOK,TS val 1015 ecr 0,nop,wscale 8>
+
+// Opposite-direction bare reply RST matching stale last_end == 0:
+// must NOT bypass tcp_in_window() via the ignored-SYN arm either.
++0.01 < R 500000:500000(0) win 0
++0 `conntrack -f $NFCT_IP_VERSION -L -p tcp --dport 8080 2>/dev/null | grep -q SYN_SENT`
+
+// Legitimate SYN+ACK still completes the handshake to ESTABLISHED [ASSURED].
++0.05 < S. 100:100(0) ack 1 win 65535 <mss 1460>
++0 > . 1:1(0) ack 1 win 65535
+
++0 `conntrack -f $NFCT_IP_VERSION -L -p tcp --dport 8080 2>/dev/null | grep ESTABLISHED | grep -q ASSURED`
+
+// Expect exactly two INVALID reply RSTs dropped in INPUT, zero in OUTPUT.
++0 `$xtables -v -S INPUT  | grep INVALID | grep -q -- "-c 2 "`
++0 `$xtables -v -S OUTPUT | grep INVALID | grep -q -- "-c 0 0"`
-- 
2.25.1

