Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915085;
	b=NS0juw3K7Ac+Dun/DAhnmObFTATMWQpmPAS/V9PJeSbYFdw0HSLh8xi2KfhOgZr6SaFa
	 eumZcf0ZRcwii5q3pa9SQAl5jExzEoOx9imXxgW9oynFRrdPkWPVQVJiENc74vWBzSIk8
	 8qcU3JHO59/Tw38bI2jLYf4KMl0eIri/P1itirvNtxcqqQlLCx6uumGZBCLVQtI48616T
	 r8L3ifAsr73gGoaI5bmLNi85jr2gQl6c8LnSZXnGV3wuV2HVhhkeQuD/ipDeGjxXR2KLP
	 ix+fZsVfZNXCVHq5kfDFCrPTndrHI6lTxy7QrTSPCu2I0MUdL0GnqAsaoN7oibCNZGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915085;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8z4dPBXbGW1HZD0lxNIEPITI3F/FDYaWmd7VGUONyi4=;
	b=qXHmKT1BmzbsH7m3XJ45SauMK0wuYwDBk9AzWJIvJ0ytcqIj265zy4pJSw9M1uBMd4pr
	 8LIq7FX1iHVILFI3xnTM1dtoTji32/66f7YX5stKYy7nyatjslR/YZMjGx4/NTMfwDJQJ
	 T09w4520pRHnG/wWxrd5aa+AhlLJhZFsllHJgS41Gv/YR8VSnyA2qcIJxeGOCYStQQgJH
	 GX3dnguyYUNMjPcqQD6TAjgpZSy9N3M4/vEi3vkSgaIeJPdpqoS0MdaGHaAAzxPSuno6Y
	 EcINnnt8Jh6Fr/Me+1AaRgTPneOdKzvEQagso6Ya7Lva3D0jsNkpVjRQ0a/DfYKZQRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63BF0606A335
	for <netfilter-devel@vger.kernel.org>; Thu, 10 Dec 2026 15:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63BF0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=Chamillionaire.breakpoint.cc
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 3FD3260286; Thu, 10 Dec 2026 16:04:42 +0100 (CET)
From: Florian Westphal <fw@strlen.de>
To: <netfilter-devel@vger.kernel.org>
Cc: Florian Westphal <fw@strlen.de>
Subject: [PATCH nf-next 0/9] ipset: rhashtable followups
Date: Thu, 10 Dec 2026 16:04:27 +0100
Message-ID: <20261210150436.15105-1-fw@strlen.de>
X-Mailer: git-send-email 2.56.1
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

First patch resolves one issue reported by sashiko in the initial
conversion.  After that there are are bunch of removal patches for
code no longer used after the rhashtable conversion.
Then, we remove unecessary BH disable sections, simplify
extension destruction again, remove a few rcu_barrier() calls and
finally rework the lockdep anntations.

If you think its too much at this stage, patches up to 5 (or 6)
are a more conservative selection.

1) Limit ipset hashsize to 2^30 to prevent htable_bits from reaching 31 and
jhash_size from overflowing. Avoids 'ipset save | ipset restore' failures
with -ENOMEM for hashsize values above 2^30.

2) Remove obsolete data_next stubs from ipset. Retain them only in the few
backends that still use them for netmask expansion on insert.

3) Move ipset lock responsibility into kadt/uadt/flush callbacks. Remove the
last region_lock users. Keep TEST lockless, deferring locking to the
backend set type.

4) Remove ipset resize code, no longer needed after the rhashtable switch.
From Jozsef Kadlecsik.

5) Remove trivial kvfree wrapper in netfilter/ipset. It is a leftover from
the pre-kvmalloc era.

6) Replace softirq-disabling RCU read lock with plain rcu_read_lock in ipset.

7) Move list:set extension destruction from the lockless RCU callback into
the set-lock-held unlink path, aligning with hash and bitmap types.
Release elements directly via kfree_rcu(), dropping __list_set_del_rcu()
and the unused set back pointer. Extension teardown now runs under
set->lock, removing the need for lockdep special-casing.

8) Remove rcu_barrier() from ipset destroy paths as list:set no longer uses
call_rcu() and needs no teardown wait. Drop the 'need_wait' and 'features'
locals that existed solely for the barriers. Preserve rcu_barrier() in
module exit handlers.

9) Replace always-true rcu_dereference_protected() arguments with real
lockdep-checkable conditions across ipset. Add lockdep assertions to
bitmap and list:set add/delete paths, and introduce a "dead" flag to
distinguish destruction from runtime access. Provide
ip_set_ext_destroy_exclusive() for hash-type callers that free
exclusively-owned elements without set->lock.

Florian Westphal (8):
  netfilter: ipset: limit hashsize to 2^30
  netfilter: ipset: remove obsolete data_next stubs
  netfilter: ipset: remove last region lock usage
  netfilter: ipset: remove trivial kvfree wrapper
  netfilter: ipset: use plain rcu_read_lock
  netfilter: ipset: list:set: destroy extensions at unlink time
  netfilter: ipset: remove rcu_barrier from destroy paths
  netfilter: ipset: improve lockdep coverage

Jozsef Kadlecsik (1):
  netfilter: ipset: remove resize completely

 include/linux/netfilter/ipset/ip_set.h       |  36 +++--
 net/netfilter/ipset/ip_set_bitmap_gen.h      |  14 +-
 net/netfilter/ipset/ip_set_bitmap_ip.c       |  16 +-
 net/netfilter/ipset/ip_set_bitmap_ipmac.c    |  22 ++-
 net/netfilter/ipset/ip_set_bitmap_port.c     |  16 +-
 net/netfilter/ipset/ip_set_core.c            | 148 +++++++++----------
 net/netfilter/ipset/ip_set_hash_gen.h        |  44 +++---
 net/netfilter/ipset/ip_set_hash_ip.c         |   5 -
 net/netfilter/ipset/ip_set_hash_ipmac.c      |  13 --
 net/netfilter/ipset/ip_set_hash_ipmark.c     |   6 -
 net/netfilter/ipset/ip_set_hash_ipport.c     |   7 -
 net/netfilter/ipset/ip_set_hash_ipportip.c   |   7 -
 net/netfilter/ipset/ip_set_hash_ipportnet.c  |   7 -
 net/netfilter/ipset/ip_set_hash_mac.c        |   6 -
 net/netfilter/ipset/ip_set_hash_net.c        |   6 -
 net/netfilter/ipset/ip_set_hash_netiface.c   |   6 -
 net/netfilter/ipset/ip_set_hash_netnet.c     |  14 +-
 net/netfilter/ipset/ip_set_hash_netport.c    |   7 -
 net/netfilter/ipset/ip_set_hash_netportnet.c |  15 +-
 net/netfilter/ipset/ip_set_list_set.c        |  38 ++---
 20 files changed, 194 insertions(+), 239 deletions(-)

-- 
2.56.1



