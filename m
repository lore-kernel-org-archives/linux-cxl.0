Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028845;
	b=Accq8X0bhgIzEe46MapAetdpVks4aLBBghFTuxjc/bUUdGbTuJZL9gpvR2/dRzU/qG/T
	 VJOs/bTyHeDiRHjdpKayOs8PzIihDCwq6KfNc+mItarOz/tvnvFWTkH1bKL9SjDQV3Klz
	 oOoZzcHQ2yY482ObosV+McS2+6sjammmzx6iEgQg5Y6b4YvkeWarfCIl2ekRbFi5Yl5VO
	 kIrvPLzMyq3OWeCvZDLuJXeAYKIjf14PQWFDLJ6z/wTCbpkvtKyzsTZEp3GULiLC1uvvj
	 AR5wDURjmJmzM/xVcbZ3H3j8YqK/kmTCeWVDxg4bw33VZtLwWLqlFKBVTNVvRgkt+9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028845;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zu7OPghvxDEvW1hiPFD7I73DgJWCpg4XTilAdJfOGlE=;
	b=g9TpBsLFkJnBfSvpjywoMRB9rPIKw8lDBPYQCU49c6OZhpcnsc0VwPgToibtFEU71FUe
	 eTEqX/ct7LX1FkGZkgUfQvzM3IUNoYb0LOY5JJdq/GB1w7Z4A84jQmPY0yGC8pBgxRg3y
	 4/6x1+xVrmxKfl6PkaMDYUQxdiXRWOJv3W5OFJosDhtfNukscrbNDqGxpl8w+srp4eqpS
	 5c3P02w+8TwzWpoVdm7nMVTW+5dttNdwqIbZLuiOxsevq30AyQ8mnkRs87qRslMWFEGHA
	 e0QCZaE9fvUsYJ5g4ATR7kXCdAhQVi/841YM5KTj4vCUG4XAevoKJMYGE1yGuTmQKKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgd7JmYM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B66606A31D;
	Fri, 11 Dec 2026 22:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgd7JmYM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6ACD71F01563;
	Fri, 11 Dec 2026 22:40:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797028845;
	bh=zu7OPghvxDEvW1hiPFD7I73DgJWCpg4XTilAdJfOGlE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=hgd7JmYMDNYWmbXbMpaaFHGy2qasUtmPpbT7fG0pPK7FeupRB+XhxsLFzIzVVQN+j
	 esPKuQKDmnogj3HNbIS1w3FoIl3ODl+XlavMXoLMpv8yk8lEQPb30zwo/EG/rQcdha
	 XZ9+uQ/nPRl6pwb23gaPC6+TttJCFmLGNfK8c7lb4FcaAdvfgWzDGkDP+PmVJwayEJ
	 YQP4HvYbEjxWllBNV7TuJwCjw5WofBPI97lEU3D7HVfRW5MZDPljled4HYkxmbC+QA
	 WKNVAUHLQ/6ZNokuv+jCwK7wUKPJSsNZ5RSZoELf0X1IEjbSfLdSKIt4MiuBYgz6wg
	 hKmXqBBa+NPWA==
Date: Fri, 11 Dec 2026 22:40:36 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Alison Schofield <alison.schofield@intel.com>
Cc: <junho.cha@xcena.com>, Dave Jiang <dave.jiang@intel.com>,
 <linux-cxl@vger.kernel.org>, "Davidlohr Bueso" <dave@stgolabs.net>, Vishal
 Verma <vishal.l.verma@intel.com>, Ira Weiny <iweiny@kernel.org>, Li Ming
 <ming.li@zohomail.com>, Ben Cheatham <benjamin.cheatham@amd.com>,
 "Alejandro Lucero" <alucerop@amd.com>, Richard Cheng <icheng@nvidia.com>,
 <linux-kernel@vger.kernel.org>, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v3] cxl/region: Fix self-deadlock when
 cxl_memdev_attach_region() fails
