Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797213766;
	b=YyiWuY8bAAkgX+cqyhDcnHpTtlB5qYDvb9XsannT9JE+Fz0oioAwbFcrLYCyMfArDyPn
	 cjMY9IYYCH6u7bdOrZcflDc1isDCElsO0qgv4DT744Li4itKKW4xqccqb/tRQSICim9Fq
	 NkOCw6V169/3HKcT6+cOaRDdbr0qDwSNINJRtCBMOUEQGnUoveaRxBLZi/jE1WyG+9GDh
	 ZYpWyUq1HKozzJC4VFNtr0Bg1KQ/oYoYc9WWqj+ON4+jHDCw9k1hXThRUp1dmhDVzp+w+
	 jaTP5NO/tkJEtseFfRVBIVWZR7+XAbs+LNcrVgqcBK7iIdSz6lbqrkNgA5flkCRKB6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797213766;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h0Eh21NDCSjsEF6fuJgFZbgY6pNsFCyyqfn2dZwpLsw=;
	b=Vi6lvq2Id6fpVZwUGZWUUGhkSjEuQ/gkp9io7n4YfOWhPb1ZojN+uVm1Ppbf39ucTRnb
	 Nns9kd37S9dopzNKUYOB/RVy6lYvZGIwKTHiz0i/dl/HlfwP26DNQSIcfmnhTCpcy/fhG
	 fAMpDfdKxJV/3UfNN/y8eKubHPNBiNuQajYvKkPlKwRAkjFYUAkHoyCFY0uq9FR9dYg5z
	 Oy69EyB4TXCbJW+I43Nb19DsyhHEo8aICiSU3vPaPvE+SppNCFQTBn8hC8ujdDwjO9x6m
	 rpJ/9FCf9cvK2gkI0J4MASwDuD61f20r/Nw89dWLB2ofVeWc2W6z2d6I+Pi87iltg8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Xz6DGdqj;
	arc=none smtp.remote-ip=91.218.175.171
