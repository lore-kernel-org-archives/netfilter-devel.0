Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797731463;
	b=4U7bD9aoIGglf13/8Hiu7ZZe1EeskL4zCXhSi2HQV2YO0t5q+w4L2J3mGlwFOH9A6HEa
	 fwj/7VEjVPFuBEJU/CtCDseHQ79HtQ/Pcg3qJpqd+phiDAWQKARjjsMrGD8nnqOUksDG4
	 JxKINomlM228jhHyJzqL+86kxYq70yUNrDkpuS+rl2qgIZnkypLr9KXc2S5rdy8nb8azT
	 roLMoc+jktV4djck3iBLB4NE//fGBRplUfL3ILVf1Su2GN78j4yitqNkmjagxf8fDYcHs
	 XCq2KgKRjXw2fWbhG4sNH2M+hdgTMfVuB4DAXdYnSJ0LcVnnsg9PJCpvnEoZ2Ptes2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797731463;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2suI/jk7syHW5u6/QaWF1sn4GEfWoiNZA33m2ch9fls=;
	b=APFYBQ9wEzMtxRP8CCllu+7/n53t77hTeaE9Ew9kEk92KDTjQ0J2Ciq0S2Kf+V82Q18F
	 XQND9Dq3woG64xylK9GLUS/nBNaLVNswflITZb843wlIsiPJ29f6Z018q63TZzMlG6WRd
	 DuyANdqbhm7LiTMDliX35ZIjLkzw1FGcEIvHgz6vN/nh2jA0ZN9W4H/dtsg6KXcXfx8Xg
	 Aikm4P3fbjCqcejD/n+iWGt1X63eITIMHzU5nIP0QSXP1kRbtvS/gupQ3dej48Epw6Wml
	 VFG8oCRMItNjpWanCkAxlXQcA5jkjA7FyKHDzO7mGLWntRdADnaACeI0Jr0cRa66cCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJqLtseI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C60D4606A32F;
	Sun, 20 Dec 2026 01:51:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJqLtseI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA5451F000D9;
	Sun, 20 Dec 2026 01:51:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797731463;
	bh=2suI/jk7syHW5u6/QaWF1sn4GEfWoiNZA33m2ch9fls=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IJqLtseILuL6SHhIm280Q8YkKy2D0xzywyb7r+dtaPR1ks1cWAEn7EhP69LyK0ChE
	 378hacMeVHHQnK4oDbU0WOBwEKEuOD4CtflWHhzy7yHk+otsXEHMspzE7FHQdzUFZ3
	 MeqUfTuvrS66XrM692epMZv/s/I8ZrQVtf7ZgssM0o1QjMDXcKVcgGxnOf7lIPfUIC
	 O2wRVKMGV/OFr//WHvqICEyRHjWfdwWaJQn1Z7as1cidr394m+6YnJaUqVAhZLqHAJ
	 PSPCjrYm74MfvmMH6N7ER0U7PHze1bJciv+ESHjBj17W3nFrTCeKjcawyLjGx3Jc3F
	 A+s9hv5zOzPXQ==
Subject: Re: [PATCH net-next 01/14] netfilter: conntrack: prevent
 nf_conntrack_buckets race condition
From: netdev-bot+sashiko@kernel.org
To: pablo@netfilter.org
Cc: netfilter-devel@vger.kernel.org, davem@davemloft.net,
 netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, horms@kernel.org, fw@strlen.de, ja@ssi.bg
Date: Sun, 20 Dec 2026 01:51:02 +0000
Message-ID: <179773146239.3147.14565795624238874415@kernel.org>
In-Reply-To: <20261219010440.3670534-2-pablo@netfilter.org>
References: <20261219010440.3670534-2-pablo@netfilter.org>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message ("netfilter: conntrack: prevent
  nf_conntrack_buckets race condition") is accurate but leaves out two…

--

netfilter: conntrack: prevent nf_conntrack_buckets race condition

This commit removes the global nf_conntrack_htable_size_user scratch
variable that the nf_conntrack_buckets sysctl handler used. In its place
the handler uses a stack copy of the ctl_table that points at a local
variable. Serialization of concurrent resizes is left to
nf_conntrack_hash_resize().

> While this sysctl is only writable from the initial network namespace,
> the race can trigger if a monitoring daemon reads the sysctl while an
> administrator or orchestrator is writing to it.

[Severity: Low]
The code change looks correct. Could the commit message say more
precisely who can trigger the race and what happens when it fires?

Before this patch, every access went through nf_conntrack_hash_sysctl().
It stored to the global before calling proc_dointvec(), even when write
was 0:

    /* module_param hashsize could have changed value */
    nf_conntrack_htable_size_user = nf_conntrack_htable_size;

    ret = proc_dointvec(table, write, buffer, lenp, ppos);

nf_conntrack_standalone_init_sysctl() kmemdup()s nf_ct_sysctl_table for
each netns. For non-init namespaces it only changes the mode:

    if (!net_eq(&init_net, net)) {
        ...
        table[NF_SYSCTL_CT_BUCKETS].mode = 0444;
    }

The .data pointer was never repointed, so every netns shared the same
global. Any user who can read /proc/sys/net/netfilter/nf_conntrack_buckets
could overwrite a root writer's parsed value, not just a monitoring
daemon. That covers init_net (0644) and every other netns (0444).

When that happens, nf_conntrack_hash_resize() gets the current table
size. nf_ct_alloc_hashtable() leaves that size unchanged, so this branch
is taken:

    if (old_size == hashsize) {
        mutex_unlock(&nf_conntrack_mutex);
        kvfree(hash);
        return 0;
    }

The requested resize is then dropped without notice, and write() still
returns success. Two concurrent writers could also end up resizing to
each other's value.

Could the message state that unprivileged readers in any network
namespace could trigger this? It would also help to say that the result
is a lost resize that still reports success. Both facts would help stable
and security backporters.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219010440.3670534-2-pablo%40netfilter.org
