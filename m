Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796259868;
	b=eccw7P7HhePvzvjU0BeyqagZ+6JSHUZmcUSwyKQRIkEalX7zL0onhydihLxLtxPRNhUM
	 gqBCx2uMhJPueDIQmHxkX69xj6Ombb/qeQfD1YQOQyTcFhPRnSbUiHxdoNkccUEig7Ad8
	 dwzjC+0IyUf0ODb9j+E7mTrc25bK96Aa9cmaZq4JVZbO/49/eewx4DjVGryCmBmCEx8ue
	 ktdLniIMDqENV+mqT+1kqbxPx2CVrlYb4P/WC7KAkt+W3VsoPy+ohM3BxVoy/OEiXQiEM
	 r43be2edTC7y0WslhK6Uy9u+j8euU/1WgE6eDRxxJwU7bknc5pz+AaFPvzx4FKrtwLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796259868;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1kkfQ7Z7prSn7G+zmFFW7mkaZGOuVkXX51LnpkfYoM8=;
	b=kzDMu0c37W7ts8Sg+jd/xsBmgF8A35MnAe5JUEOkYQSxjHQgwRJo7mI0mTCANm3YKQcx
	 Q0umy6jIw1HAqaF/eBrqeMkvLB+RpKDpDDyl9O/eQSh/pg7tO/r6lRXPw198TY6sRK5Yn
	 xD5Qdmu95O4ZXMZAZtVw0SZN5ye3Q3w3u1RvbrYGEF+a76H8GeGb7Z+JJ58VbWG0fsmeb
	 ejj/lf0BdxIKWUlo08OgrYJGyBwHd6tNGB2lQ+IHlzv3bH4EQnHsBSslv3M+AlmoEG+S4
	 KAqPq32/yiafWaC3A3JMiuT+F5fLrgzqbAr0PBuZ5iFnQknro4PM8LJeLFhOG73vyfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HLtEibEp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB7B606A334
	for <linux-cxl@vger.kernel.org>; Thu,  3 Dec 2026 01:04:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HLtEibEp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98C541F00893;
	Thu,  3 Dec 2026 01:04:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796259867;
	bh=1kkfQ7Z7prSn7G+zmFFW7mkaZGOuVkXX51LnpkfYoM8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=HLtEibEp6cAa93QQWPgfYb+DEXQF6N40TN7iPYBs3UZqlEhoX1NmvXFduQcO2ez4Q
	 QNIoQVIsGkHjJ32jmf+1qkVr6xN5LWu6MvcZOYGR93XFz+V7CNCujTr/O5jpIWNnA5
	 wGp0iOjP8kg4O6lVS+gs99bhFDVz3JWX6MuvXKuCdWNIkN34f3BEV0Cgouh2olX0uW
	 n96bHP2msUiAuTehLuHyCSHn5RwvUdjmdabpvs9So81mJdCOXHE0QLAnaj2Je/1rST
	 Del6IfoG1uuF+rqKT1KPVU5SJVoBQBOz0wtXUrQVD9vwUh+uxEeg0KEUOtdXoJMeJC
	 IaHePKWjbHg9g==
Date: Thu, 3 Dec 2026 01:04:21 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Oscar Alejandro =?UTF-8?B?U8OhbmNoZXo=?= Lucero <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Junjie Cao <junjie.cao@linux.dev>, Anisa Su
 <anisa.su@samsung.com>, linux-cxl@vger.kernel.org, Bin Meng
 <bmeng.cn@gmail.com>, mst@redhat.com
Subject: Re: [PATCH v2] hw/cxl/switch-mailbox-cci: Convert to Resettable
 interface
Message-ID: <20261203010421.1db2d313@jic23-hlaptop>
In-Reply-To: <20261202-cxl-resettable-v2-1-18362e101f79@gmail.com>
References: <20261202-cxl-resettable-v2-1-18362e101f79@gmail.com>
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

On Wed, 02 Dec 2026 01:17:55 +0000
Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com> wrote:

