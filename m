Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386612;
	b=IfJTgzI3e7XaonwkWfhQgDHYxoMUP0xnqs4ugkJyQdzT8v2suD7gFcjqFp/XR7dx+O24
	 DXk2oMGmE+qzdGcKbQlkvsFcJm4hlYP7JDiDidfCfY272PhxKfJEYSdKbM6rvrcfQagZ2
	 mYcSZbr19vTyYkDnIeDzDoRYgnLgPtEZvFOPiCP//jttnOxVrNToqLxHfifQYBEO60qo4
	 vjsEcv/0ZoTOT8en2pg8R8Rby5kFy1NQPV9p0TmQzA1+638YW5rZBGOf1VYaWmXAwcFjK
	 zNQBHNe4OmQ7iOUXUnOpW+hS8Aj/uZPkIjEVDuCRpMb/Ilyt8lmBjdLchJwFFkcX2yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386612;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h9ioFU0HjvaikFVfgf4ipPj6EfwaSO4LEX+hK9fDtQc=;
	b=qoqJmTw8VtAZZujyicfDgiWpDhgpnkGcMu8dCa49XTd8b0CM2tUjc1+vKC6ncmIvUWk9
	 CEqVZJ/lfXVHFQpttb17YDWXP7ByPLGKmejmpMHzh4PV6ikDMbwvYFNurbUi5ETKuGO0Y
	 qZK3INIUYGhoDEnVx+/1BkvwU1Hxz444MszcRDHKbgQND/p0jWSRJCgx7M2Ggls7yVDO9
	 CKIG2x/t4F6IUgC/lJQB5cD7NQvRzEkegb7KyxnikOGZzZZrZOura5X071vDlJVugofPg
	 B9hmL1l8S66y2PPB8MdXRbO0zIf0udehsmkoY8ZKiHSa/oEgb7y46hACJt1YQv4i8dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQVuNxuZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC96606A31D
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 02:03:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQVuNxuZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FD181F01562;
	Wed, 16 Dec 2026 02:03:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797386612;
	bh=h9ioFU0HjvaikFVfgf4ipPj6EfwaSO4LEX+hK9fDtQc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=WQVuNxuZhn7ghghSeVYft2QihJiUWseYaZD5Fxedxt2F1qWq8iUmRmGRbKjcJm8QZ
	 0iWL9T5SZo9xPlk8CkSKPlSFpG/lnk+7f7E0t9V4mgDCrmO6mA2tKysjgrAD3BcQzG
	 gzL/3gnZYJ2HSDk+AoZ1LoJZJ0NOW/ogh8N+o4dNPZOE1k09BlZMb8xQiX2UjCSQgS
	 ArRTDf+DrhA5V/r/saA8wf49lHwMQ+96STTxS/GEdm9dMDZV/gK1nm+T5OLBHtPhrW
	 0d4dOpvKATZuoD19I84PdSdHH3iymgjcaKhZtiyU+mX/gmSl5Kix+FLV2nuQe5jKhH
	 qODhd46jh1ywA==
Message-ID: <sashiko-outbox-271848@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 15/20] cxl/mem: Expose dynamic ram 1 partition in
 sysfs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anisa Su" <anisa.su887@gmail.com>, linux-cxl@vger.kernel.org
In-Reply-To: <20261216014157.17959-16-anisa.su887@gmail.com>
References: <20261216014157.17959-1-anisa.su887@gmail.com>
 <20261216014157.17959-16-anisa.su887@gmail.com>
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
Date: Wed, 16 Dec 2026 02:03:31 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] cxl/cdat: cxl_memdev_update_perf() creates ram/pmem sysfs on
  Type 2 memdevs
- [Medium] cxl: probe order leaves active DC regions after
  cxl_event_config() disables DCD
- [Medium] cxl: concurrent sysfs_update_group() race via
  cxl_memdev_update_perf()
- [Low] cxl: data race on mds->dcd_supported in
  cxl_dynamic_ram_1_visible()
