Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301423;
	b=KfqCz0oVyhJ0c+Q1M2v2NZIQkDV4RWeRXwTqQri/R6vlYeWQ8U3htqfD5uJzQsg8MC0H
	 i9FNdc1/Xae2UIIcAW82UyPgbLcDUQtP90/2JBUVG7LaxGFbWklBDLfaNz/lCHVKdkC2O
	 Md8JPnF7xuBdCvcLzk6PEO+XYwqQ+P8YrnuIrkexOsqDgSMgwnxkg1EvqS1Cjmsw3m6QZ
	 OZogfz0jIq/cTSJt7WV82JscZfYlnWi7JJTxCC4RS7UEnOd71GMDvUpZU1x/t+sPznrqX
	 QFk8BkyAQvb6PpkZBYTdaRCfBL+np2/howDkMV5tzn9UvccWH01gX30b6zIpjn0INyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301423;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OZ93XXGohf2ANlgSANXmunuIeDUqSywZmZ4CBAG7LRc=;
	b=0k6mjJYpbyHhtnUKERSb1TtmdSJqg4H7fb76xduxdQSk7xjLrpO1U+NGgRyH7U3QQ7tX
	 NbJaJFQn4L65UWkj1ZVWeF0O4Kn1e7etC5ITnJAPF9x75RsfSW+49tUS/xKbl/wUeP0NV
	 JxdyFFcPSo4Ca4Dt9TOzBfpDx2b+RCyDzTvrLaBgbsW6H60HCOodKvWXw0IFwxFaytuzs
	 0GLrxw7tlfL1NxrIsutc0+5HS1E1fKaKbLsTNruoaFvhLqHbi4OaS6ne1lnpJWkL7O7NT
	 O5ZPWZY3OkyO/xJSYuaVp32ZfzveQJ+zjBptO9fNP40IiusW/Cv0NRxUd4eDc2n7rmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMAF0VsK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 015D3606A31D
	for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 02:23:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMAF0VsK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75F9B1F00936;
	Tue, 15 Dec 2026 02:23:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797301422;
	bh=OZ93XXGohf2ANlgSANXmunuIeDUqSywZmZ4CBAG7LRc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZMAF0VsKWnJRF2xoWpZCkjHWj/2bAXaOTeDT59X93pm8Nm67ZAPiO2A/WfeonYN/J
	 xvp7LoShzSii9Id5TGpdQvkzeM4oCBDqLuBVBxrTQ7GyqBfyZHOl0LydwFMqSKJG7w
	 5Du+g2K/05HZ5+yQSI3GqduuZYTm6gyJInuT41ZkMH/JdXn5aOTMzojXqMB1r8CeqU
	 tER6V0EmSGKkyVdHF8P2cxlN0xnfwVZ61UjK2Lk8N+6yuiFJrzcnmEIxYw67V6sY0X
	 Ldz14y6tNd3qsrPZyPPQ5M3vv4GXrDJFVv5iNFjjjzATcdNi7wNvf84w+FKkOBl1RS
	 tvQi9R73JljwQ==
Message-ID: <sashiko-outbox-269825@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11] cxl/core: Create EINJ debugfs files when EINJ is
 initialized
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yongxin Yang" <yangyongxin@kylinos.cn>
Cc: linux-cxl@vger.kernel.org
In-Reply-To: <20261215020702.654179-1-yangyongxin@kylinos.cn>
References: <20261215020702.654179-1-yangyongxin@kylinos.cn>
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
Date: Tue, 15 Dec 2026 02:23:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ACPI: APEI: EINJ: einj_cxl_notify_ready() drops lock before
  calling cb
--

commit 11e5ec6a99b764ab18b45ca195d6e21b026fb771
Author: Yongxin Yang <yangyongxin@kylinos.cn>

cxl/core: Create EINJ debugfs files when EINJ is initialized

This commit defers creation of CXL EINJ debugfs files until EINJ has
initialized by registering a callback via einj_cxl_register_ready_cb()
and invoking it from einj_cxl_notify_ready().

Link: https://lore.kernel.org/all/20261104061256.1449275-1-yangyongxin@kyli=
nos.cn/

> diff --git a/drivers/acpi/apei/einj-cxl.c b/drivers/acpi/apei/einj-cxl.c
> index e70a416ec9256..5b5c0f901e3b9 100644
> --- a/drivers/acpi/apei/einj-cxl.c
> +++ b/drivers/acpi/apei/einj-cxl.c

[ ... ]

> @@ -108,6 +117,54 @@ EXPORT_SYMBOL_NS_GPL(einj_cxl_inject_error, "CXL");

[ ... ]

> +void einj_cxl_register_ready_cb(void (*cb)(void))
> +{
> +	void (*call)(void) =3D NULL;
> +
> +	mutex_lock(&einj_cxl_ready_lock);
> +	if (einj_cxl_ready) {
> +		einj_cxl_ready_cb =3D NULL;
> +		call =3D cb;
> +	} else {
> +		einj_cxl_ready_cb =3D cb;
> +	}
> +	mutex_unlock(&einj_cxl_ready_lock);
> +
> +	if (call)
> +		call();
> +}
> +EXPORT_SYMBOL_NS_GPL(einj_cxl_register_ready_cb, "CXL");
> +
> +void einj_cxl_notify_ready(void)
> +{
> +	void (*cb)(void);
> +
> +	mutex_lock(&einj_cxl_ready_lock);
> +	einj_cxl_ready =3D true;
> +	cb =3D einj_cxl_ready_cb;
> +	einj_cxl_ready_cb =3D NULL;
> +	mutex_unlock(&einj_cxl_ready_lock);
> +
> +	if (cb)
> +		cb();
> +}

[Severity: Medium]
Can dropping einj_cxl_ready_lock before calling cb() allow cxl_core to
unload while cxl_einj_debugfs_setup() is still running?

With CONFIG_ACPI_APEI_EINJ=3Dy and CONFIG_CXL_BUS=3Dm, populate_rootfs()
enables usermode helpers before device_initcall runs einj_init(), so a
usermode helper can load and then unload cxl_core.ko concurrently with
einj_cxl_notify_ready():

CPU0                              CPU1
einj_cxl_notify_ready()
  mutex_lock(&einj_cxl_ready_lock)
  einj_cxl_ready =3D true
  cb =3D einj_cxl_ready_cb
  einj_cxl_ready_cb =3D NULL
  mutex_unlock(&einj_cxl_ready_lock)
                                  cxl_core_exit()
                                    einj_cxl_register_ready_cb(NULL)
                                      mutex_lock(&einj_cxl_ready_lock)
                                      mutex_unlock(&einj_cxl_ready_lock)
                                    bus_unregister(&cxl_bus_type)
                                    debugfs_remove_recursive(cxl_debugfs)
                                    free_module()
  cb()  <-- use-after-free

When cxl_core_exit() calls einj_cxl_register_ready_cb(NULL), it sees
einj_cxl_ready is already true and returns without waiting for the
in-flight callback.  cxl_core_exit() can then tear down cxl_bus_type
and cxl_debugfs and unload the module while CPU0 is calling or
executing cxl_einj_debugfs_setup(), causing a use-after-free.

Holding einj_cxl_ready_lock across the cb() call in
einj_cxl_notify_ready() would serialize cancellation in cxl_core_exit()
against the callback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215020702.6541=
79-1-yangyongxin@kylinos.cn?part=3D1
