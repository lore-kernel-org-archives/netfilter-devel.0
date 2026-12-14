Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797213743;
	b=a82t0ffPDnArGdkZETHqQ80FS3MhpJR272fc09fegwvZYals8s+jGr4DLJagpAU2JNVV
	 uUejRZKQIK+5/lojSeOMKOgOLiVWN/xhQzxk1H5tJTZR67ug0C16dPNOFW37nefARTSeU
	 rZIUDLNQrwx80Fd6ZwY4eQZbsUfyBU9lJeuQvCC+HekjzhhzYBx2y9LSgfI+WxUwqggkp
	 fZ3TMmIQVsaWvsWLPk7u8gZGMcFiLghgjmv8q1ss0Gnn20eJTr/IMm7sqB9URi37akh7e
	 pVnW+iQN0ABLFliqFYZFK4YzkRasnj4nt4lTD3UKvVeRCoAxPEwfDUT3QkqztRAzepg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797213743;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=rvWvB425bll8LxgRqLd2wJiHaiCMOZ++G3djFdoJ2jM=;
	b=S+F+riHIEQt12CbTzLNHNYYPvGfxeKC+jGLvEYUzWhPNo2F+KY5I8wf/PSdMewsTynml
	 BK2inliMEfsE7t+vRfjnCBhmiV5bMHogij7N48nN2XxASzriptIfjWRmUYWQkuZYULUtf
	 JLJTGwFdu/Ve61y5TVPTZhmth0w4U1wzoSm+JarqfNsKQc9prsryHkyUsRVjyCb493nt6
	 aIxXwEhHtfD98DCn/XKiTejbE25BT2DnJoTiDwej8ljar4nxxaP9JzYHrziLk/6cGyFc8
	 0OvO4knj9STvyT5aP/Cbw/hZWAa4gzeIvHRPp9lzpSmZlPSsZ1yUq2+m+F0hn4lDxyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=W2aA0RqG;
	arc=none smtp.remote-ip=91.218.175.153
Received: from mta0.migadu.com (out-153.mta0.migadu.com [91.218.175.153])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAEC6606A32D
	for <netfilter-devel@vger.kernel.org>; Mon, 14 Dec 2026 02:02:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAEC6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=W2aA0RqG
X-Envelope-To: netfilter-devel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=H4fV5prBW4flYJKuUoGb87Zw2kPFJBnlOsi8+qmlgVY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797213740; v=1; x=1797818540;
 b=W2aA0RqGUOJHCanmc+qNHVSAS6JR8s3ld/JHDYLOXRw0WxcZoVRaA1lCpiJLOSikel2sW3cx
 jOEJlHcuHSpy2n8l42kfSmiRkHGMKiDbw4dpsxwc23hJ6vo1bgYpycBuSCj4bRJFi1sKblUUZrL
 zM0zG97Y7W3U3AsZZRJYDYWk=
X-Envelope-To: netfilter-devel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e2e2d4ae04c0b63e;
	Mon, 14 Dec 2026 02:02:20 +0000
X-Mizu-Trace-ID: e2e2d4ae04c0b63e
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
Subject: [PATCH net-next v2 0/6] net: avoid stack canaries in TCP/IPv4 fast paths
Date: Mon, 14 Dec 2026 11:01:37 +0900
Message-ID: <20261214020143.1677305-1-xuanqiang.luo@linux.dev>
X-Mailer: git-send-email 2.43.0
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

With CONFIG_STACKPROTECTOR_STRONG=y, a function that has a local array or
passes the address of one of its locals to another function needs a stack
canary. The canary is set up and checked on every call, also when the
local is only used on a path that almost never runs.

This series removes the canary from functions of the TCP/IPv4 fast paths,
by returning results by value, by using storage that is not on the stack,
or by not calling a function that has nothing to do.

Patch 1 returns the two mptcp_space() values in a structure, so that
__tcp_select_window() no longer needs a canary.

