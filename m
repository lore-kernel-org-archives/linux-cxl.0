Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823126;
	b=GYmxnFgZlKU58Bd0Lt1iCTxeXgc/PiwUamgP4FI4uQZ3ZxVpJOaCYSMFVPyb1v7x4t+W
	 oo11ISoveUbVv6bH8ma5N6Um4vmh3/Bt0GMZxKCp58NjOu3cWXMtBZGAAXXaq0hm1gUMu
	 rXg1Sd6U2yB1a7YjUgwXoIM2qmEhyEiaM5K+yEadEeaVjLmOp+cXiavlGhyoCviy7X258
	 x8CMEba4kiiImsvjeyyD7xeMI7fhvTRwW9SpKVyoG5rSTeE08R2wWR2A07k14Z/y+/9Nn
	 E84O7UeegsXR8PJDws0CxDRYBS9ul3rTpAg1Z8vVj+o5/qy6OQLlp1JSo0nLXeci02A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=7k9ENXXla7GEMVTAUk0LQA6L2vqkjbHnPOMAYMY0EZI=;
	b=4d8/7JrGEow1l6Q/6/A5yLyMaKRqt9BU2SOHoDkBMnfnPf5Ip051I7r7woTU/KCjCVId
	 xWq76ChWtp0+HnAu778SR513y3KOezqcItIGgq4fdkxQwbb4KOOTJ5yUCTZxUkDUCnXRI
	 fouoNjMglQFrOy/x5PDzijFASqqrKFjqus+TyhN46UI8iZkX1Z5P+M6cucgynD9KPwPKo
	 8CTHzs7n5WPbxk4srvHJJgJF9TPaG6urZrQfAQM95mJRVNBXSBT36yklq7INnkCu1EdRU
	 WSoOe+q9fY7RdFKhbFLMCleOJI2kulAalosRncTI2AR8xnYBTvkq+TcLysFpil3xXhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J/5QRTDk";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7464B606A31D
	for <linux-cxl@vger.kernel.org>; Wed,  9 Dec 2026 13:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7464B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J/5QRTDk
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e0efd1bd5aso523485b3a.3
        for <linux-cxl@vger.kernel.org>; Wed, 09 Dec 2026 05:32:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796823126; cv=none;
        d=google.com; s=arc-20260327;
        b=FAvENIFgrPDnvkVKZtCLhnknBtFvbEM3ATtANtNLQBYEMe2Drrp7GWGD6omr9Ky5WU
         Ss22NkeaKUE8tjiPuU1ymYR74tmbRP9MpxFc68BenS+CIWPxrsHR9rBeJ4HaGk2UQOWo
         5Z9rxSGGeozpuPjgPc9LibmDc860Qp+oJ96MgQRDD3lXoPCnfYmo5VFZwUqMVmjXPwEw
         An1DOSd0N7O5mqezdJdlSLSEKA93Jo9ICbHfKhOpW4NiJCyceK5CroIhEGDZkGvpcSnM
         A4ZmjHCAl4h6Yt6tZJeEBajf2AjjywZ9o/sI6ZSeQ+Ge4IpIyiuV3ljWg3qleSNzLmKG
         ZBXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=7k9ENXXla7GEMVTAUk0LQA6L2vqkjbHnPOMAYMY0EZI=;
        fh=WmXPNGgTa/5a59zROFUTiNnhIETAwn+DpaeZIpgeb0U=;
        b=fvdWkbOJRcw+Xm7qh3kjib62ec0KG3e9GfApbPw+CX05e2AqiNgOAC+wRMDwS5aepG
         SSGIlWNOXA3bMfdTA0IRrbdnVFe7xMMsgEF2JDCQr6iiWMEmucAJnTr9p8vK0h3SOOxk
         nL8m6U9RFOTJLjh2wlbILtl/yaQ3jLv8XQIe+g2SbAvo0SCeSoomj8zIc4uyuJkzFtvJ
         PbuyKhhI0UGj68UlxXQV4usqvVhn5Yn38QDxAM5DsxflEIjojTvXHHmyan74Be2yI+It
         DiNIAfkteFd8lbpQaNHbqJYNDRvqui4a0gQl1vXl2I5RRDW+zWXJ/6YVujctc7XamPhV
         3GZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823126; x=1797427926; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7k9ENXXla7GEMVTAUk0LQA6L2vqkjbHnPOMAYMY0EZI=;
        b=J/5QRTDkkhNsVYByXHgcMvHFqXqdHSX8ytwmS6oY9is6vHsC7/bUXf5kXtNnKw5mSm
         hzCOvMN+418wyLW49pr2kzlZwENhPlI6VLqPKxA5D61l0+9539d85IpJZEzD8kBzVTfi
         epLXOvtv2rd9t5pJrcDh6qOCc2Jog74g3sLx5sAOaWcwr2ngLcJEpmVmUl6ZCykgAHXI
         FG3ojbOA93O+I/hru2Fx/jEr19Y7LK2sIA89Il7NjD8OW0mbTQNUL/EHQKFjcP0Qv5qH
         jBfOW58LL3hWri+ptToMZnctOAxmm3WrxXO+ie6d0NHCum5M8mT22gxkyMzvki+QH6bc
         bM8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823126; x=1797427926;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7k9ENXXla7GEMVTAUk0LQA6L2vqkjbHnPOMAYMY0EZI=;
        b=HjpGGM7G8Pk8xbGeasgd/TsgA3JB+gPkGMaprnBAa4Ssw6uhjUP2JZmljqlVtd49uo
         QJMSFzmO34xvMME3t1uDu8YtEazZm3x2fGltzZFPBA0XrasFEUkNvP3kXct8+YCR1ZzQ
         qicBVRRi5jg2KympbmZ9UAfcZOlARveq9XFr1BMeof3Aps3sEbfmoaHTOctLyVbQK5/Z
         002xNraoVB5K6g7IB8S/mAPzNDnfMbyKxV1e75X6kwmdjJGkJXB7Lu4tnLivNck02yDT
         ILMAOE7j3NLkfx26Paj7Oz8Bl93d5NXh7n95obH/5e/Vm2i6rxfc0CHpoE8k3wjqDlZf
         t5tA==
