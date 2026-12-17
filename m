Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530907;
	b=hzI/yHNWTt3nli6/SMWPEcUTkMFrzT3XMV9txjpI/bZBn8LVlG43hOBZBID8KhS9xUrQ
	 RKdwx8auu/e3JoRtMHO6mA+YbU9JaLLsjNsI46xtG92C5eeN0g/2c0PReJ8UhMZysZ7pv
	 yI3O0Iyf+KC4+UaKFkPBdKa2XOaP26ROZSVEUNMPg0aGuCE7fkrRf3bz+wT6onONUckS1
	 0T0WKyJEPb6iCatT+qmWmr13F+JTRosjjBEYufRZXZ1nmcGmcjsxdef14Tbr2TEOIVuf+
	 zfjRaTFUtX24j+OgfCV/pvGc36t6b5c2R4iEIEkuVEUgn3p52HLPt0YjypoRQo2b6VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530907;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yMvWUSGZfNCxKjxOsTOIdYjQZhKsCrtL10t3w9DyUw4=;
	b=UPoj0zXPo9sLvC6hm9rv3LbBtroRYSaF9yUAu7cGV+eZINc9NjOBFdVEzTfx20H8d6UW
	 QFt06G4wEpub4tYt/RQ4RugWHlqY5k/RBBJqZGZlr7rW3XZTSiarM1IW+SHsjcUhXc8Wj
	 1JMG8v7kQ/Z3bv+3SNTxCAGdgmwM5MZ4SWFcNfFY3WMt+flwK+eIc+Wa+fueh6nKzbPkd
	 etujwK8Op6vLZ7+RZaAtUos3NOcu3qHJop4y6msmvvunhYdWkWBGJwQ1hCom59Sw3wCvR
	 da7yNFAh3oUsb+F8fPXr5Kk+BmOlLvVkCaJcn1pDxw44qGjStipMqKSAMOtoVraeUkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQ5cq9vy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9912606A31D;
	Thu, 17 Dec 2026 18:08:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQ5cq9vy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 430601F000D9;
	Thu, 17 Dec 2026 18:08:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530907;
	bh=yMvWUSGZfNCxKjxOsTOIdYjQZhKsCrtL10t3w9DyUw4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MQ5cq9vyU+yopcI9Af70hUUgTdP4+FAu11crkxeMsIAUO97+3Sma/WlOmyDIQE9AX
	 058eORbRRrno/ypL24INug3IYYw/PL5UOJzeibxpyExL8+NtRZcH54iPtbpYDTPfTb
	 4C5w753Xwmw6t3mj+/s4gFGqVY4eSEc6EiVoZgMKtu3ECbEUlSDWQPFmKkqa+xsJEF
	 c6u0hXI9yGziWr4GPXNpHF2kRuYRq5jCh2gkhLg6/Fd0troFyhrvCAJrAV0ziP9kQ7
	 d53avA5ySF/nYPnsmguJC0OBC/gmPcFq5uW2EEaUCE7ipm59IJiPAwRFspu0g+1nmR
	 jKJklk/sVQzZw==
Date: Thu, 17 Dec 2026 12:08:25 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: kuba@kernel.org, netdev@vger.kernel.org, idosch@nvidia.com,
	rafal@milecki.pl, conor+dt@kernel.org,
	bcm-kernel-feedback-list@broadcom.com, davem@davemloft.net,
	pablo@netfilter.org, phil@nwl.cc, linux-doc@vger.kernel.org,
	jonas.gorski@gmail.com, linux-kernel@vger.kernel.org,
	andrew+netdev@lunn.ch, bridge@lists.linux.dev,
	skhan@linuxfoundation.org, krzk+dt@kernel.org, fw@strlen.de,
	rdunlap@infradead.org, andrew@lunn.ch, corbet@lwn.net,
	edumazet@kernel.org, coreteam@netfilter.org, olteanv@gmail.com,
	horms@kernel.org, razor@blackwall.org,
	netfilter-devel@vger.kernel.org, devicetree@vger.kernel.org,
	pabeni@redhat.com
Subject: Re: [PATCH net-next v3 1/8] dt-bindings: net: describe the Northstar
 flow accelerator
Message-ID: <179753090441.622476.8926834397978768592.robh@kernel.org>
References: <20261209203411.1103378-1-florian.fainelli@broadcom.com>
 <20261209203411.1103378-2-florian.fainelli@broadcom.com>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209203411.1103378-2-florian.fainelli@broadcom.com>


On Wed, 09 Dec 2026 12:34:04 -0800, Florian Fainelli wrote:
> Describe the BCM4708/BCM53011/BCM53012 accelerator register resource and
> the GMAC2 consumer phandle. The accelerator is inline on switch CPU port
> 8 (IMP0); GMAC0 and GMAC1 bypass it. Document the additional port 5
> (IMP1)/GMAC0 CPU connection for exceptions that cannot safely traverse
> the inline lookup. Keep existing boards unchanged unless their topology
> explicitly opts in.
> 
> The accelerator registers belong to the AXI MAC + flow accelerator block
> and sit in the 4 KiB BCMA window of the GMAC3 core, outside of the range
> described for the GMAC3 node. BCMA GMAC nodes have no compatible string,
> so select the controller schema when the FA phandle is present.
> Describe the complete node using the common Ethernet schema, one
> required register range and the optional MDIO child. Reject unknown
> properties and inherit the common Ethernet node-name constraints;
> document GMAC2 eligibility without encoding its unit address.
> 
> Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
> ---
> Changes in v3:
>   - Address Rob Herring's review by replacing the FA-only fragment with a
>     complete BCMA GMAC controller schema. Reference the common Ethernet and
>     MDIO schemas, require one register range, and reject unevaluated
>     properties.
>   - Remove the exact ethernet@26000 node-name constraint and use plain
>     descriptions. Keep the GMAC2-only physical connection documented and
>     add a complete GMAC example.
>   - Validate both examples, 176 GMAC nodes from 44 existing Northstar board
>     DTBs, standard MAC/NVMEM/PHY/MDIO properties and malformed cases,
>     including the old unknown-property acceptance reproducer.
> 
>  .../bindings/net/brcm,bcm4708-fa.yaml         | 52 ++++++++++++++++++
>  .../bindings/net/brcm,bcm5301x-gmac.yaml      | 55 +++++++++++++++++++
>  MAINTAINERS                                   |  2 +
>  3 files changed, 109 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm4708-fa.yaml
>  create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm5301x-gmac.yaml
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

