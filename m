Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287861;
	b=qI0FGP7ywFgOj4Oz0tLjgdJnZa5QwYu3DnAl/bsdxmJz2VeMvdcrmsPMDK6OL/hBJYkH
	 uy8GQcK3ZGk5z5Os1pUDYPp9ry7Bj+lG4E2Hf1GAs+aiCf+N0Lz5BPI0yLJ91JNc4YxHz
	 ix9rLXGu4D2uLKLSIlTtTXrogaIeyaCd+WUpata1kanzHQ+9fq5I9cCgBX9Lg+1EaEjYt
	 OzILf9rx5JG4Mw4hEQ02Cuh8KcxkSXh09eYJrhuo5GWkqJf3yHrVK5tfTFmm+hA+B3FTe
	 n+gCoheLg9nSjb+2zDI6OCXvpXEI7YgnrsWEwUL+BSSDfAsD+ZajpQOEsJyiAnZlxIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=tOm1DROR7dehcmGQigHpam9p1j+DWX0YPGvFgFoMa1I=;
	b=AW8HtPrckV/eLKubK/juT5xAVBNqX/uqRJSM4m8CBTByjpIU8aFFtWlU2iLo/izWBYz3
	 4UVoPhcQIoW75FlOfCwBwz2mal/ayWRx+TRLzQYnpUuudj46lx46OTvcGXyYU7y8iF9yc
	 TgiD0CmD5OCdyMiSyo6/ZTsamBEJHYp3iyTzbPdfHT2Qfft0OCVQJs1SYyNKrDC6YRSGw
	 jgvLNE666gAgoFYp/cI9z0eJMaqFyAPoK26kFmHJqc9AojCuITcf3TIAXy7hxzw0u5WSO
	 ywBUFQT9UPGE17QCYE348z0bXt4WtKpPKrcIghSC49kTst/VXxxsPCyxBRJ0vav7PcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=KOCXpO85;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F8CF606A32F
	for <linux-cxl@vger.kernel.org>; Thu,  3 Dec 2026 08:51:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F8CF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=KOCXpO85
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so143437045e9.3
        for <linux-cxl@vger.kernel.org>; Thu, 03 Dec 2026 00:51:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796287859; x=1796892659; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tOm1DROR7dehcmGQigHpam9p1j+DWX0YPGvFgFoMa1I=;
        b=KOCXpO85tH8YpfAFBJG0xaVBbgOdZAG7hyEysCYjS5i0JLxtZmb/SAKGpWS8RDjDmD
         BO1YfWUfEvy5qxEzcvjvqJHbTnn8GSwYVUicT0+DW/iDEQOWqzk0CtAo5AKQG7gkus+k
         XEDeZ3YT9P5yILUawMiqfLR3gTGNqZFaqoKp5Ze0Vm+PX96mJQdf37YVlG5QRqIMictw
         QUaQ1H673elDZHnz7bSjLW5HkvS5KecK98R2uumaNlnv7VV8gBZUnFXybeNDwixMxyQL
         Z0EuNzTYqBL1nQITEhpMC5PKhwQHZv6c7FoKf5XAPqxujv6sa7Ps+7/9GpQAUg4+doI+
         eLtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287859; x=1796892659;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tOm1DROR7dehcmGQigHpam9p1j+DWX0YPGvFgFoMa1I=;
        b=x537enaouo0H8UeVkewtpVxPQCuLLVYjfuvF8HtNyo62zAspOcWONxLitcCrGJhQNI
         OkA6jolzbg7ujzg9zl+mgvRhURvDLaLvdxZ+K65+LxNHLgmdNijXj5TJcwRaXv4oZd+H
         zqsl+wAd6FbcxwDMYDeHfvDO/2BkuVcj3RruiRy8KpXDM7f/345g2JV/sFNG+TRB7e09
         I7s2mxvMIq8AHiPoNz70uWG24RpHCRWcFmV+WjS4umMuMZZhqfSHEmtKLNhy6Jiq4Qrk
         NQl10P5Baxp51GsElN1WQjnNBoFpLG0xk3gcyygbCpMY6w4UZ6DVZTCPP691fui5wIUi
         OKdg==
