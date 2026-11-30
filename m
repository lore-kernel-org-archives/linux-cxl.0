Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796062122;
	b=vbpNV3Hg5g5lMB5/zeLHfnc4yhzuafO/IXQ7cCwiyUu50Q2LT7RNe/Pu0aJ5q+YFoDpT
	 883sLMtVWdoOuih6h0UrR3Ozo5Gw8jDd/RpALTov1caODfmFCYcEF1pXf6TjDHIJVSZj4
	 2CHejP/2dX5Z0VUI8jc9wwEZfSS0xw1OQ3jwXQxuML9gdOxBiEDVweHHhz57mBDzWM+Jq
	 B4yn0oYzW7dfoOwk2r8Om6TXIjZX/rbRFrNtX3Fk4wdjbc7PZpMLITQSSXiLGW+FbbbEs
	 2WAotg6jY7K2AIBTxFSY6EbbKjqPCPC1a7plVxtrSqJ6F93vM7OSfJ4Fjv7jvETH8Nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6jd3s1ZB7GXbJzgEe2UUd8Y+kVPeTLX2nl/67s4Tj04=;
	b=bKB+2dagxqND08cY+QTmpV/STmL92wg0a2WhLt8yyrZD64MTd31YTBtmBCiNw/5SBtKK
	 fKX2zjAgDfLIPEYIlvbbE6uOIFvxWuVzK15/6NYt4hCKwkwYPLjzKVrsdpA78sb1/DAMC
	 0uDbLdF1C5sz6fI7REqL9nuUVaxILapBRidLOKqVLOMbOhqiXCDIBRcvwBLCZV2XDbmhp
	 VIaLkTWUmG8SQAbUt1EyCaBrw3biNDFojqYAT5e3HDLFjdYm0WTUxPOVlKDVLrSkO9w01
	 M9iCnwENh5fvqstPn4Dmt3sp9nDGBMVHCmFax2dKnPRBTDKbb2qtUiwLPsVgFCnqDaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HYtm3YH4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D1A606A32A
	for <linux-cxl@vger.kernel.org>; Mon, 30 Nov 2026 18:08:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25D1A606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HYtm3YH4
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55be673e029so2431701cf.1
        for <linux-cxl@vger.kernel.org>; Mon, 30 Nov 2026 10:08:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796062121; cv=none;
        d=google.com; s=arc-20260327;
        b=pVgCsmlBnqwEa7fNh5f7ZyD0Ey6sGc9nN9xzfInSHkrjd4GBBHPmd5OCW5gpXpVhxO
         kBP2hoDnzbDSDLYjOezvbAA5fFduFy3rZ3KE6x9MS1IxbwPf4+eYTaLinRAOm3Yz/hC1
         vuXKEsXxabrJaTUAIhbC4ZnFADPROGhW7+0YN9W0k53YLiOLou2yUR1qGFtJCc36VMP5
         XlrcBxOqU6HKbztqb6Esy0vF3yFsy0XBoPo23yrkLhnibnhUZK4WaO38zsfTW6MzAbVj
         fETKRRHQRb3O/QptF8dhGIecv5w02ZrTlyrQsDDzISm+EnITqNPLy7ehYgiWGSzifvOd
         ZXUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6jd3s1ZB7GXbJzgEe2UUd8Y+kVPeTLX2nl/67s4Tj04=;
        fh=qQWtb9roq+2ng7s8SJ4kDw2QmK5rTgz8vuS4OqSphy0=;
        b=ntrsW93rtnOYL+tpOYwfMwSi5jCqOHZMJ6OlWC2TRKiyIB3yRysxIaCV34XSvUP1xp
         SVdkm21LKQIeNgVm74zCVWVCBiSpXNzE4CUEEY1WzzEM93SwH6ZPFemFHh/UEX0Ps7FN
         kq8wsgJJXWBnuhgSz7snL4jh90ah5kntzDVpSVLxhRl4H8ePPnSH5nMXVoEvq8MpJkct
         Axce6TBEjiUTYT3Mp99bTx4UL//x+MfdnUhvHXrfWFUpD7PDWWCKrdFuHmZGU0mN5l2N
         j+1AZo2tceaX3ygvP1tlqOlTbZyKutjy3h7DygU6vUzBwSND+epKBVOXpvgFue94etRu
         GTZg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796062121; x=1796666921; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6jd3s1ZB7GXbJzgEe2UUd8Y+kVPeTLX2nl/67s4Tj04=;
        b=HYtm3YH4HyAYK9qFUZJ+C6+JlCEFYoSVZPnRNp4vQzvGIumXiGZEGkKZx5lwKbcCgl
         5YLktcWmzAEibDSGReCi9MUyQ5coNMgRWGYPRMWhQ3UievCFu6a7/arc3qpYe5bgrWZb
         ZUC1of6DOTALX3ivVmxxxEOPhgaO7JmwCFrX0Dz0rJiUFuhUcyySz1W7Mxxb+FzhEhH/
         a5poJh1tfGXdetlpl8VcD5PXOe/cypnoXi8u/SZ92+/KD50pv8+Nc/GHNj0x1lgiDpVK
         FN/KSUFabxLM+nVE/OwrFjzMH8dinam0MH1tZnL3t1QtnbyDsvpn5fpBCN5bmZXkNY3Y
         ELiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062121; x=1796666921;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6jd3s1ZB7GXbJzgEe2UUd8Y+kVPeTLX2nl/67s4Tj04=;
        b=V0zavJqbLS+XN+kpQIy7c5nfwz1RmzUzeOegH+lpyBhOA3V9jHIodT36+c6mwcjHoS
         ujaGb153g6lnTVdGeTz0qDcducgiHal3ObHLCpTr0hyOnOrtY8w6fvfN6tA5xVicu2Mx
         Tpir/J9OemQG1vAh/FOIn0q9OxE9ABCUBIRseTFKUo0ARQ5aVqWCJHRxQlIBsmax7X4z
         3ezDYiTYKP7HKu1N+eRdMpj/WoCyXi4nlkeh+Bsiceo8vk62753lg3PqwkUQqIfkIePN
         tU4XQJ9/nKZmNB6CbaxD7zoW1XBgSvuNCZcum5FJ1MruhL7fEF+3oj/DuwrSg9E67Tnv
         4vbg==
