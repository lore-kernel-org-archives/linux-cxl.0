Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594338;
	b=JQD3dqS6FRmIoHIOy9XtbQAj9tijxvpJgrSBsM/FdaOStEYMzHptSIWnIwTynFES/lQe
	 kqlJ8JED+iWJ2+DVH8kX7WlP/Ut63wUspAqwyZPHeOBxv6VmSU0WbKIOc0Kkb4J8Z4Mbo
	 XkJRUFoTOT0BosOXXnkdXQ9oqCdmbyBsY5svMg/sXs6hn11fD3i0tMbc76DP2rIeISb5w
	 UAiDwOzWSzmu4ByI0urH/Wcm01FuiDjrPT1IkH7qMwY3oCvQf6HABo2voZ6AHMl0tdhYJ
	 0Yh+r/S4YJrGqY+CHeDiqSUXhRXj8Oqmxp52NscEOajQI1WO/k+HnSieQ1Np4CHhU8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594338;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hYuWjzsipiowfwlCQTHnWDhEudKpCOTPx/4JBpDGWEM=;
	b=jheaIBMIxH+SVqXYXZcq0ZErEwfBrYD8KeD00RdOGXMT6hVYTakEMibebTYUJYQsDlS8
	 /49sf12xDMJUFOzADNCzkfxsF8u3xcZQ9JOEvvJgIeVNzTxmZ2Y3jXd+DvdxopEYDdzpf
	 8wNYtx8Zv5HRp9aS+CIXN7L+Ir4z5FwnVw+YqutTfjwYmVWxOj9F/pSyU+m7TpqnhD0jn
	 wNOh9SW0T+1iQmsA7yE7YI9cM5RU9tkhoB/1Fxb/p1vtmwaru2RMcrw9qyLJ1Y7G3yk6T
	 JIYItaZDaJQgkbVLVPa54ty2Y6/5WcaV04t0m7LQOKjlTNQYUo6chNCZDxa+N2nZ6pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GzL3IRWe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F9B606A331
	for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 11:45:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GzL3IRWe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5837B1F000DB;
	Fri, 18 Dec 2026 11:45:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797594337;
	bh=hYuWjzsipiowfwlCQTHnWDhEudKpCOTPx/4JBpDGWEM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GzL3IRWeNiGASrx9xdtTfWoJBI3Xpt5PIi0FMxP/CcRuw/M5pQTGVIH7A9YlCb7kd
	 BIemP+dyO5xy4UXsvUiaVFgOraTfUyAOogSYefXeTUX4Cot7j8C4hNcyy5nM5Y5CAC
	 5Ij1V0CpBp0VfvP+Kg+ECzZVQc9u4/TId0O+qbnVi59C3dPonfR9z/ugiOK5ZwQaCT
	 KrAuN9XH6xSQz1LV3iWSsi3JxbWP2OTeNbkezrGXcKIe1f/jhf/XOUQ9aT01bsbxCD
	 uxXYbsBUeqSZWq8qm8094L89W2CEIdD069Pp+HTknS/BJfyiPL2ApFlx6IVareVPpZ
	 l87BgTSLxSSZA==
Date: Fri, 18 Dec 2026 11:45:32 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Vikash Kumar <vikash.k5@samsung.com>
Cc: Jin Jo <jinjooo0321@gmail.com>, Arun George <arun.george@samsung.com>, 
	linux-cxl@vger.kernel.org, linux-mm@kvack.org, gourry@gourry.net, jic23@kernel.org, 
	dave@stgolabs.net, david@kernel.org, arungeorge05@gmail.com, vickey.nitt@gmail.com, 
	gost.dev@samsung.com
Subject: Re: [RFC PATCH 10/14] mm: write-fence anon demotion onto private
 nodes
Message-ID: <ayUcdszbYqgWoVZ1@gremlin>
References: <CGME20261217100705epcas5p140501981260d8c89c6fce9f17dfc7ed8@epcas5p1.samsung.com>
 <20261217175353.3734845-1-arun.george@samsung.com>
 <20261217175353.3734845-11-arun.george@samsung.com>
 <CAJBmuSiUWWi3CNruPijMEVLPK-x4GaxM8=hB3Do0LWYbxZ2AAQ@mail.gmail.com>
 <20261218100755.sknfuciwfuvrghmq@unvme-SYS-221H-TN24R>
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
In-Reply-To: <20261218100755.sknfuciwfuvrghmq@unvme-SYS-221H-TN24R>

On Fri, Dec 18, 2026 at 03:37:55PM +0530, Vikash Kumar wrote:
> Will fix in the next version.

I think you're not quite getting the memo here ;)

We don't want to see a respin of this until the private node stuff has settled
down and been merged upstream, please.

Only from the cycle AFTER that's happened is this discussion really all that
useful.

Discussions on an unmerged predicate are not a good use of our time.

Also see [0] :)

--
Cheers, Lorenzo

[0]: https://lore.kernel.org/linux-mm/78c81b25-b867-4825-babe-329090390415@kernel.org/
