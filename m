Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815949;
	b=m2NMR418hNqKkOexpgS0Rq1dZeCV44AN0jyJ3AKablYK3ROctQtse99Lm+ezZYsx4y6y
	 lH/idH5xhiw2iEgKxC+IiNPxFBWjfn3/LNn++SYggOAuW96QK8y6UBvjQVhDZ8Pngv6zu
	 ltM798UgOvQpTmuwxnkgbGytrRIJA5QA9ImwFXw2Ibum3QqLGdkbwx0K/T+FbdeXN2nj5
	 sHciYma0YxjPsYlxFaJFYBAomnjD3MD5G/bVuiv0RAel8cCR6fCEps5ChIz19MdWQXUGu
	 Tg3yCbabnLGbtWawFqNywAs8srBTqHlvHDn0hcClZy9ubCoHl3KW1+cNs5QeTgmjfmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815949;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=+7bVRhQzsNOYnMWL7J1ljfHYWqKrv5mtGgTNPfKKaac=;
	b=gyz0peD41kUu7at2+/NRF172GYHO0uZUMFHfB1xjnqv+wB9qePTkulYh8hOtUlkxDFjd
	 VJ/yOymT5DXQYRKdVqaQM409BCBwJvvtZdNWbmCWSINa1b7XZwjegLTX+bg70lDOJ+/k0
	 knPUmII9sjaZOzMDjiBY5VOt2Svl/dxTq5TIauPGDQ2zIY30AoCWU21xQ7GBchX45x2x6
	 9gyXdyuFR89vxNSpSoXxm5YZ8WhWeQVteN8KILWubRJ1E1zYUS4InAKrNewReytexLOBv
	 CYrw81OTwVCDmENBROKerBdS3etgW8kRObAgh+m764Zbq5JApO2Wp6S/1R/Ac+wxD7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=vCM1AASR;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id DD194606A31D
	for <netfilter-devel@vger.kernel.org>; Wed,  9 Dec 2026 11:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD194606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=vCM1AASR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796815944;
	bh=+7bVRhQzsNOYnMWL7J1ljfHYWqKrv5mtGgTNPfKKaac=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=vCM1AASRSOPhFsTOBOYan4iFeOzs+WkRf0+CwfDtuotuYvua8AN/S7T+hZsR4fv/N
	 21NQgtbHQ2yD613egp63lHzGFYEMKUlT+iNXYEvY1YRK2k760elgLJYBMzQcTi1GGl
	 jRQ6yyHLPqYd4/OTqm2S/9fx0aw+/nPtiAxCYJSTjwgG4c0XuX5KpT0LmTlCtGOj7a
	 n6AHnI46UtUyv92GUK91zJPgXnCvpUB611hJOtO1wF8uMCgFvEwyPBYWwFJy4iYjmk
	 9OMsJ25Ndg/o0BD+t6+yIsuuM2jrPuxkevoE9QpIIxAwYodZXZX15ZR8uLtT03uU1s
	 1qYAQ0CwQD71g==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id 89A0860058;
	Wed,  9 Dec 2026 12:32:24 +0100 (CET)
Date: Wed, 9 Dec 2026 12:32:21 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: Quoc Toan Doan <quoctoan.doan@gmail.com>
Cc: coreteam@netfilter.org, netfilter-devel@vger.kernel.org
Subject: Re: [SECURITY] Stack buffer overflow in xt_osf_parse_opt(),
 utils/nfnl_osf.c in iptables 1.8.13
Message-ID: <axk8RWaDqGnz6czR@chamomile>
References: <CALBv=RpPOB7H4UqYsY8YOwqg=Gnpm0KF+FuUMTtt2aVYYD3GqA@mail.gmail.com>
X-Mailing-List: netfilter-devel@vger.kernel.org
List-Id: <netfilter-devel.vger.kernel.org>
List-Post: <mailto:netfilter-devel@vger.kernel.org>
List-Help: <mailto:netfilter-devel+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CALBv=RpPOB7H4UqYsY8YOwqg=Gnpm0KF+FuUMTtt2aVYYD3GqA@mail.gmail.com>

Hi,

This is a userspace utility, that runs for root only.

There is not need to handle this privately.

Instead of lengthy (and cheap) walltext, maybe you can propose a
patch?

