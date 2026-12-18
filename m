Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619375;
	b=XOhXyqLJjz0HDIFFV+VzOxEOdwhntDKerQyLAAFLXLvPcXthiqaPfpWjbZoJYRI9UDJK
	 mcPrMG5mSNgNR47jH+0OHsZ6jXbbWLcCSpyyjd6w7XitItTasMqz5yymd2z4XWuGKVUEy
	 9yWNiaDUPEZzhedOSUUsl5TbLCVoF5P8c4KD0kieM25c7LSTOwiy6nPMklwxyZY2FpGhS
	 wg+OlGaOCla8aHfkMYh4xnosIiPUo5uToLh+vGoXHihuLj6mkZvCIKuzokrLPcFbkT+1n
	 X844w76MLZjrrFF8qanP4C0PzGfvNXqUe3dTSLpseu8QEmKYNYZ5m5SdlzOUOChLb1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RSapja4UvYtK5dyngOBaOtx8zKE91Sd2XDys2aNjJ4k=;
	b=AMjv8fDnUn3UOhCIiFiYU2ThoomqAHRzr/fmvAUQ3q3gaW0hVmyFLPhT2Dqsy2naUptg
	 7Nos6l5vuKtfiWCbx82xZ19wmCtKayNPJnVF6tcz/41FUi2YhgH9Jz9jZiO2rGq1xITlm
	 tcm3uhBrD9omEkU9I6Ur88/inYPqgiaPvZ4JALL0RGb3xTgSyI8zYY3QeBz0TLGoqjfXT
	 s/P48WfhiCKf/87rlsZlcH5cjqD1HaMLXYQDNhK/SzKz9JXcs/oBvqwe1+qaq71gTLof3
	 pzG1jXVTCIu/Gr539ObpNfknVvx6A0OdUpF3EYbKN3Tf2Y9scoc2p5VCorSWwtpAW5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ba1j4cx9;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8C87606A32E
	for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 18:42:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8C87606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ba1j4cx9
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a2a394335so2899996eec.1
        for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 10:42:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797619374; x=1798224174; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RSapja4UvYtK5dyngOBaOtx8zKE91Sd2XDys2aNjJ4k=;
        b=Ba1j4cx9o/8nZuCbTX/zoULeuHqK7VIKH9wI8QPz680m7DRsFoBBaj+SHfTyuGwcEx
         B894VHk7Cs6PRB0R3w4v7Bckaah/6IpNyIlWcjI9uYzYnqwd0aUxou3hdyddq6RcdEaM
         qYUJBh7+3tZW1Dy2wvPSU26XQ4iPStWlZFKbU68WlXf0mI0MBiJh+ccZoC57XLjDqyvY
         l7a7ZDjdnBQI+bCy2DFI7SF6xUvUGvUNY170jLmzOAc1gtxV05xNw/4g1ALTmYta+tOW
         FsmHQmpI98DsuFZTv34x+HKc7Kr+EUzadPOEFjjLgpZXMtaF2e33CA9+iSzsH8VfH6N2
         F/Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797619374; x=1798224174;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RSapja4UvYtK5dyngOBaOtx8zKE91Sd2XDys2aNjJ4k=;
        b=XXjr19WwHwGXe6FPiJPg+GbJ5X0r0R5K3bdWlPviJdvdl6QAlsq39BYNKKyC/Jixfg
         pZOQfK5+2BH3ujZQWyZpCvyMEyNBKf8POxX/5uH5cPZ617z0uFTqlbS/2n+fKi6eUeXv
         v583VIu6fsJEV/cuxmlx5hwiYq7lpx5N9T36OaW1DiqN0Yx8boiqSvUEW680DC+fK1Th
         jPtG6uKIMbnEI5/1tft/UY5/PqMRzcuoIN+khwPkeMQSk7ajn/AL/fq3QBm3djMtfuln
         4Fvpr5re5ZgrO7JGNpr9MiWeANSg419V8XO3t0JTWLDLhvklcahHM3G0pp1UpExcntuy
         YxRA==
