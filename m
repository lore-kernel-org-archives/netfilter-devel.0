Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796994730;
	b=C8je2urK7Oo9BLbdrgiAsei0pLkzlJM1l+eEOYbcuQ9tXEcT70J0nHBTB+L85hddL9F3
	 f6KGRpkNpK+KqDYRmcWaUeK3Zf6TEDJRLWdMURdk4gDN+P7tLV/XiGzHb2en5E9jpg5Fg
	 gUwIaixVPXTRc9KU2DTJbYWpoS/JNzY77QMG6iY4kEEmw41+1/xmktnfCoBA4OlYjUg8x
	 i7w9MQwPi0ermxj6LITI348GpynuXl+qkI8OMMoREsi3S6RQHviUpRr3AxIPvm09PJgFB
	 iwhhWA5juVwaS51vVrcev3p1ccD1Ox+RloeKBXAw2nBMp5cY6fJneo52i7gYx14P18A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994730;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ruhMaqI3y45Pwilq6ZdU/pNmpf3PA9xWrIWrzybwN9Y=;
	b=PUOuG8m78tQmlVCLu6OJvWIfi0Ngx7S5IV5U0S8cV+qz5/6qAwvGMW8ERDUDSVK+sZjk
	 elUVGTh5CK9ov5WaAip+StxizVpNt0v4lpTd1aJP9YISfW/3FsMO6nVV7bLGSBO9ikOa6
	 RrvrtShFwfj+EEBYOmvmpa1dbtPWgkelZ1r081e9DBZT6XMscE0CVnmGbJeAORUUhkI2W
	 K0yq4Gwot12EYEcwEwbCcymEmxzXDt4B6Hmu7h8o57pqdmCwWDXUY8zJG+h4SC5+Yc1C/
	 yKf8KE/DXZPu3H3T3//uN3l5FnI+CK/Hxiab5I8Gcd5eNOAqiCC9XyfGlhYyRxt76fA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ifFE8kuH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B13C6606A31D
	for <netfilter-devel@vger.kernel.org>; Fri, 11 Dec 2026 13:12:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ifFE8kuH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796994730;
	b=d4C+q3rOG1XtyZ2vtoTi0KTN9jQiZ5apqwLIrrHf2uafwC71/hFmYy80NWPjvxPY0VN/
	 p0mmIG52dN1Tn/4v//7lY+z0JFQ0cakEEC/wIdy+1Ouvi4w765XUPw/6T8YIYX2iZCTke
	 HcfHxi3DHaTKp07iQAtUPH+7WjkiTZNR41Nri0SSD7l1W8ZscoQF5KZsTgxulg2qB8Aai
	 Oc74dx9JHjN+t2POr/c9Beng2o59JkbMnTSWAA38k7dPABIJKZTU7jEep/VaQq2jXU3Re
	 0/CfVK9MN08T0ibmL9jNJRjNcvOGnbaOAmGpKpsQDMyk5NTvBOoH1Y9/M6UymCQJ3lw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796994730;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ruhMaqI3y45Pwilq6ZdU/pNmpf3PA9xWrIWrzybwN9Y=;
	b=X0qVtaYKEXFwB/mqvbvz1L8eriaB0SR5zNLTjZvsK9DURRVyveQJf+8kcdccrxKdrqq2
	 Vas3I4BSwcou1X5pcb736Vr2+pqs1WZuppzHmB/e2dnG+520F8Ct/lXxG703FGu6D5nHD
	 7M1GkY9lPdJZ4XTjbXVLH0Z2D8DLBzYXkGz3yXnp3pidiQ1wchpZ2kDnAt9DIy83NAFX6
	 7RkdESo+3vImRKGfdhXZfFrKA6XFPm8c89/7DNjmZW8lzaVWDyMHXMUxF537FpUUaAyTG
	 xcmK30sIlY1ig/FRYewCCJZGNMKVw8DWis5cWn1h+FD8Ua8X/0MeqltUtrPLTjbahEw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B2A9C1F0092B;
	Fri, 11 Dec 2026 13:12:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994730;
	bh=ruhMaqI3y45Pwilq6ZdU/pNmpf3PA9xWrIWrzybwN9Y=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ifFE8kuHjZmX9v+vO8x+ThmBHItFEjnQY6P1qgiEOOYUev/GZ0rzj1zmUTfXJ2RKG
	 KEeScTWQqj8TRMJjbmWodN0P+iBXZD4+6yS7GErJ2t7ANTraWdHTr3xX05vDkaHc8e
	 IHx8x1U/IxQ1UJER7W6b7xm4TAokIHm8OR+QMeiuC0Q1oVCF4bO/QhOd0HEYpA9W5B
	 Esbux47BSeiWu4rqessGqexwOJOlJhBO7GjUBy7I3Q1QcEvKl3HFAiw9RwK9MJA9b2
	 8ELlgwnCfuP1d7/tIjKNHUZ2qMkE/kICItaUPp2sTrrzlP6na8dd1xv3kET8zPsF5x
	 GrW6TJ5LXd/ig==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2DA1B527E2;
	Fri, 11 Dec 2026 13:12:09 +0000 (UTC)
