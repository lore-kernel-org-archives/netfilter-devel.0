Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628492;
	b=qDllo8MPg+EHZ9UojWJ39AR8imMscjsFndX7AxgPDn54o8XPYhpNisGo0IHC/EmY6Yy7
	 WnrEmYxsMX5A+ZjrPFF04c7HsAyjWr/oBccM7wzGnfprSMCW8Eiw4HUsMhzLaG9RLwH4L
	 aaQifP96SfafMXUUlsVRbYuIB/WlcyLsoRMBsbm9ukSh2m31lGwrkWobwvUe/wWuaHpYH
	 K1d0M583xELur/oQbSjQ04AnC3OUekYMNCYyQ60NofBvorDnElO+QCFQu8n/oPa/lILSx
	 mHuIDDusD97jaiWxCF5Hg0ZjW+zq7dRQSRwO44jH/XGPpQFHIoOMjTXDedG+FyMeCzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c1dFCU7AwiVAUv7XxCMU7MTWS2IHn35IhVcJwG4sWP4=;
	b=XuVqfzqJqYZTvWO52ureurX9rRQQDVBu+63FJUCI0lJftRaktgjVBThkjlUFsNRD0qBU
	 8dRVhTrOTKu574v9t9ITH1RhzT3hKxiW57pifpjUZLlTieipWjE7en+Wp+CbwrpardFIw
	 MJsNNV1OWiyH3FS6XoFQeOeMlpaI2pRxthdR5DkgFY2DNdEwyGqdhL3nYJsZ8g7cGLs/u
	 Rdd9LBTxnY+pAs2NS6EL4cePr4/W1JYV4BBxCYnE7Sq7/wUajmsx/ipNR1Gqq48pgnph4
	 bvK949rnsWbaaHnQHeeARqN1fD+eWxpwtYaEftW+6OUeok5nQj5t3K+BYMxYx62STIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s4IGMTSN;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB4B606A32E
	for <netfilter-devel@vger.kernel.org>; Fri, 18 Dec 2026 21:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BB4B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s4IGMTSN
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-492690dd5daso1813103f8f.1
        for <netfilter-devel@vger.kernel.org>; Fri, 18 Dec 2026 13:14:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797628491; x=1798233291; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=c1dFCU7AwiVAUv7XxCMU7MTWS2IHn35IhVcJwG4sWP4=;
        b=s4IGMTSNx0ZhJkAol001yd92gwGLP45EFPMj+EynhLDoFDyPyVFVdtWSQbyiOJEMMm
         H0GAZDXoN55/LtlkY8tQ0LRytCTgLWrwBmh3eiUYLzduwUJSjtrrSIFe2J4DjydnCyV7
         Ap9yhUaXJhpnHSEGZCRW52N0x0deMFuQ4+iWT5ejlUR+b1dzHl2Ux9MZh/78w4MglzYH
         WJ6RnVtcMGBkYyZwws4pqqYhb2Z5lpg8kB+4UAjuPhlHJp+U4YIkfvGM3zsN9plaoEz7
         8QTg2AGnzoEGhVtOfuNIDOpXubk1rFHhiqhJ8WAtGxFOQJw5ti43ZsnM78Nbcm985X0a
         JJ7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797628491; x=1798233291;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c1dFCU7AwiVAUv7XxCMU7MTWS2IHn35IhVcJwG4sWP4=;
        b=Wu1ZREhz0fHbuJUjH22nj/y1jt4OcKTLMlSwm8AJAE8ejLsxvfohhY65zTounvqEJK
         loezOzkTitPhlxnptj+1x3Mk8NmpR/96FmQR8TKFJSEwOpbN/rcfPHgr5+jsYs6nKHyz
         UwHx9UeJQn+9wVFLhRusrCE1EE+Qq/tB/geZ6PLjjVx/YlAj0A0/WN+rBD4UnwfhP1nl
         akRbUyjAavvL0WlmZRnbOYOIzEtzE5Md3e9UnHvGAMW771Fbe1m/ynJiI9UXRYRPgxoH
         Ote6FevN58//BS1PMWlFTkTYQetcTbBTIwLWGAmALwKCdjeVKh6PEFsfU0ma10cR5jGC
         bw3g==
