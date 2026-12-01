Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796150064;
	b=u0oDJOvxclpzPcgV15WDIisThnxh+Hi5MTfUUrsFBiX5nlIfx3Kcz98fcRrJAS4v1M+Q
	 s78b+fJ04kwxUBB4NoybtwM2nx25kEbsXJ72mUWaxOhU+QbZl5TF5L0KyNaXqwJpzIwFH
	 2eNmcNciekc+uHKGHCIE7hlSCsSIYYl9zxYVCN8Ysur07wtquO1zg+mQRJRthqLApV5Pr
	 R4PQZZGtrralIIHsIrlF1JvoA97BiJ7LQ0nLUktsD6rja8w+9rZ+odcNIIwQaUuw3P2p4
	 1lx+sjiN4LpAQEoHomxpqMazvvPGi2i3UX51iyuXsXp1wlubhsYnlQISvgHkuYSWTYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7/qWYtHxYcIkKz0uVZ/ZK7bXO9ofvyVQ3OGNa4Sq4Yk=;
	b=H/N8GF0HXqumlJs/fwKCVrbgwO1Z5HbJV9Bo0rS1EefZ88UWnGc7cKaFXS/XvNUHDJNb
	 wmE+yYsfrmUXIshhNTOI8zq1qPpFAnwp3Jsr3uZip7OUn31Cp6r9Yne7b/i3eEOt91AM/
	 LAgwV40vPtx0eHlGXorvpu73gQkSFsecquzrkyTHlDHH1/h7ibEdtoLTDwJ/TzqGRKNob
	 /YMG4EVWO99kcY/0jvTPULWwwzlhCXILSQzCzvy2++JrDePR8TTQURlp3gL6tgWnK8hZi
	 66eMWPo6Po6NtYXliMFO+oyKD8zyTUVS6giWJF1N1nuoXYLzmdmY9Jv14Dv+6jpUDgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lSj9xRfz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E44A7606A31A
	for <linux-cxl@vger.kernel.org>; Tue,  1 Dec 2026 18:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E44A7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lSj9xRfz
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55c7445cf85so2801cf.1
        for <linux-cxl@vger.kernel.org>; Tue, 01 Dec 2026 10:34:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796150063; cv=none;
        d=google.com; s=arc-20260327;
        b=fGXnDmEuVgRDRAoI+TvVyEPtFkPrAHQUEwEF3xf4Q6fhic4RqICZHsjlW/RXlLSo84
         6w/OcM1cppt1+4je0iXNMbPHyxbdbMecQiEKpsyjivzST+crw/qDuVeyUGOE0QSW6g6l
         lolduzTt2GKD6zd8KcaKV1tNg11ANytLZuWZJeM4CYmtTBmydRRYYJJp3pjcBIK8AhIW
         p0xL8i255nFGFpITRUnlJfAIm9E3GBSihwGa2daQCL/wIv5lH50prNEe3RacSV9Pp/85
         sb1NcGC82lDHt/MWMTtiR9OshGDd0cbskIWDnWbWFL1Uf9OyE/dc/Jxk77JYiXR+G+QV
         vS3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7/qWYtHxYcIkKz0uVZ/ZK7bXO9ofvyVQ3OGNa4Sq4Yk=;
        fh=te9vdqLvA4AJA2X76wHPUTPEPoDVXOKy0EASpXutDCo=;
        b=nR9iSPPBaEHTGR7MSFzSr/e6gzGKlUYo3X144PYW0UKZRoZpx4eXypS5ctW/axSTId
         jDshQhzYMNjrpQgbkZDJ+f7AW+0jTRXeQw2u48B47LosPfzhtX7CkEFb95W/3KVVJgRe
         +fgFHmAqc/L+6GRis2XO73vWtkYohbX8NJ5iMJoRX2Hvu6aZ6vdC2JaXxnu8HPScvMxX
         OdIm/EduzglU5TE26+L4dhA8didI9+faoBVAMTJ6r0DnSqU/FoYicO/ohwfh0/bUx3O3
         2jGxv6n4huf3O0HiGNEzKQ9h7BNN9yWPspNqfqQJZeSUzjhFPcFG0q5WBbKbd9z8T7ZV
         Jxpg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796150063; x=1796754863; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7/qWYtHxYcIkKz0uVZ/ZK7bXO9ofvyVQ3OGNa4Sq4Yk=;
        b=lSj9xRfz1YnGmtl8le7zxsZdI21GEcuG5Z2kJ80fzsRq4YY/5v16AxFhnx19/q97SM
         0dUsQvW1i4IUz+hCnULyLTVRaZccNZRtFI2dL+CF1ByLY49PNVtimAC/izWfIjpaJaL3
         Yjegwgfc2rHs0Qwv2RJx8YYUAG437piZEm3REkR8JJvaLpyu0nHxfUjKGycn0cJACNU5
         yCsSUyUeJslz55hGHqTFrSeoiT06j2wDCkBMLKdsRQ3SjVz+HGVDuXuU/YnVfeLDgWmP
         pDOSX/2l8TpaMDiZHJ4E2I4YICJIWwI540uXMw3qAK9hevvDbdBH+XBE0kNdd+YdF4c7
         4yAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796150063; x=1796754863;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7/qWYtHxYcIkKz0uVZ/ZK7bXO9ofvyVQ3OGNa4Sq4Yk=;
        b=1Fm0pN4RQrxULaVADvOXPbdKWpeiuvhidDB5Rkm5/2/hDybupG6yLbnXWGM6aGBjax
         zBZ2oMWDcPSY3yNjCxrHxRx7rx+w76iNT+V3ynfIFV+H0g5opZkhaGSbDX2pv8rLHj4F
         yRxCOwAYQyyZ65HQMv8E8kQU5q/1kgjlOTnvhAaYb0oCK7gesV7PyVjzJsbFtmYi/a3j
         6JeWDBAJPhv9rMU58R73yT8dLCZUYGp4qz+B2ShqStA8jolPgRAAhVzdz8Ct7ErvnumL
         w9nmaGwuxv19G7sinuxkhuOTNx9qXVa0WOwGOa1XXWAlnxP430/Qh0f438tyYBmrmpVZ
         55Fg==