Received: from mta0.migadu.com (out-171.mta0.migadu.com [91.218.175.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BFF3606A329
	for <netfilter-devel@vger.kernel.org>; Mon, 14 Dec 2026 02:02:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BFF3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Xz6DGdqj
X-Envelope-To: netfilter-devel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=+rp/9INGF1reJ0v5PleWDKIc2KSGBcfurAz3dJHbFZM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797213764; v=1; x=1797818564;
 b=Xz6DGdqj1r6ZSisIMrM1qzTba0W7tOq2FhzCaMocOzzpl9892ne8Yqi4X540hs1KL3dglnOR
 iLMR7FjkJhEAT+JofSL3EDJYAx0yku3IoH3rs1uBHTGvvkHFR1di8hhf0xUHlep9OIXXTJP4bqT
 0Zp7BuVfvQ8OFPNTUsbZ+8sY=
X-Envelope-To: netfilter-devel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e069bb19d24c382b;
	Mon, 14 Dec 2026 02:02:43 +0000
X-Mizu-Trace-ID: e069bb19d24c382b
X-Migadu-Flow: FLOW_OUT
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
To: netdev@vger.kernel.org,
	Simon Horman <horms@kernel.org>,
	David Laight <david.laight.linux@gmail.com>,
	Gang Yan <gang.yan@linux.dev>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Matthieu Baerts <matttbe@kernel.org>,
	Mat Martineau <martineau@kernel.org>,
	Geliang Tang <geliang@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mptcp@lists.linux.dev,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>
Subject: [PATCH net-next v2 1/6] tcp: avoid a stack canary in __tcp_select_window()
Date: Mon, 14 Dec 2026 11:01:38 +0900
Message-ID: <20261214020143.1677305-2-xuanqiang.luo@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214020143.1677305-1-xuanqiang.luo@linux.dev>
References: <20261214020143.1677305-1-xuanqiang.luo@linux.dev>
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

From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>

__tcp_select_window() passes the address of two locals to
mptcp_space(), but only for MPTCP subflows.

With CONFIG_STACKPROTECTOR_STRONG=y, this forces a stack canary in
__tcp_select_window() for all TCP sockets.

Return both values in a small structure instead, following commit
7a4cd71fa451 ("net: add vlan_get_protocol_offset_inline() helper"). On
ABIs that do not return 8-byte structures in registers, the compiler
uses a hidden stack return slot instead of passing two out-pointers.

While we are at it, do not compute tcp_space() and tcp_full_space()
for MPTCP subflows, their values were overwritten.

$ scripts/bloat-o-meter -t vmlinux.old vmlinux.new
add/remove: 0/0 grow/shrink: 0/3 up/down: 0/-51 (-51)
Function                                     old     new   delta
mptcp_space                                   87      86      -1
tcp_connect                                 5892    5876     -16
__tcp_select_window                          706     672     -34
Total: Before=24077707, After=24077656, chg -0.00%

Reviewed-by: Simon Horman <horms@kernel.org>
Signed-off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
---
 include/net/mptcp.h   | 13 +++++++++++--
 net/ipv4/tcp_output.c | 14 ++++++++++----
 net/mptcp/subflow.c   |  9 ++++++---
 3 files changed, 27 insertions(+), 9 deletions(-)

diff --git a/include/net/mptcp.h b/include/net/mptcp.h
index 53ec88673368..da725f3760cd 100644
--- a/include/net/mptcp.h
+++ b/include/net/mptcp.h
@@ -126,6 +126,12 @@ struct mptcp_pm_ops {
 	void (*release)(struct mptcp_sock *msk);
 } ____cacheline_aligned_in_smp;
 
+/* Result of mptcp_space(). */
+struct mptcp_space_info {
+	int space;
+	int full_space;
+};
+
 #ifdef CONFIG_MPTCP
 void mptcp_init(void);
 
@@ -151,7 +157,7 @@ static inline bool msk_is_mptcp(const struct sock *sk)
 	       sk->sk_protocol == IPPROTO_MPTCP;
 }
 
-void mptcp_space(const struct sock *ssk, int *space, int *full_space);
+struct mptcp_space_info mptcp_space(const struct sock *ssk);
 bool mptcp_syn_options(struct sock *sk, const struct sk_buff *skb,
 		       unsigned int *size, struct mptcp_out_options *opts);
 bool mptcp_synack_options(const struct request_sock *req, unsigned int *size,
@@ -303,7 +309,10 @@ static inline bool mptcp_skb_can_collapse(const struct sk_buff *to,
 	return true;
 }
 
-static inline void mptcp_space(const struct sock *ssk, int *s, int *fs) { }
+static inline struct mptcp_space_info mptcp_space(const struct sock *ssk)
+{
+	return (struct mptcp_space_info){ };
+}
 static inline void mptcp_seq_show(struct seq_file *seq) { }
 
 static inline int mptcp_subflow_init_cookie_req(struct request_sock *req,
diff --git a/net/ipv4/tcp_output.c b/net/ipv4/tcp_output.c
index a2aca5f3fb67..fda3a25f540c 100644
--- a/net/ipv4/tcp_output.c
+++ b/net/ipv4/tcp_output.c
@@ -3393,12 +3393,18 @@ u32 __tcp_select_window(struct sock *sk)
 	 * fluctuations.  --SAW  1998/11/1
 	 */
 	int mss = icsk->icsk_ack.rcv_mss;
-	int free_space = tcp_space(sk);
-	int allowed_space = tcp_full_space(sk);
+	int free_space, allowed_space;
 	int full_space, window;
 
-	if (sk_is_mptcp(sk))
-		mptcp_space(sk, &free_space, &allowed_space);
+	if (sk_is_mptcp(sk)) {
+		struct mptcp_space_info info = mptcp_space(sk);
+
+		free_space = info.space;
+		allowed_space = info.full_space;
+	} else {
+		free_space = tcp_space(sk);
+		allowed_space = tcp_full_space(sk);
+	}
 
 	full_space = min_t(int, tp->window_clamp, allowed_space);
 
diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 3c2aff563575..2df8bedb2f27 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -1557,13 +1557,16 @@ bool mptcp_subflow_data_available(struct sock *sk)
  * as far as mptcp peer is concerned that data is still inflight.
  * DSS ACK is updated when skb is moved to the mptcp rx queue.
  */
-void mptcp_space(const struct sock *ssk, int *space, int *full_space)
+struct mptcp_space_info mptcp_space(const struct sock *ssk)
 {
 	const struct mptcp_subflow_context *subflow = mptcp_subflow_ctx(ssk);
 	const struct sock *sk = subflow->conn;
+	struct mptcp_space_info info;
 
-	*space = __mptcp_space(sk);
-	*full_space = mptcp_win_from_space(sk, READ_ONCE(sk->sk_rcvbuf));
+	info.space = __mptcp_space(sk);
+	info.full_space = mptcp_win_from_space(sk, READ_ONCE(sk->sk_rcvbuf));
+
+	return info;
 }
 
 static void subflow_error_report(struct sock *ssk)
-- 
2.43.0

