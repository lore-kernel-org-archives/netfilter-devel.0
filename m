Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891812;
	b=1k6LYR4Yh84A+U5HgmaVYFmXSV7F+a2sa/MFWaypDXlAji3zdmGEQ9wUJ9QCpDEEfv7B
	 +YJlZK2EWVq4nO8i1DeQus6HMKQykF81R5xAfieiMhXJoOL/nWihD4U3oVDkqE0dLZzXs
	 Iw80VYICpp28xegQFWjQWF2ITR33iAzqNs8h0VryLM2WDoHiUfzfXFV4pwt37qzdO0zNY
	 NUGhiQttRx2Q7IeDTqvwAXRgkF9LUzajFuR27qZQnDPjvhz8lhH0ATJwh7+A3DG/sS5Oi
	 AzJkwnN+BEpnrtEzogxaQrjjhHQ6siVMoN+Hz1c36SZWAKa3CeBTVFK9NeHI0WuQvNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891812;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=WwU0KrIj2gyjnlM9Q9x2wgqEMImlTJc7aA4hV/iPJl8=;
	b=NS3P6+5ztXXAPp6Rkmw90VntUq1/u8Tn5n/R3kErJC+NeP0yPT+3MzjoqkR9BITZOa+L
	 UZ1Xse+40OA8jpjd11LgoJFvyNXaebST+VthmCjD6x07eow96oGTxNT0+0AWReKiqz1LL
	 UdNJLZ7srTCP0EtsqBZ4ZTa8ARpIybIYoKz9n9rH/txl2qPnlo21sGq0JpErJJpTrwb2I
	 GjQWqePBN2Nc0KCw2sLaWhiQPsyJfEV7i975vABnoA2rqSiHNvjDY6oNUwNMhjzilbNKq
	 AxGFeO3VG0NHexChx7Cm7UR7wfY9VvGIMffdZ+O2S9L8xaWn3rlOcKuqA9J6NG3sNcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T7LkVuaD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B413606A684;
	Thu, 10 Dec 2026 08:36:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T7LkVuaD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F26B61F00AC6;
	Thu, 10 Dec 2026 08:36:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796891812;
	bh=WwU0KrIj2gyjnlM9Q9x2wgqEMImlTJc7aA4hV/iPJl8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=T7LkVuaDjDQlV6K1ekYhmTNlpOo329Q61BOsZDMG+hI5xtsaGngW2lRZru+q/nJL+
	 R2yG/Tj/8+iCkTQYsykQ2B/2yb3ocIkqiKPkfJmQwraNMIhdFyymE2PP39YnUSmyxv
	 bAI4+crv6cQICDWQDHyWAkX6tNld6lnZLZllKXyaVmfdina/EYcMLFUKTCjnzE18xG
	 zynx8wYVT00yfpxs7l5jBXBGiZhriHN3NGPHu9+USfBUcNCXnzZo7URFPqI9bFRqa7
	 OO+5HcS7pB3Aa+ARpEu1B3V7bjfD0TgAkCmpzdEpHnzyaeODglcKPWGV/6b3fcSDTv
	 eKBwvhSzV7R1Q==
Subject: Re: [PATCH net 2/2] selftests: netfilter: cover IPv6 FIB throw routes
From: netdev-bot+sashiko@kernel.org
To: mathewkastrama@gmail.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, pablo@netfilter.org, fw@strlen.de,
 phil@nwl.cc, shuah@kernel.org, netfilter-devel@vger.kernel.org,
 coreteam@netfilter.org, linux-kselftest@vger.kernel.org, bpf@vger.kernel.org,
 leonard@lausen.nl
Date: Thu, 10 Dec 2026 08:36:50 +0000
Message-ID: <179689181053.3148.3383250916414761977@kernel.org>
In-Reply-To: <20261207203438.433842-3-mathewkastrama@gmail.com>
References: <20261207203438.433842-3-mathewkastrama@gmail.com>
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

- [Low] The new check "continue after throw route" in
  tools/testing/selftests/net/netfilter/nft_fib.sh (lines 929-932)…

--

selftests: netfilter: cover IPv6 FIB throw routes

This commit adds a throw route for dead:1::/64 in table 128 to the IPv6
policy rule checks in nft_fib.sh. It expects the fib expression to skip
the throw route and resolve the source through table 129 (via veth0).

> diff --git a/tools/testing/selftests/net/netfilter/nft_fib.sh b/tools/testing/selftests/net/netfilter/nft_fib.sh
> index 25e13197f0578..a29596652da65 100755
> --- a/tools/testing/selftests/net/netfilter/nft_fib.sh
> +++ b/tools/testing/selftests/net/netfilter/nft_fib.sh
> @@ -926,6 +926,11 @@ if ip -net "$nsrouter" -6 rule add pref 100 to dead:1::99 table 128 \
>  		ip -net "$nsrouter" -6 route del table 128 default
>  	fi
>  
> +	ip -net "$nsrouter" -6 route add throw dead:1::/64 \
> +		table 128 || exit 1
> +	test_fib_suppress "continue after throw route" veth0 || ret=1

[Severity: Low]
Can this check tell whether the source was resolved through table 129?
The commit message says:

  "The rule lookup must skip it and resolve the source through table
  129, like "ip -6 route get" does."

Table 129 is set up earlier with a veth0 route:

	ip -net "$nsrouter" -6 route add table 129 dead:1::/64 \
		dev veth0 || exit 1

The IPv6 main table on nsrouter also has a connected route for
dead:1::/64 on veth0. It comes from the initial address setup:

	ip -net "$nsrouter" addr add dead:1::1/64 dev veth0 nodad

That address is never removed; only dead:2::1 is removed from veth0.
Also, only the IPv4 main rule is deleted earlier ("-4 rule delete table
main"), so the IPv6 main rule at pref 32766 is still in place during
this check.

Since table 129 and main both resolve dead:1::99 to veth0, the check
would also pass for a lookup that skips rule pref 101 after the throw
route, or falls straight through to main. The only failure it can catch
is the lookup stopping at the throw route.

fib6_rule_action_alt() in net/ipv6/fib6_rules.c does return -EAGAIN for
RTN_THROW, so the current kernel continues to pref 101. The test just
can't prove that.

Would pointing the table 129 route at a different device than main
uses, or removing the IPv6 main rule for this check, let the test
confirm the table 129 resolution the commit message describes?

> +	ip -net "$nsrouter" -6 route del throw dead:1::/64 table 128
> +
>  	ip -net "$nsrouter" -6 rule del pref 100
>  	ip -net "$nsrouter" -6 rule del pref 101
>  	ip -net "$nsrouter" -6 route flush table 129

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207203438.433842-1-mathewkastrama%40gmail.com