Patch 2 changes ip_neigh_gw4() to take a pointer to the address, like
ip_neigh_gw6(), so that ip_finish_output2() no longer needs a canary.

Patch 3 uses pskb_may_pull() in icmp_filter(), so that
raw_local_deliver() no longer needs a canary.

Patch 4 turns skb_try_coalesce() into an inline wrapper over a function
returning its results by value, so that its callers no longer need a
canary because of it.

Patch 5 returns the result of the TCP receive coalescing by value, so
that tcp_rcv_established() and tcp_data_queue() no longer need a canary.

Patch 6 calls bpf_skops_write_hdr_opt(), which needs a canary, only if a
BPF program reserved room for TCP options.

The bloat-o-meter numbers are from gcc 16.2 on x86_64. The functions
named in patches 1 to 5 also lose their canary with clang 23.1.6 on
x86_64, with and without ThinLTO, and on arm64.

On v1 (x86_64, gcc 12.3, CONFIG_STACKPROTECTOR_STRONG=y), single-CPU
loopback 1-byte TCP_RR showed -151.8 instructions:k/tx (-0.45%, CV 0.01%)
and -23.5 branches:k/tx (-0.31%), with bpf_skops_write_hdr_opt() dropping
from 0.04-0.12% to 0.00% in perf profiles; wall-clock tps/cycles (~0.5%)
were within code-alignment noise (details in the v1 thread).

---
Changes:
v2:
  - Rebase onto latest net-next and refresh bloat-o-meter numbers.
  - Collect Reviewed-by from Simon Horman for the series.
  - Summarize the v1 runtime perf measurements in the cover letter.
    (Gang Yan)

  Patch 1:
  - Document the ABI trade-off on architectures that return 8-byte
    structures via a hidden stack return slot instead of registers.
    (David Laight)

  Patch 2:
  - Pass a static const __be32 holding INADDR_ANY to the new
    ip_neigh_gw4() call in bpf_out_neigh_v4() introduced by commit
    c1b5decc7314 ("bpf: Take a neighbour of the L3 master in
    bpf_redirect_neigh()"), and note static storage in the commit
    message.

  Patch 3:
  - Move const struct iphdr *iph into the sk_for_each_rcu() loop scope
    in raw_v4_input() to preserve reverse Christmas tree ordering.
    (Simon Horman)

  Patch 4:
  - Adapt __skb_try_coalesce() to commit c4c0e59c6b75 ("net: skbuff:
    limit folio refcount when rearranging skb frags").
  - Document the ABI trade-off on architectures that return 8-byte
    structures via a hidden stack return slot instead of registers.
    (David Laight)

v1: https://lore.kernel.org/all/20261124130631.1886963-1-xuanqiang.luo@linux.dev/

Xuanqiang Luo (6):
  tcp: avoid a stack canary in __tcp_select_window()
  ipv4: avoid a stack canary in ip_finish_output2()
  ipv4: raw: do not use skb_header_pointer() in icmp_filter()
  net: avoid stack canaries in skb_try_coalesce() callers
  tcp: avoid a stack canary in tcp_rcv_established()
  tcp: do not call bpf_skops_write_hdr_opt() unless needed

 include/linux/filter.h           |  2 +-
 include/linux/skbuff.h           | 35 ++++++++++-
 include/net/mptcp.h              | 13 ++++-
 include/net/route.h              | 16 +++---
 net/core/filter.c                |  6 +-
 net/core/skbuff.c                | 52 +++++++++--------
 net/ipv4/raw.c                   | 25 ++++----
 net/ipv4/route.c                 | 15 +++--
 net/ipv4/tcp_input.c             | 99 +++++++++++++++++---------------
 net/ipv4/tcp_output.c            | 25 ++++----
 net/mptcp/subflow.c              |  9 ++-
 net/netfilter/nf_flow_table_ip.c |  4 +-
 12 files changed, 182 insertions(+), 119 deletions(-)


base-commit: a53bed0517b24acc34c90244e81c675f9afa6056
-- 
2.43.0

