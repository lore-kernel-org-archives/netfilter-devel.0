Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795968767;
	b=OqgOwCGp+v2BVEvJoHg/vyOtbwctGrXTv8pi+fO7QkJw9sZzFikIa2yzEz6LkOk3AbCx
	 E/leNLKdKNklu7x/EseKjrydsRoXTLeGL7zzjoHiq55f6APaaCJHj38Ocr3utxAkAjCSS
	 QUmKC1JaDHeVpH9GXNDljtmz7EkQSqmiQc+/fAJa+w3pTt3j+G+TpjiY1WbSprUglUwR1
	 38sekwvqh6ZE9yRV0X1jf0e+cSJd69LKKHUFS3FJekS6exfe5wfyQvT1c1OOnCp3jbgV9
	 4evaxdLjEo2ycumubfKd8vQxE0cnCmn/eMv+i9GVqj1UEcS4WSLBNqUpSL4saEKCCCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795968767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=PoaIMXS7lUjGzcDL9yXPGryF1HpvALJUYEoom4dTDsI=;
	b=1CP3dqjeqwOrtiXPkqMbZaPLCRTEqXTOGN9ienOV3bdSOKh3RNITmvYgiu6YTkrByt/z
	 mqFJPhIb175RIXqpl0XZzxD6yhjyHZfRFXOefH0SOidSo3FbABO5vTXO6hOtOzs3jLIqX
	 4Re0IBeW2PzCvEoCvs//cDLtfUyfslLgZJvZdmnCFp5aa8wKdNh6bTlqs5TgJx9aLT7ir
	 qrI/LAgvU/3mqn8vG6r/Er4/0tJ76qGyaLDNesOuvOcCRdBdxRyvUaUfMoqa3BCmd8dKS
	 9aEvJPO34hBdbBgtKM2+RNEd1f9ASQAhCSE159nNOcQME+xfeTG3CaCe4BzTq/mGGSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tt2b5wb5;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F40A5606A327
	for <netfilter-devel@vger.kernel.org>; Sun, 29 Nov 2026 16:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F40A5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tt2b5wb5
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-385d8a00598so16277956eec.1
        for <netfilter-devel@vger.kernel.org>; Sun, 29 Nov 2026 08:12:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795968766; x=1796573566; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PoaIMXS7lUjGzcDL9yXPGryF1HpvALJUYEoom4dTDsI=;
        b=Tt2b5wb5ikzhQPtekXqe+xem8N8JWVplr+MyP79HbN2HHlAPu0ehrKi/ER34INpspF
         ArRLRe8JpHbfXZZIYEb5OxDzr+2Rpnf/tTWtSuFobt0VtpW/CILVWODTcke+volIfeAj
         QPA0jBDnSdlPQMu3TlMXvornOR8vlIHlVpJrzWYnjQMCEl+o030CxvTSVQ9kZRH0ai3J
         JWOAZulOwdw2ZkyuLSzFjuMQjAmS31Epk0MEr0rF4aRMKqXx1Klc4E1ih4F/MMUd+/QS
         fbJTQxo0nx6a7kWii0AAzRb5AbGRm6rye5h+lSkU9oDhbs1zMO6bAWMdnxPoW2tXuMfI
         e/AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795968766; x=1796573566;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PoaIMXS7lUjGzcDL9yXPGryF1HpvALJUYEoom4dTDsI=;
        b=2MNvWzuNc9/0+YD/8NslxWtkpZHa0RqZ+z5iFsjzGEESUOb6U7DT/jz8iaUGprU2HL
         JAOcC+f4nOLKxUDaKIhlCHZn/rraE2G2TmTpCJY+VDBV8TTQtk0gquNhknIG9ITF5P5X
         9JBB2WNg0AC0DS4NqJ0WJN2vpqheVt8nDBfboWiWbS3doGVeywCHKMM2/qxIxAC21xBY
         icyExKBWZOygeUOCkTVe6Z3JyOq1/qSMTX0DGSZsWvzJDD1Y2/IwA8+kqC9yIn6seEve
         T5u71PDT9PGhj9igJ6uKbtZYK3HLea6aXPyJ/yA8uKymhQl1hXXYOsi0lnKo8qPjcB+R
         8JEA==
X-Gm-Message-State: APuU4Z/WEAG4fmvhsTW+YhqNpyT7ik361Km8et6fSO4K1u9DjoM191l8
	MAJZ/IaIlX/FQ3KCGC7Qw/aySjBHQPhBxZa3OnZ5DgHQ620L5VmsqHqeEOk+0gHmAEFGaA==
X-Gm-Gg: AZFdTZeuiEDirDXCChqOW6JNNz/m58Frj4skNSCP6+K2X5Mahj9z4hB+P3WSfHyeeyT
	EDDvv8IZhdW/WpcKfuCgm/M0NmGJ1xC7DD2FUA0kho2a4uB92XYamy5l/2xU5E0T5vF8Xa/KUre
	W+MXHBdq2cxexn4kGAdHMmE8yqOC+oWDCA87pHG2jp0zv5SH2rVliXkp3JS8wUftS47SouHRJjL
	K8KHnBwiGiG0hKMqBvi9il3FGl4XFEfBqfQw5NiREqNX3PXffQYJMnsekL0USgMGY53oLcCDJmJ
	kbkas2h0LqbdzlsZ2TqMFz5aRYWVriboIcAQLZV58lE3D8U2ua2HDIbMpUgDiKasVE+y4Nz+GP/
	488AmH95em8mq/xLbDxIyAquf1TNBw84VycJ80GJtUl0xQh4CUUF4HpsLAPzrhdZWyGIedUpebM
	e5V3v8FkNnYHpd1Vcqg5vY/Q1jtOmCjifBbfxzTGlWI2FIUsfGmSxsaZ8EnYjsyUXBt/K4VozoX
	gUWKlNdJuUtQaz/+3PraVs4HRSPAih16h6nsyMlZ74Ckvu0AO28Qy1/FlWnA61lT46elo2C5Dnt
	TDqjjv2FgTRUaiUlladuuKLadc6uz1VvpT5Q5x+5BxoO7p1utmD2qtFA42mCB7zyKArbZpBwOlk
	81g==
