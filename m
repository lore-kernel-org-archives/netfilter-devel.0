Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369712;
	b=og9wgxQMwmM8aBdapfUtdM3kX9vj5V5t6zNKCtkVcYj9FLmHhKYuvWQqYP9hOjw2rJy1
	 dpOqzi13kNbFqC9EpEYcpjxNHU/R/Op8I+YUaS0AmmQgqHp0SFHtaQEtDCltnrec7aviH
	 3P4jSHKxkwcHeTR5zwmtGiMYjpFrC5v+RGzPg6tVs7sw0kTyDpux8xyHrj9yubkWkVqyn
	 EdJ7ZTRuo9pSIPHyYyxpwxnXGnFVGC8i5z9YF/mwvroZisHt83O5wPidng5EcUNHNCqZZ
	 it8TyvEuz3xBETrl8gPkIH0vpbkGV8Q6h7P+EHqau/1wcjPgwBOOJCUXZIM6q5N/5pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WR5Z5Urwum5NGTXkWto3ooii4zfEHe8Eh4Lwcm1cOVk=;
	b=YhyPWvIjdl45qj7Z/HjceXyTZ2JE1z+VDOonqHgAw5Kh8vNYoi0/qCxaC/jwvfjpWRBW
	 1rGrt+4zCJZ4r2odBy7yx1BsivTh4/hbKg1nBG/jnhathJgI2iY0hUcGD4l6FK9lL306E
	 e7zjuZwGaJ9Zr4KE+JN6ORbN3P+QQ/vH2wSBhu8HGZGJlRnhBvgm95NrFlRTBu9Q8yaQq
	 86f3zlPgWamaV11rhoSAqOfWkL3KVso2/xnNJXa83105Qasyew8URRnxCV8rOVNyvd1KG
	 iAvj5inS2wTP0dp2eju9ottUwssGRzwj1pSYPttZpGOmuCXB5eIkkKEeOTtqR5k2BAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QMgXSbNz;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A41A606A32C
	for <netfilter-devel@vger.kernel.org>; Fri,  4 Dec 2026 07:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A41A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QMgXSbNz
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8a052aff9e9so235368b3a.0
        for <netfilter-devel@vger.kernel.org>; Thu, 03 Dec 2026 23:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796369712; x=1796974512; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WR5Z5Urwum5NGTXkWto3ooii4zfEHe8Eh4Lwcm1cOVk=;
        b=QMgXSbNz1NOzCNpisYCRnliqxQpimQHltyx7fR+dMUajJSeoKpAIYDOJECVGUOmYwp
         C2Hm78mgOUI+cafFAWCRjAnDZ92nTtDH4HtANrIqA/YJQn6dV/N2UgVhe33mHLEvnUHs
         REQQAwirq0yFSEoqffuPTcFLh2DMcj01tyP2SqD8wvqGUwMbJSRdUq6d3WeRNZDutZO3
         d93RasDMZza1zSiA2/Fu4hYoxsXUmINuC1QfhnDNQ6U0b0rSiqfr9IUPgGt3V7cSTkUJ
         ajAvTiyYYRGqvdA5Nr+R0yDzRj7ZbIm8MD2dpx+wj7Gtm5Z4w4WcqPV6uBRpNnzDFZ5F
         BZQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796369712; x=1796974512;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WR5Z5Urwum5NGTXkWto3ooii4zfEHe8Eh4Lwcm1cOVk=;
        b=lBQEJMie3c1Vsq3lAwiL7KiphXE22Vmf/lX5ZK1UBYPXO8mkZ/sUHqUfk9iQDKBNmr
         0QK3XxYcZNtrxdbomzwk69oEjpYBVkzJeT8V0NfY7Zy17JtACpX6rbBL1sK3cIWp2hnG
         dQTtxh08c2nKU5iJuWgZK9U3YZUsKwQoTN2ZiBtGA/aNVtX/0NU0t3aU9l2hrUnK10Qf
         S4yrGox4SAMPpJfLRqcCBl9djW4EhEfDGtcdnH2mSNLMeMn4rif4z8gz2rdvm4k214gN
         PXu4BudaEamlmEmfHDoLKfe1fO/u+FtUQdBk7KV/Q3ddiWpFlRt1PDb9CdB1EBN5GD61
         s7Jg==
