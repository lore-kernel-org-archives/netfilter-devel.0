Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360572;
	b=mWbecImZc9FmOmc/n//R+GdBaNA3tTl+vABeosxp14IYQ+1RyrZAVYkKcBwbXBD+d9sN
	 BENVPwZQuDr9fgYHJgV6Qbp/fFTM0ADZAjJ4P53Sv5l2T2dA5nmK5/LDjGUN+2H9Ux+tS
	 TvQsfgdwWAx0TdZ8u/W759P1PktuYuS7AKeqG/3G9YHpYuzkijJ3pJKJrJETRdVJEl9XM
	 vExGFL7YFxiBL1Vk/1CSYHTwAnKWobbd52btBwzUDzdoGGF3uZ7REx9CQFDuISxk8A5I5
	 eEHIpwMLg2vNP4HzuW6FvKIm+mkY9E6PxhHNhyQ4JBJCZoG9EFxrhAkgeYUK+OzlFhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360572;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KNYtuobKdzz/xFYG/tvHY8UtHcC/zHXWNUbIUJ7pmuc=;
	b=R35TmpCrptC0HGby/3Nhh3yk8s4kJYiDVOAaLIA4ldYx0NWuE++UiBgoPNqqh1PU5+XK
	 wPUzckXmQTW2lmKmESI7Qgju60TCczATqD1qB1pTur/WPaaWCYHntq7vFsLez+X0p5rZX
	 9YB2QzVnpgHcJDWNprp8O4Q6H+2Rb7bpxwrMQlqbV/6ZO2igay7ivb9NqMkGb6sgNfILH
	 /e+1OdFE7iM/HJhQwuFumY6Jz07x+Ba3k8EF/Fdn1KxcG2ShILiOYR3xWNS5TsxCYYvO6
	 d1EMeT24y+6W6zAeArjahZne2si/WyxZ3AEDpsLvjUI8XeU6fxyaNHIxt/FlTYfcZmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="BqT/V025";
	arc=none smtp.remote-ip=95.215.58.5
