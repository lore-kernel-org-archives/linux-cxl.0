Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797273317;
	b=ulYHp2bRPtGliUa6xJYciTXNz7SOfXJosqqOIBaLOIcEYGKDsLbiQCkvZDBjUdN7aPmw
	 UUvhg4ZpL5TRU5FMaYsN2wNXMNSKDrdgR75PptSdLiGFKaEn8sRR/XJ6WetBPBwlc1WMy
	 ZJ+f5nk9dSyO3qBQDbw2noN2ZL4WRPDh7mDtsOrCyIrq2qfnw8uX4Gh8kSV0FBZHyWz4g
	 DZjf3tLqum2aF0mH6nVWz4YKWmX1lk3/1abCOs8wIW6ueW8znKQzuP5nco4FpCalXqHNp
	 aQyRux8Go1oWDD451FWKB6H65+48FawyCnC/yqv8AW1VcwLAAWG8lRZmqGNEA2JDNUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GZJu7uK2oshbOriTMc+nEUNgKFRf5ftyzfGDEAX6hfc=;
	b=xgrmrL81AQzsjzTVwHwFVfm6sB4bDa/I8fQWPPoSYmjZB8cn0gvd1Tn9aEFZ1CBcqZQG
	 slJr0mlFXczdMysOci52+fDSooUUg9i5OR6MyFSKLcjJsxVwKpWQI6mDNrqPsAAm/i5c9
	 yyoloLPps4F78bOgF2rhMbJZNWWXvpOCMN1loeNin0xoC7G7EwdDqlZPU7nhmfY/ibY/U
	 SFxLJK5kiwVp90dtyDeq59yHYgbwcM/PhGBKqyYQVwCB7psTHICiOytFe0Hun1lARGSwZ
	 uDPTqRep30ngkgpZA1qUPTHyVne/KGMOhRXNjxHxqRsMCm8MU5v4v8NkI2NP3Mg+FaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i+0030ti;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFECA606A33B
	for <linux-cxl@vger.kernel.org>; Mon, 14 Dec 2026 18:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFECA606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i+0030ti
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-56020306a65so16781cf.1
        for <linux-cxl@vger.kernel.org>; Mon, 14 Dec 2026 10:35:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797273315; cv=none;
        d=google.com; s=arc-20260327;
        b=nFLWNa6QB/AWKE1l68gKEIzPYejOJiGMWhTlKNpL+oVALljizJbILkkWSags/X/guB
         S1UFEPFri0v06SpC0BzGfAc7cvep5PpQ9IcMrTA3ZMYIAqIQnH1kyJRfU+gx8NqbIKO0
         HZ5MIP8D+BoODauC6FfGBUOgWfpIMSHAIgbrcECQEtuAdmIMDFvWsjBTgAsfCLyive81
         kReGHrHjwV8Rz24hGUnnl8ThwOWXqvKLrZ106y/RdUULz5KzU9oqB8DfJwxYf/dP539q
         4blKs6pDVwhdwRDZWF1k/OvCw5xQokYGI/gyTFlO1iMfipJnvO17dgCXNUU4icyYp2pv
         3Syg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GZJu7uK2oshbOriTMc+nEUNgKFRf5ftyzfGDEAX6hfc=;
        fh=0UwRoM3Zo52QcuydJbb7D6BJgxOJ+R4d4xetDUuSelw=;
        b=MnxohBsblFyBSVQj9F9/Aifw25jpjGNChIhHFKmJkorDQK3i4rBV5C89Bs8oaXRDOg
         Z6Cd3OL06IZB0npZ5wTHls2mthe55Loot7soDmBkqtW/5unyJo82MVnfB34T0aXNmOsV
         lu4WiHmlVBrF+L8ByjVeURAvu9Jg4YB2cQrys25js95y7tJyS6eXbtRsmuBHqAs+Jq7f
         e4QjmxYus00j4VMPyrRYJnJ1Gv7IeJip6QxYRuTX8RnTdY7QUdEypvIbxemG3XQ2e1rM
         iIxQREtfDY+cGCLrP3ct76R1y0Ak1UHpVya0Eq8mQA9wA0DEjlWyXioQDn9bTTe+DqE9
         xnLw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273315; x=1797878115; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GZJu7uK2oshbOriTMc+nEUNgKFRf5ftyzfGDEAX6hfc=;
        b=i+0030tiiicVcOa2tfwfKqL5crzcWjwAByG4/HjpYeJbijFNy82t40MnNWajGHv5tA
         nvtXJdYg6Gc3ta/q2Ru42OVYmlN9q1MWF7zn3ddK31korR1RTv1GDkxohuNaiFpKJqCd
         6eun9PaZeDz77qAWUgHdfuGpXEoCuCObwiDKRo+oP7RYTpsRKOMp1BbcNAbxyDOG7T06
         55xRJOIDzAKHIyFy1EsG7as2D3dAciq2DL0JJPZvfr77F0yYpWLA3erSigk4fI+lmc6S
         C3Ap3OeFNYFtWi+DS3SQ9i2bpLLfUOTASHGdy4i1fgVzpeSsmVgSK0oL4EEGfUcPP8WI
         GU+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273315; x=1797878115;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GZJu7uK2oshbOriTMc+nEUNgKFRf5ftyzfGDEAX6hfc=;
        b=TIXNclZo6ZIqWp77S5IaTTwBIa2ol2cmvWYLzc3j7pgfjmrMn+9ILHNgahSSPSJB0b
         +45qd/WZ5HqxqxknGSAaWLUU81r6g3fDlOx8H2IyUe4t9t5xmfuaC8c4as638+uLNzxD
         i0cQSexbZJCPOiyyNxeaRnYF/uxsDqzC9IftdC23S19gy6HnsZEicfjmzOmrq1+ioCsr
         yjI0PanA+5iTW+TOJTkTjLScsnaGcjBjJm4wxVeFGy9uXcoqntZmzuYbbysHU99oEp8g
         +mhJ/3vxe9xYS3E9t9gT/RR1+guoP5VDtzti4vInrt285fp41AD5OR5JOIvioYR7uxti
         d6GQ==