From: Miguel Angel Nubla via B4 Relay <devnull+miguelangel.nubla.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 14:11:53 +0100
Subject: [PATCH nf] netfilter: flowtable: do not transmit to an unresolved
 neighbour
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
Message-Id: <20261211-flowtable-neigh-zero-mac-v1-1-46bf5738021e@gmail.com>
X-B4-Tracking: v=1; b=H4sIAJj2G2sC/yWM2wrCMBAFf6WcZxdMKiL+iviQy267UhNJ6gVL/
 92ojzMws6ByUa44dgsKP7RqTg3MpkMYXRqYNDaG3dq9scaQTPk5Oz8xJdZhpDeXTFcXyEp0h34
 nvo8RLb8VFn391ickwfnv6t1fOMzfJ9b1A2V8E5mAAAAA
X-Change-ID: 20261211-flowtable-neigh-zero-mac-2fda834fb3dd
To: netfilter-devel@vger.kernel.org
Cc: pablo@netfilter.org, fw@strlen.de, phil@nwl.cc, 
 Miguel Angel Nubla <miguelangel.nubla@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796994728; l=4980;
 i=miguelangel.nubla@gmail.com; s=20261211; h=from:subject:message-id;
 bh=DSzxckDM6J4fsdrv7K3JXsnvrSdPMZk9dD9yyJLIL84=;
 b=6EZ3n9MFJEX8SC4C10ZJh58ex6GCx6UMBTax3a2nD2p4bb14h1/NwuG4ZXAJF3CAeOZFji2fK
 wQTXWpSsQOcBHwvhzCWTtqoTbdp4u+dGPsVMmNIp6XwAfZWKX+d0fpK
X-Developer-Key: i=miguelangel.nubla@gmail.com; a=ed25519;
 pk=jtRWwBGMuampfDZzeEAURpbT5CC+9FAdBC3orZ/C8YA=
X-Endpoint-Received: by B4 Relay for miguelangel.nubla@gmail.com/20261211
 with auth_id=1839
X-Original-From: Miguel Angel Nubla <miguelangel.nubla@gmail.com>
Reply-To: miguelangel.nubla@gmail.com
Content-Transfer-Encoding: 7bit

From: Miguel Angel Nubla <miguelangel.nubla@gmail.com>

Since commit b5964aac51e0 ("netfilter: flowtable: consolidate xmit
path"), FLOW_OFFLOAD_XMIT_NEIGH no longer goes through neigh_xmit().
nf_flow_queue_xmit4() and nf_flow_queue_xmit6() look the next hop up
with ip_neigh_gw4() / ip_neigh_gw6(), which create a new entry when
there is none, and build the link-layer header from neigh->ha without
looking at the state of the entry. This has two effects:

 - If the next hop's entry is gone (removed by the periodic GC, or by
   "ip neigh del" or "ip neigh flush"), the lookup creates a NUD_NONE
   entry whose address is all zeroes. Every packet of the flow is then
   sent to 00:00:00:00:00:00. Nothing starts resolution, so this lasts
   until traffic on the classic path resolves the address, or until the
   flow ends.

 - The fast path never calls neigh_event_send(). neigh->used is not
   updated and STALE entries are never probed again, so an entry used
   only by offloaded flows looks idle to the periodic GC. Once the table
   holds gc_thresh1 entries (128 by default), the GC removes it, and the
   first effect follows while the flow is busy.