X-Forwarded-Encrypted: i=1; AL+hErHtGwng4qJ218Ste6RUyRL7OSW8whMyX+Et2PgRYgyb9A1XMt6okeGwZN5KPHvPavHiG+X904pPJpE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9jSVlXR11dqlS7Y1dPTTCfWXYxZF/g0NONcI2AAErRC99EEvun
	6vSmFW6zFspdtNLMqzm5OT4OMSPVxI+C52tV31EhCf57cJufbtSdfdiiVujMjO80r2w=
X-Gm-Gg: AZFdTZeCk1jcdRjh0B1cenQeOPXMh1j32eYlb5QxX3L2J+byXKqPotsBuqlMwh3iwdr
	R/Fh36E4bOiz6y1P0GousAKPuYuivpWOequMR6yD6w/3qbyhwT10fZjLGDmxSxpk5wyEi1F12dI
	r9vzFWemP/OBB5NsMArqAjxmSwjGha0cIlxwAD7PtCKKlcXf42HUGRvK9JzvrwQrzgJo/mAmUDV
	wJ8EOP+lTjgibmpD1RahEyHic7OSrGfBO0EFgJ9J41LK3zCdGP8xEsPRl0hkEeIR0LfiVMP6D6O
	ipY4A+T6U/ZUBEPjVWgzrGu9QLNtneQALva+7E6X8Uy3Khq3W5yY/MVxgNYmoOtplRersvSSuZd
	95gvkcMV0q31vSLMLOnzXqZc7Iwjz2nzc51Dws7kO4RmisNl1pwERXyW0jQ4MhnRMq8Q86yeQO3
	DWkaR1QI9x+31o8SECh5ZLdsfR7p6FW1U7xayqJl4rbAWefT3Ly2eMsIvZlTvRitv8CIADUKr87
	KjsWSWXA4gbCX7gThHcEt/elmznWKS8iIRNMqK+9D+YL2dEW80ASR5RTKwgBpW3Oy45ZjXaf4+H
	ibsOMrdwCOoTgRVL8FF8m3N6/JxpCmoFiG+xHlL8o73mrAd8z81/KRXh1KxFQ/8AJ/kkcxV1gdO
	R1DS+2XQgE1I95VNy40r3rwLL+8w9/dbhiyA=
X-Received: by 2002:a05:600c:4f4c:b0:4bb:8503:69f4 with SMTP id 5b1f17b1804b1-4bb888097a2mr1014372845e9.5.1796287858654;
        Thu, 03 Dec 2026 00:50:58 -0800 (PST)
Received: from localhost (p200300f65f125a0827810b02e4c0a7c9.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:2781:b02:e4c0:a7c9])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbe00792dasm58876095e9.5.2026.12.03.00.50.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:50:57 -0800 (PST)
Date: Thu, 3 Dec 2026 09:50:56 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Suseendran Bhaskaran <suseendranb@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>, Dan Williams <djbw@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Alexander Graf <graf@amazon.com>, 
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
	Will Deacon <will@kernel.org>, kexec@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, nvdimm@lists.linux.dev, x86@kernel.org
Subject: Re: [RFC PATCH 06/11] dax/hmem: bind extmem platform devices with
 per-region alignment
Message-ID: <axErzFs_riTWoR9a@monoceros>
References: <20261202001946.1226273-1-suseendranb@google.com>
 <20261202001946.1226273-7-suseendranb@google.com>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="h4uphukzctstqz4h"
Content-Disposition: inline
In-Reply-To: <20261202001946.1226273-7-suseendranb@google.com>


--h4uphukzctstqz4h
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [RFC PATCH 06/11] dax/hmem: bind extmem platform devices with
 per-region alignment
MIME-Version: 1.0

Hello,

