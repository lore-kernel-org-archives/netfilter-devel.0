Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337836;
	b=KDC3Q+j3mfy1F9JLkpcpJ/PhaNtEIcVkeDJExiaSzhaNRbk61E4AdZUIc3fVsWrlHlPZ
	 obENJ2AIYbUtJ6cjzBQmL82q4zJVXhZtZIUpIuamJ2uhfFaTUl/he/NEXGWElQZXBvn6W
	 i6ksa9YTt0m1MkotSZdc9fQf+/2xhgmt0IN4GOqb9UNChsWVxMxY+1pxt6fOwEyEVGMS7
	 usHPsPDQ/OEoxy495/LHDaAFM8KJOCg2Qm3EXyVEgNj7hA/tHEHPr2457ACiUffHjl8lY
	 crt7NjerUcnALH//pNC+MQagvcQnfIhcReAClUkDDKwRVURvTk6VYH1lf4vFA/mU1AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337836;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=+W6FYZeAUOb82bvo17TWA1gvNvNhO7+SErs3KrUW/1k=;
	b=VLSsXodGb1699FuYtnpveh+wo/XIfthgPpoMRr3FzJu/x/hGt3HUoAK55YjlWA/S16wD
	 fY+L7TkRIwCgODU8dEPQETHSRXC0MFWcOiRe5SNIYzww9ecjftnkkoa34S9CDyHS9kw3C
	 /84QPNGEV+cimO64g12jujNsJIzMVjAOkRLnmnOF/0uOpiG6fU7UH/XBc+4cHi0rOAYAP
	 r4AB07HQ2zXx5bppMm1lLDimklNs9n/uvDxRbveA4UamR1rVuH4y53XByE1jrxB/VSOkB
	 dt/Z6otb+5nYt6XCFDwKPZH/WQrVxSXGVXpIAYQ/DXWW/9A5Ggs/JrZVOJQVPdl6KsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=On2wtbyz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B3CC606A31D;
	Tue, 15 Dec 2026 12:30:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=On2wtbyz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A0B21F01567;
	Tue, 15 Dec 2026 12:30:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797337835;
	bh=+W6FYZeAUOb82bvo17TWA1gvNvNhO7+SErs3KrUW/1k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=On2wtbyzAfRmORR5S5IZwgjGWv3dQ4YV1f6wTFvAsExE8xmMkfRbc2n84YAwpAZ58
	 aFa1r3vXld/0k0EMlNzFbQXaGfUocsMM+3zcvqV4XsiaZHFBCpb5YlXMjPA33UtOpl
	 eCizfYGddw+GXGZhg/02tt+xnugzrBvjv/mLxzsUkM2oTL2h+xUjTZ+LvXn/Qn+Xe3
	 G4n0IurbDsZyr7e2m9MqQZ0Xe+XI1r5770gSzZ4HUBcYYF5VFw1tLsMPr/CQ+RaFko
	 w40VS2VHVg/nOYeGmRfcemSYXPBkHHfXZjDa2hOQfoZc6DAFUPkO732gPbOetXTKz7
	 j757iZQrST1LA==
From: Christian Brauner <brauner@kernel.org>
To: Usama Arif <usama.arif@linux.dev>
Cc: Christian Brauner <brauner@kernel.org>,
	Al Viro <viro@zeniv.linux.org.uk>,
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
Subject: Re: [PATCH 0/3] seq_file: start with a 4K buffer regardless of PAGE_SIZE
Date: Tue, 15 Dec 2026 13:30:21 +0100
Message-ID: <20261215-auspacken-wenden-teppich-bc6ae50a2770@brauner>
X-Mailer: git-send-email 2.53.0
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1039; i=brauner@kernel.org; h=from:subject:message-id; bh=KSWrTGBOuxOJdjCBaqlqjytei65V0rj9rDBlElPEipQ=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrITLeEu/FpULbD1BaO724m/QCBFmggp8TgdTxQ nD8cQC4a1eJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayEy3gAKCRCOsFbVPuyx LZxNEACZMNVtbgYZkOzaev/X8uSPw5yUdtkNsjrgCdZXv7sK8T5YzdGA8fjGGx1sa237Zz+fdta kadnx5wLjrCmQbExR6uFxpEMU+gr5ewYiQMru4TCwqTsaD/HwS3AgHl6Xspd08CngtquyN8s+2e zb3Tzw1Qt0ibBIk4mI0guvU9Qh+YCJotBZSPu9/h0SA2dxitCCHj7qAm1DklIbLG0PaMnUtEVfb 3SBdm/2ptxeUpFORI2KBry668HVXIuAfVRW3YIcEJKMuPtq2rY6vmjQ2XdpUh9zfkcy6nNjetuH r+8YYqJPSD+oaNy3g/7y6jsxavKDn5/elcdNVt4DZpWmLxaKrupstb+A/AjXaDc2GXevJzGTIXb wpCJFyJ7VXR6zmSznJhaD+yDWDeeM1NXDga+kkBxHZGZd6lU2Nyk2k0ZEaDFLtwuqKvLUKdl3jo ooWSbe0gAOKDQuub6rg+FpDd5b/z1Z536BtwDhRgivd5n/knfgB494kA6zQhhBsSNE9Sg7IJ0OJ +4/qh/Ny3vmQ6P9nwhgCPvVEQDgst32hLYfBSR9ARdDQWUL0p8sBx75YcbzXuWDMQg5r+duPPF6 /oSfIQONydmG07DF4e/oiX6yCYDupiTkdZFW8ZZdWn9OH0djC2ZbYCEGu67UcBtioIAckLnXmP1 QJOBSHY/ZQ
 h/jhQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Tue, Dec 08, 2026 at 02:23:31PM -0800, Usama Arif wrote:
> Patch 1 fixes xt_hashlimit, whose ->show() fails reads with EPERM
> instead of letting the buffer grow once a hash bucket prints more than
> the first buffer.  That already happens at 4K with 4K pages, and would
> happen at 4K everywhere after patch 3.  It can go through the netfilter
> tree, as long as it lands before patch 3.

I think 1/3 could go through netfilter right away? That seems like a bug that
should be fixed.

> Patch 2 lets the opener choose the first buffer size and has sysfs ask
> for PAGE_SIZE, which sysfs_kf_seq_show() needs.  Patch 3 makes 4K the
> default first buffer for the rest, as kernels with 4K pages already do;
> larger records grow the buffer by doubling, as they do there.  Patches 2
> and 3 are for the VFS tree; patch 2 also covers the SYSFS_NO_SPLICE ops
> from vfs-7.5.kernfs.

It's pretty late in the cycle so I'm going to put this onto vfs-7.6.seqfile.
You don't need to resend unless there's any big disagreement.