Seen on a router with a software flowtable on 7.3.7. Its LAN hosts
reach it through a VRRP macvlan, so their ARP requests refresh the
entries on the macvlan, while the route back to them uses the entries of
the lower device. Once the ARP table went over 128 entries, the GC
removed 35 of the ~40 entries on the lower device in one pass, and the
router then sent 282 frames to the all-zeroes address, for ~40 hosts,
within 35 seconds. A WireGuard peer behind it lost every handshake
response for minutes at a time, as its own sniffer showed them arrive
for the all-zeroes address.

Call neigh_event_send() before using the address, as
neigh_resolve_output() does on the classic path. It marks the entry
used, starts resolution or probing, and returns non-zero while the
address is not valid, in which case the packet is dropped.

Reproducer (veth namespaces cl - rt - sv, a UDP flow in both directions
at 10 packets/s offloaded to a software flowtable on rt, then
"ip -n rt neigh del" of cl's address, cl's veth captured for 5 s):

  7.3.7:              48 frames to 00:00:00:00:00:00, entry never resolved
  7.3.7 + this patch: 47 frames to cl's address, entry REACHABLE again
  7.3.7, no flowtable: 57 frames to cl's address

The bug was found, and this patch and its changelog were written, with
the help of an AI coding assistant (Claude, Anthropic), working from
packet captures and neighbour-table logs taken on the router, and from
the kernel sources. The fix was tested as described above, in an
emulated arm64 VM, with nf_flow_table rebuilt out of tree for 7.3.7.

Fixes: b5964aac51e0 ("netfilter: flowtable: consolidate xmit path")
Signed-off-by: Miguel Angel Nubla <miguelangel.nubla@gmail.com>
---
Not done: the IPv6 path has the same change but was not exercised by the
reproducer; no hardware offload setup was tested; the GC trigger was
seen on the router but not reproduced in the VM (deleting the entry by
hand stands in for it); no selftest is added (nft_flowtable.sh could
grow one along the lines of the reproducer).

Built against nf (6902a2bb70) with W=1: no warnings. checkpatch
--strict is clean.

Packets are dropped while an address is being resolved. Queuing them
with neigh_event_send(neigh, skb), as the classic path does, did not
look safe here: by this point the packet has been NATed, and the device
it would be queued for is rt->dst.dev, not the real device in
xmit.outdev that the inline vlan/pppoe encapsulation expects.
---
 net/netfilter/nf_flow_table_ip.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index 19cafae748..c69feaf155 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -877,6 +877,11 @@ static int nf_flow_queue_xmit4(struct sk_buff *skb,
 			flow_offload_teardown(flow);
 			return NF_DROP;
 		}
+		/* Refresh the entry and resolve it, as neigh_resolve_output()
+		 * does: an entry the lookup has just created has no address.
+		 */
+		if (unlikely(neigh_event_send(neigh, NULL)))
+			return NF_DROP;
 		xmit.dest = neigh->ha;
 		skb_dst_drop(skb);
 		skb_dst_set_noref(skb, &rt->dst);
@@ -1206,6 +1211,11 @@ static int nf_flow_queue_xmit6(struct sk_buff *skb,
 			flow_offload_teardown(flow);
 			return NF_DROP;
 		}
+		/* Refresh the entry and resolve it, as neigh_resolve_output()
+		 * does: an entry the lookup has just created has no address.
+		 */
+		if (unlikely(neigh_event_send(neigh, NULL)))
+			return NF_DROP;
 		xmit.dest = neigh->ha;
 		skb_dst_drop(skb);
 		skb_dst_set_noref(skb, &rt->dst);

---
base-commit: 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2
change-id: 20261211-flowtable-neigh-zero-mac-2fda834fb3dd

Best regards,
--  
Miguel Angel Nubla <miguelangel.nubla@gmail.com>


