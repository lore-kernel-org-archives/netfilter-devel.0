Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768665;
	b=XdWxlPKkPJKd3VVtKr6rcEXOkdtCNQvqUp1nWa726wtW7D+eMQDU+Mx7KVQb/lEmqmUR
	 d02PPifiZvsyHjd6S1pClcZ4/I8Phv5qK1vccpCKsJbhk3i88ZJRNfuBU5ptAtEYQnnCn
	 L28OdQeNEo+lw9MMHfUNtKuDrR77vpCTq1wXZZ3nvdE9h3eZdH+X2aei7pLJtV2/RuBX0
	 dD0ii/RRj7jsGue6ibjfLi4qZoP+XE6/5d+Iuuixjyrv5SAb6/aQGi8RDOnbJKNKGWIPB
	 8Bz+KTNAs6gXi3atlhTHBoMKR/dpYDq5bBwcAk92XFA8haAi9+0CZfswqVH0P5jBibg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768665;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=utt9bYBSmZj0yUmymN+rgrQNoSlQj+rEGfSuQ6gSGzo=;
	b=wrOb0QSMjFmos7zNJ63RK27LoCTZsPNc24kfyL2wrhFZXm1inecNczU+OmJQzxiCnvwY
	 z666rk+eGvlv5/bDz6t7I8PxQT5rcuV3mvW/AFOko8rb4Gft0ljgKj8RDPoHGr/s3zQh/
	 WczjMa+DOEGHJXiTDkp+Al73/1uOFBJ6myfLBO03k5lj8Ng1zHVQ4iTU8lskGk4aXp1R8
	 UW7SljYRTYGET07EPBQZOnom3JaetbUXRMrcxCXW4Azeq8pIOmVx1vXOvgN1IzpV0Tlwh
	 6VRUmvBm9y8mZ22+49v1MrWsisrU44XJNn7xM5sz0O4NUbu+KXRKtZGqNjfQnTqBxMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=s0bCYWuV;
	arc=none smtp.remote-ip=91.218.175.13
Received: from mta0.migadu.com (out-13.mta0.migadu.com [91.218.175.13])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EFDE606A6A6
	for <netfilter-devel@vger.kernel.org>; Tue,  8 Dec 2026 22:24:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EFDE606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=s0bCYWuV
X-Envelope-To: netfilter-devel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=QHwnZcKb8LluBCyOJBDrQchLBDrvQq0ZTUkkGk2shGo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796768663; v=1; x=1797373463;
 b=s0bCYWuVdPyhxyzjnZxw9PICifq/UD+umfxUC3J4mmOPB/vdJgAuui0+K5yeAbp1j/1YGnF/
 1p2ONz7wBJkU6ufQywu4w0kJsQ2vvAyNLwyXonsL3wVSC/vGdHtwHGs2NxbZReLqsuaiqPo2VsO
 etFUIxyrZAIFUhaZDXizwc2Q=
X-Envelope-To: netfilter-devel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id df341fcf120ff439;
	Tue, 08 Dec 2026 22:24:23 +0000
X-Mizu-Trace-ID: df341fcf120ff439
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Al Viro <viro@zeniv.linux.org.uk>,
	brauner@kernel.org,
	jack@suse.cz,
	gregkh@linuxfoundation.org,
	rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	hawk@kernel.org,
	linux-fsdevel@vger.kernel.org,
	driver-core@lists.linux.dev,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com,
	kas@kernel.org,
	harry@kernel.org
Cc: Usama Arif <usama.arif@linux.dev>
Subject: [PATCH 3/3] seq_file: start with a 4K buffer regardless of PAGE_SIZE
Date: Tue,  8 Dec 2026 14:23:34 -0800
Message-ID: <20261208222408.67218-4-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261208222408.67218-1-usama.arif@linux.dev>
References: <20261208222408.67218-1-usama.arif@linux.dev>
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

The first read of a seq_file allocates a PAGE_SIZE buffer: 64K with the
64K pages of arm64 and powerpc, 16K with LoongArch's default.  With
init_on_alloc, all of it gets zeroed.  Most seq files are far smaller:
on a 72-CPU arm64 host with 64K pages, 99.4% of the 125K seq files
closed in 10 seconds had returned less than 4K, mostly /proc/<pid>/stat,
status and cgroup files, yet nearly all of them had a 64K buffer.

Start with 4K, as kernels with 4K pages already do.  sysfs still gets
PAGE_SIZE, which sysfs_kf_seq_show() needs, from seq_set_initial_size().
A record that doesn't fit grows the buffer by doubling, running ->show()
again for each step, and a read() of a multi-record file returns about
4K at a time.  Both already happen with 4K pages, where nothing changes.

Signed-off-by: Usama Arif <usama.arif@linux.dev>
---
 fs/seq_file.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/seq_file.c b/fs/seq_file.c
index f4acbb8f9f2d35..d3fd283fc43043 100644
--- a/fs/seq_file.c
+++ b/fs/seq_file.c
@@ -18,6 +18,7 @@
 #include <linux/cred.h>
 #include <linux/mm.h>
 #include <linux/printk.h>
+#include <linux/sizes.h>
 #include <linux/string_helpers.h>
 #include <linux/uio.h>
 
@@ -42,7 +43,7 @@ static void *seq_buf_alloc(unsigned long size)
 static char *seq_alloc_first_buf(struct seq_file *m)
 {
 	if (!m->size)
-		m->size = PAGE_SIZE;
+		m->size = SZ_4K;
 	m->buf = seq_buf_alloc(m->size);
 	return m->buf;
 }
-- 
2.53.1-Meta

