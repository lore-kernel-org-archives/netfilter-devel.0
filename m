Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796969256;
	b=WavVOmrX6ylry+PGsDjA5QxeHmLkz13tJVOHd4f4zyIP/e1pKcRa4gOmO6vUE8Bau/5S
	 qrvrl7PreDhBXjZ5euPB+0iChdSKLlkTUj+Z0xkT2VT/I85WUmzcRTd/GagbsHTOP5i0F
	 M41ndgZwLTSlaur5uekrpvwqDC21QBOSbJGR0rfovOEM2FtV8xpx8x5ziwcl/Cb3Kv+0s
	 7PpxonZh93a49/yCf5ZaIa9U6a+wrWH9Y2J/BCUHulXnn+NWagiTneuXmLKHfpYRkcpuP
	 as+d66pz79EELennqqGlPdaeI5+WBuhOCN1hoI6Xat7stjPMFnd1T5Z35aH0HDCCKkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969256;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=AmviCZKH+s7ED1cvJgrkPBBglB9/Iv0cc9s1H1OvTWI=;
	b=ZdJa5l2+1wuHRn8SfhSQ/6/u48CI5HQqfKU7PKyfSFljJLcO/zb1YKTVJsw06WQN6Qr3
	 E5GZ81uvAtgYjiO15Krew4kbv4ZxmLD9i3soswihCWAKDGTQn/Fd9f082FVR6CPZVor1P
	 i8uDJ5ynYGHI8w0wIXrA2KFeULAV8BUXjk+Feko+wlTx3jb+KeN9Q6zli6pp5h/2R2hYt
	 N9f3OW51sbQ8a1GD/EZVK5WY8yYtN9r4lkuGCCMsXuyBjxlAWjklUeSrmIVFOYVAupgH2
	 TvV13Uys93wqRDaVw3ODVObp4GKk69/X5W1XaAb9mciaNUpMI60B6cIZLH2uM68KHBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hmEB0+ZZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF5D8606A68A;
	Fri, 11 Dec 2026 06:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hmEB0+ZZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796969256;
	b=C98qoT9tENzUiDZImqqMjBh/SdnTByXBsykRX1JBvmA/7olhJI83ahnvrju9xhtpwo/K
	 xFtrBf8KQzEYYOEEdWL3rrYADwZGAKPZMszHSwHNVzT3lpTXs2rkUFaQW1MaOnH0otgXu
	 fQ67lA/H6phSyhzqUSp88r1tF2mZfMYr0vNzSH/g0Eo6r5zo/UA+6lzY3Hp6QySFYYT0X
	 O59hs6+DsNGn8s1I5E/ISzZUEzvppxWjq91Ol2WWX7iwLRZpLdZyNF5UsXMAutUmMg/mx
	 0pP/LkiZwF0y/lTubTj8RaXXvspnc9z8Yd32idFn1A5Kh7d9vRUTUJjVgUu1IYlraOQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796969256;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=AmviCZKH+s7ED1cvJgrkPBBglB9/Iv0cc9s1H1OvTWI=;
	b=syr5NXmAvWvVilpxzp7pa5np1y4kw6h5IK2XaE2wjQNEL5YxELaoYVTGu/90UE5GjHAE
	 XJuyCjiQ6OdsHmN8O1ls3VQ5/mRtFVHK79ejXdPRSt6E11D4SZktUOGDynhBvEC1ceu6Y
	 zT40DB/Ea40OXyXQNb2eM6lHEce+vi36wJps10LTm2Z2Ydp54ecJ5LKHCx/ooVM/LTAQN
	 9/by/rL6ZMzwo3o4EgjnFtE8JrBbukaOLY8miNamLtla8xM4ItvlEwsLean/52pC+u3Ox
	 PHC1Hi1OpIUHH7+hdGPlbmBmNiCu2gdfu+W5z/j7pzxIEO6pYYZIg3MEYlqps/RiqcQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B27351F0092B;
	Fri, 11 Dec 2026 06:07:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796969256;
	bh=AmviCZKH+s7ED1cvJgrkPBBglB9/Iv0cc9s1H1OvTWI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hmEB0+ZZM9wxb0MYx7xu/gDuZ4vOC70LV6X1yHS2MTovkKjETnYsl6rs2W3GVAfY5
	 6w/x5hav7ICFKvrJH/l2oPXLDK39PnyS6B4P4tUJkSMIkNXc8ipu7i3qzpwMorcCWC
	 /7B+PGoL0qWxZyBoHatZ9MpIk5xD6ZT/b9szgoRxxXoII8c9DaNxSJYc/Nwlt5qtXh
	 pF4brLLuFURIDInGdQcpfIaWDLWKwESo8MZtCn/J/zzzFCnnjYiL3R0xVZjmQnHg5n
	 Lz1yd+/rRlvMLlHIMRkSgMzVXkgcgRCIo1XjCUJmNkLV0iTdSgaFKbRTUG4vNE0TWT
	 yVIokOf95Mw5w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3B3C552542;
	Fri, 11 Dec 2026 06:07:35 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Fri, 11 Dec 2026 05:46:06 +0000
