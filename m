Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620071;
	b=4q/dCdNGPjmuABMPOOxvLl17X5omg0s00lJcqiSUiT/38tM2EO21Jp3sCa9dKH0VawUK
	 cHHZ93RTzyVplm63uQ3gEt2/D7Hh/RUku433caQmpFXrI7Sym2/7HOUCmiUVNg/uw+DyW
	 qbkd1Px1ny/lheJeH8BY3OZ0mBDbf3cErYgPma3U7rw0XPOuCiKLGIM/+qrQ4tT7DJPBO
	 gtJigIWYxrJzEpLVcvkOLzeqg4lcdwFmmb4MQHBbc+nX+0gQJoIiP0afSJFr1YbkCUwVj
	 2ltq0DJfd98KOYcn+zX3cmi8Sn5xvS7Vm3B1qUpDHRmcw//hgTM+s1uznPUxtFUnw2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620071;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=az4cTyNP/05mLgu9pUHNUWTMbNpBadi3wxaf+uI8aCc=;
	b=FXWIuJJ6TRkiRYwROsZ390/WUjCuJMYfUZ9rlDwkkMM9Sn0ZKCRBY2QzMDt63v9e3bCV
	 Eu63T0BwTPCCanjuWlypOELaJYvJu8QW9ahB67cOBqgofe/YhD3+Wj5i47nu2qEjyFRuY
	 n1j9b8Zr4rFJze0vB5KSDkWmwGNwtav5e/tiPPvEM/MhNUrjOSh2Qsbpal3knH/QetD8P
	 qdsxh5FVvgaq05qwfYhyc4zG0KeaB1B4+6EnKY1sQBkd9XyIgNVsDHJ/OSXaEcRjozQFT
	 PjzAIVREjMThIINl8/qOJxwJ7QjAWrV4C+0lJ+eFNh7Ra4C6phmWhw1Y0lPBcyGu+YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=pnipKw7g;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3E1C0606A684;
	Wed, 30 Dec 2026 08:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E1C0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=pnipKw7g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=az4cTyNP/05mLgu9pUHNUWTMbNpBadi3wx
	af+uI8aCc=; b=pnipKw7gP1GJe2m+8vE+8NJ361wTLZTwQ3lebpfA9ffBz/NCCU
	yJfc0/06t7YNPSBhTyx6bL4isAQG7LSknai+7PWMdXOWCT0ySXBs/XOCFzNqs+MX
	hFcleP3z6tZhAxZWBa2Ig56FsGBjtxnygsr9DUN2E8W/rLUFSpRS7HDsk=
Received: from localhost.localdomain (unknown [101.52.241.91])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQDXW7eUwzRrJEFaAA--.8473S3;
	Wed, 30 Dec 2026 16:40:53 +0800 (CST)
From: Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Shuah Khan <shuah@kernel.org>,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf-next v2 1/3] netfilter: conntrack: tcp: tighten unassured RST bypass exceptions
Date: Wed, 30 Dec 2026 16:40:50 +0800
Message-Id: <20261230084052.815736-2-yangyx22@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:yAQGZQDXW7eUwzRrJEFaAA--.8473S3
X-Coremail-Antispam: 1UD129KBjvJXoWxGr1UXFWkCrykAFyfZFyUtrb_yoWrKw17pa
	1Fkay3Kr47tFWSk3ZFyw1UAF1jkws3urW5JF95X34SyFn8Krs09FsxKrZFqFyUGFsavry7
	Z3yYqw12vF1kAaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmab7Iv0xC_KF4lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26rxl6s0DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEnc
	xIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E
	87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7CjxV
	Aaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCj
	c4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4
	CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1x
	MIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF
	4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsG
	vfC2KfnxnUUI43ZEXa7IU0IoGDUUUUU==
X-CM-SenderInfo: 51dqw5r0ssqzpdlo2hxwvl0wxkxdhvlgxou0/