--

commit 9273983be9af30647456f83c01b23c214f45c661
Author: Ira Weiny <iweiny@kernel.org>

cxl/mem: Expose dynamic ram 1 partition in sysfs

This commit adds the memX/dynamic_ram_1/ sysfs attribute group (size,
qos_class, shareable, read_only) for CXL memory devices and refreshes
its visibility when CDAT parsing or event configuration updates DCD
state.

> diff --git a/drivers/cxl/core/cdat.c b/drivers/cxl/core/cdat.c
> index f5f86b69c86d8..fc2a831546dca 100644
> --- a/drivers/cxl/core/cdat.c
> +++ b/drivers/cxl/core/cdat.c

[ ... ]

> @@ -496,6 +499,8 @@ void cxl_endpoint_parse_cdat(struct cxl_port *port)
>  	if (rc) {
>  		dev_dbg(&port->dev, "Failed to do perf coord calculations.\n");
>  		cxl_memdev_apply_dsmas(cxlds, dsmas_xa, CXL_DSMAS_APPLY_FLAGS);
> +		/* The DC partition's flags are known now; show them */
> +		cxl_memdev_update_perf(cxlmd);
>  		return;
>  	}

[Severity: Medium]
Can this call to cxl_memdev_update_perf() create spurious ram/ and pmem/
sysfs groups on Type 2 (CXL_DEVTYPE_DEVMEM) memdevs?

cxl_memdev_alloc() gives CXL_DEVTYPE_DEVMEM devices cxl_memdev_type,
which intentionally has no .groups, whereas cxl_memdev_update_perf()
unconditionally calls sysfs_update_group() on the ram, pmem, and
dynamic_ram_1 groups.  In fs/sysfs/group.c:internal_create_group(),
updating a named group that does not exist yet falls back to creating it
unless is_visible() returns SYSFS_GROUP_INVISIBLE.  Unlike
cxl_dynamic_ram_1_visible(), neither cxl_ram_visible() nor
cxl_pmem_visible() returns SYSFS_GROUP_INVISIBLE, so a Type 2 device
such as efx_cxl with CDAT but no perf coordinates will now get ram/ and
pmem/ directories.

Guarding cxl_memdev_update_perf() on CXL_DEVTYPE_CLASSMEM (or
cxl_class_memdev_type) would avoid this on both the error and success
paths.

> diff --git a/drivers/cxl/core/memdev.c b/drivers/cxl/core/memdev.c
> index e9ff842ebfd2d..08cfc64aa7424 100644
> --- a/drivers/cxl/core/memdev.c
> +++ b/drivers/cxl/core/memdev.c

[ ... ]