X-Gm-Message-State: AB4q+uGfLJaXXt9zXH9is7aLZoIKaSqZkwz+agMQgO6FLeKoPxKEJ2Vp
	3CUeYeKxBurwkb7Ma/Dkxje/EAUgVvXzvfgka0yIIfLCaejE+0wXUjmhMF1SL/8XQcEiG6sybC9
	2IKlex09HM91FZliyPfg9FJhnfx/gPYE=
X-Gm-Gg: AZFdTZebOu7FJu8HikEtT+aBcTcpObOyp7S8vABJsEmrqeCIVtkvgcHitCIcHDYHJAI
	9WEJlDZaVBCN+a/HGygnE60sPxZgiecTtGfTZ2MzbQDuRcQOUAAaUeiaZAc4ob4YTJdao38HdSl
	MxcOE23VH6iOENy4XzyGUk7Bq/Ug393CLPp7UH9J0qkh+z/vuQRMFrZEHXpuIQIa9cMTUCgTL1/
	MDHD+5MlSPZ+hFD4TD8Op2hR76g5r0A8aqWyVoqFMlzxFYAzzoO5HcGn08WaKyjabKPhdbfKQNt
	Ra86VS7VQnfy/+lvWktwfPeE3wMgYyIytR9FDtbLr7YQXQFc6M9Yg5zxboqgs/KkAznXr9ygrp4
	FfMB3BSq2UPSkFknvn9fY/xjuV2SsRGKM6IsUfaM=
X-Received: by 2002:a05:6a00:4b52:b0:8e1:b5e7:a95f with SMTP id
 d2e1a72fcca58-8e4f998ada7mr2847931b3a.24.1796823125741; Wed, 09 Dec 2026
 05:32:05 -0800 (PST)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204135754.639574-1-unsung0317@gmail.com> <20261204135754.639574-3-unsung0317@gmail.com>
 <axibe_A4JWvLF_TY@aschofie-mobl2.lan>
In-Reply-To: <axibe_A4JWvLF_TY@aschofie-mobl2.lan>
From: us l <unsung0317@gmail.com>
Date: Wed, 9 Dec 2026 22:31:54 +0900
X-Gm-Features: Aa3M54rJr6AnByJHb4GfSHSqMTnT88VyGcFZ4PxTMm0nGaxsO6VUs7BTZS_pnDc
Message-ID: <CAKKLb64WOv5=VQvPwYsm0Z+rncuV69SKKjMHpARkw7Yw+Xs3Qg@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] cxl/acpi: Correct the add_cxl_resources()
 kernel-doc on a trimmed window
To: Alison Schofield <alison.schofield@intel.com>
Cc: linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Davidlohr Bueso <dave@stgolabs.net>, Jonathan Cameron <jic23@kernel.org>, Dave Jiang <dave.jiang@intel.com>, 
	Vishal Verma <vishal.l.verma@intel.com>, Dan Williams <djbw@kernel.org>, 
	Ira Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>, 
	Richard Cheng <icheng@nvidia.com>, Ben Cheatham <benjamin.cheatham@amd.com>
Content-Type: text/plain; charset="UTF-8"

> Please fold this into patch 1, so that the comment and the -ENXIO change
> land together.

Will do.

> With the drawing and the first sentence changed to show that layout, and
> the rest of your v2 text kept, the comment should look like this:
[snip]

Thanks, I'll use this text as is.

I'll wait for Ben's report before sending v3, in case it needs another
change.

Thanks,

Unsung