X-Forwarded-Encrypted: i=1; AL+hErE0nXqfzkzJHN167SsQpKsFQ2gvZmoi16NytPK2lQSWTyOEb8fbKatH09r6DQj9t6fA+mwkupm6suc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+d9/aGHEQBManIjRGXGKZN95gIZQFyNijViiM21uwl+SEIICCq
	t0Grarp+j1E3aHOHMBLyANTQv460uctBWgnUNFt8Pywik2TIOc4BJgGjxqe16eAu6GdAtlGQM+Q
	Kr50FEmTLfQNUuXza0ABvC3ypVptvgFDEfTfE6qF3
X-Gm-Gg: AZFdTZegdV9MvGOa9Wpgdw2brRPXc3ufFT+9y4u/jirKc4vvAJlYfQcJiRQd4jaGSTV
	X+xGzfU4+C/H9nYtW55+1xRFAlwi3bAXzfjujCSR8/9JxTyCo+AN94mw5PkUT/FQhOf4kIdS5Go
	+HvshLkZUOuxeCqwZd48dg83AWrCAmg/8lMJNR2a9loShf23PbqPnU1QDZxDwL9gTKz6tbcGagT
	88PpCXZ4UhLe8R5WFIfVdBDB2DchPxVxNrEpTptTsbhTd68gV1XIB7aIe4fydixw71yJB6Mf9tQ
	tcoywKIuTLSg6ysbGXV7Nu+kFaU2Lft0MNm5EhtCuI+J4w2+5DrqxKvHg7MlZm2EEMlPihk+R+h
	bNUaRZ9CD8QJGDF45EVCw4cwGW2OtJNL0YpSgneTtpat+kRPhrsVXwBE3tFTpa0TZNjX602dC8E
	VzecBNW7As0dS7JGBFAp0c0L18PQ==
X-Received: by 2002:a05:622a:2303:b0:535:84ef:2e26 with SMTP id
 d75a77b69052e-55d88ff9f2emr104377501cf.7.1796150062069; Tue, 01 Dec 2026
 10:34:22 -0800 (PST)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130012354.1894611-1-souravpanda@google.com>
 <20261130012354.1894611-6-souravpanda@google.com> <sashiko-outbox-242330@kernel.org>
In-Reply-To: <sashiko-outbox-242330@kernel.org>
From: Sourav Panda <souravpanda@google.com>
Date: Tue, 1 Dec 2026 10:34:10 -0800
X-Gm-Features: Aa3M54qO2AtIw6rEKcvMoNp24_6HcLpRR_li3LNeB9vV3iDi8fiq7D62MFs8naY
Message-ID: <CANruzcQyDhNbeKoWigY9yTJWFzDJhSHmwbb_hffQu-Azhw3Dhg@mail.gmail.com>
Subject: Re: [RFC PATCH 5/5] selftests/dax: add devdax_discard tests
To: sashiko-reviews@lists.linux.dev
Cc: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org, iweiny@kernel.org, jack@suse.cz, 
	xuanzhuo@linux.alibaba.com, shuah@kernel.org, david@kernel.org, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 5:24=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] selftests/dax: daxdev() defaults to /dev/dax0.0 without
>   operator opt-in
> --
>
> commit 1e1297c97ec7f971120dea46ce76c41dea821f58
> Author: Sourav Panda <souravpanda@google.com>
>
> selftests/dax: add devdax_discard tests
>
> This commit adds a kselftest for fallocate() hole punching and
> madvise(MADV_REMOVE) discard on device-dax instances.
>
> > diff --git a/tools/testing/selftests/dax/devdax_discard.c b/tools/testi=
ng/selftests/dax/devdax_discard.c
> > new file mode 100644
> > index 0000000000000..4fae31b186d8d
> > --- /dev/null
> > +++ b/tools/testing/selftests/dax/devdax_discard.c
> > @@ -0,0 +1,250 @@
>
> [ ... ]
>
> > +#define DEFAULT_DAXDEV       "/dev/dax0.0"
> > +#define DISCARD              (FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SI=
ZE)
> > +
> > +static const char *daxdev(void)
> > +{
> > +     const char *p =3D getenv("DAXDEV");
> > +
> > +     return p && *p ? p : DEFAULT_DAXDEV;
> > +}
>
> [Severity: Medium]
> Should daxdev() skip when DAXDEV is unset instead of defaulting to
> /dev/dax0.0?
>
> Because devdax_discard is registered in TEST_GEN_PROGS, a default kselfte=
st
> run executes it automatically, and discard_reads_zero and
> close_preserves_data overwrite and punch holes at offset 0 of /dev/dax0.0
> without saving or restoring existing persistent memory contents.  The sib=
ling
> test tools/testing/selftests/dax/dax-kmem-hotplug.sh skips unless the ope=
rator
> explicitly opts in via DAX_KMEM_TEST_DEV for this reason.
>

v1 will have this fixed

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130012354.18=
94611-1-souravpanda@google.com?part=3D5
