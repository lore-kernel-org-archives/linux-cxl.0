Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616890;
	b=4u9LMhJbrEMpFdJwD14kAiRRdxDF2ARCm2hVVKsUAgnWOFkl7lZ0MU+wIZQLh7UmsJ5a
	 JOAXOtDKI+axpAlM6nyVRTgldEHnD4ktv4GUjr7Fsm9UqFmtQWky4+1XCJixKfMDfZkWJ
	 qRFOUYfYy0vi/C1WfuPjN2jUewy6ZuOmJEz6+43Jci8Igjd0h1pf2SKais/udejl2Jq7a
	 DxzMI3UaaEwT2D7aNmxfwByG4e1nDMGGwAxcr/eANh1fA1orndo8SYKyKbNrCPr8jD2PJ
	 76cYEbJOKgJb8xkSfhsKqvfkpafR1X7y4PsI/cwUZU9Tvja7UghzPAV+IGb/vGoVFow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer;
	bh=xBpEiYBFuqw7Vt8WUlklQKMw8tobzHGpjDI5Vhh+qhM=;
	b=ET6rnhVbXAwV+gFHVyF/dlO0x1a9KJpbfqa3gYDLZ1IRDcv9Hl55amqXA3wXX142Dz9N
	 BJmCbl9dcChsUD8LTIvjuifSUHwoTLFpXagBnVLVgZ7x/Y5WXOquDrn3mfZP4EkaK9E5h
	 8e/GR4r16yCM0yL4A6Q24sg2VLmfzAatvAqG8rA289IZX7p8q6m+/7nWTL0swm+a8t4RU
	 Df7gIEnzHBd1x2zMcBbx4LFjTff2Zdjzitqmtc+2sJ8OO2Vecg0nY6Sp11IeXf9Sjr9fY
	 2PEstObbBHw8r2dbg89hXZ80Y8Zv/5xGjfR8eLcD/u9XnnfSrXhQxGunsfpixQbzxTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=iB3s6iWz;
	arc=none smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC459606A32D
	for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 18:01:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC459606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=iB3s6iWz
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f1ce55e584so534192e0c.0
        for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 10:01:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797616889; x=1798221689; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xBpEiYBFuqw7Vt8WUlklQKMw8tobzHGpjDI5Vhh+qhM=;
        b=iB3s6iWzarYcTjI6nENSav0hCXA3JY+iwro35ltuh2ipavMEy7FbGecXxrTK4683XP
         Nf5oVElwq/C78pDF4ZGoKOr9qDHLTzw17Wr/GpypO1jLyeHYAdfUFZsPRYHeRJeRf4GW
         n+Z1xr67/gmwQpTxHpIz4crYYcGe01a0MAysKT5XfaDKDuwu3LkqRi+Fl07z0tsN1bUf
         qHnIq50NqSgcfAaCqfO5FSaaokOKyQUt0tdXnia/GqlUPVr/L7xQ8owL1Rv5Ko4tUUi/
         cPGECmmd/1v/ddxxF/2BXSbm9NBWZmdOunE5DNqMifF5X/6B9HmOY9zslGjw5KHS2YRk
         9VsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616889; x=1798221689;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xBpEiYBFuqw7Vt8WUlklQKMw8tobzHGpjDI5Vhh+qhM=;
        b=L2R929Cg7toZLmxnv4b6pJCv3BnNV9GK8PkhK37UAAgGIsULMw5hPFtWxJVoPdczG9
         24Cl86q+iGh/rEDf5Dqq9oCvSS0LTIRv8BpIYfzJOwClQSvDUiJ6D1fjmXdegtr5R74r
         gfv0ajuIGBRWszIQUrsNqf5nJVY4ftV9qPrLC+1ycFu4DYt/uHtyBOgLsKPjCshwFbuY
         H2rJEanIcbZE1WMalKqWt5LrI2x6TCD5aqB9wtFk8QxlmSY9s2PTNj/j7J6hWyab37gE
         w1dXE5eQuePNGl8C9lZswKB2goN1XJ+QuMOXdjDlxeXfob5RosWueSg7p+xgw4ckCw3K
         pdpg==
X-Gm-Message-State: AB4q+uEH32p6ysm6Yg54mVRru949KYMWsZpXCMy/QUsQJtA/EjdxRL3o
	my13piqQmuVa5vx+BK5yagjZgk5O+MGw5y0YATxd3+M0+1/7rw5sAu/16jPNy3i9RAkmXjRUhjr
	DnT+e