X-Received: by 2002:a05:7301:d587:b0:381:d92e:ecab with SMTP id 5a478bee46e88-3856f25884emr28096451eec.11.1795968765942;
        Sun, 29 Nov 2026 08:12:45 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm96677539eec.6.2026.11.29.08.12.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 08:12:45 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>
Cc: netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	co+685321905e91e206@bugs.sh
Subject: [PATCH net] netfilter: nf_queue: do not queue BPF syncookie request sockets
Date: Sun, 29 Nov 2026 08:12:29 -0800
Message-ID: <20261129161228.4185092-2-bestswngs@gmail.com>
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
Content-Transfer-Encoding: 8bit

bpf_sk_assign_tcp_reqsk() allocates a request socket with
inet_reqsk_alloc(ops, sk, false), stores the listener in
req->rsk_listener without taking a reference, and attaches it to the
skb with skb->destructor = sock_pfree.  Because neither the request
socket (rsk_refcnt == 0) nor req->rsk_listener is refcounted, the
listener pointer is only valid within the ingress RCU read-side
critical section.

__nf_queue() lets the skb outlive that critical section while waiting
for a userspace verdict.  Its prefetched-socket check only handles
!sk_is_refcounted(sk), which is false for TCP_NEW_SYN_RECV because
sk_fullsock() is false for request sockets, and
nf_queue_entry_get_refs() only pins state->sk (NULL at prerouting).
If the listener is closed and its RCU grace period elapses while the
packet is queued, reinjection returns the freed req->rsk_listener from
skb_steal_sock() into inet_steal_sock() and tcp_v[46]_rcv():

  BUG: KASAN: slab-use-after-free in tcp_v4_rcv (include/net/sock.h:2295
   include/net/inet_hashtables.h:458 include/net/inet_hashtables.h:496
   net/ipv4/tcp_ipv4.c:2121)
  Read of size 1 at addr ffff888025542812 by task exploit/194
  Call Trace:
   tcp_v4_rcv (net/ipv4/tcp_ipv4.c:2121)
   ip_protocol_deliver_rcu (net/ipv4/ip_input.c:207)
   ip_local_deliver_finish (net/ipv4/ip_input.c:241)
   ip_local_deliver (net/ipv4/ip_input.c:262)
   ip_rcv_finish (net/ipv4/ip_input.c:492)
   nfqnl_reinject (net/netfilter/nfnetlink_queue.c:544)
   nfqnl_recv_verdict (net/netfilter/nfnetlink_queue.c:1905)
   ...
   __x64_sys_sendto (net/socket.c:2286)

Reject prefetched unrefcounted TCP_NEW_SYN_RECV request sockets in
__nf_queue() with -ENOTCONN before the !sk_is_refcounted() check so
nf_queue() drops the skb.  Calling skb_orphan() instead would discard
the validated request socket and cause tcp_v[46]_rcv() to fail
cookie_tcp_check() and send a spurious RST on reinjection.  Matching
on !refcount_read(&sk->sk_refcnt) instead of inet_reqsk(sk)->syncookie
also avoids a data race against reqsk_timer_handler() updating
num_timeout in the same bitfield byte on hashed request sockets.

Fixes: e472f88891ab ("bpf: tcp: Support arbitrary SYN Cookie.")
Reported-by: <co+685321905e91e206@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
Assisted-by: LLM
---
Note: this conflicts with "[PATCH RFC bpf-next 1/4] net: track references
owned by prefetched socket assignments"
(20261124151244.1423343-2-razor@blackwall.org), which rewrites the
skb_sk_is_prefetched() block in __nf_queue() (patch 2/4 of that series,
20261124151244.1423343-3-razor@blackwall.org, addresses the sibling
skb_do_redirect() escape).  This check needs to stay outside the
!sk_is_refcounted(skb->sk) branch.  If pinning req->rsk_listener on
struct nf_queue_entry is preferred over dropping these packets, happy
to send a v2 with that approach instead.

 net/netfilter/nf_queue.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/netfilter/nf_queue.c b/net/netfilter/nf_queue.c
index 166d05e994ac..ee9d2ee49855 100644
--- a/net/netfilter/nf_queue.c
+++ b/net/netfilter/nf_queue.c
@@ -198,6 +198,10 @@ static int __nf_queue(struct sk_buff *skb, const struct nf_hook_state *state,
 	if (skb_sk_is_prefetched(skb)) {
 		struct sock *sk = skb->sk;
 
+		if (READ_ONCE(sk->sk_state) == TCP_NEW_SYN_RECV &&
+		    !refcount_read(&sk->sk_refcnt))
+			return -ENOTCONN;
+
 		if (!sk_is_refcounted(sk)) {
 			if (!refcount_inc_not_zero(&sk->sk_refcnt))
 				return -ENOTCONN;
-- 
2.56.1