X-Forwarded-Encrypted: i=1; AL+hErFZi8iiqxGmsBgTNs9YELpgs9oNNEMIAYrghCQglKd8cbYVwNgLGJ/I8tfCDgkvfHogru8ao84q64lXnAaKuxo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAMcJH3MteKyHJyocajaP+bCyCQcQoFd8DylS70z6L8XHtrsAa
	b1lLqB0++BntBs3tfE+3z3QbPUUy1IOZG8I4hzXi6eHAoIvL27u6iZQjrQVm
X-Gm-Gg: AZFdTZce0OeMseiIUVfZck8KxJfIe9JUs2gsjfptWa2v5G+oKwp4EJyS4oLfyOvLbJA
	d4QqrWRgtsOzMhC4cU/eR7roJxYa11Cl3aMQGPaH3XWuZSkp8HMB0o3RVhKxzPJ3HcZ7ScCS5pX
	XGsSaOB0ulhJIuoEt2IJANnvKC6ax30Djq+HhkkPyXkZ83fQgHrM1xcE+do1GO7qT8UTacyRFMo
	VFB8KS7DUNm7Ls+A+031b4tdv1bp9SNPPfEYsPdlvy6k8CjMVQedtPYwiAHWSPD8cgZnIE9sKek
	BTaJNMazUhOfRBeEs3hgoklqNA6YNo32wOz1+1+h+ETAIfeHs8Ma5UCAVGqKWSJWRKkLxk3ns2R
	mfcF9KPFyGeQOQXtIifMH4aod5T8QXcjGCE6Ii++4V7cliVlQuLNedLI7QL1rcAAG5LGbrRbWgj
	3EgTBqn3Z64lPkqbGs9LEM2VR6F6Vlj1zAEMNhyY20mNf/tnpvM2u6CvxUFQQJO+8EtpTK5klTo
	+U+aYdh/t5T5pXVSzwj45i01j9RZNn13lLf4YVx+wDHrbNoyvFuXlD1ITDR6eBusObRsTcmR/TW
	2HGzN7QyCkytxZ5LJAftFV9Ja6MZCZtVQM1E
X-Received: by 2002:a05:6000:22c4:b0:4ee:b639:d6ee with SMTP id ffacd0b85a97d-4eeb639d898mr37214f8f.4.1797628490487;
        Fri, 18 Dec 2026 13:14:50 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm13550916f8f.55.2026.12.18.13.14.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:14:50 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>,
	Eric Dumazet <edumazet@google.com>,
	Christian Brauner <brauner@kernel.org>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	linux-kernel@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v3 nf 0/5] netfilter: pin file with get_file_active before reading f_cred
Date: Fri, 18 Dec 2026 21:14:36 +0000
Message-ID: <20261218211441.2833814-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Tristan Madani <tristan@talencesecurity.com>

Five netfilter callsites read file->f_cred through the
sk->sk_socket->file chain under RCU without pinning the file reference.
Since commit 0ede61d8589c ("file: convert to SLAB_TYPESAFE_BY_RCU"),
the file slab slot can be freed and reallocated within an RCU grace
period, so these readers may observe stale credential data from a
recycled file object.

This series pins the file with get_file_active() before reading f_cred
and releases it with fput() afterwards.

Changes in v3:
 - Per Christian Brauner: change Fixes: tags from the generic
   SLAB_TYPESAFE_BY_RCU commit to the specific netfilter commits that
   dropped sk_callback_lock (which previously serialized these reads
   with file teardown). Added his Acked-by.

Changes in v2:
 - Switch from get_file_rcu() to get_file_active() per API change
   (get_file_rcu was removed; get_file_active is the current API)

Tristan Madani (5):
  netfilter: xt_owner: pin file with get_file_active before reading
    f_cred
  netfilter: nft_meta: pin file with get_file_active before reading
    f_cred
  netfilter: nfnetlink_log: pin file with get_file_active before reading
    f_cred
  netfilter: nfnetlink_queue: pin file with get_file_active before
    reading f_cred
  netfilter: nf_log_syslog: pin file with get_file_active before reading
    f_cred

 net/netfilter/nf_log_syslog.c   | 28 +++++++++++++-------------
 net/netfilter/nfnetlink_log.c   | 35 ++++++++++++++++-----------------
 net/netfilter/nfnetlink_queue.c | 35 ++++++++++++++++-----------------
 net/netfilter/nft_meta.c        | 16 +++++++--------
 net/netfilter/xt_owner.c        | 27 ++++++++++++++-----------
 5 files changed, 72 insertions(+), 69 deletions(-)

-- 
2.47.3

