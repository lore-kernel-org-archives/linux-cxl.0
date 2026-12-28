Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.182.54.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457275;
	b=eLBkp61ifqdN8kMIhwpA+p7CeGpaOkSeM/CfqsfxDZZ9ItqxqbZJ+60fXmZgq+/ai0C7
	 X8woWrYkXZ2UlsxvRS+liTlIgw6ltBXPX1w6kmJX4mhwyxh+7wgzv0hCvM8FR91+KLtQ6
	 Wi3Vg0zBtNjlOB+J6joyLJjJ3gJi82n7J5SAt5+KhtmqCzVXe37qgXznA1LFJIIjytpAx
	 swOTIKgpYes1FQCmDL3hhjqRCCc8bVxbWLd9H5oRH3Oovp5ojXT/+ZP1e1vs+ADN3Dv7q
	 Fly1D1M+cEK9DZsmnDv0pSMKnOwNfD04bU5YItoRmPlRUqSv65BWDZ1Lktmd17/mQIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457275;
	h=DMARC-Filter:DKIM-Signature:Received:X-EA-Auth:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=eJeH+MJkJCNiJvAVFUJ4wfCM0/5SaqpJrgFSGTKNqbk=;
	b=t3thYLjQfgVEaUwNpidKp81ldOe0SR34tZzMz2XmVnZ86FQJdh0C2Lz1RFJzFUgLgHcN
	 GP9g37NTrYvtLFz1X6h6eHPVIOapFle+FGZBzs7CxeGvZnOYwyC8urDSqw0oOV0/gxHE8
	 17UdtqZZ9AzJ1ujWLpJ0mr3UIehGD1WOhvfTh5a8+Gc8woviZS7YYACVteE0PXZZHRwbG
	 cETVe2KFY6K8xUELV1eQpg73mYkmd/ERcS+FZ8laKjdRzbTuyMIUy4s87S2f37JROuImU
	 O4PSpGOwV6oCpVRQIFw7VR/jeJqQsWamt7brePk/X/Myw+9AHix5GseSUtZtMED10Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailo.com;
	spf=pass smtp.mailfrom=mailo.com;
	dkim=pass header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b="P/PNvB+K";
	arc=none smtp.remote-ip=213.182.54.15
Received: from mailo.com (msg-4.mailo.com [213.182.54.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2685606A31F
	for <linux-cxl@vger.kernel.org>; Mon, 28 Dec 2026 11:27:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2685606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mailo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=P/PNvB+K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
	t=1798457237; bh=eJeH+MJkJCNiJvAVFUJ4wfCM0/5SaqpJrgFSGTKNqbk=;
	h=X-EA-Auth:Message-ID:Date:MIME-Version:Subject:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	b=P/PNvB+KQoKz7uWFqaqqN8G5L/HSVYTz72TFCPYj8HzXCkeiGKk0NZF+tjkOcg/BV
	 rEn0HbESzMgvC5hWltmo2X19bMyfyXq9H8zLvqMxzLagtxyErBr8n50MB7SIJOAJZK
	 3+PNEG8pvdUc0Maj1BMFmubFx/8tGVvlgmIWmcXU=
Received: by be1-4.in.mailobj.net [192.168.91.14] with ESMTP
	via ip-206.mailobj.net [213.182.55.206]
	Mon, 28 Dec 2026 12:27:17 +0100 (CET)
X-EA-Auth: 0SAAEVXTvOCu/KINR0UDbBsiG0E3/f9zwxcszRd9b9ivnbbqZTlMV1FRsALK0BkCRUY2jx6i24ftVsZj9saLsCKkre93720K
Message-ID: <63e21384-5a9b-496b-95f5-5537973e2616@mailo.com>
Date: Mon, 28 Dec 2026 12:27:16 +0100
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH qemu v5 3/3] hw/cxl: Add Physical Port Control FMAPI
 Command (Opcode 5102h)
Content-Language: en-US
To: Jonathan Cameron <Jonathan.Cameron@huawei.com>,
 Michael Tsirkin <mst@redhat.com>, qemu-devel@nongnu.org,
 Arpit Kumar <arpit1.kumar@samsung.com>,
 Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: linuxarm@huawei.com, linux-cxl@vger.kernel.org,
 Ravi Shankar <venkataravis@micron.com>,
 Marcel Apfelbaum <marcel.apfelbaum@gmail.com>,
 Michael Roth <michael.roth@amd.com>
References: <20260204173223.44122-1-Jonathan.Cameron@huawei.com>
 <20260204173223.44122-4-Jonathan.Cameron@huawei.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>
In-Reply-To: <20260204173223.44122-4-Jonathan.Cameron@huawei.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

(committed as 6e1410fdcf7040b2c32a7845b423ab604384aded)

On 4/2/26 18:32, Jonathan Cameron via qemu development wrote:
> From: Arpit Kumar <arpit1.kumar@samsung.com>
> 
> Added assert-deassert PERST implementation for physical ports (both USP
> and DSP's).
> 
> Assert PERST involves bg operation for holding 100ms.
> Reset PPB implementation for physical ports.
> 
> Signed-off-by: Arpit Kumar <arpit1.kumar@samsung.com>
> Co-developed-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
> Signed-off-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
> 
> ---
> Changes mostly due to dropping refactor that preceeded this in original
> series.
> ---
>   include/hw/cxl/cxl_port.h                   |  20 +++
>   include/hw/pci-bridge/cxl_downstream_port.h |  12 ++
>   include/hw/pci-bridge/cxl_upstream_port.h   |   2 +
>   hw/cxl/cxl-mailbox-utils.c                  | 130 ++++++++++++++++++++
>   hw/pci-bridge/cxl_downstream.c              |   9 ++
>   hw/pci-bridge/cxl_upstream.c                |   1 +
>   6 files changed, 174 insertions(+)


> +void cxl_init_physical_port_control(CXLPhyPortPerst *perst)
> +{
> +    qemu_mutex_init(&perst->lock);

FYI this call re-inits the mutex upon resets, triggering subtle
locking bugs. You might want to split as INIT/RESET and call
where appropriate.

> +    perst->issued_assert_perst = false;
> +    /*
> +     * Assert PERST involves physical port to be in
> +     * hold reset phase for minimum 100ms. No other
> +     * physical port control requests are entertained
> +     * until Deassert PERST command.
> +     */
> +    perst->asrt_time = ASSERT_WAIT_TIME_MS;
> +}
> +


>   static void cxl_dsp_reset(DeviceState *qdev)
>   {
>       PCIDevice *d = PCI_DEVICE(qdev);
> @@ -92,6 +100,7 @@ static void cxl_dsp_reset(DeviceState *qdev)
>       pci_bridge_reset(qdev);
>   
>       latch_registers(dsp);
> +    cxl_init_physical_port_control(&dsp->perst);
>   }
>   
>   static void build_dvsecs(PCIDevice *d, CXLComponentState *cxl)
> diff --git a/hw/pci-bridge/cxl_upstream.c b/hw/pci-bridge/cxl_upstream.c
> index fb8d19539c9f..b6281cbd4cb0 100644
> --- a/hw/pci-bridge/cxl_upstream.c
> +++ b/hw/pci-bridge/cxl_upstream.c
> @@ -103,6 +103,7 @@ static void cxl_usp_reset(DeviceState *qdev)
>       pcie_cap_deverr_reset(d);
>       pcie_cap_fill_link_ep_usp(d, usp->width, usp->speed, usp->flitmode);
>       latch_registers(usp);
> +    cxl_init_physical_port_control(&usp->perst);
>   }
>   
>   static void build_dvsecs(CXLUpstreamPort *usp)



