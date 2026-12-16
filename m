Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386355;
	b=IY/jgp6FDgOA2eTkcQxvZYLApz1S7nu6Qj2lDaCx5YVrpIa+gK/kurANZSsYkSjCKplm
	 fQ3Nx2C9luBo8p2KSQiwIUST+yloT/ZYWxrR8RSg/Cynn8F7foWUUiDxlkVP7S9PIc3uQ
	 OGO+4vshPcD1PX/W5txunoK7cWOxu/iGyLTrtYZrXIAkFTifttxQDbX3z//R645VcLWj6
	 Nlx47Ejkr3XOa/V+ufKbav0ZObbLScduMBzVTGavGPdFMELu2t1wD/SZTlhg8cD+B53kg
	 kpQVIYNMQ3imUUwHDefT0r4Er2cLDlSusyXbRVPOzNoD/A/gwJVasRdfaMQKuHH9lQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386355;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7bEc8Q1TAguKh7LZ48zTwuOvz78MblTGp6btok0pt9Y=;
	b=VSIIRiq7F9QdjDvSQ0X9T0Ruuz428MDQZFyT+q5ezFsQT8pGEumHn0zvNBfSlqWqcTRn
	 C0yZEYonUew/CouXed+wISGrM+hfQ2bsMaV/I84WRJUS6zq317ud7vVzUsLPpVWajJnnf
	 +6su/33OM2oXdabxe5wpGt7OB/D7+4Ls2kiH5HQJ4y1zCCfmJXd9hClgxi8mSCsGj0Zs+
	 sxlrqkAOipGsDmGbjEr+rN9jSTN2qISyKTGbI43wuyhceUKkgoPgwJ/UnRNlDT83zGgZM
	 TxXddt76D1Q4hXXz9RMBbC7OuZ33wStbDZdMeaXnqoM66AXP3051pLdSoJod/LQYqHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfPASoqU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E891606A31F
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 01:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfPASoqU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0F681F01562;
	Wed, 16 Dec 2026 01:59:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797386354;
	bh=7bEc8Q1TAguKh7LZ48zTwuOvz78MblTGp6btok0pt9Y=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=mfPASoqU4oSdieBgn+HQQEILwGQH33Du7EgcBQVz3b2e+pNGGySIdQ+6nPK8kY6Ce
	 3aOOPGeazypZwnkjbaNRctYKrs3deZz/WiTtPLlYn8AOXDpbKJD8qf35rQTH1hDOqv
	 P7IzgkJ4+HTRFbitBUZ26ZkvzAbZpAb2PGK5eJNzhBUn355f075Tk2TLkXVk96nK6Q
	 kN7lkeB2/XUdVovi6jqfIzqnEd2NnFMNLCTf6IQYlX93UYhbExd2ENPOmN9VdHzIsY
	 caABLS0D1ltfgKJ+1syhM33db1NAbOBlVIWlAdrOF04MJoV0xwho4A1oZhTZbhOp54
	 HQ7nPObQa9fdg==
Message-ID: <sashiko-outbox-271838@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 14/20] Documentation/cxl: Document DCD extent
 handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anisa Su" <anisa.su887@gmail.com>, linux-cxl@vger.kernel.org
In-Reply-To: <20261216014157.17959-15-anisa.su887@gmail.com>
References: <20261216014157.17959-1-anisa.su887@gmail.com>
 <20261216014157.17959-15-anisa.su887@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 01:59:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] cxl/mem: cxl_mem_get_records_log() defers DC chain abort on
  log overflow
--

commit 42c8d4d396304c4ef208c0b4d880d49266fb68ed
Author: Anisa Su <anisa.su@samsung.com>

Documentation/cxl: Document DCD extent handling

This commit adds a "Dynamic Capacity Extents" section to cxl-driver.rst
describing how CXL core accepts, recovers, and releases DCD extents, and
updates maturity-map.rst for extent add/release event handling.

> diff --git a/Documentation/driver-api/cxl/linux/cxl-driver.rst b/Document=
ation/driver-api/cxl/linux/cxl-driver.rst
> index 212df4fb8d634..ecc08a3e2bd17 100644
> --- a/Documentation/driver-api/cxl/linux/cxl-driver.rst
> +++ b/Documentation/driver-api/cxl/linux/cxl-driver.rst
> @@ -654,6 +654,191 @@ from HPA to DPA.  This is why they must be aware of=
 the entire interleave set.

[ ... ]

> +A chain that cannot be completed is refused as a whole with an empty
> +Add Dynamic Capacity Response, so that the device can reclaim the
> +offer.  That happens when a record cannot be held, when an add or
> +release record of a different type arrives inside the chain (a Region
> +Configuration Updated record is ignored and leaves the chain as it
> +is), when the memdev driver detaches while the chain is open, and when
> +the Dynamic Capacity Event Log overflows while a chain is open (see
> +the end of this section).

[Severity: Medium]
Does cxl_mem_get_records_log() actually uphold this guarantee when the DC
event log overflows mid-chain?

In commit "cxl/mem: Read the extent list when the DC event log overflows",
cxl_mem_get_records_log() only sets resync =3D true on overflow, clears the
log, keeps looping, and drops mds->event.log_lock before calling
cxl_dc_resync():

drivers/cxl/core/mbox.c:cxl_mem_get_records_log() {
    ...
		if (payload->flags & CXL_GET_EVENT_FLAG_OVERFLOW) {
			trace_cxl_overflow(cxlmd, type, payload);
			resync |=3D type =3D=3D CXL_EVENT_TYPE_DCD;
		}

		rc =3D cxl_clear_event_record(mds, type, payload);
    ...
	} while (nr_rec);

	mutex_unlock(&mds->event.log_lock);
	if (resync)
		cxl_dc_resync(mds);
}

If an overflow drops the tail of an open chain, cxl_clear_event_record()
frees log slots while the pre-overflow records stay queued.  A new record
of the same event_type on the next iteration splices onto that chain in
handle_dcd_chain_event() and closes it before cxl_dc_resync() runs.

For an Add chain, cxl_add_pending() can then accept and online a partial
tag group instead of refusing the chain with an empty response.  Aborting
the open chain when CXL_GET_EVENT_FLAG_OVERFLOW is seen, before clearing
records and unlocking mds->event.log_lock, would prevent this splicing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216014157.1795=
9-1-anisa.su887@gmail.com?part=3D14
