Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588536;
	b=YvGGxIyexuly6LqsAhdxzIgFP+4FSOAMeMjpbXqm9hNvLQGl5ajK6liXkxm3wqhm+TWg
	 rSsvSiDtIqVLTlRXqvQ/9FAFM7SvKkwja6CgS3GgNYU35b69EIqZoYcWXMMuY1Wvycyex
	 We65fUN1BGiQ4ieiZxPcT4LsAowkdBD9chM3QCNQVsvZ+szkAr2HeZ91Z7nGoiAg8MdZS
	 u6gAna9Ds5J+vzhAK6/ZBk34P09LX2OpOKVvABovDBulK/NtUyoD/pIYfRCdMMtowjC59
	 tVn8/zRGmFFTxC6p4kZgb/akSH9NAEKymDQsXP/87ypDC7sBkOLWTIrS3+ne1Rr0w5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588536;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 In-Reply-To:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-Sendblock-Type:CMS-TYPE:cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:
	 References;
	bh=GTQ+QRx6M+BNGJrFOv/kFZhEbDLvDcsSKjTjxMOk89Q=;
	b=TONOb51p3mXL09JJz/zsfJzcqaXe13ep1j5WXMMH1sud9arh1K64HWFYoOnoRtRP35Q3
	 V3arPXIMe3nnFeMZRhCoY40/XSUUTTOU9PIC32Ztbr/tj1femmmLS5+E3AMLVw4HVUX3d
	 iCSKPa8JmORIRLjxvLBHCjlXYS1LIX2teo8KScjXuQK0SZw8Gq4Ypq2+j/j1vExGbpRY5
	 8NG31RqG7YZQ4HI4nDwMRZhz9BzIetuDT+Nz2IIGwHXm4O/2HX2HNrOVog2EpuEHbJ2sF
	 PKzwVIAqN8j+uIX/VtsU/ZT1yM4Eao3rCxAwm7x147JJsvYLwsNc28iOUQkM1LbP+fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=r8r3L6Gd;
	arc=none smtp.remote-ip=203.254.224.24
Received: from mailout1.samsung.com (mailout1.samsung.com [203.254.224.24])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD89606A32D
	for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 10:08:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AD89606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=r8r3L6Gd
Received: from epcas5p2.samsung.com (unknown [182.195.41.40])
	by mailout1.samsung.com (KnoxPortal) with ESMTP id 20261218100853epoutp01347fc8419db2f0ef7e5db6ebbfb275f8~yUT9C07NR2561225612epoutp01J
	for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 10:08:53 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com 20261218100853epoutp01347fc8419db2f0ef7e5db6ebbfb275f8~yUT9C07NR2561225612epoutp01J
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797588533;
	bh=GTQ+QRx6M+BNGJrFOv/kFZhEbDLvDcsSKjTjxMOk89Q=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=r8r3L6GdafuMKJTNzp1PoOo6oB+q295I/Zi4Ae+Q8YETbSx7gj1iBng0A8EPDc5cF
	 gyMwmh2y9kX7ORBv7EgaxLCZrOMcoUI5OW/KGI0eEMBJUa6UgPLrKEm1NGAHlOec/S
	 JxzzinDrfaHXd+rH9AJf3etu1aO+/zgOfrIIHQqI=
Received: from epsnrtp01.localdomain (unknown [182.195.42.153]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPS id
	20261218100853epcas5p1742138c34d8737f2157e5fc4f82ba456~yUT8qAui80040300403epcas5p1S;
	Fri, 18 Dec 2026 10:08:53 +0000 (GMT)
Received: from epcas5p3.samsung.com (unknown [182.195.38.94]) by
	epsnrtp01.localdomain (Postfix) with ESMTP id 4jrNfC6fK1z6B9m7; Fri, 18 Dec
	2026 10:08:51 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPA id
	20261218100626epcas5p19f9511d32326b89f56b008bb06e34bb3~yURz7Fkiw3247932479epcas5p1G;
	Fri, 18 Dec 2026 10:06:26 +0000 (GMT)
Received: from unvme-SYS-221H-TN24R (unknown [107.99.40.127]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261218100624epsmtip18c666d8654606be5ee0dee0c99407ee1~yURyV_gPi0496804968epsmtip1A;
	Fri, 18 Dec 2026 10:06:24 +0000 (GMT)
Date: Fri, 18 Dec 2026 15:37:55 +0530
From: Vikash Kumar <vikash.k5@samsung.com>
To: Jin Jo <jinjooo0321@gmail.com>
Cc: Arun George <arun.george@samsung.com>, linux-cxl@vger.kernel.org,
	linux-mm@kvack.org, gourry@gourry.net, jic23@kernel.org, dave@stgolabs.net,
	david@kernel.org, ljs@kernel.org, arungeorge05@gmail.com,
	vickey.nitt@gmail.com, gost.dev@samsung.com
Subject: Re: [RFC PATCH 10/14] mm: write-fence anon demotion onto private
 nodes
Message-ID: <20261218100755.sknfuciwfuvrghmq@unvme-SYS-221H-TN24R>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <CAJBmuSiUWWi3CNruPijMEVLPK-x4GaxM8=hB3Do0LWYbxZ2AAQ@mail.gmail.com>
X-CMS-MailID: 20261218100626epcas5p19f9511d32326b89f56b008bb06e34bb3
X-Msg-Generator: CA
Content-Type: multipart/mixed;
	boundary="----LnDUerbG9Deq.DsHHjcvkJZZ9wSnxHvf158fyjWHY96YOyEs=_6853f_"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261217100705epcas5p140501981260d8c89c6fce9f17dfc7ed8
References: <CGME20261217100705epcas5p140501981260d8c89c6fce9f17dfc7ed8@epcas5p1.samsung.com>
	<20261217175353.3734845-1-arun.george@samsung.com>
	<20261217175353.3734845-11-arun.george@samsung.com>
	<CAJBmuSiUWWi3CNruPijMEVLPK-x4GaxM8=hB3Do0LWYbxZ2AAQ@mail.gmail.com>

------LnDUerbG9Deq.DsHHjcvkJZZ9wSnxHvf158fyjWHY96YOyEs=_6853f_
Content-Type: text/plain; charset="utf-8"; format="flowed"
Content-Disposition: inline

On 18/12/26 03:37AM, Jin Jo wrote:
>Hi Arun,
>
>> +     if (!node_placement_check(folio_nid(newfolio), folio))
>> +             return -EBUSY;
>
>In __migrate_folio(), folio_mc_copy() is called before
>__folio_migrate_mapping(), so we may end up copying a folio
>only to reject it here.
>
>Would it make sense to filter out folios that would be
>rejected by node_placement_check() before calling
>migrate_pages() in demote_folio_list_private() introduced
>in patch 04/14, while retaining this check at migration
>commit?
>
>Thanks,
>Jin Jo

Hi Jin Jo,

Thanks for catching this. With a write-fenced private target, file
and large anon folios pay the unmap and copy at the commit point.
We can filter them out up front with the same predicate. Will fix
in the next version.

Thanks,
Vikash


------LnDUerbG9Deq.DsHHjcvkJZZ9wSnxHvf158fyjWHY96YOyEs=_6853f_
Content-Type: text/plain; charset="utf-8"


------LnDUerbG9Deq.DsHHjcvkJZZ9wSnxHvf158fyjWHY96YOyEs=_6853f_--