X-Forwarded-Encrypted: i=1; AL+hErGkz1cArh5O3nwYcHcsS8KMpIe+5ZgwIf6y5OQ+WEG6bQlFti1oaJftzEOk3wugTrqgPjEhSuthvlU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/aB+rwavSfg7MQO8oZQT2LaOEbGYOd1pIanb56T7dU0jvFxSG
	Y0g6WWte4HiYnNAS7CYQUj1vmeYfvEj0sjSyaT+2lS03RSbd4mATXumOlAyH0+Zz8KVvudTN6Ap
	QnOfj6l2zqDViL4o4da2LahakgX+tOFvwcazliGPL
X-Gm-Gg: AZFdTZdDraLNs+62hfRQAvFUObQrEnt9kAZoBlHak0vGKmlzFxarlZLn2tIp+0btHCD
	/S8JpgvZeSzulBm/aZFRJ32kk1rloeZqFxl/eEVtjowCdxvfI1zscApP5Gn2SAHNkGBn9hUB4oc
	nRPVkq8NqZlXq5Who+pgEUhvikUCE7cc0Z7rg+QZrLWtUiNdjeeHfbiT62rdjdmdgCIK4Dx8fuZ
	u3fk+882TtOHV2g9e8P7d0+jfm48WN0HFfJYUQ6fb9USq2iDCFEpmtkR1YQP8cVKgq0+G54sPJd
	FhQIsvw3XuVzlmVQIuE8L0afe4yRfm59I2Gdca2Nk3sspNlYfEABhuC4FjXkFBCHWu/S1G4o/LN
	a6q1hMYgD/eXURxygl8QTBb8G2lle8aeJJ8MXubsgCZQLPK2vYfq2m7VC/ffH1wSxl0F4UArODa
	MaTE9O06xYihY68hgLaniS0m6/locRkLPSbbHu5CTvpvQKEU4=
X-Received: by 2002:ac8:5c94:0:b0:55e:36fd:9305 with SMTP id
 d75a77b69052e-5602f3d369emr252671cf.26.1797273314162; Mon, 14 Dec 2026
 10:35:14 -0800 (PST)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com> <20261214030448.2826328-6-souravpanda@google.com>
In-Reply-To: <20261214030448.2826328-6-souravpanda@google.com>
From: Sourav Panda <souravpanda@google.com>
Date: Mon, 14 Dec 2026 10:35:02 -0800
X-Gm-Features: Aa3M54qyHQvuSjQBMeDvZzZDLuzjd6ZJ38l7hSxTrekGQe9c91rvkW2wCGRWEh8
Message-ID: <CANruzcS6y71eY6T9KMXNCe0yEdMzprt+bEb5PxEjoPrD6q43Rg@mail.gmail.com>
Subject: Re: [PATCH 5/7] vfs: allow fallocate() on character devices
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, nvdimm@lists.linux.dev, 
	linux-cxl@vger.kernel.org, virtualization@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 7:04=E2=80=AFPM Sourav Panda <souravpanda@google.co=
m> wrote:
>
> vfs_fallocate() returns -ENODEV for anything that is not a regular file
> or a block device, before it looks at f_op->fallocate.  Let character
> devices through as well, so that a driver can implement ->fallocate().
>
> No character device in the tree implements ->fallocate() today.  For
> those the only change is the error.  Instead of -ENODEV they now get
> what the checks further down return, which for an otherwise valid
> request is -EOPNOTSUPP from the f_op->fallocate test, as for a regular
> file on a filesystem without ->fallocate().
>
> The first user is device-dax, in a later patch, where punching a hole
> releases device memory.  An ioctl could do that too, but
> madvise(MADV_REMOVE) is implemented by calling vfs_fallocate() with
> FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE on the mapped file.  Going
> through ->fallocate() lets an allocator release part of a device-dax
> mapping with the madvise() call it already uses for shmem.
>
> The permission and sanity checks in vfs_fallocate() are unchanged and
> still run before the driver is called.
>
> Signed-off-by: Sourav Panda <souravpanda@google.com>
> ---
>  fs/open.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/fs/open.c b/fs/open.c
> index bb484b07390ac..95ae2d2c1f075 100644
> --- a/fs/open.c
> +++ b/fs/open.c
> @@ -321,7 +321,8 @@ int vfs_fallocate(struct file *file, int mode, loff_t=
 offset, loff_t len)
>         if (S_ISDIR(inode->i_mode))
>                 return -EISDIR;
>
> -       if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))
> +       if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
> +           !S_ISCHR(inode->i_mode))
>                 return -ENODEV;
>
>         /* Check for wraparound */
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>

Got feedback from Christian Brauner <brauner@kernel.org> to revert to
the RFC implementation wherein we do

+ if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
+    !(S_ISCHR(inode->i_mode) && file->f_op->fallocate))

https://lore.kernel.org/linux-mm/20261214-punkrock-befruchten-wahlgang-bd0d=
71b822a2@brauner/
