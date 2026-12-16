Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797449620;
	b=occ3RzZ2ymIkj7Hl1Yrz/13xCqSQCvOr5V4yRj6temim7Z6VNpqGfEUawsBCTPb3br7l
	 EgNA59Xi1zu+Uy0qJPyEqQBuunQ7N1H7IJkzXrBpjWEy1yCw9QUCU8W3VxqqDAFrC0XhO
	 3Y0hoDuPcJAvlmkSgfcTANpzELsjyWZsJoGd3rqN08arIr3CNlnsmfct8NZvj7uVtBBAR
	 dQDtA0lUt4tgFzaqMZkd8JvqfFIgR7hxa2aOp2UtkqqkZNkFHQ29sKbLr4+nNxY6FDRhZ
	 xvL62TZytrbX+B5g7gb9xCVRPR2onyBg84Hkb/rsjmJH1BX9I+eVfkQ84YqqKZ0wB/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jcnhYFA/oW3l7G1iXmrq7VXFzh5A8sMgmgRtiMrYcNE=;
	b=wlrhv59FAmzHn8NhZ9I3PQCPOxqIzeB3k4iRe1AWhy4e5hW7/fOZFEjDZAuTL+SKCosd
	 shXrwihp0YEC2zlLwURHXFrSA4fR4x0+nfw+279qd1OAzzNoIlrxnf63BGVipHlm7mlQF
	 XGrlG6R+UlmmmTrcGBuZZETr+3o3nSL/Rlu2jQtUOBvJDpVUWfrKPFG5rgjyGC7v1havn
	 9xe7fn3FOyTxA9QyRj8moMWxLRdwZyBfSrIKrGWAyxN7E7WthJJuPw5PJW2yl9Nzt1zNv
	 bk3+ziU6AEY2Wv7O1Rs9ZovZ4mM5WWqz9zV9HmHN9RXN+Z6En8vyXD2/7U2dleza8FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=TaU83jHw;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D852D606A31D
	for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 19:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D852D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=TaU83jHw
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5525256eec.0
        for <netfilter-devel@vger.kernel.org>; Wed, 16 Dec 2026 11:33:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797449619; x=1798054419; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jcnhYFA/oW3l7G1iXmrq7VXFzh5A8sMgmgRtiMrYcNE=;
        b=TaU83jHw23PU7hCw25wp3DP/lrvsp9i41tcwBfTehxvRMO6m+sA6mzPyHggf8xgE1g
         6iz45fa/5HAYaiuK3JavcIkGnBU67DnE46tCb97GLYdgshQF+bOtzxBkhzMmSKsC8CjB
         LD6cY/fbh/MeKIdkjE9rFxbn2XBF3f+C55AuiJervCfQngHbl9z7OFsJa8ow0Mv8bhjR
         MF9PvlHe25j0T/f7VdLiCRS0wXX67NiRsltjgMZ+vAtthsBdYBCzPAm3aT0h4ZHvnyL/
         IwZCu7Q2hlSaJJ+8zlJmp3Pw0co9MJl+5Mqti3h17O5YlVeClPgsc2Abx/KNqUusXOeT
         VXow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797449619; x=1798054419;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jcnhYFA/oW3l7G1iXmrq7VXFzh5A8sMgmgRtiMrYcNE=;
        b=YPhAOIZ9pz84Hs/i7nCYSnUtvzl8BHI4Ke4jq2eaQ8YEQwnDpAKNqb0g//T1UV1yXQ
         eUDpd/o4p7eWsiIShwVtDFhIIe4GToC/5KAFXzc12giKFU9RJUJts8TxH3yJwXQWxzxi
         v78XDGz0esZYpKgX8+nxgpHdOa25zSaEo5ekHXc3PyZ9G0yH/BMVpCOZnyz/x0uGSjjO
         MWTDf8tbO6uUMPnMmf8c+ytRwO1DogC5HBxL2SD+T3N+UozPPCdn16ukQf4eSLGlxBk+
         /mtIUN8oHwzvC9urT7DxKtT8xQdVEpzbiBAq0TX1OspoMqx9PKufkk1exlKvEOW3sf/Z
         XuNQ==