Commit bed6e04be8e6 ("netfilter: conntrack: tcp: do not force CLOSE on
invalid-seq RST without direction check") added a last_dir != dir check
to the TCP_SYN_SET arm of the invalid-SYN/ACK reset exception,
preventing a same-direction SYN followed by an invalid-sequence RST from
bypassing tcp_in_window().

However, three gaps remain in the two adjacent packet-correlated reset
exceptions in nf_conntrack_tcp_packet():

1. The !IPS_ASSURED_BIT && TCP_ACK_SET arm does not check
   last_dir != dir, and neither arm of this ack_seq == last_end
   exception verifies that th->ack is actually set.
2. The IPS_SEEN_REPLY_BIT && TCP_SYN_SET arm is meant for an ignored SYN
   recorded in TCP_CONNTRACK_IGNORE, but in TCP_CONNTRACK_SYN_SENT and
   TCP_CONNTRACK_SYN_SENT2 SYNs are accepted rather than ignored and
   never update last_end.  An accepted SYN retransmission after an
   ignored reply ACK (or a simultaneous-open SYN with last_end == 0)
   therefore sets last_index = TCP_SYN_SET while leaving last_end stale,
   allowing an opposite-direction RST+ACK matching that stale value to
   skip tcp_in_window().
3. The SYN_SENT challenge-ACK reset exception from commit c410cb974f2b
   ("netfilter: conntrack: handle tcp challenge acks during connection
   reuse") checks last_dir == IP_CT_DIR_REPLY and
   ntohl(th->seq) == last_ack, but does not verify
   dir == IP_CT_DIR_ORIGINAL.

On unassured entries (such as SYN_SENT, SYN_SENT2, SYN_RECV, or
unassured midstream entries), an unauthenticated RST can therefore skip
tcp_in_window() and transition the entry directly to TCP_CONNTRACK_CLOSE
while the peer remains half-open.

Factor last_dir != dir across both arms of the first exception, require
th->ack when matching ntohl(th->ack_seq) == last_end, exclude
TCP_CONNTRACK_SYN_SENT and TCP_CONNTRACK_SYN_SENT2 from the ignored-SYN
arm, and require dir == IP_CT_DIR_ORIGINAL for the reply challenge-ACK
reset exception (preserving bare ORIGINAL resets during connection
reuse, as covered by conntrack_syn_challenge_ack.pkt).  Closing states
handled earlier via tcp_can_early_drop() keep their existing shortcut;
resets excluded by these guards fall through to normal tcp_in_window()
validation (tightened for SYN_SENT reply resets in the following patch).

Found via manual code inspection of
net/netfilter/nf_conntrack_proto_tcp.c and local packetdrill/netns
testing on nf-next (Linux 7.4.0) with nf_conntrack_tcp_loose=0,
nf_conntrack_tcp_be_liberal=0, and a "ct state invalid drop" rule.
Before this series, same-direction reply ACK + RST+ACK (matching
last_end), same-direction reply challenge-ACK + RST+ACK (matching
last_ack), and intervening original SYN retransmission + stale last_end
reply RST+ACK all moved conntrack from SYN_SENT to CLOSE while the
client stayed in TCP_SYN_SENT; after this series, all three keep
conntrack in SYN_SENT while an original-direction bare challenge-ACK RST
still transitions to CLOSE and all 6 pre-existing plus 3 new
nf_conntrack_packetdrill.sh tests pass over IPv4 and IPv6.

Signed-off-by: Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
---
 net/netfilter/nf_conntrack_proto_tcp.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/net/netfilter/nf_conntrack_proto_tcp.c b/net/netfilter/nf_conntrack_proto_tcp.c
index 0c61a16fc..86f184351 100644
--- a/net/netfilter/nf_conntrack_proto_tcp.c
+++ b/net/netfilter/nf_conntrack_proto_tcp.c
@@ -1261,12 +1261,15 @@ int nf_conntrack_tcp_packet(struct nf_conn *ct,
 			 */
 			new_state = old_state;
 		}
-		if (((test_bit(IPS_SEEN_REPLY_BIT, &ct->status)
-			 && ct->proto.tcp.last_index == TCP_SYN_SET
-			 && ct->proto.tcp.last_dir != dir)
-			|| (!test_bit(IPS_ASSURED_BIT, &ct->status)
-			    && ct->proto.tcp.last_index == TCP_ACK_SET))
-		    && ntohl(th->ack_seq) == ct->proto.tcp.last_end) {
+		if (th->ack &&
+		    ct->proto.tcp.last_dir != dir &&
+		    ((test_bit(IPS_SEEN_REPLY_BIT, &ct->status) &&
+		      old_state != TCP_CONNTRACK_SYN_SENT &&
+		      old_state != TCP_CONNTRACK_SYN_SENT2 &&
+		      ct->proto.tcp.last_index == TCP_SYN_SET) ||
+		     (!test_bit(IPS_ASSURED_BIT, &ct->status) &&
+		      ct->proto.tcp.last_index == TCP_ACK_SET)) &&
+		    ntohl(th->ack_seq) == ct->proto.tcp.last_end) {
 			/* RST sent to invalid SYN or ACK we had let through
 			 * at a) and c) above:
 			 *
@@ -1281,6 +1284,7 @@ int nf_conntrack_tcp_packet(struct nf_conn *ct,
 
 		/* Reset in response to a challenge-ack we let through earlier */
 		if (old_state == TCP_CONNTRACK_SYN_SENT &&
+		    dir == IP_CT_DIR_ORIGINAL &&
 		    ct->proto.tcp.last_index == TCP_ACK_SET &&
 		    ct->proto.tcp.last_dir == IP_CT_DIR_REPLY &&
 		    ntohl(th->seq) == ct->proto.tcp.last_ack)
-- 
2.25.1