X-Gm-Message-State: APuU4Z9XdJDPaGMtjnDgTD4zvHIUlynWjfX4d2qZ0Opfo4d1Wa4fLCXN
	2nvy7zJ7877sOL3jNNB0Q7VfnWzUCeqZzZt/F7hlAfo/oJgsBwnkJ+5A
X-Gm-Gg: AZFdTZexi9gqyF0JczdrmkbMrTYmUx9VCsdqgAt6CmObe1d1DWrBE+wkCH1ljOASAEQ
	BVWqUlpvjex5dVKDQUxSeuDiCnsMZgQ7wCrHWJxn4saBIhBmpzUuWkvKjxYbGUm1vmcZq6zmcxy
	b1T/S9JQRJIXbFXZ5qsUX1M4zbkntimnid4eykz7wWtYnS4kdye+YAEQVqq4spJ5r7Cj/fU3yY9
	BPKiA0j4zCeCWeimBqteJAGHT7pUiz8g9LmptrRMWj752dfNYnopnkcCtSFQUuYnUU4b8OwULp9
	Qms/oFHfx7ig3RRTwiNicKPM71Kb+G7+1taXB3xKvsXQTLgQJGw6NaxS7xUryJIOgx3kYqdIX89
	HjbjmrreP8hCrUpsvVjDcHD02/t0C8Bu2Thvxqw2/CWCJ7SH0ibB+tdxZ4qvk0h9VMAGSNw/U1/
	Sc0M/4HPRfh70fU/9/g7WpwuG6xfNg0kvgMOKJb7MWTw8odsB3FPUrJ69RTr6QIU2IsfcPiXbIm
	Mn7QzR7O2sv75qD+gmSy5ZkSiHjOtJp2iN+1dMtSY0Am2vNDKEBFzc4X+xgPdSTr9UnNzGzMTya
	x57JxnoWIaNhtq/5zUqzUK7d+pYm7bFNriw19ueiTAoVav6PU+hZBx8=
X-Received: by 2002:a17:90b:4c88:b0:3a6:e901:e79b with SMTP id 98e67ed59e1d1-3b5e0649952mr1081343a91.15.1796369711442;
        Thu, 03 Dec 2026 23:35:11 -0800 (PST)
Received: from [127.0.0.1] ([219.152.236.33])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d7a6b5sm7792690a91.14.2026.12.03.23.35.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:35:11 -0800 (PST)
From: zhuorao yang <alex000young@gmail.com>
To: pablo@netfilter.org,
	fw@strlen.de,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com
Cc: netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	netdev@vger.kernel.org
Subject: [PATCH v4] netfilter: nft_ct: reject shared conntrack extension updates
Date: Fri,  4 Dec 2026 15:33:58 +0800
Message-ID: <20261204073358.67941-1-alex000young@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <179636957458.3305.6694386152606528641@kernel.org>
References: <179636957458.3305.6694386152606528641@kernel.org>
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

An unconfirmed conntrack is mutable and assumes exclusive skb ownership.
Cloned skbs can otherwise reach nft_ct extension paths concurrently and
call nf_ct_ext_add() on the same ct->ext. Since nf_ct_ext_add() uses
krealloc(), this can free and replace one allocation while another CPU
still uses it.

Reject packets that reference a shared unconfirmed conntrack before any
nft_ct extension allocation is attempted. This covers helper, expect,
timeout, and event-cache extensions without adding a lock to the generic
helper API.

Fixes: 1a64edf54f55 ("netfilter: nft_ct: add helper set support")
Signed-off-by: zhuorao yang <alex000young@gmail.com>
---

Vulnerability report

Affected versions: Linux 7.4.0-rc5 at
  fe6ff8d5d675c01793b9f051d16055dd4aa75244; the helper-set path dates to
  v4.12.
Trigger conditions: CONFIG_NFT_CT and CAP_NET_ADMIN in the target
  network namespace. Two skbs must share the same unconfirmed conntrack
  and execute nft_ct_helper_obj_eval() concurrently on different CPUs.
  Existing accounting, timestamp, event-cache, or label extensions make
  the helper extension enlarge and relocate ct->ext.