X-Forwarded-Encrypted: i=1; AL+hErHXt7BbEM2AC1+RIsjisZ/NkXam1HQNJUsm7f/snw+GeZ0pOE1usnS2yex80oC+YCnPZlNzjMI5kqTvvVBJ9VI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEynCHC9kGTNc++eQp/MCYv05tAmOjbvOlIyvO70wfWqb0mP1pe
	QAC3FHZEOXUnhkrUet6TBLkFdnR7C4QPaqN1+IMhNkfDGbjokUnfJ5gezDayzMOH4gcNtOUKkui
	pH8jc/OfA
X-Gm-Gg: AZFdTZd99+DGYO9T85HEZhzpSIlFC4sPtD6kgfRC0xO8MIUtMaF46KUAPanFLqzQfpY
	iT4kK0ADkpnqVEEeSRxkG2TA6WhXjeU0w322qDzqUJeHrtshJQw1tQh4IkvlrHiRj/9Xzrzfrme
	8/cQyXF8ZTSvYZq2vBqk64PxmUO+9DW092S8LI8mVqGNv8swL0+5lWRBOcLSM2YwYG5LHwI52ok
	VLNAi8M1LWnVUy6r8Uurk/dlvmFamCNK1q3dhL6xRRfa2hJHz/tCZ6vd5kGoX2EFwQgvijjbJWY
	xRUGqhbE40FRzQ6w+EkCbWWXgSIIN/8kmeSDyOnQqk/EdkX/E8kBdDxY8qHLJcAqhQR35Fu64NL
	FR1pD5oDf3ARiubLayEF6/3Ru+0gE9+8wBP1R6GF1kaaeYEbvyevOj03mC3X9Yvniv2gCHH1bKu
	A6u0/6AQyFBYmU7RPOmlqdOYpEvMqCAdRlE+f918Pd5OOqlmz05ZMTe9TsMdQ6cI7aDEBeuIsSZ
	NpbwUBWp40ZZGc6IfhEkUJhJlyerrPz/+r1++XGTQTpdQnN792pSN6okiJ4Os6g/XJGXugKg5r2
	23tf0Bs6itjBKX1RDB7VrTVLGIGaln8yjre3kFgXXh9iUtUynUavXLguZJ16XARzpnaN1sVs9lX
	l+6Pf+80eOxl/5IUDx8danDID9zq/YMos0CY+vsv0v7dStkeaOCSC6TFfBrym6kehDxgPwUD2Dd
	RwQho5HQGLZNZsCrRCG79rLX0DoudK0aYnmH/cK/4=
X-Received: by 2002:a05:7300:e78c:b0:386:a520:1029 with SMTP id 5a478bee46e88-38a575fa8ffmr4594023eec.9.1797449618572;
        Wed, 16 Dec 2026 11:33:38 -0800 (PST)
Received: from gx81.tail3ecf1.ts.net ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm12094277c88.12.2026.12.16.11.33.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:33:38 -0800 (PST)
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
To: pablo@netfilter.org,
	fw@strlen.de
Cc: phil@nwl.cc,
	netfilter-devel@vger.kernel.org
Subject: [PATCH v3 nf] netfilter: nft_exthdr: drop on invalid TCP option bytes after EOL
Date: Thu, 17 Dec 2026 04:33:32 +0900
Message-ID: <20261216193332.1181584-1-ryosuke@ikotaslabs.com>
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

In nft_exthdr_tcp_eval(), optlen() treats TCPOPT_EOL and TCPOPT_NOP as
one byte, so matching walks past TCPOPT_EOL and can match bytes after
EOL. Linux tcp_parse_options() stops at TCPOPT_EOL, and RFC 9293
section 3.1 (MUST-69) requires zero padding after EOL.

For example, if an input rule accepts a SYN matching "tcp option
timestamp exists" and drops otherwise, a SYN with a timestamp only
after EOL matches and is accepted, while the Linux TCP listener ignores
trailing bytes and sends a SYN-ACK without a timestamp.

Simply returning a miss at TCPOPT_EOL is not enough when a later accept
rule can match, such as on a forwarding path. That passes malformed
post-EOL bytes and leaves the firewall assuming how downstream
endpoints parse them.