Subject: [PATCH 6.12.y 3/5] net: bridge: vlan: fix bugs caused by switchdev
 deletion errors
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-net-612-v1-3-e8e468317c58@certik.com>
References: <20261211-net-612-v1-0-e8e468317c58@certik.com>
In-Reply-To: <20261211-net-612-v1-0-e8e468317c58@certik.com>
To: stable@vger.kernel.org
Cc: Alice Mikityanska <alice@isovalent.com>, 
 Andrea Mayer <andrea.mayer@uniroma2.it>, 
 Nikolay Aleksandrov <razor@blackwall.org>, Roopa Prabhu <roopa@nvidia.com>, 
 Pablo Neira Ayuso <pablo@netfilter.org>, 
 Jozsef Kadlecsik <kadlec@netfilter.org>, Eric Dumazet <edumazet@google.com>, 
 Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org, 
 bridge@lists.linux.dev, netfilter-devel@vger.kernel.org, 
 coreteam@netfilter.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796967964; l=4255;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=st5nmdxgP7DAEdWLgKd2Zejrjft89yfhI8R774QJ5OU=;
 b=xrIgI8YO6QSqGVKHFTpwA2OIKGBvx1eZHaKuBQfpyA5LLD1CZOSPH+Fj6fFvHqDpGv8a5sDIT
 3akTJdtWRRpA49TB9/s+kOoIcNMxK40a+CGcK4KXOQIbqxLeV7jD5T0
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Nikolay Aleksandrov <razor@blackwall.org>

commit 2842ce397dd09882530b42f7fdb0c855767eb24e upstream.

Allowing switchdev to prevent vlan deletion and error out in __vlan_del
could cause multiple different issues - inconsistent state, memory leaks
when flushing, NULL pointer dereference on bridge error when flushing.
It doesn't make sense to allow it to stop __vlan_del, so log the error
and continue with software vlan deletion. This is also consistent with
8021q behaviour.

Suggested-by: Ido Schimmel <idosch@nvidia.com>
Fixes: bf361ad38165 ("net: bridge: check __vlan_vid_del for error")
Fixes: 5454f5c28eca ("net: bridge: vlan: check for errors from __vlan_del in __vlan_flush")
Fixes: 2594e9064a57 ("bridge: vlan: add per-vlan struct and move to rhashtables")
Fixes: 9c86ce2c1ae3 ("net: bridge: Notify about bridge VLANs")
Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Link: https://patch.msgid.link/20260914105258.3436918-1-razor@blackwall.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Clean cherry-pick.