Message-ID: <20261211224036.3ce7a354@jic23-hlaptop>
In-Reply-To: <axIwWn0VU0LX4SZ3@aschofie-mobl2.lan>
References: <20261204-junhomax-fix-cxl-attach-region-deadlock-v3-1-8008f8f72d4a@xcena.com>
	<axIwWn0VU0LX4SZ3@aschofie-mobl2.lan>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 3 Dec 2026 19:15:38 -0800
Alison Schofield <alison.schofield@intel.com> wrote:

> On Fri, Dec 04, 2026 at 10:53:26AM +0900, Junho Cha via B4 Relay wrote:
> > From: Junho Cha <junho.cha@xcena.com>
> > 
> > A devres allocation failure during cxl_mem probe can deadlock the
> > probing task. devm_add_action_or_reset() then runs
> > endpoint_unregister_region(), which waits for cxl_rwsem.region for
> > write while the task holds it for read. The wait is killable, but a
> > fatal signal can interrupt the detach and leave the decoder attached
> > to an unregistered region. Lockdep also reports an inversion: the
> > cleanup takes cxlrd->regions_lock under cxl_rwsem.dpa, while
> > cxl_add_to_region() takes it before both rwsems.
> > 
> > Register the action with devm_add_action() while holding both rwsems,
> > so the region cannot be detached between validation and registration.
> > If registration fails, release both rwsems before unregistering the
> > region to avoid the self-deadlock and the lock order inversion. Keep
> > the endpoint device lock held throughout.
> > 
> > Tested with cxl_test (type2_test=1), failing the devres allocation
> > through failslab with the stack filter limited to
> > cxl_memdev_attach_region(). Probe returned -ENOMEM, the region was
> > unregistered, and lockdep reported no inversion.  
> 
> Thanks for the updates!
> Reviewed-by: Alison Schofield <alison.schofield@intel.com>
> 
> In the future, be aware that folks will expect you to reply to the
> review feedback in the prior revisions email thread. In this case,
> you did add my name in the changelog and this was very fresh in my
> mind, so I didn't gripe. However, replies are proper ettiquite, and
> others (including me) might no be so forgiving next time, so best
> to set a pattern of doing so.
> 
> Documentation/process/submitting-patches.rst, line 313. The key passage:
> "Your patch will almost certainly get comments from reviewers on ways in
> which the patch can be improved, in the form of a reply to your email.
> You must respond to those comments; ignoring reviewers is a good way to
> get ignored in return. You can simply reply to their emails to answer
> their comments.

Hi Alison,

I guess different people see that in different ways.

If the author simply accepted your suggested changes and put it in
the change log that they had, then I'd normally take that as the ideal
as it's one less email that a bunch of people end up scrolling through to
see if there is any discussion.  I just emailed someone else on the list
to stop them saying 'yes' in replies to reviewers as the only form of reply.

I'll find that that other thread and say maybe not full agreement on this
for CXL!

Not responding at all and ignoring feedback is a whole different thing
of course.

Jonathan