Update nft_exthdr_tcp_eval() to remember the first match, stop at the
first TCPOPT_EOL, and check every remaining TCP option byte before
returning. Even an earlier match or explicit EOL lookup must wait so
invalid trailing bytes are dropped. If any post-EOL byte is neither
TCPOPT_EOL nor TCPOPT_NOP, set NF_DROP and return immediately.
TCPOPT_NOP after EOL is tolerated for compatibility, not required by
RFC 9293.

Only packets evaluated by this matching expression are checked. Valid
option presence and value handling, and the TCP option set and strip
paths, remain unchanged.

Fixes: 935b7f643018 ("netfilter: nft_exthdr: add TCP option matching")
Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
---
v3:
  - Limit the change to TCP option matching. Leave set and strip alone.
  - Validate the bytes after EOL even for a match earlier in the list
    or a lookup of EOL itself.

v2:
  - Resend without line wrapping.

v2: https://lore.kernel.org/netfilter-devel/20261121055253.1801718-1-ryosuke@ikotaslabs.com/

Tested with IPv4 and IPv6 at the input and forward hooks in QEMU/KVM.
On the unpatched kernel the timestamp rule accepted the SYN above.
On v2 that rule missed it and a later accept rule let it through.
On v3 the expression dropped it before the later rule ran. A normal
timestamp still matched. I also checked the egress interface for
forwarded packets.

Codex helped implement and test the change in local VMs. Gemini
drafted the commit message. Codex and Claude also helped with wording.

 net/netfilter/nft_exthdr.c | 41 ++++++++++++++++++++++++++------------
 1 file changed, 28 insertions(+), 13 deletions(-)

diff --git a/net/netfilter/nft_exthdr.c b/net/netfilter/nft_exthdr.c
index 861bab93f435..b41fd155b83f 100644
--- a/net/netfilter/nft_exthdr.c
+++ b/net/netfilter/nft_exthdr.c
@@ -192,6 +192,7 @@ static void nft_exthdr_tcp_eval(const struct nft_expr *expr,
 	u8 buff[sizeof(struct tcphdr) + MAX_TCP_OPTION_SPACE];
 	struct nft_exthdr *priv = nft_expr_priv(expr);
 	unsigned int i, optl, tcphdr_len, offset;
+	unsigned int match = 0;
 	u32 *dest = &regs->data[priv->dreg];
 	struct tcphdr *tcph;
 	u8 *opt;
@@ -204,24 +205,38 @@ static void nft_exthdr_tcp_eval(const struct nft_expr *expr,
 	for (i = sizeof(*tcph); i < tcphdr_len - 1; i += optl) {
 		optl = optlen(opt, i);
 
-		if (priv->type != opt[i])
-			continue;
+		/* Keep the first match, but check the padding before using it. */
+		if (!match && priv->type == opt[i])
+			match = i;
 
-		if (i + optl > tcphdr_len || priv->len + priv->offset > optl)
-			goto err;
+		if (opt[i] != TCPOPT_EOL)
+			continue;
 
-		offset = i + priv->offset;
-		if (priv->flags & NFT_EXTHDR_F_PRESENT) {
-			nft_reg_store8(dest, 1);
-		} else {
-			if (priv->len % NFT_REG32_SIZE)
-				dest[priv->len / NFT_REG32_SIZE] = 0;
-			memcpy(dest, opt + offset, priv->len);
+		while (++i < tcphdr_len) {
+			if (opt[i] != TCPOPT_EOL && opt[i] != TCPOPT_NOP) {
+				regs->verdict.code = NF_DROP;
+				return;
+			}
 		}
-
-		return;
+		break;
 	}
 
+	if (!match)
+		goto err;
+
+	optl = optlen(opt, match);
+	if (match + optl > tcphdr_len || priv->len + priv->offset > optl)
+		goto err;
+
+	offset = match + priv->offset;
+	if (priv->flags & NFT_EXTHDR_F_PRESENT) {
+		nft_reg_store8(dest, 1);
+	} else {
+		if (priv->len % NFT_REG32_SIZE)
+			dest[priv->len / NFT_REG32_SIZE] = 0;
+		memcpy(dest, opt + offset, priv->len);
+	}
+	return;
 err:
 	if (priv->flags & NFT_EXTHDR_F_PRESENT)
 		*dest = 0;