On Wed, Dec 09, 2026 at 06:01:58PM +0700, Quoc Toan Doan wrote:
> 1. Summary
> nfnl_osf is the userspace helper shipped with iptables that loads
> passive OS fingerprint databases into the kernel through the
> NFNL_SUBSYS_OSF netlink family, so that the osf match can consume
> them. While auditing the helper shipped with iptables 1.8.13 we found
> that the fingerprint parser xt_osf_parse_opt() in utils/nfnl_osf.c
> writes past the end of its destination array. The destination is the
> opt[] member of a struct xt_osf_user_finger that lives on the stack of
> its caller, and the number of writes is bounded only by the length of
> the option string being parsed, not by the capacity of the array. A
> fingerprint line whose options field is long enough therefore corrupts
> adjacent stack memory, with a four-byte value under direct control of
> the fingerprint file on every twelve-byte step.
> The overflow is confirmed by an AddressSanitizer build of the stock
> 1.8.13 source, and the attacker-controlled nature of the data written
> out of bounds is confirmed on a non-instrumented rebuild with gdb. A
> one-line patch bounding the index by MAX_IPOPTLEN was built and
> re-tested: it clamps the parsed option count to the array capacity and
> eliminates the out-of-bounds writes.
> Section 6 describes the generic deployment patterns through which code
> running with ordinary user privileges can get a crafted fingerprint
> file parsed by this privileged helper. We are reporting this to the
> netfilter security team before any public disclosure.
> 
> 2. Affected code
> File: utils/nfnl_osf.c (iptables 1.8.13; checked against the current
> master layout of the file as well)
> static void xt_osf_parse_opt(struct xt_osf_opt *opt, __u16 *optnum,
>                              char *obuf, int olen)
> {
>         ...
>         i = 0;
>         while (ptr != NULL && i < olen && *ptr != 0) {
>                 ...
>                 switch (obuf[i]) {
>                 case 'N': ... case 'S': ... case 'T': ... case 'W':
>                 case 'M': ... case 'E': ... default: ...
>                 }
> 
>                 if (op != OSFOPT_EMPTY) {
>                         opt[*optnum].kind = IANA_opts[op].kind;
>                         opt[*optnum].length = IANA_opts[op].length;
>                         opt[*optnum].wc.wc = wc;
>                         opt[*optnum].wc.val = val;
>                         (*optnum)++;
>                 }
>         }
> }
> 
> The function is called from osf_load_line():
>         struct xt_osf_user_finger f;          /* stack local, 592 bytes */
>         char buf[NFNL_HEADER_LEN + NFA_LENGTH(sizeof(struct
> xt_osf_user_finger))];
>         ...
>         xt_osf_parse_opt(f.opt, &f.opt_num, obuf, sizeof(obuf));
> struct xt_osf_user_finger (include/uapi/linux/netfilter/xt_osf.h) is:
> struct xt_osf_user_finger {
>         struct xt_osf_wc        wss;
>         __u8                    ttl, df;
>         __u16                   ss, mss;
>         __u16                   opt_num;
>         char                    genre[MAXGENRELEN];      /* 32 */
>         char                    version[MAXGENRELEN];    /* 32 */
>         char                    subtype[MAXGENRELEN];    /* 32 */
>         struct xt_osf_opt       opt[MAX_IPOPTLEN];       /* 40 entries */
> };
> 
> The destination array opt[] holds MAX_IPOPTLEN (40) entries of struct
> xt_osf_opt (12 bytes each on the ABI the tool is built for: u16 kind,
> u16 length, struct xt_osf_wc wc). The parsing loop, however, is
> bounded only by i < olen where olen is sizeof(obuf) = MAXOPTSTRLEN
> (128). Every token separated by OSFPDEL (,) that maps to a non-empty
> option writes one more 12-byte entry at opt[*optnum] and increments
> *optnum. Nothing in the function checks *optnum against the capacity
> of the array, so any option string with more than 40 comma-separated
> tokens writes past f.opt[39], that is, past the end of f and into
> whatever the compiler placed next to it on the stack.
> 
> 3. How a fingerprint line reaches the parser
> osf_load_entries() reads the fingerprint file with fgets() into a 1024
> byte buffer and passes each line to osf_load_line(). A line must
> contain exactly eight colons; the fields are:
> wss : ttl : df : ss : options : genre : version : subtype :
> The fifth field is copied into a 128 byte stack buffer obuf with
>         i = sizeof(obuf);
>         snprintf(obuf, i, "%.*s,", i - 2, pbeg);
> and obuf is what xt_osf_parse_opt() then walks. Each option token is
> one of the letters N, S, T, W, M, E followed by an optional decimal
> value and a , separator; the M (MSS) and W (window) forms take the
> decimal value from the string with strtoul() and store it in the
> entry's wc.val field. That is the attacker-controlled four bytes
> carried into each out-of-bounds write.
> A line that survives the eight-colon check and carries 63 ,-separated
> N tokens therefore drives *optnum to 63 while the array holds 40
> entries: 23 entries, 276 bytes of twelve-byte-strided writes, land
> past the end of the 592 byte struct.
> 
> 4. Proof of concept
> A fingerprint file consisting of the single line
> 1:64:1:64:N,N,N,...,N,:P:V:S:
> with 63 N, repetitions (full file and generator are included in the
> appendix) reproduces the overflow on the stock ASan build:
> 
> $ LD_LIBRARY_PATH=/scratch ASAN_OPTIONS=detect_leaks=0
> ./utils/nfnl_osf -f poc_max.txt
> ==638==ERROR: AddressSanitizer: stack-buffer-overflow on address
> 0xffffe5c23e90 ...
> WRITE of size 2 at 0xffffe5c23e90 thread T0
>     #0 0xafd7457f8ad0 in xt_osf_parse_opt
> /work/iptables-1.8.13/utils/nfnl_osf.c:260:22
>     #1 0xafd7457f8ad0 in osf_load_line
> /work/iptables-1.8.13/utils/nfnl_osf.c:376:2
>     #2 0xafd7457f8ad0 in osf_load_entries
> /work/iptables-1.8.13/utils/nfnl_osf.c:419:8
>     #3 0xafd7457f8ad0 in main /work/iptables-1.8.13/utils/nfnl_osf.c:477:8
> 
> Address 0xffffe5c23e90 is located in stack of thread T0 at offset 784 in frame
>     #0 0xafd7457f5ea4 in main /work/iptables-1.8.13/utils/nfnl_osf.c:433
>   This frame has 4 object(s):
>     [32, 160) 'obuf.i.i'  (line 272)
>     [192, 784) 'f.i.i'    (line 273) <== Memory access at offset 784
> overflows this variable
>     [912, 1528) 'buf.i.i' (line 275)
>     [1664, 2688) 'buf.i'  (line 396)
> 
> The same input was then replayed against a non-instrumented rebuild of
> the same source (gcc -O2 -g), linked against a stub libnfnetlink that
> records the struct xt_osf_user_finger the tool hands to
> nfnl_addattr_l() right after parsing. Parsing that struct out of the
> recorded payload shows the corrupted state the tool would have sent to
> the kernel:
> serialized struct: ttl=64 df=1 ss=64 mss=0 opt_num=63
> struct opt[] capacity = 40 entries
> opt_num is a u16 member of the struct itself, so the count that
> travels to the kernel in the OSF_ATTR_FINGER attribute is the very
> counter the parser failed to bound.
> To show that the out-of-bounds data is attacker controlled and not
> just compiler padding noise, a second input fills the array with 39 N,
> tokens and then appends two M (MSS) tokens whose decimal values encode
> the markers 0xDEADBEEF and 0xDEADBEF0:
> 1:64:1:64:N,N,...,N,M3735928559,M3735928560,:P:V:S:
> With 39 N tokens the counter sits at 39 after the N run, so the first
> M token fills slot 39, the last in-bounds entry, and the second M
> token performs the first out-of-bounds write at index 40. On the
> non-instrumented build, gdb inspecting the 592 byte struct right after
> xt_osf_parse_opt() returns shows the val field of that first
> out-of-bounds entry carrying the marker:
> (gdb) x/16xw ((char*)&f)+592
> 0xfffffffff300: 0x00040002 0x00000000 0xdeadbef0 0x004e004e
> 0xfffffffff310: 0x004e004e 0x004e004e ...
> The first word is the packed kind=2, length=4 pair of the MSS entry,
> the second is its wc selector, and 0xdeadbef0 is the attacker's marker
> arriving in wc.val. The words reading 0x004e004e are the tail of the
> option string buffer, trampled by the same strided writes.
> 
> 5. Exploit mechanism, stated precisely
> What the bug gives an attacker is a linear, strided stack write:
> • one 12 byte struct xt_osf_opt per comma-separated token, marching
> upward from f.opt[0] at &f + 16;
> • four attacker-chosen bytes per entry in wc.val (from strtoul()),
> plus semi-controlled kind/length fields drawn from the fixed
> IANA_opts[] table by the token letter;
> • a hard ceiling on the number of entries: the loop consumes two bytes
> of obuf per N, token, obuf is 128 bytes, so at most 64 entries are
> emitted and the deepest write ends 192 bytes past the end of f.
> That ceiling matters and we want to be explicit about it: on every
> build configuration we tested, the saved return address of
> osf_load_line() lies well beyond the maximum reach of this overflow
> (760 bytes past the struct on an unoptimized build, further on an
> optimized one), so we have not been able to turn this into
> control-flow hijack, and we do not claim it. What the bug demonstrably
> provides is controlled corruption of whatever sits within that 192
> byte window: with different compilers and flags the neighbours are the
> adjacent 616 byte netlink message buffer buf[] (the overflow is later
> partially masked by the memset(buf, 0, sizeof(buf)) that follows,
> which is why a plain build may run to completion), spilled registers,
> or the parser's own input buffer. On an unoptimized build the overflow
> in fact tramples the tail of obuf itself and the parse self-terminates
> early, which we measured as a serialized opt_num of 49 instead of 63.
> On an -O2 build the full 63 entries land.
> Two further properties make the corruption reliable rather than
> random: the writes advance in fixed twelve-byte steps, and each
> entry's wc.val is fully chosen by the attacker, so an attacker who
> finds a target within the 192 byte window can place chosen 32-bit
> values there repeatably, on any run, from nothing more than a
> fingerprint file.
> The nfnl_osf tool is invoked by an administrator, typically as root or
> a capability-bearing firewall management identity, to load signature
> databases. That is the context that elevates this beyond an ordinary
> parser bug: the process parsing the file holds privileges the file's
> author may not have, and signatures are the kind of data that arrives
> from packaged collections, management consoles, or shared system
> directories. Section 6 lays out the generic patterns through which a
> user-space attacker reaches that privileged parse.
> 
> 6. Generic user-space attack scenarios
> The overflow becomes a user-space-to-privileged crossing whenever a
> fingerprint file that the attacker influences is parsed by nfnl_osf
> running with elevated privileges. The tool itself ships as a manual
> sbin utility with no service wiring of its own, and we did not
> identify a specific shipped configuration in which an unprivileged
> user controls the input file. The deployment patterns below are the
> generic shapes under which that crossing occurs in practice; they are
> offered so the team can weigh severity against real installations
> rather than against the bare utility.
> The first pattern is a privileged management interface that invokes
> the helper on behalf of a less privileged user. Firewall distributions
> and web-based administration panels commonly run netfilter helpers as
> root behind a web UI, the same pattern that has historically applied
> to firewall configuration helpers in that class of software. If such
> an interface accepts a signature file upload, a pasted signature set,
> or a user-named path and hands it to nfnl_osf, the UI user reaches the
> privileged parse directly. The panel supplies the privileges and the
> attacker supplies the bytes; no administrator mistake is needed beyond
> the panel's design.
> The second pattern is automated signature synchronisation. Deployments
> that periodically fetch fingerprint databases from a vendor feed, a
> distribution package, or a git mirror and load them through a root
> cron job or systemd unit put the parse in a privileged context on a
> schedule. An attacker who controls the upstream content, defeats its
> transport verification, or poisons a mirror determines what the
> privileged parser reads. The corruption then lands in a root process
> that no human is watching.
> The third pattern is file staging in world-writable locations. Any
> wrapper that stages a signature file in /tmp, a spool directory, or
> another shared path before a privileged process loads it exposes the
> classic plant-and-wait: the user-space attacker writes the crafted
> fingerprint file into the staging location and lets the privileged
> loader pick it up on its next run. Race conditions and predictable
> names in the staging step are the usual accompaniment, and neither is
> exotic.
> The fourth pattern is shared administration groups. On
> multi-administrator systems where the signature database or its
> directory is group-writable by a firewall operators group, a member of
> that group edits the database and waits for the next reload by the
> root service. The crossing here is from the operator group to root,
> which is a real privilege boundary even though both parties are
> administrators in the colloquial sense.
> The fifth pattern is container and cluster contexts. A privileged init
> container or sidecar that loads signatures from a volume provided by
> an unprivileged tenant, a ConfigMap, a PVC, or a hostPath mount of a
> user-controlled directory, runs the parse inside the privileged
> context while the file content remains fully attacker-controlled.
> Across all 5 patterns the honest caveat is the same one from section
> 5: our testing shows controlled adjacent-stack corruption rather than
> direct control-flow hijack, so these scenarios establish the
> privileged-reach precondition, and the resulting impact must be judged
> per deployment. A crashed or corrupted root loader is the floor.
> Anything beyond the floor depends on what a given build places within
> reach of the overflow, and on any secondary weakness in the same
> process that the controlled 32-bit writes could reach.
> 
> 7. Kernel-side impact assessment
> Because the corrupted opt_num is serialized into the netlink message,
> we asked whether an inflated count could cause a kernel-side overread
> when the osf match later iterates the loaded fingerprint. The answer,
> from net/netfilter/nfnetlink_osf.c in the current kernel, is no:
>         f = nla_data(osf_attrs[OSF_ATTR_FINGER]);
> 
>         if (f->opt_num > ARRAY_SIZE(f->opt))
>                 return -EINVAL;
> The loader rejects an out-of-range opt_num before anything iterates
> the array, the per-entry length values are each bounded by
> MAX_IPOPTLEN, and the cumulative tot_opt_len is bounded as well. The
> packet-matching path (nf_osf_match_one()) additionally re-checks
> foptsize > MAX_IPOPTLEN against the packet's real option length. The
> kernel is defended against exactly this class of malformed
> fingerprint; the defect is contained in the userspace parser.
> 
> 8. Proposed patch
> One line, at the write site in xt_osf_parse_opt():
> --- a/utils/nfnl_osf.c
> +++ b/utils/nfnl_osf.c
> @@ -257,6 +257,8 @@ static void xt_osf_parse_opt(struct xt_osf_opt
> *opt, __u16 *optnum,
>                  }
> 
>                  if (op != OSFOPT_EMPTY) {
> +                        if (*optnum >= MAX_IPOPTLEN)
> +                                break;
>                          opt[*optnum].kind = IANA_opts[op].kind;
>                          opt[*optnum].length = IANA_opts[op].length;
>                          opt[*optnum].wc.wc = wc;
> MAX_IPOPTLEN is already in scope: the same header that defines struct
> xt_osf_user_finger defines the array bound. Breaking out of the loop
> (rather than return) keeps the function's contract of consuming the
> remaining tokens harmless, and matches the semantics the kernel
> applies at ingestion time: entries beyond the capacity are not
> meaningful for a TCP options list in the first place, since a real
> packet cannot carry more option bytes than MAX_IPOPTLEN.
> Alternative forms the team may prefer:
> • bound at the loop head, while (ptr != NULL && i < olen && *ptr != 0
> && *optnum < MAX_IPOPTLEN), which stops parsing entirely once the
> array is full; or
> • pass the destination capacity as an explicit parameter
> (xt_osf_parse_opt(f.opt, &f.opt_num, obuf, sizeof(obuf),
> ARRAY_SIZE(f.opt))) so the contract between caller and callee is
> visible at the call site.
> We verified the proposed one-line patch by rebuilding the tool with it
> and replaying the proof-of-concept inputs:
> patched   -O2 build, 63-token flood: serialized opt_num = 40   (clamped)
> unpatched -O2 build, same input: serialized opt_num = 63
> and the ASan report of the WRITE of size 2 ... in xt_osf_parse_opt no
> longer appears on the patched build with either proof-of-concept file.
> The patched tool continues to parse and load ordinary signature lines
> (pf.os style entries with fewer than 40 options) unchanged.
> 
> 9. Reproduction details
> Everything below was run against the stock iptables 1.8.13 source tree.
> 
> a. Build the tool with sanitizers:
> ./configure --enable-devel ... ; make utils/nfnl_osf
> or, minimally, compile utils/nfnl_osf.c with -fsanitize=address -O1 -g
> against libnfnetlink.
> 
> b. Write the proof-of-concept fingerprint file (63 N, tokens):
> 1:64:1:64:N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,:P:V:S:
> 
> c. Run nfnl_osf -f pocfile. The ASan build aborts with the
> stack-buffer-overflow report quoted in section 4. A non-instrumented
> build completes silently; the corruption is only visible in memory
> (this is expected and is described in section 5).
> 
> d. For the controlled-data variant, use the marker line from section 4
> and inspect ((char*)&f)+592 in gdb at the nfnl_addattr_l call.
> The recorded opt_num of 63 in the serialized struct can be confirmed
> without gdb by replacing libnfnetlink with a stub that dumps the
> attribute payload passed to nfnl_addattr_l(); parsing bytes 14-15 of
> that payload as a little-endian u16 yields the count.
> 