Reproducer status: A QEMU KASAN harness forced two CPUs to enter
  nf_ct_helper_ext_add() on the same unconfirmed conntrack with a
  104-byte extension allocation. The unpatched kernel produced a double-
  free in krealloc_node_align_noprof. With the fix, 1000 synchronized
  two-CPU iterations completed without KASAN. The exact shared-skbs
  network path has not yet been shown without the test harness.
Reproducer material is intentionally withheld from this initial private report.

 include/net/netfilter/nf_conntrack.h | 10 ++++++++++
 net/netfilter/nft_ct.c               | 21 ++++++++++++++++++++-
 2 files changed, 30 insertions(+), 1 deletion(-)

diff --git a/include/net/netfilter/nf_conntrack.h b/include/net/netfilter/nf_conntrack.h
index c39425e54d87..e6c47178af5b 100644
--- a/include/net/netfilter/nf_conntrack.h
+++ b/include/net/netfilter/nf_conntrack.h
@@ -271,6 +271,16 @@ static inline int nf_ct_is_confirmed(const struct nf_conn *ct)
 	return test_bit(IPS_CONFIRMED_BIT, &ct->status);
 }
 
+/*
+ * Unconfirmed conntracks are mutable and assume exclusive skb ownership.
+ * Cloned skbs can otherwise race on extension reallocation.
+ */
+static inline bool nf_ct_is_unconfirmed_shared(const struct nf_conn *ct)
+{
+	return !nf_ct_is_confirmed(ct) &&
+	       refcount_read(&ct->ct_general.use) > 1;
+}
+
 static inline int nf_ct_is_dying(const struct nf_conn *ct)
 {
 	return test_bit(IPS_DYING_BIT, &ct->status);
diff --git a/net/netfilter/nft_ct.c b/net/netfilter/nft_ct.c
index 5a8db5592036..5dad764fb576 100644
--- a/net/netfilter/nft_ct.c
+++ b/net/netfilter/nft_ct.c
@@ -323,8 +323,13 @@ static void nft_ct_set_eval(const struct nft_expr *expr,
 			break;
 		}
 
-		if (ctmask && !nf_ct_is_confirmed(ct))
+		if (ctmask && !nf_ct_is_confirmed(ct)) {
+			if (nf_ct_is_unconfirmed_shared(ct)) {
+				regs->verdict.code = NF_DROP;
+				break;
+			}
 			nf_ct_ecache_ext_add(ct, ctmask, 0, GFP_ATOMIC);
+		}
 		break;
 	}
 #endif
@@ -891,6 +896,10 @@ static void nft_ct_timeout_obj_eval(struct nft_object *obj,
 
 	timeout = nf_ct_timeout_find(ct);
 	if (!timeout) {
+		if (nf_ct_is_unconfirmed_shared(ct)) {
+			regs->verdict.code = NF_DROP;
+			return;
+		}
 		timeout = nf_ct_timeout_ext_add(ct, priv->timeout, GFP_ATOMIC);
 		if (!timeout) {
 			regs->verdict.code = NF_DROP;
@@ -1143,6 +1152,11 @@ static void nft_ct_helper_obj_eval(struct nft_object *obj,
 	if (test_bit(IPS_HELPER_BIT, &ct->status))
 		return;
 
+	if (nf_ct_is_unconfirmed_shared(ct)) {
+		regs->verdict.code = NF_DROP;
+		return;
+	}
+
 	help = nf_ct_helper_ext_add(ct, GFP_ATOMIC);
 	if (help && refcount_inc_not_zero(&to_assign->ct_refcnt)) {
 		rcu_assign_pointer(help->helper, to_assign);
@@ -1429,6 +1443,11 @@ static void nft_ct_expect_obj_eval(struct nft_object *obj,
 		return;
 	}
 
+	if (nf_ct_is_unconfirmed_shared(ct)) {
+		regs->verdict.code = NF_DROP;
+		return;
+	}
+
 	help = nf_ct_helper_ext_add(ct, GFP_ATOMIC);
 	if (!help) {
 		regs->verdict.code = NF_DROP;
-- 
2.56.0