X-Forwarded-Encrypted: i=1; AL+hErFwg9FTYeElsmI4yFcQ+fqg11S+E6B9RXqSAGD30lRxI7LWGJKBF03C9YcO8uCDFs5RmJ+5OfOSi0A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9NEqi9+DJ7S2UBAJDve31yhjlcNlQrdA3I0v/RPKnJk1Sj6Qcw
	L6+vCzkb9eS3rp8FN6TZr2kBs+NfU57MqPVrdZoUdH/LvqXbcuiaFQXxyk9VViHJV2AZaN9xY/u
	XuTLlPJgNStSKhkmzttXFp+V/Upxj+x6Ht0ekp2k3
X-Gm-Gg: AZFdTZdLjDrdJfQJTxvyCxhaaxhB5TIpeACEd2HrGxcWrkhJB56nI9cSMCfecVOM1OY
	xhZrZGolJ0V5bpm4AQPxNkChNFEfdIiC6DXPmvPiLLl0ocQj0HVNwB5HWk3xC3pZz5yr/8BacV+
	5w5mu/owBJEyREgBFRA22NWtQI9Se3X2w6bNRpiAvqH3IU9k758Fm413JbPXsSCEAXMXH7vO15r
	wOa/+rqLrTOlk4eqtUgP3DD3K2EfchNuibpF67iyO1gMvDpa0KRGCKUkT4T9DpJC90hckztRGsS
	DHI8V7k8srl1UoxoQ6ts119/e+BQXLUibhfrsmQAq+jNynyYXhM73qHJN4tUjeam8BLRgYRNlBw
	c9KIvCr2fEW/CFj96cpszCM/cGkW2H9RqnyeRLWU8q1DD1iTBAo1ql493JomSvtjvjOznvLbU36
	lEdNgpjkawsHc6SDa6O4fuu6rkqQ==
