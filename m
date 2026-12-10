Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937289;
	b=mqwyDfDmlILhGuwR8Yt9TtURlYFXDHNf2zCceohsT2TcHlVqBA7Ahiqt/rXL5ioCZK9g
	 rZWUNgqvg2Or8S1dSCo7B9J1PY2g+Ho8T36lzCS5kdQSUdc+Cu3pbbbhubeuqAvaZmeeS
	 vytQGtLW/ev+3paYtGpNHGLJ8HIeYMl4HtUs4QAmKk4E2311SuLKXYDDuiyZ1a0M1oSn9
	 6m++9rUE7UZNZVRho4rQjwoZPc+R6Sq9SSpGut/TtilDaj0TT2cOAxdttGqMMVA5Utfgh
	 +cvW73w89LTlyAgKKWMtmtZ/YwPD/Vy0rK4b/xZ1DfIvMZP2sKiDie55LQ9UCGERETg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937289;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=OJNrmPXlCTg7w6kbVJiV8Ez/MN6XeE4jDHioTRdPmBI=;
	b=P6FsciHQcKY6VNdFNZWxSZKVuqq55CNzzwHiQpclfDHQmwKkgzQiZz+G37zKt1dE0Qs2
	 tF2tTLRJpi5ii2u9MU+jHLa3e1IcD/KomL6vvP/bUMlkeNUUUubStQvO1e0pSIoFC0XV0
	 oIlETrQbMvWjP4zBa7uzJSW7RUA7BmHT5zp8ULWQZPxE31yK9+hB6p81A0q6QEWA6x3+Q
	 Q4vsaGQIUE0rja+ETxrRo9XMvScFistHfyQv+G0UPR0FaeQHZGhh9UYXjK/k1BUiS3MLd
	 BXUAOEGbQiuOsm0TmOHNq6v5f31ShdcYtFVqnHkB33VjFH/PTRycUnMYq2GDqRkc8xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=1WG4eVaf;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=d4iNMoWS;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=1WG4eVaf;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=d4iNMoWS;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D399606A32E;
	Thu, 10 Dec 2026 21:14:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D399606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=1WG4eVaf;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=d4iNMoWS;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=1WG4eVaf;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=d4iNMoWS
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 7ADCB340E5;
	Thu, 10 Dec 2026 21:14:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796937286; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OJNrmPXlCTg7w6kbVJiV8Ez/MN6XeE4jDHioTRdPmBI=;
	b=1WG4eVafUAc+eLV4PmYpJIt6ZEAHsl3p1tub82/zK0IaFOzaFy6hW2XJYS7zHeHDjtQMC1
	lwmg/xR+6r77GFxuzPENr2vF+hUbaOeEZkn9rBu+kX7gTl1JdLbMnmgx8ycV6dfZOjv6Wi
	Wn4P3J5TxjdY6QpbJhQmFqymGRX1v8Q=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796937286;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OJNrmPXlCTg7w6kbVJiV8Ez/MN6XeE4jDHioTRdPmBI=;
	b=d4iNMoWShMzX6i4+17PnZIwHhGq43RIF15UV10gXB7worbiLbn6leDPtmXuWb06YDa14is
	R0JmJdzZ9ME5MrCA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796937286; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OJNrmPXlCTg7w6kbVJiV8Ez/MN6XeE4jDHioTRdPmBI=;
	b=1WG4eVafUAc+eLV4PmYpJIt6ZEAHsl3p1tub82/zK0IaFOzaFy6hW2XJYS7zHeHDjtQMC1
	lwmg/xR+6r77GFxuzPENr2vF+hUbaOeEZkn9rBu+kX7gTl1JdLbMnmgx8ycV6dfZOjv6Wi
	Wn4P3J5TxjdY6QpbJhQmFqymGRX1v8Q=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796937286;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OJNrmPXlCTg7w6kbVJiV8Ez/MN6XeE4jDHioTRdPmBI=;
	b=d4iNMoWShMzX6i4+17PnZIwHhGq43RIF15UV10gXB7worbiLbn6leDPtmXuWb06YDa14is
	R0JmJdzZ9ME5MrCA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7A73D13506;
	Thu, 10 Dec 2026 21:14:44 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Y0OOEkQWG2ugGQAAD6G6ig
	(envelope-from <pfalcato@suse.de>); Thu, 10 Dec 2026 21:14:44 +0000
Date: Thu, 10 Dec 2026 21:14:42 +0000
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
	linux-cxl@vger.kernel.org, Chris Mason <mason@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 2/4] mm/compaction: call set_page_refcounted() after
 preparing the new page
Message-ID: <axsWKC2M7UPHReLe@pedro-suse.tail5790ac.ts.net>
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
 <20261209-set_page_refcounted-v1-2-9608eebc4f7d@kernel.org>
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
In-Reply-To: <20261209-set_page_refcounted-v1-2-9608eebc4f7d@kernel.org>
X-Spam-Flag: NO
X-Spam-Score: -13.30
X-Spamd-Result: default: False [-13.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	MISSING_XM_UA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[20];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email]
X-Spam-Level: 

On Wed, Dec 09, 2026 at 09:20:09PM +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> Speculative references, such as GUP-fast through a stale PTE, must not
> succeed on a page that is not fully prepared yet. For this reason,
> we changed the buddy to set the refcount to 1 (unfreeze) after
> prep_compound_page().
> 
> compaction_alloc_noprof() still sets the refcount before
> prep_compound_page(). Consequently, GUP-fast can pin a large folio while
> compaction is still preparing it, which can corrupt the _pincount and
> leak folio references.
> 
> Let's fix it by similarly unfreezing the folio through
> set_page_refcounted() after prep_compound_page().
> 
> This has low urgency, as the race window is tiny. Still CC stable, as it
> is rather unpleasant if hit.
> 
> Fixes: 733aea0b3a7b ("mm/compaction: add support for >0 order folio memory compaction.")
> Cc: stable@vger.kernel.org # v6.14+
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reviewed-by: Pedro Falcato <pfalcato@suse.de> 

-- 
Pedro
