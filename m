Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211664;
	b=R9mm3M5KPzlrzkAFLSKHUwjRrsOXo6sRhtkKe6h5R9EfHtIfFFblE0/BXmMYRnu6AnVF
	 YTeCltqmQ+87L+u4CvnntiEd2AYWVJ+FopqZG4KMQKa3OalxdogbGXFtSj5q73OWAnIPQ
	 y8IHayoqSaGV15T2OjTl5bG7nRX29e2HF5Zu7XbCJMXJN7Cns5LL5TJwtU/6wStDT8aXv
	 mSGVwTULbJhuQxVtZ6xIodnV+w9nltNVjbSPj+QaD3dHDVWjYAk1kMp1K8xkfSTj0Uj1d
	 5N12EKQ10bXXqXpxok9Za7bcdZdwAtt+Stz+C301/TVfFDcALyyCxM0/11G71LNV2KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211664;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:Sender:
	 X-CM-SenderInfo;
	bh=ZyIfksYPsg6IPihSHCm30wN8c8otbDMl8hHq9erqgcM=;
	b=fvz2sDTUIewL/xNzssES8oZBNKn37/Mft3cvI1xPnU838qPbWJrVXRUX8EdncDyc9BY7
	 n35Q4QnaFWJkUK0dL7AtlRd9pH6J7lHLggSr45tfSa6yqQ7yvAEON0Z7NRVXt67sfxgM2
	 KGkuRRB8N3Bvj3lLPj28+sDErcMP2A2AGSglVb4yvg9nwccUdx+DfCjp4lBuglPkUVU2Y
	 I1OQtwqTz9n4CH6ywBrbhNaRCxM9GoNy2WlA83eyHsPxotMde7nSng+KLUQ781kORWWka
	 3ItiuCsK8rduRVRjUAGrM4FkGW4cCeo9VchLtC1bHGNeeN169yZwzSyE3byveNY57/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cs0BFKQe;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6EE8606A31D;
	Mon, 14 Dec 2026 01:27:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6EE8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cs0BFKQe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version:
	Content-Type; bh=ZyIfksYPsg6IPihSHCm30wN8c8otbDMl8hHq9erqgcM=;
	b=cs0BFKQegY7BNYcdQvAGyOqlUK3DcBI1wLkLMSdFiGIXNhKvb5iov2mwXZoYzZ
	QN4zPYStW2SMmGlvtmi0tTe89HtXikN+Wu6sT/s0mDoxaR1lkZug3HaS1s/bhkkG
	LXm5j6e6ow3FCjJQqxCKpw2vsn/8rC+aGtockZDIicFZ8=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgD3X1jnRR9redpCLw--.50909S2;
	Mon, 14 Dec 2026 09:27:23 +0800 (CST)
From: Yongxin Yang <yangyongxin@kylinos.cn>
To: Dave Jiang <dave.jiang@intel.com>,
	Dan Williams <djbw@kernel.org>
Cc: Alison Schofield <alison.schofield@intel.com>,
	linux-cxl@vger.kernel.org,
	linux-acpi@vger.kernel.org
Subject: Re: [PATCH v10] cxl/core: Create EINJ debugfs files when EINJ is initialized
Date: Mon, 14 Dec 2026 09:27:02 +0800
Message-Id: <20261214012702.65642-1-yangyongxin@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261203082800.1661949-1-yangyongxin@kylinos.cn>
References: <20261203082800.1661949-1-yangyongxin@kylinos.cn>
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
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PigvCgD3X1jnRR9redpCLw--.50909S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Xr1xXw4DWF1xCw1xJr48Xrb_yoW3Awb_uF
	yUJry7Ww4I9rZ2k3W7KFyDXrs7Aw1SqwnxJr4DWr9rt34xJFZ7Jwn7K34Iyw1UursF9r9F
	v3sFyr45tr1q9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xRixhL5UUUUU==
Sender: yang_yongxin123@163.com
X-CM-SenderInfo: 51dqwsp1rqw5tlqrjji6rwjhhfrp/xtbDABwz0GsfRfwkSQAA3f

Hi Dave, Dan,

A gentle ping on this one.  v9 added the v7 -> v8 changelog that Alison
asked for (code unchanged), and v10 addressed the two points raised in the
Sashiko review: take the dport host lock while walking port->dports so the
walk cannot race with root-port dport teardown, and document that
einj_cxl_register_ready_cb() takes a single registrant and relies on
initcall ordering.

For context, the problem it fixes is that with cxl_core built in,
cxl_core_init() runs at subsys_initcall and einj_init() at device_initcall,
so the is_initialized() check in the debugfs setup always reads false and
einj_types never gets created (Fixes: 8039804cfa73).

Is there anything else you would like changed before it can be picked up?
I am happy to respin.

Thanks,
Yongxin

