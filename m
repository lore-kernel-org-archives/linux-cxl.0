Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937180;
	b=ik/dZw76updoJSi+cyOUcR/MbNuXNYyn6O68vXM8FKCCmvCBDhv5poCFiTykWO/7T/eE
	 Ypgbwr9UZaM1PEcdZ+aFwrgzYkfOqmtI1k6KzqmBE4r0+4bIvQzgoWT50FK1ThHYUY/+I
	 7PvC6c/om0whAKcQRManbhrxEfYS9Lm8yKe2gLkRsMMNcny4R4T6djXPXjUMpXLuRHvoK
	 rZWBwUM499yVUWSHfVmN+9tAV3zzzDbFnJisitx+QOqdX9V5FQWN2+cGno8BUem/l0ajx
	 tolHXhnW9N5bskL6a54k5MJMaNmsbeEgnfpwPbt1D+IFXCSaNKQXRRqnvd+QGoPUFTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937180;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:X-Spam-Score:
	 X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=xcdxsFw2fXfzzlLa2pM2BhtzmbYXesd/RvmpLHTLH+Y=;
	b=BP6V01qbe27gvhXhpEn9P9gqgHWV9zwAxG0wZRoZp2EyxJ8ehuQTNQk5cyTZZAFCsdWx
	 4slC3HiytBt1U4UsnpdmLkZ3uX747aca7zgn0MDY+gWMEeiXqR8XFBHipBsxDNQ10hur+
	 ZQIG3L582E6+9fSR1mLnd3RkUeIbJ0gcqG/L5LDK5oacjc1FIr1rzrA76KF5+nN6vTDf3
	 rG/O6WlKp6ooSYWuw2LQRKjl/aeAn4706ZHBcWgOBuW15HOhJLDZdY/uXgi79+wowk0E4
	 NAB4rUcXp6Ck0ZwRoX4AizQFZdcH8KKqvFGRIczqOB+1lQLUgeB/EvnL5771i+FenYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=C9uZmlE5;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KimNg3Lp;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=C9uZmlE5;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KimNg3Lp;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF122606A31A;
	Thu, 10 Dec 2026 21:12:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF122606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=C9uZmlE5;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KimNg3Lp;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=C9uZmlE5;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KimNg3Lp
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id B9EBA34123;
	Thu, 10 Dec 2026 21:12:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796937173; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xcdxsFw2fXfzzlLa2pM2BhtzmbYXesd/RvmpLHTLH+Y=;
	b=C9uZmlE5xOo+hNP/14djzgHBHfvQ4pS75PuwZQTS9+YRxj3cikMXXc1K3grj2qxz1sMwh4
	U35cdC5CWppCrK9//WcGoMNhezB5rMvvXqUx0emk6gGUf7j7LtPJpxOOx5HmnKF2izl7Zq
	EjDVTLmm+1wETOh/mjSnTTNmicXv2bo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796937173;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xcdxsFw2fXfzzlLa2pM2BhtzmbYXesd/RvmpLHTLH+Y=;
	b=KimNg3LpqH5cAgnEUFlL9tP4TDdF5hb2E6ywxcH8yJn+L9qvtp30l7wirdH2L6DolngyP+
	46Am5CXVjIU5H2Aw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=C9uZmlE5;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=KimNg3Lp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796937173; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xcdxsFw2fXfzzlLa2pM2BhtzmbYXesd/RvmpLHTLH+Y=;
	b=C9uZmlE5xOo+hNP/14djzgHBHfvQ4pS75PuwZQTS9+YRxj3cikMXXc1K3grj2qxz1sMwh4
	U35cdC5CWppCrK9//WcGoMNhezB5rMvvXqUx0emk6gGUf7j7LtPJpxOOx5HmnKF2izl7Zq
	EjDVTLmm+1wETOh/mjSnTTNmicXv2bo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796937173;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xcdxsFw2fXfzzlLa2pM2BhtzmbYXesd/RvmpLHTLH+Y=;
	b=KimNg3LpqH5cAgnEUFlL9tP4TDdF5hb2E6ywxcH8yJn+L9qvtp30l7wirdH2L6DolngyP+
	46Am5CXVjIU5H2Aw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id C800413682;
	Thu, 10 Dec 2026 21:12:50 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id HI9qJ9IVG2sMGAAAD6G6ig
	(envelope-from <pfalcato@suse.de>); Thu, 10 Dec 2026 21:12:50 +0000
