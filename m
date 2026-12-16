Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385946;
	b=I2jWbOG37rTxYzsUxzPVtvw9MXMK57bETldFa3hvV5pBHMxYURH8TBnSnoOvt3BKj7BE
	 yTT/NZwvPNXuDaLvi9FHUj3fkpcGoCw9WM8ZBSgC7NEgMkX1WLpC+YmWnORUvE0NdDcSc
	 8Gqz5/m/xmrAQeCaw4itHiLwami/gYmXh2ZmY7A4xcUtIidCEoNXtr3shmQxYNbwiucp8
	 ivltDsElHqvXoOzTlm1Fk3xV4Sn8Lj7aXssFgjZLouMIfOtPiP4TkJJuW62PN9GkWEAhY
	 bEnD1iOjwo0udqgW0J0/UPlWzZFKOsZ4ORhJcMSB+g1Da8GsVuf8vc9LssuM3IKwXog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385946;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RydXaLoGQ2+JWerioeCucE+znMe7Hrn3I7FRTXWHobs=;
	b=m8HKWSkkqcdpQnwiUvXRPQSE+jqtAly9wnX6xqgozVnLk8M6jMQgLQpcYxguogFt2uFP
	 WUdS0Hyoj9IpRkcUooz84xn5AY6PXZWyXtI37G1guDboA22Z89jKlTDm8lr2e8SFkfsg5
	 /X4lV4BUcTU/OB2w0+h2Pkha0jLXz+WnG6Dt4Teku8v6C8fAuGGBbCXqIv4BARNJ55Xzm
	 mIsGB9fEqKELhmDmfAsWM3rlIN5xtX+W8QSY85xDPVhvtqcB2W+9yuhREGqHdZ3b946UX
	 G6y06L/UY8KJBV6atWbqfGj6mqhH231g0K9WZyfBgA+8b7xEGb20WJNfK4p0urnR6LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GGFzuIMN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B77606A31F
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 01:52:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GGFzuIMN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49F831F00936;
	Wed, 16 Dec 2026 01:52:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385946;
	bh=RydXaLoGQ2+JWerioeCucE+znMe7Hrn3I7FRTXWHobs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=GGFzuIMNPCoCQDMaxM1IQv12BzgiEzI+nNi14+PyJF8Jmm3KtnxrPB9dltIbnuRwM
	 W69P5WO3tAyVSx9e7jRDAffgLctTNKNOLFPToyW2LLfjg3jHHMwEqiS8U9CeYJc0ao
	 uTmo19SF6eoMFd7sNawn6FJt0uhzLV8zF9H8c5HUy+VlWLja4ELwwJ3CW2l0QzhKyj
	 PeFer+mR+saCL9RhH/he1o/0621AwYaV1C4U2brWVcBWKrsVleriwRXwKdR6ylqLr6
	 urTRW9xg+2bre+dwMlnCcZkFIMws04fVoIPrBGyugHDysHQcP+u1rq42aiAVr2eiX0
	 gIOS6fxwQpuDQ==
Message-ID: <sashiko-outbox-271819@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 12/20] cxl/mem: Trace Dynamic capacity Event Record
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anisa Su" <anisa.su887@gmail.com>, linux-cxl@vger.kernel.org
In-Reply-To: <20261216014157.17959-13-anisa.su887@gmail.com>
References: <20261216014157.17959-1-anisa.su887@gmail.com>
 <20261216014157.17959-13-anisa.su887@gmail.com>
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
Date: Wed, 16 Dec 2026 01:52:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] cxl/mem: cxl_dynamic_capacity tracepoint omits validity_flags
--

commit 63bb29d8f3c2607adc30ee06146e4ccb719f4142
Author: Ira Weiny <iweiny@kernel.org>

cxl/mem: Trace Dynamic capacity Event Record

This commit adds the cxl_dynamic_capacity tracepoint for CXL Dynamic
Capacity Event Records and invokes it from __cxl_event_trace_record().

> diff --git a/drivers/cxl/core/trace.h b/drivers/cxl/core/trace.h
> index 64c6ce0878e28..b7aa08b2bb653 100644
> --- a/drivers/cxl/core/trace.h
> +++ b/drivers/cxl/core/trace.h
> @@ -1108,6 +1108,81 @@ TRACE_EVENT(cxl_poison,

[ ... ]

> +TRACE_EVENT(cxl_dynamic_capacity,
> +
> +	TP_PROTO(const struct cxl_memdev *cxlmd, enum cxl_event_log_type log,
> +		 struct cxl_event_dcd *rec),
> +
> +	TP_ARGS(cxlmd, log, rec),
> +
> +	TP_STRUCT__entry(
> +		CXL_EVT_TP_entry
> +
> +		/* Dynamic capacity Event */
> +		__field(u8, event_type)
> +		__field(u8, updated_region_index)
> +		__field(u8, flags)
> +		__field(u64, start_dpa)
> +		__field(u64, length)
> +		__array(u8, uuid, UUID_SIZE)
> +		__field(u16, shared_extn_seq)
> +	),

[Severity: Low]
As reported by Alison Schofield on v1 [1], should cxl_dynamic_capacity also
record and print validity_flags from struct cxl_event_dcd?

All other CXL event record tracepoints in drivers/cxl/core/trace.h
(cxl_general_media, cxl_dram, cxl_memory_module, and cxl_memory_sparing)
record validity_flags.  Omitting it leaves the format inconsistent and hides
the field from trace consumers unless the tracepoint is changed later.

[1] https://lore.kernel.org/r/aw340jP4CUdEWisT@aschofie-mobl2.lan

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216014157.1795=
9-1-anisa.su887@gmail.com?part=3D12