> 
> > 
> > Fixes: d8dcb0b74b04 ("cxl/region: Introduce devm_cxl_probe_mem()")
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Link: https://lore.kernel.org/all/20260805080537.7489E1F000E9@smtp.kernel.org/
> > Signed-off-by: Junho Cha <junho.cha@xcena.com>
> > ---
> > Dave pointed at this reset path while reviewing the Type2 multipf
> > series [1]. This is a standalone fix for the existing code that keeps
> > the region teardown when registering the action fails.
> > 
> > [1] https://lore.kernel.org/linux-cxl/6bc33514-8bfb-44d6-8fde-28f45dff5eb9@intel.com/
> > ---
> > Changes in v3:
> > - Rewrite the commit log as a short summary (Alison).
> > - Rename the out-parameter to region_out and the caller's variable to
> >   cxlr, and drop the comment before the call (Alison).
> > - Link to v2: https://patch.msgid.link/20261119-junhomax-fix-cxl-attach-region-deadlock-v2-1-32ddef645e52@xcena.com
> > 
> > Changes in v2:
> > - Register the action under both rwsems as before and only run the
> >   unwind after dropping them. v1 left a window where the region could
> >   be detached before the action was registered (Ben).
> > - Add Reported-by/Link for Sashiko.
> > - Drop Alejandro's Reviewed-by, since the fix changed.
> > - Link to v1: https://patch.msgid.link/20261117-junhomax-fix-cxl-attach-region-deadlock-v1-1-f373a135edd2@xcena.com
> > ---
> >  drivers/cxl/core/region.c | 31 +++++++++++++++++++++++--------
> >  1 file changed, 23 insertions(+), 8 deletions(-)
> > 
> > diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
> > index 237172b33f55..e22a0e3a4590 100644
> > --- a/drivers/cxl/core/region.c
> > +++ b/drivers/cxl/core/region.c
> > @@ -4437,7 +4437,8 @@ static int first_mapped_decoder(struct device *dev, const void *data)
> >   * Runs in cxl_mem_probe context after successful endpoint probe, assumes the
> >   * simple case of single mapped decoder per memdev.
> >   */
> > -int cxl_memdev_attach_region(struct cxl_memdev *cxlmd)
> > +static int __cxl_memdev_attach_region(struct cxl_memdev *cxlmd,
> > +				      struct cxl_region **region_out)
> >  {
> >  	struct cxl_attach_region *attach =
> >  		container_of(cxlmd->attach, typeof(*attach), attach);
> > @@ -4446,10 +4447,6 @@ int cxl_memdev_attach_region(struct cxl_memdev *cxlmd)
> >  	struct cxl_region *cxlr;
> >  	int rc;
> >  
> > -	/* hold endpoint lock to setup autoremove of the region */
> > -	guard(device)(&endpoint->dev);
> > -	if (!endpoint->dev.driver)
> > -		return -ENXIO;
> >  	guard(rwsem_read)(&cxl_rwsem.region);
> >  	guard(rwsem_read)(&cxl_rwsem.dpa);
> >  
> > @@ -4484,10 +4481,11 @@ int cxl_memdev_attach_region(struct cxl_memdev *cxlmd)
> >  
> >  	/* Only teardown regions that pass validation, ignore the rest */
> >  	get_device(&cxlr->dev);
> > -	rc = devm_add_action_or_reset(&endpoint->dev,
> > -				      endpoint_unregister_region, cxlr);
> > -	if (rc)
> > +	rc = devm_add_action(&endpoint->dev, endpoint_unregister_region, cxlr);
> > +	if (rc) {
> > +		*region_out = cxlr;
> >  		return rc;
> > +	}
> >  
> >  	attach->hpa_range = (struct range) {
> >  		.start = cxlr->params.res->start,
> > @@ -4495,6 +4493,23 @@ int cxl_memdev_attach_region(struct cxl_memdev *cxlmd)
> >  	};
> >  	return 0;
> >  }
> > +
> > +int cxl_memdev_attach_region(struct cxl_memdev *cxlmd)
> > +{
> > +	struct cxl_port *endpoint = cxlmd->endpoint;
> > +	struct cxl_region *cxlr = NULL;
> > +	int rc;
> > +
> > +	/* hold endpoint lock to setup autoremove of the region */
> > +	guard(device)(&endpoint->dev);
> > +	if (!endpoint->dev.driver)
> > +		return -ENXIO;
> > +
> > +	rc = __cxl_memdev_attach_region(cxlmd, &cxlr);
> > +	if (cxlr)
> > +		endpoint_unregister_region(cxlr);
> > +	return rc;
> > +}
> >  EXPORT_SYMBOL_FOR_MODULES(cxl_memdev_attach_region, "cxl_mem");
> >  
> >  /*
> > 
> > ---
> > base-commit: 32af7819352bae9c690ebe277a44eceb501d5c68
> > change-id: 20261113-junhomax-fix-cxl-attach-region-deadlock-fc0a425f7265
> > 
> > Best regards,
> > --  
> > Junho Cha <junho.cha@xcena.com>
> > 
> >   
> 