On Wed, Dec 02, 2026 at 12:19:41AM +0000, Suseendran Bhaskaran wrote:
> diff --git a/drivers/dax/Kconfig b/drivers/dax/Kconfig
> index 602f9a0839a9..834208398f4f 100644
> --- a/drivers/dax/Kconfig
> +++ b/drivers/dax/Kconfig
> @@ -29,7 +29,7 @@ config DEV_DAX_PMEM
> =20
>  config DEV_DAX_HMEM
>  	tristate "HMEM DAX: direct access to 'specific purpose' memory"
> -	depends on EFI_SOFT_RESERVE
> +	depends on EFI_SOFT_RESERVE || EXTMEM
>  	select NUMA_KEEP_MEMINFO if NUMA_MEMBLKS
>  	default DEV_DAX
>  	depends on CXL_ACPI || !CXL_ACPI
> diff --git a/drivers/dax/hmem/hmem.c b/drivers/dax/hmem/hmem.c
> index af21f66bf872..e82ffbadfe20 100644
> --- a/drivers/dax/hmem/hmem.c
> +++ b/drivers/dax/hmem/hmem.c
> @@ -1,7 +1,9 @@
>  // SPDX-License-Identifier: GPL-2.0
>  #include <linux/platform_device.h>
> +#include <linux/mod_devicetable.h>

Please don't add that header. I work on removing it and
<linux/platform_device.h> already gives you struct platform_device_id.

>  #include <linux/memregion.h>
>  #include <linux/module.h>
> +#include <linux/string.h>
>  #include <linux/dax.h>
>  #include "../../cxl/cxl.h"
>  #include "../bus.h"
> @@ -11,24 +13,25 @@ module_param_named(region_idle, region_idle, bool, 06=
44);
> =20
>  static int dax_hmem_probe(struct platform_device *pdev)
>  {
> -	unsigned long flags =3D IORESOURCE_DAX_KMEM;
>  	struct device *dev =3D &pdev->dev;
> +	struct memregion_info *mri =3D dev->platform_data;

IMHO this should be const, I think that needs another const for
alloc_dax_region() so that should probably go to a separate patch.

> +	bool is_hmem =3D strcmp(pdev->name, "hmem") =3D=3D 0;
>  	struct dax_region *dax_region;
> -	struct memregion_info *mri;
>  	struct dev_dax_data data;
> =20
> +	if ((!is_hmem && strcmp(pdev->name, "extmem") !=3D 0) || !mri)
> +		return -EINVAL;
> +
>  	/*
>  	 * @region_idle =3D=3D true indicates that an administrative agent
>  	 * wants to manipulate the range partitioning before the devices
>  	 * are created, so do not send them to the dax_kmem driver by
>  	 * default.
>  	 */
> -	if (region_idle)
> -		flags =3D 0;
> -
> -	mri =3D dev->platform_data;
>  	dax_region =3D alloc_dax_region(dev, pdev->id, &mri->range,
> -				      mri->target_node, PMD_SIZE, flags);
> +				      mri->target_node, mri->align ?: PMD_SIZE,
> +				      is_hmem && !region_idle ?
> +				      IORESOURCE_DAX_KMEM : 0);
>  	if (!dax_region)
>  		return -ENOMEM;
> =20
> @@ -42,8 +45,16 @@ static int dax_hmem_probe(struct platform_device *pdev)
>  	return PTR_ERR_OR_ZERO(devm_create_dev_dax(&data));
>  }
> =20
> +static const struct platform_device_id dax_hmem_ids[] =3D {
> +	{ "hmem" },
> +	{ "extmem" },

Please use named initializers here (i.e. `{ .name =3D "hmem" },`)

> +	{ }
> +};
> +MODULE_DEVICE_TABLE(platform, dax_hmem_ids);
> +

Best regards
Uwe

--h4uphukzctstqz4h
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsRLW0ACgkQj4D7WH0S
/k66MwgAmH9uEwNJU6DB/+qFYCKOXR8/MjdClsWmq2yAkw9xyWML9a+dxyxkyuUu
32jzceMDw9qOKu7gfosMx/8MyJEjak2Tiqa99G5DllAJwJuRQ/IUkKC4FiGj/doa
A/fIHcYI26Ycl/1WLYRltbEb70hliibFD/iwaD9DXmsbnO9ZjAC7uQOL2tRR2e0x
+daX9+740Bq+VRn8ArBo4NfZ8qcClBUO/BqGKRChCD/mchAi9JVEoM+xTkDMpNGJ
7elxGRtaMi58K3cgQ+PhHMv86p3KNiQrDV0ieTrHE5fYPgRCKJ3R3EYyksgCRgqW
xg5Yl7jyK3vqj59vqtNg6l6afZCZ1g==
=ZpX0
-----END PGP SIGNATURE-----

--h4uphukzctstqz4h--