X-Forwarded-Encrypted: i=1; AL+hErFZRNkqATdF9kCK7ul//mL5gFQpRCjlQ714DoFn07UqFhHzwsXLjLPv3z/J6gv2t4JeMGSurz8GoIM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAJAyA2RNk2A2XS+FdcoIzkFB5pSqacA1yCT5bccODzGqP3+tP
	FKrsMni2RVevattFwv5ii2B5UgvV238bPTv2v8Qoybj8eTRy019p7W5P
X-Gm-Gg: AZFdTZcCSTFJfGitG0wFkLm2gW6NeFasYPVnoD1LrVTCcGLn2eOesgzd/wbKRmb7C1h
	Tj4oqaKR1gMB5dkHdL8jV6gBpBTwBnWxHIxrw9XA/V0K2PPkjNTzu5Fdd8i3uPOz2VbmKktoxWN
	1KU5wGrPMsq2+K9jLR+0VGCdfYgB+4iUUFoD5qtjDbC9mE13Fl1mAhzUa5WKIXbvpV1kq74Po/P
	xdtM2ECupxE05Dpasa61L7HOzuaicHDX+5p7sHjAxaewtjDB3ct4uGgReseBjH37+HJCWmhygkN
	OsfiZvQqVD9pnhKjiQxX3d2kQtIs/gcORoJ7TRhlZbXBzNLtV0EWxLjrwf3sSosa/YrWpeHNwh5
	tLKcE5y6Lq29eUfF/xGEs3QvoIm58NIC5eL+MW98CI9LLzLLLZK5ebmmWv7ETQHmduOSYwRvBfN
	5aEyI4TWNPFpItjl4H9yLnWKykzEdf27EnKo8CkjVf32SrzUrWSprxgY0fbVf9AE0brw4x//icU
	JrgnFVwHZyM1wPadENLoHezNTNC0oYcd3qsXkGCYb2a0lE/Fc7NarQS+fHgYio8YNzDe3RPtfHp
	vM5HHpCx/BneWcJRnpmY7KOrTaSGlwWegJDtdGfBUDMMYJCiQl7XDf9Vk6JFX5UPaC6Pv4W+Nu1
	ZiPYu
X-Received: by 2002:a05:7301:1984:b0:38a:7bc2:f802 with SMTP id 5a478bee46e88-38a7bc2f886mr6370091eec.21.1797619373640;
        Fri, 18 Dec 2026 10:42:53 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm30618550eec.15.2026.12.18.10.42.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:42:53 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Sat, 19 Dec 2026 03:45:56 +0900
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Junjie Cao <junjie.cao@linux.dev>, linux-cxl@vger.kernel.org,
	"Michael S . Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org
Subject: Re: [QEMU PATCH 09/13] hw/cxl: Stop GET_LSA trying to return more
 than the max response size
Message-ID: <ayV_ZHuXpVX91bgF@cxlqual>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
 <20261203220123.3082009-10-jonathan.cameron@oss.qualcomm.com>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203220123.3082009-10-jonathan.cameron@oss.qualcomm.com>

On Thu, Dec 03, 2026 at 02:01:19PM -0800, Jonathan Cameron wrote:
> This command has a variable length response and was missing a check for
> when more data was asked for than can sent in one go.  A well behaved OS
> would know that limit and not issue a GET_LSA that didn't fit but we need
> to defined against resulting buffer overrun if it did.
s/defined/defend

> 
> Fixes: 3ebe676a3463 ("hw/cxl/device: Implement get/set Label Storage Area (LSA)")
> AI-used-for: Test that found the bug
> Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

one line below
Reviewed-by: Anisa Su <anisa.su@samsung.com>
> ---
>  hw/cxl/cxl-mailbox-utils.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
> index 9ec9d7e808..49e25ee1f0 100644
> --- a/hw/cxl/cxl-mailbox-utils.c
> +++ b/hw/cxl/cxl-mailbox-utils.c
> @@ -2311,6 +2311,9 @@ static CXLRetCode cmd_ccls_get_lsa(const struct cxl_cmd *cmd,
>          *len_out = 0;
>          return CXL_MBOX_INVALID_INPUT;
>      }
> +    if (length > cci->response_payload_max) {
	   *len_out = 0;
> +        return CXL_MBOX_INVALID_INPUT;
> +    }
>  
>      *len_out = cvc->get_lsa(ct3d, payload_out, length, offset);
>      return CXL_MBOX_SUCCESS;
> -- 
> 2.43.0
> 