> @@ -521,6 +593,35 @@ static struct attribute_group cxl_memdev_pmem_attrib=
ute_group =3D {
>  	.is_visible =3D cxl_pmem_visible,
>  };
> =20
> +static umode_t cxl_dynamic_ram_1_visible(struct kobject *kobj, struct at=
tribute *a, int n)
> +{
> +	struct device *dev =3D kobj_to_dev(kobj);
> +	struct cxl_memdev *cxlmd =3D to_cxl_memdev(dev);
> +	struct cxl_dev_state *cxlds =3D cxlmd->cxlds;
> +	struct cxl_memdev_state *mds =3D to_cxl_memdev_state(cxlds);
> +	struct cxl_dpa_partition *part =3D cxl_dc_partition(cxlds, 0);
> +
> +	if (!mds || !cxl_dcd_supported(mds) || !part)
> +		return SYSFS_GROUP_INVISIBLE;

[Severity: Low]
Is there a data race on mds->dcd_supported between this visibility check
and cxl_event_config()?

After devm_cxl_add_classdev() publishes memX on cxl_bus_type (which does
not set need_parent_lock), an asynchronous cxl_mem load or bus rescan
can run cxl_mem_probe() concurrently with the rest of cxl_pci_probe():

CPU0                                CPU1
cxl_pci_probe()
  devm_cxl_add_classdev()
                                    cxl_mem_probe()
                                      ...
                                      cxl_memdev_update_perf()
                                        sysfs_update_group()
  cxl_event_config()
    cxl_disable_dcd()
      mds->dcd_supported =3D false
                                          cxl_dynamic_ram_1_visible()
                                            read mds->dcd_supported
                                            <-- data race

cxl_event_config() clears mds->dcd_supported outside
device_lock(&cxlmd->dev), so the unlocked plain reads across
cxl_dynamic_ram_1_visible() trigger a KCSAN data race and can leave a
transient half-populated dynamic_ram_1 directory until cxl_pci_probe()
refreshes the group.

> diff --git a/drivers/cxl/pci.c b/drivers/cxl/pci.c
> index c2673f2f7923a..8fff35e88e4f3 100644
> --- a/drivers/cxl/pci.c
> +++ b/drivers/cxl/pci.c

[ ... ]

> @@ -1029,10 +1029,21 @@ static int cxl_pci_probe(struct pci_dev *pdev, co=
nst struct pci_device_id *id)
>  	if (rc)
>  		dev_dbg(&pdev->dev, "No CXL FWCTL setup\n");
> =20
> +	dcd_supported =3D cxl_dcd_supported(mds);
>  	rc =3D cxl_event_config(host_bridge, mds, irq_avail);
>  	if (rc)
>  		return rc;
> =20
> +	/*
> +	 * cxl_event_config() may have disabled DCD; dynamic_ram_1 is keyed on
> +	 * it.  The memdev lock serializes the refresh with the one the endpoint
> +	 * port probe makes under cxl_mem_probe(), which holds it.
> +	 */
> +	if (dcd_supported && !cxl_dcd_supported(mds)) {
> +		scoped_guard(device, &cxlmd->dev)
> +			cxl_memdev_update_perf(cxlmd);
> +	}

[Severity: Medium]
Does hiding dynamic_ram_1 here leave already-assembled DC regions active
after cxl_event_config() disables DCD?

Because devm_cxl_add_classdev() runs earlier in cxl_pci_probe() and both
cxl_mem_driver and cxl_port_driver use PROBE_FORCE_SYNCHRONOUS, a
firmware-committed endpoint decoder covering the DC partition is
discovered and auto-assembled by construct_region() while
mds->dcd_supported is still true.  If cxl_event_config() then disables
DCD and returns 0 (for example when !irq_avail or the interrupt policy
is too short), this path only hides memX/dynamic_ram_1/ and leaves the
DC region and its cxl_dax_region active without DCD event handling.

[Severity: Medium]
Does device_lock(&cxlmd->dev) actually serialize this
cxl_memdev_update_perf() call with cxl_endpoint_port_probe()?

An endpoint port's parent is &parent_port->dev rather than &cxlmd->dev,
and cxl_port_driver leaves sysfs unbind/bind enabled.  After
devm_cxl_add_classdev() returns and while cxl_pci_probe() sleeps in
cxl_event_config(), unbinding and rebinding endpointX invokes
cxl_endpoint_port_probe() without holding device_lock(&cxlmd->dev):

CPU0                                CPU1
cxl_pci_probe()
  devm_cxl_add_classdev()
  cxl_event_config()
    cxl_disable_dcd()
                                    sysfs unbind/bind endpointX
                                      cxl_endpoint_port_probe()
                                        cxl_endpoint_parse_cdat()
  scoped_guard(device, &cxlmd->dev)
    cxl_memdev_update_perf()
      sysfs_update_group()
                                          cxl_memdev_update_perf()
                                            sysfs_update_group()
                                            <-- -EEXIST / attrs removed

Because internal_create_group() and create_files() in fs/sysfs/group.c
perform an unsynchronized remove-then-add, concurrent calls can hit
-EEXIST with a sysfs_warn_dup() splat and drop the group's attributes in
the error path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216014157.1795=
9-1-anisa.su887@gmail.com?part=3D15