X-Received: by 2002:a05:622a:1b94:b0:532:eff8:3491 with SMTP id
 d75a77b69052e-55d89075962mr145463541cf.14.1796062119844; Mon, 30 Nov 2026
 10:08:39 -0800 (PST)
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
 <20261130012354.1894611-4-souravpanda@google.com> <n46owf63uad6fg6bk5c7c4vgshp53lef4axpffr2u25zzq34rw@ktwndrysdldi>
In-Reply-To: <n46owf63uad6fg6bk5c7c4vgshp53lef4axpffr2u25zzq34rw@ktwndrysdldi>
From: Sourav Panda <souravpanda@google.com>
Date: Mon, 30 Nov 2026 10:08:28 -0800
X-Gm-Features: Aa3M54rOjEDqUXZo4Ytyw0SRN3fTUyxnJOc-6E01gf3JAZXQ7EIf1tg5rnEUnBQ
Message-ID: <CANruzcTZZhrkmczVD_gEG89odJ7ahBBOZEr_nsd+R+2vyvPJLA@mail.gmail.com>
Subject: Re: [RFC PATCH 3/5] vfs: allow fallocate() on character devices
 implementing ->fallocate()
To: Jan Kara <jack@suse.cz>
Cc: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org, iweiny@kernel.org, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, nvdimm@lists.linux.dev, 
	linux-cxl@vger.kernel.org, virtualization@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 5:55=E2=80=AFAM Jan Kara <jack@suse.cz> wrote:
>
> On Mon 30-11-26 01:23:52, Sourav Panda wrote:
> > vfs_fallocate() returns -ENODEV for anything that is not a regular file
> > or a block device, before it looks at f_op->fallocate.  Let a character
> > device through when its driver implements ->fallocate().  All other
> > character devices keep returning -ENODEV, and since no character device
> > in the tree implements ->fallocate() today, nothing changes for existin=
g
> > drivers.
> >
> > The first user is device-dax, in a later patch, where punching a hole
> > releases device memory.  An ioctl could do that too, but
> > madvise(MADV_REMOVE) is implemented by calling vfs_fallocate() with
> > FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE on the mapped file.  Going
> > through ->fallocate() lets an allocator release part of a device-dax
> > mapping with the madvise() call it already uses for shmem.
> >
> > The permission and sanity checks in vfs_fallocate() are unchanged and
> > still run before the driver is called.
> >
> > Signed-off-by: Sourav Panda <souravpanda@google.com>
> > ---
> >  fs/open.c | 8 +++++++-
> >  1 file changed, 7 insertions(+), 1 deletion(-)
> >
> > diff --git a/fs/open.c b/fs/open.c
> > index bb484b07390ac..0f31caf9e7597 100644
> > --- a/fs/open.c
> > +++ b/fs/open.c
> > @@ -321,7 +321,13 @@ int vfs_fallocate(struct file *file, int mode, lof=
f_t offset, loff_t len)
> >       if (S_ISDIR(inode->i_mode))
> >               return -EISDIR;
> >
> > -     if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))
> > +     /*
> > +      * Character devices that implement ->fallocate() (device-dax use=
s it
> > +      * for discard, see drivers/dax/device.c) are allowed through; al=
l other
> > +      * character devices keep -ENODEV.
> > +      */
> > +     if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
> > +         !(S_ISCHR(inode->i_mode) && file->f_op->fallocate))
>
> I think you can just add S_ISCHR() check here. If ->fallocate isn't set,
> we'll return EOPNOTSUPP a few conditions below. Yes, the error would chan=
ge
> from ENODEV to EOPNOTSUPP but I don't think that really matters and if
> we're going to support fallocate() for char devices, then better keep it
> consistent with e.g. block devices.
>
>                                                                 Honza


Agreed, that is simpler!

I was trying to keep the errno unchanged for existing character
devices, but being consistent with block devices makes more sense.

I'll switch to a plain S_ISCHR() check.

Thanks for the review!
Sourav

>
> --
> Jan Kara <jack@suse.com>
> SUSE Labs, CR
