Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399293;
	b=v5CaebpNGFckCISUZAW9axU3wTJOivWefG1nw4yV+Q0Ab/MvhWNT+Npg9hSmiB0v3K3f
	 uYC1hWVG0wTBJN0tc1vtMFtHtxKcgRshE1M+Eh7rF9rhMgahIUg4MB9+X2OwdI9gxuCS9
	 Y91669yQA/wVen4iT3cYcOV7WIQ6IWi2t6Fztz6HOwaQSmpbSNHsTG1jhaCiRdvsQM+g0
	 xEiIIRRHWRI2w1iixsE/aDyA/e+Eckqb0Ko18TD+aiHhWgF0JkIEn2jrxaNKZyYQCXvz8
	 MO60qo8MBmih+Ih4dgYTTc2CXoCwfgxMuPFsnzETNk8pyy2wIkpl++bFIipdOtaW/yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=dr9WZS2ZxgzvbJ7QGU3Ml0POPyVbkGay6U5i8MC6bSg=;
	b=FIJ4jt7EuHWu4wg5/btVCiiDy1oavnMKLkR9nZc4vBlYSCv8aYQp9JmMFkyLNPPbuRQN
	 5DKKb5T8WqEgdkrpSAr6VfKPDYZLCTrc1GJBw5gFHZAvII6ip8/rruXlQQzkJ7ZqU1HFc
	 gqPoLGJTVN5wpkcztSjNFNzGgf0Ml+kBkiQvmIW5ZXJQrARPnDG0lotk/s9rZ7ubKfs3X
	 MxfCMXD+xqs6+j6QVLb9gBDQQmn1bmbkr5Gb0R7gsqodtSYeLD96o+8wei5814Uq0CLLZ
	 FzMnJ6KvZB4St9z6z44mOkeK6/dYeF0siMhmd4IL+fC8A9Z+35k8HLa9yJelEvTYGMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dBW1sA3R;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12D6D606A32D
	for <linux-cxl@vger.kernel.org>; Fri,  4 Dec 2026 15:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12D6D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dBW1sA3R
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso1596195eec.1
        for <linux-cxl@vger.kernel.org>; Fri, 04 Dec 2026 07:48:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796399292; x=1797004092; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dr9WZS2ZxgzvbJ7QGU3Ml0POPyVbkGay6U5i8MC6bSg=;
        b=dBW1sA3R2g3xgf/uODBE/ymvfUPLJ5uBRoaIsignVkK14FvxwcowHol8fF1L+dxf+Z
         IOiy8COjJoqvHFpUmfnvuvhhMkTKosGeXMv5CJhjnikdtuSvRKcQz3L4IFoARB1oIBmi
         fFrv7dyH0LxjKuyQVCYrbcWGtu4MhorpSQHZJ8ny+FKoCm9yjcTpOqrmCHbvcE3l7P3E
         FFz9TP67BiPu/4FfgLBLpmPdFwsPYmumvOaJF1ldk+W6kRAlOQewdBj+vZkBjWz4o/RS
         jSJfNfuf7cYbOp9WJ1bd/2Hfu3amOmjyuQuRrSozdqlWQVv3Fr9bRm6Px4wZQ3by8WLV
         r9Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399292; x=1797004092;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dr9WZS2ZxgzvbJ7QGU3Ml0POPyVbkGay6U5i8MC6bSg=;
        b=EsV6J9gSjSeh0TYkcRxC81+R4WPHuiDCRiA423qEe2gvr2DnBUx6DydHpaC9RIfQDf
         a1o12IiH+Z53KMNxQtPgdyP/VmUe9n3Axj6AYtBMm/qopi+j1DAeGUHZmXb+AYqr4JAV
         Cv6Kr6PT3PWo6Gu3GZ837Wpjhgbk6D48ktz2MOAySZX0Jp7lWhxKiJG2tfskDYryVrbD
         UrOA/ii7GifkwOZHZouF7yYjjcEwkegq15597MZ/XAxr3hSI0iBapZ6GwnJuzFwZuOK9
         QczO8G5M88jEp/Etqy2xZz6gURW1K5n6WL60MT+9UP3Ap4yEhNNSutCJsB1tZ7GUbEIT
         W5RQ==
