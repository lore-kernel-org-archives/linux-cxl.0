Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797488843;
	b=ik2FNbDPUUKD2cRbCwchKWuwiwcbQsaO/GFYH8jWRGbkLzuI9lGzNW8l2Q7eDcuzyU3x
	 g4I4rdvcQTVZ89aUKAuvJMuGcCI9gs80EDXSY7FXLwo2N0FoXrnPfbuvVAgKZ+brXLqRq
	 oOhLoa4Tb3qvd7IYKY0wk5NVyo7kwoND6m33r0GTOEHku6FVmPczplbubuqMeznmgyjQj
	 3T9BjRf+cNvVy7H2uj5ieuivk2XyLig2SRZvWLwxTG3/GCgPxsH1cjfr1Bp7QxB47ISSU
	 87kqCe+UZxFHG8WrtGOcRNFLh73nXG72XQB2h6mFPyCirVql9Z1/o48W1byIQDjlz8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bg9NoiAgbY8CIPbfKEi1g1JvyqjNtW+eoKCPIvJn0W8=;
	b=crGWPN1geNoCvO33ed357XNRP1lCS/PbEHlquv8frS5N/NfQOl/TT3uuIZIM6AuirtYn
	 AQRlj+OHW3vvDBSB9oOzCfBN7QmuiN1KTFQ18NDECrR0Oy60Vc+K5CRORdQFqDmugxQan
	 d6YWovEz0TMO9Srx41ONNYzF4ldMVVa/QshFKT5TUUQZIXrsxzF248YxV5X0w8v2i+CZq
	 wwt2WxRO/2w2lrOVizG6GGoAo+1enCqRWjoWTQBjHqRewbm2nbAtCV3WE83DDRmk0nQni
	 vG9vkubiF6p6DsTcGlWTRvb2BFEWdi1znlrFxKSI6BhKvMxUNjtSA+umRSUmnDtKN7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SvMyN2Tp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7521A606A322
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 06:27:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7521A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SvMyN2Tp
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-56020306a65so169441cf.1
        for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 22:27:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797488842; cv=none;
        d=google.com; s=arc-20260327;
        b=iWS8l3WPiYCk8EfoajSbQWSvBX8DebqdzSPkzus/TVO0XLApKHY8G/ZK+k67Q+uHHL
         uJeJH+x7NmD8kLeQy1K5M3ThpmRhm1Xwqb8/el7Zh6kfevoaiRhTBU5wZUWdEEZCJx75
         yRD54qRB3jpalwCvtr/48rkBwdA4t2wFdqYYTwFLm1LibMY45QB5HKZI3CeK4CS/1tG5
         V4a85+CwUhzS2PPynrSte1+iqzfKp+8ub7s46vehHQncMmo7zn3XUH778oZXzW/eNFLH
         U0UvezAn0v5lLdw6bdX40oMyNm4T4dux2VKqiOM03r2irly2joGhQmQ/TSQGjmvOxYZk
         2qVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bg9NoiAgbY8CIPbfKEi1g1JvyqjNtW+eoKCPIvJn0W8=;
        fh=S2WM/L8kwvddX2q9TeXbXv5V4WogsdqFj+7DZv9ekOE=;
        b=DTujDTD0HZjjl1UKexQEUlDpFvEeD+1lLX58bU0Ol2azXdwJP4SOCJRIByXtpmZIc4
         yUMKPnI7lKi1Qy5ITadVlKmoWYztgdEBg9Kc3nSf4TDqQRRIH97mXFO/cImJX5rdJVfj
         46MF85pt/1/1la5ugM/fhGhPQEtpn7D2FIzVCCVNWU8e31gr5THJny5zDhcEV4h8CwBN
         4F7463FuKJn+VdJrR5l4gBbQpuqECkfe9o/3I5EMIPcz2tD8aMpCFJbvDakvN5MpJd7W
         M8l3jpl72LdGBvzc5Dz0kZd65k2NTybAXtlpB3pA6AZGqWsytr//0qNiDfZwpSmWRowR
         m7vw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797488842; x=1798093642; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bg9NoiAgbY8CIPbfKEi1g1JvyqjNtW+eoKCPIvJn0W8=;
        b=SvMyN2TpfcSYpoxVOYj1IdjNa1wqRaGglJBqQxfI3Pk5+1WRbXVGQAU1vai0Ec2++I
         kOgyAVURPSu7V0Bmt8NqN+6M6MGE4fut+4i/935dAZ6shj4KJvoPMl7IBP+6tV5qKzi2
         1kW6gBx7IZEgjlCBrJHJkKqCwk26VNA3XkWMtxZ9DhCoUzySQT4Po+jV1wbcQQexdAY7
         BT61dHujZJ68CwQm9okiK62WEGEa/FH+/QoDU/ElyEj/rgFY9PJU0H2+xCf2IBBG5iVd
         l+X19cVA7V/srVdYOoR89wi4u2GNV3QYaLx1oMwOqL6ukg4YRBWkPc71ZwO60rl4/CDN
         Mufg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797488842; x=1798093642;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bg9NoiAgbY8CIPbfKEi1g1JvyqjNtW+eoKCPIvJn0W8=;
        b=injIqqWfIYwX4YRRvqAnvkPhFYgKzHQVcceQ+f2PRuhTPQRrGIAkXG26+e+59z6iQk
         LH6na9cxMex5o7Yo43kURRh6mSH/B9FuVxguvbbUd8a3k180s8/kQ6JJ3JcwnH8/jPRL
         NFLanDQqJbml6LwaObrvCZstNRcpw6bLmxWVkYhR2JLPv7UMH+KSMmAXbiFE028Fek3F
         ies5/1e4pAHyLd5IblCgRbI8WBMrLwEsBRnOeHCnKwJGm7TfjcXVJ6PF++LiDrnjTE36
         W+4QL+8l+WXioRT4IVC3TaKNAaat1rHT3Eo4qNlwe6x27gKYaKsUMyNCiyIyWHK5Rihs
         +HUQ==