Received: from mta1.migadu.com (out-5.mta1.migadu.com [95.215.58.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7298606A32E
	for <netfilter-devel@vger.kernel.org>; Tue, 15 Dec 2026 18:49:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7298606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BqT/V025
X-Envelope-To: netfilter-devel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=tkPZM8jYzpETnWE+9DgaRbSF9ttsduHbTh2VB/yN0BQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797360569; v=1; x=1797965369;
 b=BqT/V025CHrEATFaoG5ypjH237dsQlg7lCow/sTvM/tpJpzChr9ragaHfHckoxAyLd3kbmbw
 rJrLtUuNyaRj7bW7v3WY9g37dCtaSkv+72RlYhBNCwjA8L//KgcLCeWDD8XiH00nqbHbTlg7LoS
 tRl/emYBzaIKUBKtmm5l/src=
X-Envelope-To: netfilter-devel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 62ff0bc1d206a7b8;
	Tue, 15 Dec 2026 18:49:26 +0000
X-Mizu-Trace-ID: 62ff0bc1d206a7b8
X-Migadu-Flow: FLOW_OUT
Message-ID: <9527b084-2764-42aa-b4be-f56e62e0daef@linux.dev>
Date: Tue, 15 Dec 2026 10:49:08 -0800
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v5 01/16] ipv4: introduce CONFIG_IPV4 to decouple
 the IPv4 stack
To: Fernando Fernandez Mancera <fmancera@suse.de>, netdev@vger.kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, edumazet@kernel.org,
 pabeni@redhat.com, horms@kernel.org, Chuck Lever <cel@kernel.org>,
 Allison Henderson <achender@kernel.org>, Andy Moreton
 <andy.moreton@amd.com>, "Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
 Nagamani PV <nagamani@linux.ibm.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 Leon Romanovsky <leon@kernel.org>, Zhu Yanjun <zyjzyj2000@gmail.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, Tony Nguyen
 <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Elad Nachman <eladv6@gmail.com>,
 Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>,
 Mark Bloch <mbloch@nvidia.com>, Ido Schimmel <idosch@nvidia.com>,
 Petr Machata <petrm@nvidia.com>,
 Steen Hegelund <Steen.Hegelund@microchip.com>,
 Daniel Machon <daniel.machon@microchip.com>, UNGLinuxDriver@microchip.com,
 Jiri Pirko <jiri@resnulli.us>, Alex Austin <alex.austin@amd.com>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Arend van Spriel <arend.vanspriel@broadcom.com>,
 Miri Korenblit <miriam.rachel.korenblit@intel.com>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Alexandra Winter
 <wintera@linux.ibm.com>, Aswin Karuvally <aswin@linux.ibm.com>,
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>, Varun Prakash <varun@chelsio.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>,
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
 David Howells <dhowells@redhat.com>, Marc Dionne <marc.dionne@auristor.com>,
 Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>,
 Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>,
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>,
 Tom Talpey <tom@talpey.com>, Willem de Bruijn <willemb@google.com>,
 Marek Lindner <marek.lindner@mailbox.org>,
 Simon Wunderlich <sw@simonwunderlich.de>,
 Antonio Quartulli <antonio@mandelbit.com>,
 Sven Eckelmann <sven@narfation.org>,
 Nikolay Aleksandrov <razor@blackwall.org>,
 Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>,
 Phil Sutter <phil@nwl.cc>, Mat Martineau <martineau@kernel.org>,
 Amery Hung <ameryhung@gmail.com>, Alyssa Ross <hi@alyssa.is>,
 linux-rdma@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
 linux-arm-kernel@lists.infradead.org, linux-net-drivers@amd.com,
 linux-stm32@st-md-mailman.stormreply.com, linux-wireless@vger.kernel.org,
 brcm80211@lists.linux.dev, brcm80211-dev-list.pdl@broadcom.com,
 linux-nvme@lists.infradead.org, linux-s390@vger.kernel.org,
 linux-scsi@vger.kernel.org, target-devel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-afs@lists.infradead.org,
 linux-nfs@vger.kernel.org, b.a.t.m.a.n@lists.open-mesh.org,
 bridge@lists.linux.dev, netfilter-devel@vger.kernel.org,
 coreteam@netfilter.org, mptcp@lists.linux.dev, lvs-devel@vger.kernel.org,
 rds-devel@oss.oracle.com, linux-sctp@vger.kernel.org,
 tipc-discussion@lists.sourceforge.net, ipsec@lists.linux.dev,
 linux-security-module@vger.kernel.org
References: <20261213142444.4623-1-fmancera@suse.de>
 <20261213142444.4623-2-fmancera@suse.de>
From: Zhu Yanjun <yanjun.zhu@linux.dev>
In-Reply-To: <20261213142444.4623-2-fmancera@suse.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

在 2026/12/13 6:24, Fernando Fernandez Mancera 写道:
> Historically, the IPv4 protocol has been linked to the core INET
> subsystem. Because shared infrastructure like the TCP/UDP engine,
> routing or INET hashtables live inside net/ipv4/, it has been impossible
> to compile a kernel with only IPv6 support.
> 
> This patch introduces the CONFIG_IPV4 Kconfig symbol, which is set to
> 'def_bool y' for now. This does not allow to completely disable the
> IPv4 stack yet but it lays the necessary build-system work for that
> goal.
> 
> In addition, multiple subsystems Kconfig symbols across networking
> features like tunnels, drivers and filesystems have been adjusted to
> depend on IPv4. Keep on mind that follow-up work is required to convert
> the Kconfig symbol to bool and remove the dependency on IPv4 where it
> makes sense.
> 
> Acked-by: Chuck Lever <cel@kernel.org>
> Acked-by: Allison Henderson <achender@kernel.org> # rds
> Acked-by: Andy Moreton <andy.moreton@amd.com> # sfc
> Acked-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>  # mptcp
> Reviewed-by: Nagamani PV <nagamani@linux.ibm.com> # s390
> Signed-off-by: Fernando Fernandez Mancera <fmancera@suse.de>
> ---
>   drivers/infiniband/Kconfig                    |  2 +-
>   drivers/infiniband/sw/rxe/Kconfig             |  2 +-
>   drivers/net/Kconfig                           | 23 ++++++++++---------
>   drivers/net/ethernet/chelsio/Kconfig          |  2 +-
>   drivers/net/ethernet/intel/Kconfig            |  2 ++
>   drivers/net/ethernet/marvell/prestera/Kconfig |  1 +
>   .../net/ethernet/mellanox/mlx5/core/Kconfig   |  2 +-
>   drivers/net/ethernet/mellanox/mlxsw/Kconfig   |  1 +
>   drivers/net/ethernet/microchip/sparx5/Kconfig |  1 +
>   drivers/net/ethernet/qlogic/Kconfig           |  2 ++
>   drivers/net/ethernet/rocker/Kconfig           |  1 +
>   drivers/net/ethernet/sfc/Kconfig              |  1 +
>   drivers/net/ethernet/stmicro/stmmac/Kconfig   |  1 +
>   drivers/net/ethernet/sun/Kconfig              |  2 +-
>   drivers/net/ethernet/via/Kconfig              |  1 +
>   drivers/net/ppp/Kconfig                       |  1 +
>   .../broadcom/brcm80211/brcmfmac/Kconfig       |  1 +
>   drivers/net/wireless/intel/iwlwifi/Kconfig    |  1 +
>   drivers/nvme/host/Kconfig                     |  2 +-
>   drivers/nvme/target/Kconfig                   |  2 +-
>   drivers/s390/net/Kconfig                      |  1 +
>   drivers/scsi/cxgbi/cxgb3i/Kconfig             |  2 +-
>   drivers/scsi/cxgbi/cxgb4i/Kconfig             |  2 +-
>   drivers/target/iscsi/Kconfig                  |  2 +-
>   drivers/target/iscsi/cxgbit/Kconfig           |  2 +-
>   fs/Kconfig                                    |  1 +
>   fs/afs/Kconfig                                |  2 +-
>   fs/nfs/Kconfig                                |  2 +-
>   fs/nfsd/Kconfig                               |  2 +-
>   net/Kconfig                                   | 12 ++++++----
>   net/batman-adv/Kconfig                        |  6 ++---
>   net/bridge/Kconfig                            |  2 +-
>   net/bridge/netfilter/Kconfig                  |  3 ++-
>   net/ipv4/Kconfig                              | 21 ++++++++++++++---
>   net/ipv4/Makefile                             | 21 ++++++++---------
>   net/ipv4/netfilter/Kconfig                    |  2 +-
>   net/ipv6/Kconfig                              | 17 ++++++++++----
>   net/ipv6/netfilter/Kconfig                    |  2 +-
>   net/l2tp/Kconfig                              |  2 +-
>   net/mptcp/Kconfig                             |  2 +-
>   net/netfilter/Kconfig                         |  2 +-
>   net/netfilter/ipset/Kconfig                   |  2 +-
>   net/netfilter/ipvs/Kconfig                    |  2 +-
>   net/rds/Kconfig                               |  1 +
>   net/rxrpc/Kconfig                             |  2 +-
>   net/sched/Kconfig                             |  2 +-
>   net/sctp/Kconfig                              |  2 +-
>   net/smc/Kconfig                               |  2 +-
>   net/sunrpc/Kconfig                            |  2 +-
>   net/tipc/Kconfig                              |  1 +
>   net/xfrm/Kconfig                              | 10 ++++++--
>   security/smack/Kconfig                        |  1 +
>   52 files changed, 120 insertions(+), 66 deletions(-)
> 
> diff --git a/drivers/infiniband/Kconfig b/drivers/infiniband/Kconfig
> index 086195758a8a..e9302002b6ea 100644
> --- a/drivers/infiniband/Kconfig
> +++ b/drivers/infiniband/Kconfig
> @@ -3,7 +3,7 @@ menuconfig INFINIBAND
>   	tristate "InfiniBand support"
>   	depends on HAS_IOMEM && HAS_DMA
>   	depends on NET
> -	depends on INET
> +	depends on INET && IPV4
>   	depends on !ALPHA
>   	select DMA_SHARED_BUFFER
>   	select IRQ_POLL
> diff --git a/drivers/infiniband/sw/rxe/Kconfig b/drivers/infiniband/sw/rxe/Kconfig
> index 1ed5b63f8afc..e4272f863944 100644
> --- a/drivers/infiniband/sw/rxe/Kconfig
> +++ b/drivers/infiniband/sw/rxe/Kconfig
> @@ -1,7 +1,7 @@
>   # SPDX-License-Identifier: GPL-2.0-only
>   config RDMA_RXE
>   	tristate "Software RDMA over Ethernet (RoCE) driver"
> -	depends on INET && PCI && INFINIBAND && 64BIT
> +	depends on INET && IPV4 && PCI && INFINIBAND && 64BIT
>   	depends on INFINIBAND_VIRT_DMA
>   	select NET_UDP_TUNNEL
>   	select CRC32
For RDMA_RXE

Reviewed-by: Zhu Yanjun <yanjun.zhu@linux.dev>

ZhuYanjun
> diff --git a/drivers/net/Kconfig b/drivers/net/Kconfig
> index cb4d4bb87afc..cfee984cbc64 100644
> --- a/drivers/net/Kconfig
> +++ b/drivers/net/Kconfig
> @@ -40,7 +40,7 @@ if NET_CORE
>   
>   config BONDING
>   	tristate "Bonding driver support"
> -	depends on INET
> +	depends on INET && IPV4
>   	depends on TLS || TLS_DEVICE=n
>   	help
>   	  Say 'Y' or 'M' if you wish to be able to 'bond' multiple Ethernet
> @@ -73,7 +73,7 @@ config DUMMY
>   
