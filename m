Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598323;
	b=17GZ4CUdPz0tufbvqUjtI925/Erk6o7x+KxsWwO/iVRnY3A6Haq3UuRhlFWoqcp6Ck6+
	 hXEw/Nld8fHLqkqnJ+EDFNfPYKmKX3l/MF1JpvuDGap2XHojyrlDDyYLocbLO8kGACCgg
	 xMhsqcCFLNBp+MonY0mWrI8TwsHQphbtnjgZXoAErC3zmQwcGNszbNjfBAPRpcx35SP5Z
	 m9r0Vd0XW/BEYumXcBX2Ane4G7m+JFtOHcz4O53OR5EjrIAOGpKF5c2UJgIrEHdg3MaAg
	 bM7uPVjczSq/QaGYir+dtuyLhZYWglwk1EbV6kgvwTbA17hNDDXBHArfFBN21V9JKVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c4cGm5qwaJJ4LjuQYh53WNw6VF5pceGO+3yNEXxxBs8=;
	b=OvK6NN9Rd0HtvdfFkVUakJO5L+kqudqVXktyon6mzNE0DFBhaJpRboOZcvVIJehN80tW
	 NxmbE5txRO0AzYwcASZxfr9sNojlt9CZ1YupR6RM0t7jo9p2HjnTxorjqad/mV3cWHH66
	 sbxaPIXmveOEO4bcTWlXnFOKZeSGUAwvS64izcYojR/IpM5nmqhm4XMajTMqGcHtCvTSc
	 WhaGTnr1XQP0StPpVDpANCz4L4lBOMQuDaBOLFd7P/nYfOt1DU57DtLvl0O7MoBtI+01F
	 Leypg9J4MMZAWmODRUBBfVjh2V+SSWNaJ9uyhh3lkrUHWvkSYYXrpZNu082D76pn+kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HiSOSr+a;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1098460A6F7E
	for <netfilter-devel@vger.kernel.org>; Sun,  6 Dec 2026 23:05:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1098460A6F7E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HiSOSr+a
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55633f9a1dso26748166b.3
        for <netfilter-devel@vger.kernel.org>; Sun, 06 Dec 2026 15:05:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598321; x=1797203121; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c4cGm5qwaJJ4LjuQYh53WNw6VF5pceGO+3yNEXxxBs8=;
        b=HiSOSr+apCdv5DrHTLR4YJ4/x66LH9GAs5aOHtEjG632qV9XhYAWTwsGY4gcLbOng2
         /eD2LXPXEL/h3ZsFDYMR3mfuurUuQNRhgeqLYFM9RcV3VJEXgqBiwHd+C+vjDmmsFMY7
         eoSn+9ovr0y+MwNWgrWAFFRvQnMKeyTakud8ut0LATHSjbAB3UI1dsYPHzW10yqPLf55
         VWgVx/e6M1akjEpTCYzC4dXchePR8a9aFlDP9NvjCTNkPJvQNFZIhVRdysdfSSrsWafn
         PUVB4JD1RPP/Ek+jtdkzETNcH0MAJ35/ONGHsMc2kuw1ZnYdRM23pGgqYBWppE7sq9xl
         Hwsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598321; x=1797203121;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c4cGm5qwaJJ4LjuQYh53WNw6VF5pceGO+3yNEXxxBs8=;
        b=VpvlDEqtiLtlCro/rOE3/jf/RCRUVHBoBjnkLkavSHki6fF6tUzK2b3y1CJ5MTzc8E
         A0PthhdYbi1qwWCHU8ZZmYG1Sx6XO6dZcY38B6ou2YAcZaSl+ziByoXN+wta0nmYgoFd
         cLAQwE71YAk7JHoFm55cF9zOfmTNTN1i1hPjX8WcIwD/MSXKs1MUSTDGOXuc7gzNgU3h
         215y/8NovqeZ7R+MvcBhzRMpByUM0/BsB3QnPTiBmmWJhdSqJxIm8mXwH+UekA0Oitfm
         VTxBT1dPG++eocxWjBTfZV3RIQeU3P+lhdFnDptFjuuRshS3nm8TUZgbs1KfDF76RqdD
         MyWQ==
X-Gm-Message-State: APuU4Z/Nl79rjuW7mzXCgzmhwWqe2GZjeEHKj6GIlDWnIsXw/tj7e1JX
	ytbjVqf/DUPFMcpjFbkZ1Wn54BcdNbKj74GyeBhm8ZH7Pt/rCjGV6LYAWMMiC4ZU744rDDSSmtg
	ZkaJXghnW