X-Forwarded-Encrypted: i=1; AL+hErE/X315ICXO3knD7v8gnYtyLt6YZT1vP2ICRRUp9hgff9mqxiVdaDnFLV9JhboLXAng+Y9UoC63m2E=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4JBY1t321NGEJ3qwq/m8nf46SNwhSatLCi7mCIAiJxIrmKiHa
	bvPF28sYjuVy0CfNa6ICMJ6cGZ5LJcHZVh21qjsXQlvCuBfbI1vQ5hKkzRi4gLFTBB3coeayQ7N
	sNm89z7+3F6V2MuRGfeZ2EJwQM1vkJIOoY4/+hnzv
X-Gm-Gg: AZFdTZdvQC96LJ+yj8h/jMKeWN1kF8aDa1cUFC3IW1k9uMVVt82b27Luqli/7uIKKDj
	sFOpmAsTCL5rku7+wrQ8fpwmRJZl92GXyBvtGVevESGMBwrnvyPm3UUo6fvrMrGzhUVtLgEMD1Z
	/AuPDPzXjv6lvzWtxbVtwMT+PQrfOMy8FHsA5zDnaQ56A1g3JrbL8fEdVJRWxfaWNGJMAKvcwse
	Xfx6ExrqypzxJzO5b6nyWSRTRP3LTqPOz6CL6E93dRbkD2ddw0+AoZhgotP5HQtoLYqIQSiKTlD
	nDLC860YMBnUtVJsuTwqf46I40v6JDDV3fsiD7cifjzsqMvfCK7dX1n/z81KLqb8SDWEWJxMwcx
	KqxnsoJb6+bqy7/jwKH3t+kO0/CxtgIoSWBGShz0DHgt25SHNEVas/flh0bCqaNsXuAYV4jw+iF
	0MSrUdWgdUxVy5GkMs1WrTIO2nxutsAJpk9SEmEhqDJ2kXrfqWh11Oo9vInbzvntI5BJcH
X-Received: by 2002:a05:622a:5592:b0:560:2907:1a80 with SMTP id
 d75a77b69052e-5604a1c03d2mr7489861cf.8.1797488841892; Wed, 16 Dec 2026
 22:27:21 -0800 (PST)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com>
 <20261214030448.2826328-6-souravpanda@google.com> <sashiko-outbox-269889@kernel.org>
In-Reply-To: <sashiko-outbox-269889@kernel.org>
From: Sourav Panda <souravpanda@google.com>
Date: Wed, 16 Dec 2026 22:27:10 -0800
X-Gm-Features: Aa3M54orp5QOt8cXYMSLfbyz80qV50ZkBHz-7r9iUZnkxdxb27Geko1w64Ont68
Message-ID: <CANruzcQFt3U5emrAM5fDN840sO7Jdp6iR5A4uJrJO7TysKSnYQ@mail.gmail.com>
Subject: Re: [PATCH 5/7] vfs: allow fallocate() on character devices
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

On Mon, Dec 14, 2026 at 7:05=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] vfs: vfs_fallocate() enforces hosting fs s_maxbytes on
>   character devices
> --
>
> commit 6d13bf4529f92542a200a3e47ccb0d1a3df67cb7
> Author: Sourav Panda <souravpanda@google.com>
>
> vfs: allow fallocate() on character devices
>
> This commit allows character devices to pass the file type check in
> vfs_fallocate() so drivers such as device-dax can implement ->fallocate()=
.
>
> > diff --git a/fs/open.c b/fs/open.c
> > index bb484b07390ac..95ae2d2c1f075 100644
> > --- a/fs/open.c
> > +++ b/fs/open.c
> > @@ -321,7 +321,8 @@ int vfs_fallocate(struct file *file, int mode, loff=
_t offset, loff_t len)
> >       if (S_ISDIR(inode->i_mode))
> >               return -EISDIR;
> >
> > -     if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))
> > +     if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
> > +         !S_ISCHR(inode->i_mode))
> >               return -ENODEV;
> >
> >       /* Check for wraparound */
>
> [Severity: Medium]
> Should vfs_fallocate() enforce inode->i_sb->s_maxbytes on character
> devices?
>
> Right after this check, vfs_fallocate() rejects requests where offset + l=
en
> exceeds inode->i_sb->s_maxbytes with -EFBIG.  For a character device node=
,
> file_inode(file)->i_sb is the hosting filesystem's superblock rather than
> the device itself, even in drivers like dax_open() that redirect f_mappin=
g.
>
> If a device-dax node lives on a filesystem with a smaller s_maxbytes (suc=
h
> as 1 KiB-block ext2), mmap() still allows mapping above that limit via
> file_mmap_size_max(), but madvise(MADV_REMOVE) or fallocate() on those
> ranges will fail with -EFBIG before reaching the driver.
>
> Character devices without ->fallocate() will also return -EFBIG instead o=
f
> -EOPNOTSUPP for offsets past the hosting filesystem's s_maxbytes.
>
> Restricting the s_maxbytes check to regular files would leave device
> capacity checks to the driver.

That no longer applies in upcoming v2.  Following Christian's review
it goes back to letting through only character devices that implement
fallocate(), so the others get -ENODEV before this check. See:

https://lore.kernel.org/linux-mm/20261214-punkrock-befruchten-wahlgang-bd0d=
71b822a2@brauner/

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214030448.28=
26328-1-souravpanda@google.com?part=3D5
