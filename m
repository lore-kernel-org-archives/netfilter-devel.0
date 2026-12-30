Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644042;
	b=N1QsIKzAT302j8LcH4/57fO42/rj/ai7YHKdJJ20VLBePZn0aCUhg5/z8a0NB3BYceC6
	 GkDaQdVn3nyZUZIGtXLk9xy3v8LjYTjVQlxkuHiw0gL2jL+yPfN0WbBk0sS6WlDQ4tiiJ
	 MR5EmMT3lfloPX8CrzZ4kIL11o+rjCYIqKOkDpMhDEFO51D2G9dKawedJj701gSa02CtC
	 5GV9cZdkwFVrL28R5OQ8GojrhJmJC6f4wJwzobTkNfGAyZQcl2oWfWOIX2/CjmQkc2cNF
	 tsVL5JV1Gcah0RyYRpsmQTWNZyRzd278o8zPCg9C69BXQjsoJeuhnvWEuxESy1CoOpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644042;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yrjrQIJZZgKyiDygFBzzVrIHTI8feogK+osLct+fYRU=;
	b=tjnQ1HgSfxel7aSsSvSHs4KYfMWvcuZhWx5ls6aiRT2Xfulws3ZmW1DYYZP5/rfAgHGs
	 4zbkuVKLA+MVjmB+aeHvNwUsoxf0lLmcZinWIwrsh13D2IrcY0Q+21Du7nXcPz+SCWqMd
	 WnBnWKNiHtRJlQ3Y4/mtJ66FzySu7XBWzD/+ZCBTYZEMUQoLYfGnUMxS1Yu/hLuNc5AO1
	 xdFpR7YwwjEC0+sH7kqnMO1LMpWfgQudVOp/ZJl0OyV1iBfhnGKtY1BwMm8rf+3gmU77M
	 J6Gs5lZlatiMAqfbKYRZT6hqhc4YAW5wEgLgPKO6k6NddJSjIYGjKVC8MvrfwvGW/QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fOmM0vFD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F42606A31F;
	Wed, 30 Dec 2026 15:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fOmM0vFD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44D1B1F000D9;
	Wed, 30 Dec 2026 15:20:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798644041;
	bh=yrjrQIJZZgKyiDygFBzzVrIHTI8feogK+osLct+fYRU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=fOmM0vFDu2gQMknXvdJo4dC5JrtBw2WH7i+of9k6nbODRv7m8VY3qgr3FdXvsuh/y
	 7xsmQXyZNwjOpQtk2ro7h5+qx7HAnecM6oARR9sY4QeH6J7dhFPuhPRT9I//qIEs+4
	 HIzC6s4/7XziWcJDiZL6MpOgshviG9U+b9wHiIQVCwfzZmY/KGU5RYfvtXbi7sz3Oc
	 d1W7VSYT3cb3MVPyrq994ryZtD9RbPu9/2wUg6ZS5XXpb/umu647fwbcn7/un6boLP
	 nzo08RFRG0I95DOWRqRKWfG+F4hEUD5jKigpi0huXSwZtwKRaZfm0LzLyD7gSNPncF
	 LzQJ9ZmX8pDGw==
Date: Wed, 30 Dec 2026 07:20:40 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Yuxiang Yang <yangyx22@mails.tsinghua.edu.cn>
Cc: netfilter-devel@vger.kernel.org, Pablo Neira Ayuso
 <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>, Phil Sutter
 <phil@nwl.cc>, Shuah Khan <shuah@kernel.org>, coreteam@netfilter.org,
 netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH nf-next v2 0/3] netfilter: conntrack: tcp: tighten
 pre-established RST validation
Message-ID: <20261230072040.22445e26@kernel.org>
In-Reply-To: <20261230084052.815736-1-yangyx22@mails.tsinghua.edu.cn>
References: <20261230084052.815736-1-yangyx22@mails.tsinghua.edu.cn>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 30 Dec 2026 16:40:49 +0800 Yuxiang Yang wrote:
> Subject: [PATCH nf-next v2 0/3] netfilter: conntrack: tcp: tighten pre-established RST validation

Please don't CC netdev on nf-next and nf patches for no apparent
reason. 