X-Gm-Gg: AZFdTZf+g+a1Sk1tVY3EEwv76UPWPZUXjM9CqQGzwVw8FpGkCSnoRWuq8ZAEgyo1WXo
	A6oVCEpFQ2A1b2PsKvIuyB0w922Rk4bqvLtle2aS2qBNPXgxWXKpG56nkQXdWOgZztxCdlegJ8F
	EULOoijvCUloAG4Fk3tazQGiwTOOVMPTW60LaXXPvJOAOR5PwwdifE1t6Zg7FUSSvWTk0foOaDv
	WOz6/DRjeRyvw3UEOjiEgbLNoDyziS5e4hjiPWBXi3Qp1lmUsZAfvVKZCRG7UhFTEHkPf7Zxsfs
	DLahtgL7oLqcLJDK6z81LSDYeDfbb8/36yDEhztP4X7xe6lGIRM4kQrLBCyj5QduLsgixSJm7bO
	EloqGW0CqL/THrEKhPr2DrIa6HBqgNJTgE5hxp+kFk1XyZ7RdpRUHRFkTrFU4WphQsvpO77Zniq
	HDnGMSt4dgh20TUcmtYN+Ol26bghtyZvqtOEWBIHlLuXo1G04+hQ9EJsgD2V47Leesvu71dBWBN
	L0LiZIYI5orOdqLEedLp2oPgYgBxC5szEVepnlQutzX216AbJzM7aacboQ+IU8YVkAwL8czHKdu
	BgUfbpmsWVea8wy7WrVRV7rcMK7zS1fpvXh+G5EbePQAEc//cu6ld1mt5hqTDL2/7oIGgZUAJ7j
	M7+xpPZHq2Fvv5uJegJmwt26rthKW7z5pP9g5h+j9JKfDdPzKSL4X9hQ2vuJvYTGSu18HXF2oL+
	Q67UOIT+eAKtVmBl2NB5j1jUfPr77OoQGU8mPURQ8S+iFvnVpRdQBYWMHDRH/4QyZJG21t6iYQc
	IPPs9SrHenHORgZuXC85Q6KnSPSnveC+8E38HamInEkI7GAmGXYHSyZBqHxriXUMTSxkMV5AAdh
	nJXRc78zJDBcGumOcC6QNMYyITwUgxDD2uPlcnJH94U=
X-Received: by 2002:a17:907:2d0f:b0:c55:46d2:acfb with SMTP id a640c23a62f3a-c5546d2aeadmr194411466b.37.1796598321568;
        Sun, 06 Dec 2026 15:05:21 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b724esm369946266b.42.2026.12.06.15.05.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:05:20 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Felix Fietkau <nbd@nbd.name>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Shuah Khan <shuah@kernel.org>,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf v2 3/4] netfilter: flowtable: check the pvid of a port that keeps the bridge vlan
Date: Mon,  7 Dec 2026 00:05:15 +0100
Message-ID: <20261206230517.631458-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206230517.631458-1-julius@bairaktaris.de>
References: <20261206230517.631458-1-julius@bairaktaris.de>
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

With the address on a vlan filtering bridge itself, the forward path
takes the bridge PVID and reports a port that sends that VLAN untagged
as DEV_PATH_BR_VLAN_KEEP: the flow carries no VLAN. An untagged frame
from the port belongs to the PVID of the port in the bridge, and it
reaches the bridge device untagged only if the bridge has that VLAN
untagged as well. If it does not, the frame still matches the flow and
is routed with the flow's route and NAT, out of the VLAN it came from.

KEEP is also what a bridge without VLAN filtering reports, and what a
port reports that sends the VLAN of a VLAN device on the bridge tagged.
In both the frames from the port carry what the flow expects. For a
port that sends the VLAN untagged, require the bridge itself to have the
PVID of the port as an untagged VLAN.

Fixes: e990cef6516d ("netfilter: flowtable: add bridge vlan filtering support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/netfilter/nf_flow_table_path.c | 32 ++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/net/netfilter/nf_flow_table_path.c b/net/netfilter/nf_flow_table_path.c
index cf33fa2a6012c..c9063054b3b86 100644
--- a/net/netfilter/nf_flow_table_path.c
+++ b/net/netfilter/nf_flow_table_path.c
@@ -121,6 +121,35 @@ static bool nft_dev_br_pvid_untagged(const struct net_device_path_stack *stack,
 	       (vinfo.flags & BRIDGE_VLAN_INFO_UNTAGGED);
 }
 
+/* A port that sends the bridge vlan untagged takes an untagged frame into
+ * its pvid. The frame reaches the bridge untagged, as the flow expects, only
+ * if the bridge itself has that pvid untagged as well.
+ */
+static bool nft_dev_br_keep_untagged(const struct net_device_path_stack *stack,
+				     int i)
+{
+	const struct net_device_path *path = &stack->path[i];
+	struct bridge_vlan_info vinfo;
+	const struct net_device *port;
+	u16 pvid;
+
+	if (i + 1 >= stack->num_paths)
+		return false;
+
+	port = stack->path[i + 1].dev;
+	if (br_vlan_get_info_rcu(port, path->bridge.vlan_id, &vinfo))
+		return false;
+	if (!(vinfo.flags & BRIDGE_VLAN_INFO_UNTAGGED))
+		return true;
+
+	if (br_vlan_get_pvid_rcu(port, &pvid) ||
+	    br_vlan_get_info_rcu(path->dev, pvid, &vinfo))
+		return false;
+
+	return (vinfo.flags & BRIDGE_VLAN_INFO_BRENTRY) &&
+	       (vinfo.flags & BRIDGE_VLAN_INFO_UNTAGGED);
+}
+
 static int nft_dev_path_info(struct net_device_path_stack *stack,
 			     struct nft_forward_info *info,
 			     unsigned char *ha, struct nft_flowtable *ft)
@@ -197,6 +226,9 @@ static int nft_dev_path_info(struct net_device_path_stack *stack,
 				info->num_encaps--;
 				break;
 			case DEV_PATH_BR_VLAN_KEEP:
+				if (br_vlan_enabled(path->dev) &&
+				    !nft_dev_br_keep_untagged(stack, i))
+					goto err_out;
 				break;
 			}
 			info->xmit_type = FLOW_OFFLOAD_XMIT_DIRECT;
-- 
2.53.0

