Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359406;
	b=Lahoy+azLSiI6qmWRBTlZfxGL+RU6zDO08Tjh7vbdpNoFMtXt9qkXiyih4Yzxxd75eTx
	 8bGeTt5avCB26FY8S3yi1pPVDMsmefKqLWvq4UIssSq99MeHwYTCGoo2L1hrNl0v/hKmf
	 5gQaJtM0FF4ajY796yWbxg06e4MHSr2dShZheydETVwGLcQ8bFNKwuLzth5nAcdr7Kck9
	 5XJjg716apHl+/+Zroexx2xcuPsge3uyBLFZlsHoAp0EMh1sqMzEWOYsxugu9I08rIbfo
	 EV4A00u6VP4Cn2rqjNNUL0EEff2h9pFDoCFNc3V+eYfHgut8zhGyT0lj55o45tEdN4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359406;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=/2q/wtF+tnRwvwRjzO77DuN6Pa9dTv9mNWZ247HXLNY=;
	b=uqfFjHaT0QVn5GlZH25TKrDsRFqnBCiGDlfFyLpqIRXykp0Nkn5RJgqLs6qTfO/BIQg/
	 Yohye22b13bP5opPkGpnvLBMedKm128CneKZfGGnLbKYmaQqiwR1QVOZXLOfUC59aUQBC
	 BNR4LHdJM8NtbWRHFdfMqAnNSjOi25UrQl+WJYYj/bF+r+DJmU0TisAriBNZaEo6qsQZi
	 evYh8lSJiMqhMpJuKICLJqE0iIIeVD2py9GTzS5il0UsnCv/29SBSV+DNxYqQMx1i32Nx
	 PogNQJyczDNULvIBKiRabZAN8V0NyJbY6HCkMnlYhtVrTQDNb0SHtG5XUToFQvdu/5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=Y0WPGKS8;
	arc=none smtp.remote-ip=220.197.31.9
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 497AC606A338;
	Tue, 15 Dec 2026 18:30:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 497AC606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=Y0WPGKS8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=/2
	q/wtF+tnRwvwRjzO77DuN6Pa9dTv9mNWZ247HXLNY=; b=Y0WPGKS8nxnufKHLcL
	0Ab5GdZF9M6oVjm47Kq7MJHM5ZJ4vPSlOW2vPuhuys2pElAy9zbsrH+VobR7k+NS
	VGVukQ5mppuK5cZbwulbEu6cnoNrRQUnMRFMfx1bipMffJilHOKNlGAHj62aJRFf
	kHG3N8DVXrWiv/0aVzMqBhN6c=
Received: from pbo.. (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3Pwf5hiFr4zxjFQ--.45623S2;
	Wed, 16 Dec 2026 02:29:13 +0800 (CST)
From: Zizhen Liu <pointerliu@126.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	linux-kernel@vger.kernel.org,
	Zizhen Liu <pointerliu@126.com>
Subject: Re: [PATCH nf] netfilter: conntrack: serialize hash teardown with hash resize
Date: Wed, 16 Dec 2026 02:29:06 +0800
Message-Id: <20261215182906.2318833-1-pointerliu@126.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212114916.1436095-1-pointerliu@126.com>
References: <20261212114916.1436095-1-pointerliu@126.com>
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
X-CM-TRANSID:_____wD3Pwf5hiFr4zxjFQ--.45623S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjTRkOzVUUUUU
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBlxoDimshhvpQIQAA3D

On Sat, 12 Dec 2026 19:49:16 +0800, Zizhen Liu wrote:
> Hold nf_conntrack_mutex while freeing and clearing nf_conntrack_hash in
> nf_conntrack_cleanup_end(), and abort nf_conntrack_hash_resize() with -ENODEV
> when nf_conntrack_hash is NULL under nf_conntrack_mutex.

Please drop this patch. On re-review, this is not a valid 
threat-model bug.

Sorry for the noise,
Zizhen Liu