Tested on v6.12.121: x86_64 W=1 build, base vs patched, no new
warnings; under QEMU/KVM the bridge IPv4/IPv6 and VLAN deletion
checks pass on both kernels. A switchdev deletion failure was not
forced.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

 net/bridge/br_vlan.c | 31 ++++++++++++++-----------------
 1 file changed, 14 insertions(+), 17 deletions(-)

diff --git a/net/bridge/br_vlan.c b/net/bridge/br_vlan.c
index 234d36ced4bc..8baad05f7dbc 100644
--- a/net/bridge/br_vlan.c
+++ b/net/bridge/br_vlan.c
@@ -385,12 +385,12 @@ static int __vlan_add(struct net_bridge_vlan *v, u16 flags,
 	goto out;
 }
 
-static int __vlan_del(struct net_bridge_vlan *v)
+static void __vlan_del(struct net_bridge_vlan *v)
 {
 	struct net_bridge_vlan *masterv = v;
 	struct net_bridge_vlan_group *vg;
 	struct net_bridge_port *p = NULL;
-	int err = 0;
+	int err;
 
 	if (br_vlan_is_master(v)) {
 		vg = br_vlan_group(v->br);
@@ -404,12 +404,16 @@ static int __vlan_del(struct net_bridge_vlan *v)
 	if (p) {
 		err = __vlan_vid_del(p->dev, p->br, v);
 		if (err)
-			goto out;
+			br_warn(p->br,
+				"port %u(%s) failed to delete vlan %u from switchdev: %pe\n",
+				(unsigned int)p->port_no, p->dev->name,
+				v->vid, ERR_PTR(err));
 	} else {
 		err = br_switchdev_port_vlan_del(v->br->dev, v->vid);
 		if (err && err != -EOPNOTSUPP)
-			goto out;
-		err = 0;
+			br_warn(v->br,
+				"failed to delete bridge vlan %u from switchdev: %pe\n",
+				v->vid, ERR_PTR(err));
 	}
 
 	if (br_vlan_should_use(v)) {
@@ -429,8 +433,6 @@ static int __vlan_del(struct net_bridge_vlan *v)
 	}
 
 	br_vlan_put_master(masterv);
-out:
-	return err;
 }
 
 static void __vlan_group_free(struct net_bridge_vlan_group *vg)
@@ -447,7 +449,6 @@ static void __vlan_flush(const struct net_bridge *br,
 {
 	struct net_bridge_vlan *vlan, *tmp;
 	u16 v_start = 0, v_end = 0;
-	int err;
 
 	__vlan_delete_pvid(vg, vg->pvid);
 	list_for_each_entry_safe(vlan, tmp, &vg->vlan_list, vlist) {
@@ -461,13 +462,7 @@ static void __vlan_flush(const struct net_bridge *br,
 		}
 		v_end = vlan->vid;
 
-		err = __vlan_del(vlan);
-		if (err) {
-			br_err(br,
-			       "port %u(%s) failed to delete vlan %d: %pe\n",
-			       (unsigned int) p->port_no, p->dev->name,
-			       vlan->vid, ERR_PTR(err));
-		}
+		__vlan_del(vlan);
 	}
 
 	/* notify about the last/whole vlan range */
@@ -835,8 +830,9 @@ int br_vlan_delete(struct net_bridge *br, u16 vid)
 	br_fdb_delete_by_port(br, NULL, vid, 0);
 
 	vlan_tunnel_info_del(vg, v);
+	__vlan_del(v);
 
-	return __vlan_del(v);
+	return 0;
 }
 
 void br_vlan_flush(struct net_bridge *br)
@@ -1366,8 +1362,9 @@ int nbp_vlan_delete(struct net_bridge_port *port, u16 vid)
 		return -ENOENT;
 	br_fdb_find_delete_local(port->br, port, port->dev->dev_addr, vid);
 	br_fdb_delete_by_port(port->br, port, vid, 0);
+	__vlan_del(v);
 
-	return __vlan_del(v);
+	return 0;
 }
 
 void nbp_vlan_flush(struct net_bridge_port *port)

-- 
2.43.0


