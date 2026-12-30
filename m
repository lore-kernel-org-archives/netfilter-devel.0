Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798633963;
	b=0Z4MhwrLoGesQdodg3mlt+JwzkFKTrQMMTqSfdyMsNYaCqZONRtquIzwHZS2/Sl61uL/
	 VogpX79C+317kDUwJ3CDhlJqbIzjVmX1FHEEVbGPYWjTgdy7ZEX8VQNrxwbSoLSq/qXEw
	 Rf6XjGKja+cChTdTWGNWr4mcBoInOPmra4e5V+CsCMI7zn6CftXWo3+xSjjPfjpU9nh00
	 /fp2zu07f6USpolOk6kE5ibLdruhQ/fQwV+lu53P6x0rrSPXOwuS1KNPyA6i9q1XS5rsH
	 mzhq0en7xyuPF1V6v7aWjSpU+8dMkodZhtFUL/2XbEZObgM3xhK68izPRSEyw2/YNBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633963;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9hojVH0QSbEARUmkeHYhs7fbC+9mIPz3cu7T0trKfoo=;
	b=VWOfxboEpfG79FapbEf+9xs+XfpSQT0RPnbc6AIKyARWuCXwGz7FTi3CPl0HRiwM7QFc
	 Sl/lc66XzLJSEw/HK274Dt5i8K2hopoTWPUpBTYfzYY7uVnWxXia6V0sAodGBeh+kvkaY
	 96faSeKo52jzn6/eHcdzgY+tjRs38d9v+TOcV40/XPVOvchAgV2tgVlTE65pxpMZ260Bt
	 0cdANf32LRvwK1Y1IRSIpKBPQ8u7HG3vB64OlaPnSaDg57FjCglU2e28qsVPSXS9YhWYo
	 pOOycldJLRfUaHHtGH8oivhIPtL0vAHi7Dm9shNFawW3ag/hNWnwdUijb0+ciD1xqaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 841FB606A31F
	for <netfilter-devel@vger.kernel.org>; Wed, 30 Dec 2026 12:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 841FB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 48592603C7; Wed, 30 Dec 2026 13:32:33 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nft 0/8] LLM fixes
Date: Wed, 30 Dec 2026 13:32:15 +0100
Message-ID: <20261230123223.19004-1-fw@strlen.de>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disclaimer: AI generated.

The most relevant one is Patch 4 to no longer accept
messages that did not come from kernel, this is especially
relevant for monitor mode.

I am also sitting on 40+ libnftnl patches that I will start to
upstream in a bit (not all at once, too much...)

1) Accept constant expressions that do not end on a byte boundary when
joining them, computing the export split from the total byte length
instead of truncating each operand separately. This prevents leaving
trailing bytes of the stack buffer uninitialized and avoids passing a zero
length to mpz_export, which would divide by zero.

2) Zero-initialise the netlink_parse_ctx in the netlink delinearizer instead
of leaving it holding indeterminate stack values, and make
netlink_parse_expr return -1 when no parser matches the expression type.
Without this, an unknown expression type leaves ctx->stmt unassigned, so
the caller returns garbage rather than reporting failure.

3) Check the return value of fmemopen in expr_print_json and bail out on
failure, so later fprintf() calls never use a NULL stream. This fixes JSON
output for table map statements.

4) Reject netlink messages not originating from the kernel (nl_pid != 0) by
adding a recvmsg() wrapper that fails with EPROTO, and use it in all
receive paths. Skip such messages in the monitor loop, dump loops and xt
compat revision check, and fail the operation in the poll-driven batch
acknowledgment path; also treat oversized messages as protocol violations
(ENOSPC). This closes off forged event/notification injection by local
userspace senders with CAP_NET_ADMIN, including reaching libnftnl parser
bugs.

5) Fix the event listener to avoid processing a stale buffer when only the
signalfd is readable. Check POLLIN on the netfilter socket before calling
mnl_cb_run(), and continue to the next poll() iteration if it is unset.
Keep handling the signalfd ahead of that check.

6) Fix the datalen passed to mnl_nlmsg_fprintf() in the monitor path: use the
recv() return value rather than sizeof(buf), matching the non-monitor dump
paths. This stops the debug dump from scanning uninitialized stack bytes
past the received message as a possible next netlink header, which could
otherwise dump garbage.

7) Fix poll() error handling in mnl_batch_talk() and
mnl_nft_event_listener(): retry on EINTR instead of aborting.
In the monitor path, call receive when poll() reports POLLERR so the
kernel can report and clear pending socket errors (ENOBUFS from dropped
multicast events), which otherwise makes the loop spin once events are
lost. Only stop on POLLHUP/POLLNVAL or unexpected receive errors.

8) Handle EINTR in the mnl receive paths. In nft_mnl_recv(), defer EINTR from
mnl_nft_recvfrom_kernel() via eintr=true so already-received multipart
messages are processed before reporting the interruption; keep EAGAIN a
hard error so callers still detect failure and free the allocated set. In
mnl_batch_talk(), retry the poll loop on EINTR instead of aborting the
batch.

Florian Westphal (8):
  expr: tolerate non-byte divisible constant expressions
  netlink_delinearize: don't return stack garbage when no expression
    parser matches
  src: json: check for fmemopen failure
  mnl: verify that received netlink messages came from the kernel
  mnl: fix event listener to not process stale buffer on signal
  mnl: fix netlink debug dump length in monitor
  mnl: fix poll error handling in batch and monitor paths
  mnl: handle EINTR in recv paths

 include/mnl.h             |   9 +++
 src/expression.c          |  11 +--
 src/iface.c               |   5 +-
 src/json.c                |   4 +
 src/mnl.c                 | 154 ++++++++++++++++++++++++++++++++++----
 src/netlink_delinearize.c |   4 +-
 src/xt.c                  |   3 +-
 7 files changed, 164 insertions(+), 26 deletions(-)

-- 
2.56.1