X-Gm-Gg: AZFdTZcu8KYEuNbsmSgRa4rl3Ckc1uJ01aEMAxQkxonHGQk4OIXYFoJEY/jPrBwLGQV
	dPZbBxEKr5Fq3WahiAOz9lUpbwtPt3QL+3VR7/kmsXpjxPyrSMCIXx5+IqKQ9Ywho1pWBTpAb2h
	UBKbQppjM+fTrEyuJraGJqmegXEIuzx+U261x4M/r7BdgXRe3hIu+WLWtiYJsjpTEQzwxwTWfEt
	uUxW04InQpVTRnqBWNc0R37HKCh2NnY3620g+kdjKZ6qV3cN5T2ah7cK+rg93MrCB/hEFZqSRz/
	FQRtBfb5fkiD6JmA8q4mMh0IHnLYxIVkVFM3U1n4tI71aVRTGyRzZKScFa0x1740bFmwmzDGR6g
	ZAsCC2ABQHLMhfOEvDlwuMMhDxL0VaKbFunNmaTkNj4BG0WTGGHtr1TbeI82pZz1OqL65Fixbxs
	qD/LGHhS6yMaLJkJa9mT3I6vcl5wtbquJIafA2ng1Mk3NGKEpA9opnW+gs8gZoUYVOmOkE5Drto
	YDxqhv221o5SvUOxq606IrPyydKmWl9Agx6sKa9tlr5au1FNX31deW6d0S06AyeDJbf0hRbtlh3
	f9zM20Cm2MAyXllwzPk9EvVPwOlexM0df+pq6w7y9cdvrB0t06TOwklYpDNoqeI1i5nR4KGwZak
	WVc/vzm6szS6h7JQ12ifnpTeX1Ek=
X-Received: by 2002:a05:6122:181b:b0:5ef:ce10:db6d with SMTP id 71dfb90a1353d-5f1bfb40dd6mr3115372e0c.6.1797616888800;
        Fri, 18 Dec 2026 10:01:28 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92435824798sm74819696d6.32.2026.12.18.10.01.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:01:28 -0800 (PST)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [RFC PATCH 06/14] cxl/cram: trim freed pages through page
 reporting
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Arun George <arun.george@samsung.com>
Cc: linux-cxl@vger.kernel.org, linux-mm@kvack.org, gourry@gourry.net, 
 jic23@kernel.org, dave@stgolabs.net, david@kernel.org, ljs@kernel.org, 
 arungeorge05@gmail.com, vickey.nitt@gmail.com, gost.dev@samsung.com, 
 Vikash Kumar <vikash.k5@samsung.com>
In-Reply-To: <20261217175353.3734845-7-arun.george@samsung.com>
References: <20261217175353.3734845-1-arun.george@samsung.com>
 <CGME20261217100658epcas5p4f578c84b1f8bd82edd0f3135dad0551e@epcas5p4.samsung.com>
 <20261217175353.3734845-7-arun.george@samsung.com>
Date: Fri, 18 Dec 2026 13:01:27 -0500
Message-Id: <179761688786.3888756.12155604319022545614.b4-reply@b4>
X-Mailer: b4 0.17-dev

> +
> +/**
> + * collect_node_free_blocks() - hold free blocks out of a node
> + * @nid: node to draw from
> + * @blocks: output array
> + * @max_blocks: capacity of @blocks
> + * @nr_pages: out, total pages held
> + *
> + * Return: number of blocks held, 0 if none.
> + */
> +int collect_node_free_blocks(int nid, struct node_free_block *blocks,
> +			     unsigned int max_blocks,
> +			     unsigned long *nr_pages)
> +{
> +	struct zone *zone;
> +	unsigned long pages = 0;
> +	unsigned int n = 0;
> +
> +	*nr_pages = 0;
> +	if (!max_blocks)
> +		return 0;
> +
> +	for_each_populated_zone(zone) {
> +		unsigned long flags;
> +		unsigned int order, mt;
> +
> +		if (zone_to_nid(zone) != nid)
> +			continue;
> +
> +		spin_lock_irqsave(&zone->lock, flags);
> +		/* High orders first: one order-10 block covers 1024 pages. */
> +		for (order = NR_PAGE_ORDERS; order-- > 0; ) {
> +			struct free_area *area = &zone->free_area[order];
> +
> +			/* pcp migratypes only: skip HIGHATOMIC and ISOLATE. */
> +			for (mt = 0; mt < MIGRATE_PCPTYPES; mt++) {
> +				struct page *page;
> +
> +				page = get_page_from_free_area(area, mt);
> +				while (page && n < max_blocks) {
> +					del_page_from_free_list(page, zone,
> +								order, mt);
> +					blocks[n].page = page;
> +					blocks[n].order = order;
> +					n++;
> +					pages += 1UL << order;
> +					page = get_page_from_free_area(area,
> +								       mt);
> +				}
> +				if (n >= max_blocks)
> +					break;
> +			}
> +			if (n >= max_blocks)
> +				break;
> +		}
> +		spin_unlock_irqrestore(&zone->lock, flags);
> +
> +		if (n >= max_blocks)
> +			break;
> +	}
> +
> +	*nr_pages = pages;
> +	return n;
> +}
> +EXPORT_SYMBOL_GPL(collect_node_free_blocks);

I think my preference would be to re-use Free Page Reporting and
mm/balloon.c rather than implement something like this.  Similarly
i think it would be better for a core service to implement this
so it's interface is general rather than driven by one particular
driver design.

Much to talk about here.

-- 
Gregory Price (Meta) <gourry@gourry.net>