X-Forwarded-Encrypted: i=1; AL+hErHgtFcIO9B5/T8i9QYSdAByu1GklVjbCPpDq5K0M4NTskTWe6mYKZOk5HCv8cW9IhF4vvIxbUzd9rE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEjiicxvRj+8wxjevLevraxqJYds9Zy6bfqff6DhOonIqechI/
	IdpLwldhcZ3IT3LQ74u7jvvp2sCHjaWG6gxmor5j/tntCgx4gvwp1xEMBo8EK0o26/ctnU1xM+G
	s9H11e4vlORbTsPN+e672I/us8A==
X-Received: from dybnq7.prod.google.com ([2002:a05:7300:e507:b0:351:4a2a:1ece])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:430b:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-387521e1bcemr2901220eec.30.1796399291578;
 Fri, 04 Dec 2026 07:48:11 -0800 (PST)
Date: Fri,  4 Dec 2026 15:47:50 +0000
In-Reply-To: <axErzFs_riTWoR9a@monoceros>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202001946.1226273-1-suseendranb@google.com>
 <20261202001946.1226273-7-suseendranb@google.com> <axErzFs_riTWoR9a@monoceros>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204154752.3621702-1-suseendranb@google.com>
Subject: Re: [RFC PATCH 06/11] dax/hmem: bind extmem platform devices with
 per-region alignment
From: Suseendran Bhaskaran <suseendranb@google.com>
To: "=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?=" <u.kleine-koenig@baylibre.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
	Dan Williams <djbw@kernel.org>, David Hildenbrand <david@kernel.org>, Alexander Graf <graf@amazon.com>, 
	Alison Schofield <alison.schofield@intel.com>, Andy Lutomirski <luto@kernel.org>, 
	Borislav Petkov <bp@alien8.de>, Catalin Marinas <catalin.marinas@arm.com>, 
	Changyuan Lyu <changyuanl@google.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Dave Jiang <dave.jiang@intel.com>, David Rientjes <rientjes@google.com>, 
	Frank van der Linden <fvdl@google.com>, "H. Peter Anvin" <hpa@zytor.com>, Ingo Molnar <mingo@redhat.com>, 
	Ira Weiny <iweiny@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Mark Rutland <mark.rutland@arm.com>, 
	Michal Hocko <mhocko@suse.com>, Oscar Salvador <osalvador@suse.de>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Peter Zijlstra <peterz@infradead.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Will Deacon <will@kernel.org>, kexec@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-cxl@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	nvdimm@lists.linux.dev, x86@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Uwe,

Thank you for the review. All three points make sense.

On Thu, Dec 03, 2026 at 09:50:56AM +0100, Uwe Kleine-K=C3=B6nig wrote:
>>  #include <linux/platform_device.h>
>> +#include <linux/mod_devicetable.h>
>
> Please don't add that header. I work on removing it and
> <linux/platform_device.h> already gives you struct platform_device_id.

Will drop it in v1.

>> +	struct memregion_info *mri =3D dev->platform_data;
>
> IMHO this should be const, I think that needs another const for
> alloc_dax_region() so that should probably go to a separate patch.

Agreed. I'll make alloc_dax_region()'s range parameter and mri const in
a separate patch in v1.

>> +static const struct platform_device_id dax_hmem_ids[] =3D {
>> +	{ "hmem" },
>> +	{ "extmem" },
>
> Please use named initializers here (i.e. `{ .name =3D "hmem" },`)

Will switch both entries to `{ .name =3D ... }` in v1.

Thanks,
Suseendran
