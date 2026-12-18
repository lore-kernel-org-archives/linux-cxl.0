Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588517;
	b=qj9b/+S4iGdd/fZJ7uu/3ncTBciltSoK20JgQnQwt+FsI/3GdK2Hr7xDgnfDbjuLSDy2
	 nMHC+4T47gFux76uhEbNwWn02g0/513W/n5bWk/9bVSaAxkwNzBNMBFnLB0+rI92zRAcV
	 nGaRcuf2wTKdK0fsgZL7NRuuqjewfv3MnEB3eQuNq9tFunVsSThSdDpCoEf4yEiOxZ2aU
	 JRQgMjS8lAUSFdAPX4yD/fRoQ/fUaO0et4gB5j0zDjCaWUOa6uTbARf4Uq/cdIS6fyvFr
	 j/pbsFHcVwCbvLBstuBY0C5EbCbD9SJjkmvDPlUv0dKwMsbbqSMr0K5xbULMfwdxnbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588517;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
	 Cc:Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:
	 cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=w74MXsH2cTWfJv7Su2nrVwTeOgyEAMcbXL7ijV832qU=;
	b=zA3k4FBtP6C92CfynHalMqId5REH9RXip6Q63jNvSzkuVZKGl5fgtGyn9llGQsZ3zSLA
	 E3qAKZQLob2o5J0dOwNb1ir3MpU75AgB3OZnKuNZA+CeE/zTH6wJ98vrregCoZhVls3Zb
	 HMmCRwCotkBagRbJ5ei2drIesNwWArEdyyjiOFBc0qy3+3ma7tGompVfqP2Y4umUrMr7A
	 A/bnhb1+ZdKOXiNRzs9bdnPi6C+jqIqALYZnJgqhCY8cWGGG211B8X1RKEvOSJvuUyA6P
	 Un/RdDG9kj0Q2UCrkBp7yBCTUjWzK49LqIp8NEf5y4xw9kwwDhz3azPpy2BlgWR5QFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=BAMAT5Gy;
	arc=none smtp.remote-ip=203.254.224.33
Received: from mailout3.samsung.com (mailout3.samsung.com [203.254.224.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AFD9606A336
	for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 10:08:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AFD9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=BAMAT5Gy
Received: from epcas5p4.samsung.com (unknown [182.195.41.42])
	by mailout3.samsung.com (KnoxPortal) with ESMTP id 20261218100833epoutp033aff6c866379d50b6bb3e29e531cfb30~yUTqM7JzJ1643516435epoutp03p
	for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 10:08:33 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout3.samsung.com 20261218100833epoutp033aff6c866379d50b6bb3e29e531cfb30~yUTqM7JzJ1643516435epoutp03p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797588513;
	bh=w74MXsH2cTWfJv7Su2nrVwTeOgyEAMcbXL7ijV832qU=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=BAMAT5GyTnzvwdP2CzwlATavbxosSvz1Lr1p2kqyOe/WGW+12DBh7NlUbmxYzXk7e
	 1jCDutDtpEhkEYdE/jnNmL5s8CUHxWVhe5IMeNK9LByFUq5nIdCtN75uunWHAw7dEO
	 bqNiNPmbJ7+Xu6GTDeGf+I9XIVeeXFtxySBFM7AM=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPS id
	20261218100832epcas5p31949491203a64d5fd23ebe2194701e59~yUTpin0PC3162731627epcas5p37;
	Fri, 18 Dec 2026 10:08:32 +0000 (GMT)
Received: from epcas5p3.samsung.com (unknown [182.195.38.90]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jrNdq3qr4z6B9mF; Fri, 18 Dec
	2026 10:08:31 +0000 (GMT)
Received: from epsmtip2.samsung.com (unknown [182.195.34.31]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPA id
	20261218093249epcas5p48513c663bb94ff368aff866954460e7e~yT0eLocXR2279222792epcas5p4M;
	Fri, 18 Dec 2026 09:32:49 +0000 (GMT)
Received: from [107.122.10.65] (unknown [107.122.10.65]) by
	epsmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261218093248epsmtip21a5f210d7a1c3eaf8c02687f76fb2c2a~yT0cuVjf81895418954epsmtip2C;
	Fri, 18 Dec 2026 09:32:48 +0000 (GMT)
Message-ID: <53a4eea2-4260-4c6b-b43f-a966f531438b@samsung.com>
Date: Fri, 18 Dec 2026 15:02:47 +0530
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
Subject: Re: [RFC PATCH 00/14] cxl: Add support for credit-controlled CRAM
 (a poison-proof thin-provisioned CXL compressed memory)
To: "David Hildenbrand (Arm)" <david@kernel.org>, linux-cxl@vger.kernel.org,
	linux-mm@kvack.org, gourry@gourry.net, jic23@kernel.org, dave@stgolabs.net,
	ljs@kernel.org
Cc: arungeorge05@gmail.com, vickey.nitt@gmail.com, gost.dev@samsung.com,
	Vikash Kumar <vikash.k5@samsung.com>
Content-Language: en-US
From: Arun George/Arun George <arun.george@samsung.com>
In-Reply-To: <c105b76f-50f9-4820-a40e-6e868f07c30a@kernel.org>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261218093249epcas5p48513c663bb94ff368aff866954460e7e
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261217100644epcas5p49f8e333e0c63471c9a221ef170536290
References: <CGME20261217100644epcas5p49f8e333e0c63471c9a221ef170536290@epcas5p4.samsung.com>
	<20261217175353.3734845-1-arun.george@samsung.com>
	<c105b76f-50f9-4820-a40e-6e868f07c30a@kernel.org>

On 17-12-2026 06:40 pm, David Hildenbrand (Arm) wrote:
> On 12/17/26 18:53, Arun George wrote:
> Hi,
> 
>> This RFC series adds a credit-controlled infrastructure in driver layer
>> for thin-provisioned CXL compressed memory (CRAM) devices. This approach
>> introduces a device credit based write control for thin-provisioned
>> memories. This work complements the 'private node' series [1] by Gregory
>> Price and together they make it possible to access thin-provisioned CXL
>> compressed memory safely.
> 
> Didn't one of Gregory's earlier series include some CXL compressed memory prototype?
> 
> Anyhow, it's not a good use of our time to look at this driver here until the
> private node work is in safe waters.
> 

Okay. I acknowledge that private node work (prerequisite for this) is 
not merged yet.

The intention of this submission is to:
  - argue that there is a safe way to access thin provisioned memories 
without having the race b/w control and data planes (it is the 
difference of this work with the earlier ones).

- argue for certain interfaces (demotion/allocation control etc. as 
shown in the work) from MM to support these kinds of memories as private 
node work gets merged.

Hope it makes sense.

~Arun
