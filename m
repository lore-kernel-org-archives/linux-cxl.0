Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797031305;
	b=sFP2w+XBWZg/YTxbEmip/zyv/OiKTdSWt85npbpr4LkV2GgSwHa0lm12TRfuoWF7vXRP
	 BQBP0ksfGbuBl4jmJpBmzC6O0vd5t5aDlaxSFNe6MIC9DaMPlitMO6UBwddN+W74r9lkY
	 WZxXj8mxLL6LWWeRlg1l0R+MP4LiruT/TYS3rps64WZWQkPMeSrqyajw4Gto54UnRdrmN
	 CVPwvmhMGoAN9jP6UVE6CGSh3kgYbJxaFQV4Hi+maJVhzrb1AhuSzv6FACTQQrxUVTeV9
	 X83RMrpQKEBslBVSoWnQVuUG9KGeuXeGBkbwOx1x4r1H33p00kfSKyAN2wUyq2TTKhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797031305;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Imgh4YAAgXswYLmhxYOVZ4YLD78Kd9FtzBBbrAlPcbI=;
	b=ZW2ZoCm3xSRpMimnLoenZcyt6Gxd3unu+AWuYeE43W3VeB2E8rHGhW1yWXsuNqLflc/A
	 3QnZqlo9O/EQAyZ9BARcei9EqwqWzsVxzU6iPebnQSvKsiljpUxjkFq952TFHDIjO6Wz6
	 PCvv9HxYCIAOa6ce7z82L4PHU92V9AKhqiBhNa7ZerHRPdZCt8e3BtTW0HzhqdE/OjFHX
	 2ASXPQCtRO3qxhG4AWDFR8hm8m6CvwZyGMPAWB1bSYAFTZuXL1oQkAjIWyZEK/p1qsI01
	 nxS3A7bZnROMA6JYdh8CdFQbs5bedWV7msmknckPbIpeh1/4aLToCoAwiK6vFC7cRjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7EO59Vz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED47606A31A
	for <linux-cxl@vger.kernel.org>; Fri, 11 Dec 2026 23:21:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7EO59Vz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 422161F01562;
	Fri, 11 Dec 2026 23:21:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797031305;
	bh=Imgh4YAAgXswYLmhxYOVZ4YLD78Kd9FtzBBbrAlPcbI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=g7EO59Vz15MzU6vK5rPPuPLcBoN/xXK1zoeheb65Y2uTZLmjOV8LWgFfvZLz0ex9P
	 VHKhjG15VkwkIFwXlxrBjWSBDv6BxY4q90UWsvW+4qWzoNrqvh0nPGBlvM7JdZ+wmo
	 aI7sWmfxLV3lzJYBrUq8fhvtAbahgBuY6EM5Rk77ftq/0nUXJPvjcPJisEQfbW9DiS
	 X3Nnka69o2E7ox4fs0iZfzFKlkKcLoilOU1yYLqQfwg+VmtnGbonFxUl/IvvnFB/bG
	 GDK/Y2K92u5D1NDGbLpYXFlyosSyexXiI953euxeSoOgBVZ1S/bb/yNCD68BPpjAQg
	 NaZcO0c0B/qKA==
Date: Fri, 11 Dec 2026 23:21:38 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Alison Schofield <alison.schofield@intel.com>
Cc: Davidlohr Bueso <dave@stgolabs.net>, <dave.jiang@intel.com>,
 <ming.li@zohomail.com>, <icheng@nvidia.com>, <benjamin.cheatham@amd.com>,
 <unsung0317@gmail.com>, <linux-cxl@vger.kernel.org>
Subject: Re: [PATCH v2 01/10] cxl/pci: Reschedule the poller with the capped
 timeout
Message-ID: <20261211232138.1427384b@jic23-hlaptop>
In-Reply-To: <axNcHP-WpYE1d7HE@aschofie-mobl2.lan>
References: <20261202154404.4016305-1-dave@stgolabs.net>
	<20261202154404.4016305-2-dave@stgolabs.net>
	<axNcHP-WpYE1d7HE@aschofie-mobl2.lan>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Fri, 4 Dec 2026 16:34:36 -0800
Alison Schofield <alison.schofield@intel.com> wrote:

> On Wed, Dec 02, 2026 at 07:43:55AM -0800, Davidlohr Bueso wrote:
> > cxl_mbox_sanitize_work() backs off by 10 seconds every time it finds
> > the sanitize still running, up to 15 minutes. The cap is only applied
> > to the stored poll_tmo_secs however, while the work is rescheduled with
> > the uncapped value. Once the limit is reached the poller runs every 910
> > seconds instead.
> >=20
> > Compute the capped value first, and use it for both. =20
>=20
> I had to do a little math to see that the impact:
>=20
> 1 + 11 + 21 + ... + 891 seconds
> =3D 90 =C3=97 (1 + 891) / 2
> =3D 40,140 seconds
> =3D 11 hours, 9 minutes
>=20
> 15mins =3D 900 secs, so 910 secs is 10 extra secs between polls once the
> the command has been running more than 11 hours. Impact now understood.
> I wouldn't have minded that being crisper, but it's ok.
>=20
>=20
> Reviewed-by: Alison Schofield <alison.schofield@intel.com>
Whilst it seems likely intent was the 15 min cap, does it matter?

I don't mind tidying it up, but if we are only 10 seconds extra on each
poll is it worth calling it a fix?

So maybe drop that tag. =20

Thanks for doing the maths Alison :)

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

>=20
>=20
> >=20
> > Fixes: 0c36b6ad436a ("cxl/mbox: Add sanitization handling machinery")
> > Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>
> > ---
> >  drivers/cxl/pci.c | 4 ++--
> >  1 file changed, 2 insertions(+), 2 deletions(-)
> >=20
> > diff --git a/drivers/cxl/pci.c b/drivers/cxl/pci.c
> > index 8ce58917c32d..96c1e3381961 100644
> > --- a/drivers/cxl/pci.c
> > +++ b/drivers/cxl/pci.c
> > @@ -166,9 +166,9 @@ static void cxl_mbox_sanitize_work(struct work_stru=
ct *work)
> > =20
> >  		dev_dbg(cxlds->dev, "Sanitization operation ended\n");
> >  	} else {
> > -		int timeout =3D mds->security.poll_tmo_secs + 10;
> > +		int timeout =3D min(15 * 60, mds->security.poll_tmo_secs + 10);
> > =20
> > -		mds->security.poll_tmo_secs =3D min(15 * 60, timeout);
> > +		mds->security.poll_tmo_secs =3D timeout;
> >  		schedule_delayed_work(&mds->security.poll_dwork, timeout * HZ);
> >  	}
> >  	mutex_unlock(&cxl_mbox->mbox_mutex);
> > --=20
> > 2.39.5
> >  =20
>=20