> Replace the deprecated device_class_set_legacy_reset() with the
> three-phase ResettableClass interface, chaining the hold phase to the
> parent class for consistency with other CXL devices.
>=20
> Reviewed-by: Anisa Su <anisa.su@samsung.com>
> Reviewed-by: Bin Meng <bmeng.cn@gmail.com>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>
Anisa an Bin already have this well covered, but FWIW seems inline with sim=
ilar
changes like this.
Acked-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Added Michael Tsirkin who may want to pick this up directly given I've
been terrible at sending curated sets of patches recently :(

I'm also fine with this going via another tree if that is simpler
though I guess next cycle now anyway?

> ---
> Changes in v2:
> - Wrap commit message at 80 columns (Anisa Su).
> - Chain parent_phases.hold via resettable_class_set_parent_phases() for
>   consistency with commit ce8cae (Anisa Su).
> - Link to v1: https://lore.kernel.org/qemu-devel/20261129-cxl-resettable-=
v1-1-590dac4d72fa@gmail.com
>=20
> To: qemu-devel@nongnu.org
> Cc: Jonathan Cameron <jic23@kernel.org>
> Cc: Junjie Cao <junjie.cao@linux.dev>
> Cc: Anisa Su <anisa.su@samsung.com>
> Cc: linux-cxl@vger.kernel.org
> ---
>  hw/cxl/switch-mailbox-cci.c | 15 ++++++++++++---
>  include/hw/cxl/cxl_device.h |  5 +++++
>  2 files changed, 17 insertions(+), 3 deletions(-)
>=20
> diff --git a/hw/cxl/switch-mailbox-cci.c b/hw/cxl/switch-mailbox-cci.c
> index 5ba587b..157f6f6 100644
> --- a/hw/cxl/switch-mailbox-cci.c
> +++ b/hw/cxl/switch-mailbox-cci.c
> @@ -19,9 +19,14 @@
> =20
>  #define CXL_SWCCI_MSIX_MBOX 3
> =20
> -static void cswmbcci_reset(DeviceState *dev)
> +static void cswmbcci_reset_hold(Object *obj, ResetType type)
>  {
> -    CSWMBCCIDev *cswmb =3D CXL_SWITCH_MAILBOX_CCI(dev);
> +    CSWMBCCIDev *cswmb =3D CXL_SWITCH_MAILBOX_CCI(obj);
> +    CSWMBCCIClass *ccc =3D CXL_SWITCH_MAILBOX_CCI_GET_CLASS(obj);
> +
> +    if (ccc->parent_phases.hold) {
> +        ccc->parent_phases.hold(obj, type);
> +    }
>      cxl_device_register_init_swcci(cswmb, CXL_SWCCI_MSIX_MBOX);
>  }
> =20
> @@ -76,6 +81,8 @@ static void cswmbcci_class_init(ObjectClass *oc, const =
void *data)
>  {
>      DeviceClass *dc =3D DEVICE_CLASS(oc);
>      PCIDeviceClass *pc =3D PCI_DEVICE_CLASS(oc);
> +    ResettableClass *rc =3D RESETTABLE_CLASS(oc);
> +    CSWMBCCIClass *ccc =3D CXL_SWITCH_MAILBOX_CCI_CLASS(oc);
> =20
>      pc->realize =3D cswbcci_realize;
>      pc->exit =3D cswmbcci_exit;
> @@ -90,7 +97,8 @@ static void cswmbcci_class_init(ObjectClass *oc, const =
void *data)
>      pc->device_id =3D 0xa123;
>      pc->revision =3D 0;
>      dc->desc =3D "CXL Switch Mailbox CCI";
> -    device_class_set_legacy_reset(dc, cswmbcci_reset);
> +    resettable_class_set_parent_phases(rc, NULL, cswmbcci_reset_hold, NU=
LL,
> +                                       &ccc->parent_phases);
>      device_class_set_props(dc, cxl_switch_cci_props);
>  }
> =20
> @@ -98,6 +106,7 @@ static const TypeInfo cswmbcci_info =3D {
>      .name =3D TYPE_CXL_SWITCH_MAILBOX_CCI,
>      .parent =3D TYPE_PCI_DEVICE,
>      .class_init =3D cswmbcci_class_init,
> +    .class_size =3D sizeof(CSWMBCCIClass),
>      .instance_size =3D sizeof(CSWMBCCIDev),
>      .interfaces =3D (const InterfaceInfo[]) {
>          { INTERFACE_PCIE_DEVICE },
> diff --git a/include/hw/cxl/cxl_device.h b/include/hw/cxl/cxl_device.h
> index 608d051..35a2712 100644
> --- a/include/hw/cxl/cxl_device.h
> +++ b/include/hw/cxl/cxl_device.h
> @@ -827,6 +827,11 @@ struct CSWMBCCIDev {
>      CXLCCI *cci;
>  };
> =20
> +struct CSWMBCCIClass {
> +    PCIDeviceClass parent_class;
> +    ResettablePhases parent_phases;
> +};
> +
>  #define TYPE_CXL_SWITCH_MAILBOX_CCI "cxl-switch-mailbox-cci"
>  OBJECT_DECLARE_TYPE(CSWMBCCIDev, CSWMBCCIClass, CXL_SWITCH_MAILBOX_CCI)
> =20
>=20
> ---
> base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
> change-id: 20261129-cxl-resettable-c40b4642695e
>=20
> Best regards,
> -- =20
> Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>
>=20
>=20

