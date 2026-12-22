Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963878;
	b=3Nni0XFPDciBDePLbbkbQtOrToqtkwcMpWHqaJTsbcv50xuH8esom9xcDo7ir13NfBOL
	 /phGqgcJ3xKWbQPYyOYP+3EBqtPLMh8EIifDf5nqvMkHwOkq5M7RmNRHBEhTRuDQ9P5SZ
	 k31UaXkaLWeMdVNXDqBCnbaYSbPVmlrFqOjxmBf/531yqhuBK1BRtaWBfqWJqEMKLcNdR
	 a62HBpL/6O3OXE20NRV4r3I8G47B/UIk/lAHDylZbCd3iJegRa3MWci13lbB5TiF4P565
	 DRXZv7bowo+xyhjmOr7Ym3t/jvA66VnkHs27tNC1+tDM/Kj0bJxxaYSsdYB9+cZgZjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=3vVXPkIG5Eu/uF8+zAHr1ozehqsLMZdD0LlSTqz3lac=;
	b=Fi8qdTFYXJ40bWdIddZeRDWqSiXOtp6veLVUDwQUYNBzHLmMee8XGERiokHn95yFZz3f
	 D0YhXHCOO6PYfCjhXKwb7/82zI631wtvKWalS1XG/CgMUKbKV5KmuN5t/DZrG8LszZH8M
	 Yvtv3zWEqZPjQrBTOspfMIrFLTSJSi7upy4QD7Aywxt3JgS3oKwXLJYGxTFBx7EdzOE+K
	 IJzjA+pud8p6lPdR9a/Ad3yhYbAeAcs6lQnTWwb3UXy6q95wgLmMRPBQfeG9xX0tMtm3h
	 8NLs+idupYUm9QAbBfmux8+Ldgtun5+CT7wtnZqxTbCCTr6Pcw5niMbCfNSVSuyd04Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OZCuceL9;
	arc=none smtp.remote-ip=209.85.210.199
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66725606A697
	for <linux-cxl@vger.kernel.org>; Tue, 22 Dec 2026 18:24:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66725606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OZCuceL9
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f2304e2653so1036536b3a.3
        for <linux-cxl@vger.kernel.org>; Tue, 22 Dec 2026 10:24:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797963878; x=1798568678; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3vVXPkIG5Eu/uF8+zAHr1ozehqsLMZdD0LlSTqz3lac=;
        b=OZCuceL94cZVo5lZT0BtUW52d3suHT25/NlHu7Ggt2kdXnnANZg+uDiZz5i5brvsFg
         8AuDkDiP9aD1SjqRw25Ry29uovmjVT2qVrN6wzkNcv97dgGYFMP9t8tOqrMqCe+hVlJE
         LOVq8RikD2wd+XFNmaasgf1W7uS/M9Y+Q+v9WoUCF9nFwmPahbAJSRfBu1lKuwOV2EDb
         T2xh8aAJVmn9aV4xQf/be+jkicnYGep7mnjiWM+3aVlI7miijpRZhp4Roi2kc6sZgMy+
         AHtpqkiwIpaEMdVPO4H/paF50wM5c7knLDHZbgdFZBzbl+fBODutXrsCr/7AcmqzaEh3
         8C4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963878; x=1798568678;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3vVXPkIG5Eu/uF8+zAHr1ozehqsLMZdD0LlSTqz3lac=;
        b=OHfkLR6ifMANNyIBMDDGsf0Y4BR+Tc2OlUC6Qkit6w/YAT5CEtHXENyMdwQDp6xtYw
         1gJykhuQOWslaCdN/5YL9/nn0FSzkx5s75OOdlrIvYpM0fiWnyU4kwzWdVS55OqAKQW5
         WjeN6d83Ft3qqzNyvz9MSd9LpuF/EGdSBI5X/LUiYHtEKAvtXabIY2OKDL+G+dmTXd5X
         odtBqELk6IOvPKK+LbeBFo73K1TOmSkzPqBu3R3rs6cfvK/XRmWpq9NSPgmAegKkdQhC
         5JdRCskbHW4SJHvv50j0TfOddkuxixvwpddATWm7GdSrZRwZPtnj+C9rfKYwi9r/1fwn
         gWew==
X-Gm-Message-State: AB4q+uGGk+6p92CqjMajPZKYCzivBAJZwGlqO6SABH33NwBVTU1XB7b4
	icHueErcGJxfqN9WRy6Sqqggfga4pXcnzIXt7soL6JgbXehRXOhB3neFjvSm4ac/iEe4i4ugAq6
	dBvcVniVhBo0UNvAc4MvWeJf3rB9y/1tjXg==
X-Received: from pfux21.prod.google.com ([2002:a05:6a00:bd5:b0:895:484e:a34e])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:4654:b0:8d8:35fe:f54 with SMTP id d2e1a72fcca58-8f274d7997cmr2964807b3a.32.1797963877560;
 Tue, 22 Dec 2026 10:24:37 -0800 (PST)
Date: Tue, 22 Dec 2026 18:24:37 +0000
In-Reply-To: <20261221102405.89867-1-huanggaobin23@semi.ac.cn>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261221102405.89867-1-huanggaobin23@semi.ac.cn>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222182437.236907-1-rathodpriyank@google.com>
Subject: Re: [PATCH] cxl/pci: Prevent re-arming sanitize poll_dwork during teardown
From: Priyank Rathod <rathodpriyank@google.com>
To: Gaobin Huang <huanggaobin23@semi.ac.cn>
Cc: linux-cxl@vger.kernel.org, Dan Williams <djbw@kernel.org>, 
	Davidlohr Bueso <dave@stgolabs.net>, Jonathan Cameron <jic23@kernel.org>, Dave Jiang <dave.jiang@intel.com>, 
	Alison Schofield <alison.schofield@intel.com>, Vishal Verma <vishal@kernel.org>, 
	Ira Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>, 
	Richard Cheng <icheng@nvidia.com>, Ben Cheatham <benjamin.cheatham@amd.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Gaobin,

On Mon, 21 Dec 2026 18:24:05 +0800, Gaobin Huang wrote:
> Hold &cxl_mbox_cmd->mbox_mutex across clearing
> mds->security.sanitize_node to NULL before cancel_delayed_work_sync(),
> and check sanitize_node before scheduling poll_dwork in all three paths.

The locking around sanitize_node across __cxl_pci_mbox_send_cmd(),
cxl_mbox_sanitize_work(), and devm_cxl_sanitize_setup_notifier() closes
the poll_dwork re-arm race cleanly. +1 on Sashiko's commit-log note;
with that fixed, feel free to add:

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