Date: Thu, 10 Dec 2026 21:12:48 +0000
From: Pedro Falcato <pfalcato@suse.de>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Jan Kara <jack@suse.cz>, Kiryl Shutsemau <kas@kernel.org>, 
	John Hubbard <jhubbard@nvidia.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org, 
	linux-cxl@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/4] mm: use release semantics in set_page_refcounted()
Message-ID: <axsTjHGM5VsEysUN@pedro-suse.tail5790ac.ts.net>
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
 <20261209-set_page_refcounted-v1-1-9608eebc4f7d@kernel.org>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209-set_page_refcounted-v1-1-9608eebc4f7d@kernel.org>
X-Spamd-Result: default: False [-13.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[19];
	MIME_TRACE(0.00)[0:+];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.de:dkim,suse.de:email];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.51
X-Spam-Level: 
X-Rspamd-Queue-Id: B9EBA34123
X-Spam-Flag: NO

On Wed, Dec 09, 2026 at 09:20:08PM +0100, David Hildenbrand (Arm) wrote:
> When we hand out a refcounted page from the page allocator, we can get
> speculative references as soon as we set the refcount to 1
> ("unfrozen").
> 
> Users like GUP-fast expect the page to be fully initialized at that
> point. For example, they assume that a compound page is fully
> set up (especially _pincount initialized and can be modified).
> 
> However, set_page_refcounted() uses a plain atomic_set(). Consequently,
> on weakly-ordered architectures, we can get a speculative reference on
> a page before initialization finished; for example, GUP-fast can then
> corrupt the _pincount, or leak references on large folios.
> 
> Let's fix it by using page_ref_unfreeze(), which uses atomic_set_release(),
> just like we do when unfreezing frozen folios.
> 
> We'll now trigger the page_ref_unfreeze tracepoint instead of the
> page_ref_set tracepoint.
> 
> The release is free on x86 and costs a store-release instead of a plain
> store on arm64. Even when setting the refcount of many pages, for example,
> in alloc_contig_range(), this should not be relevant. If it ever is, we
> can optimize in set_pages_refcounted().
> 
> This has low urgency, as the race window is tiny. CC stable, as hitting
> it is rather unpleasant.
> 
> Before commit ee66e9c34fd3a ("mm/page_alloc: move set_page_refcounted()
> to callers of prep_new_page()"), the page allocator set the refcount even
> before prep_compound_page(), so kernels without that commit require a
> different fix.

Ok, so I should probably destill some of my thoughts, and our off-list
conversation about this:

Mainly, I looked at gup-fast's try_grab_folio_fast/try_get_folio(). It felt
weird that we do so much speculative work on these folios. But there's a key
fact that makes this ok: refcount never overlaps with any other member. Even
in cases where it's a tail page, refcount will be safely 0.

Could this ordering be avoided? Yes, possibly if e.g. you had tighter pte
checks in GUP-fast. Essentially something like:

	pte = ...;
	page = pte_page(pte);
	atomic_inc(&folio->refcount);
	if (pte != ptep_get_lockless())
		atomic_dec(&folio->refcount);

where you minimally touch the folio, don't require snooping around weird folio setup (the
whole premise is that, if the pte matches, you've definitely observed the folio setup; if it
doesn't, you shouldn't be touching it).

But it also doesn't fix every issue and it's flimsy and invasive to other
speculative users.

Anyway, many words just to say

> 
> Fixes: 47e29d32afba ("mm/gup: page->hpage_pinned_refcount: exact pin counts for huge pages")
> Cc: stable@vger.kernel.org # v6.14+
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reviewed-by: Pedro Falcato <pfalcato@suse.de>

-- 
Pedro
