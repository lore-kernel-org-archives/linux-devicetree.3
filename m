Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797521316;
	b=AMSOItzYN81uyjrFGRY39WQDrHasiAJwZcc6bYCJUdOfdGZOddQJre2DRdkLTssUyeh7
	 ZacOYxGz7MBDc7ydV+C/EZS4/wSkfW6rpJ4+3yR/ejL+som2aSWKSQcC1aQVvNOFRBNf6
	 a0yDGM4cUHUkCq0aVquYReDbGMBUNaFA4uoBewQlSd+XFDAI45ufRV6FRAgDmDUYKgOrl
	 /pZmC8VCPm2Y9VyPHRAbn+xOF5XoHgATOp7e9fOXcyInymVMqltYU6SYyhutQ9KyOZ329
	 UyMy8+xtIzcV0BMtt9HHQBYt5rQdU9FQr0H4muEKDZEx0GxXuW9GlN6Koo2wfO7B7kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=p60A3V2xbA+nx90JZq9WcBDZ/12U5rzA3XZIGfgqxAE=;
	b=rBEC4Mcyh7G0tw/rrxFHB+6Lm6FSJMAW9Q//+1E12GGM0euS3RP/p/K3kkjfO+m4oyVE
	 JGko2nSPmjCb+MzgjYaEIduCsImqG2J1BtNyFBGGUoVr0b2G+gePFr2jvQhdnmlUsE1t9
	 SnYM51X/3yMNI+KxS5nmO48gSAl+8DfK/Wt8Cb0JwO/zgDWRzhgUzrkq6at5TYloakCdP
	 DwhqfKKrbkOcfyXftv9/xgtP/3B8OJoPj0WE+1R/DFs6MU5A8UrrNdFWgLG6Le0hYedqE
	 WdNSWpMbCp5SOlA+v/yUj5Jf7R1dbud4EAe/+217flxns/FKfiC5p+0nDHWrvcUpO+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=GmmPNiqK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8DB9606A32E
	for <Devicetree@vger.kernel.org>; Thu, 17 Dec 2026 15:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8DB9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=GmmPNiqK
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-89d6bd67045so413035b3a.0
        for <Devicetree@vger.kernel.org>; Thu, 17 Dec 2026 07:28:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797521315; cv=none;
        d=google.com; s=arc-20260327;
        b=ayFb2haX8ATQoz3QB7RI6eD5oZcoHMNlRIxCpikJQfFboIu5nI+oFoDO8Xh8kmyK/d
         F8vfsu5QRbsjaMBKpyJ3zmkkKXNcz3Roa9dKOUMG/4llQXz0M5Rw62eemQBATp19xsvd
         7wPFnlYzRY7Kb9ZTcx6MjuK2fLDN+T6u2GDifgXunQoMNshajDbtgn9Yb34gjSPq7ndo
         HHjEU2uIu742QyYW/akTo7upq5K2Q7oQk9jRmmijw2Er3V3cwN16+MQg3PGid+/AeLWR
         OjFM9q4TCvkMHljQUwfUFV7c2r4+rijI386q1vxajfRpdDNbrsnSEvQjXK+SteJuLQH9
         gTTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=p60A3V2xbA+nx90JZq9WcBDZ/12U5rzA3XZIGfgqxAE=;
        fh=vfKB/MiDrHiaUNyyE1G5LH77jZBQ6wSgalovHzNQvso=;
        b=bwtLzhGE2tL7UmxDbIAWiVt9BJ+xq3WMs7BRKRU2Om8jppSk5JNspFowNjcYpmHH+C
         OLICgOjOq4s21ybi8MCjNbm0sZQ+3gXbJhiqp8pNeGxnjWD2N/nFZ6omC2KwZjJ4SpFn
         jdhjiNJb+wBYhY9WD20Pxz2N1PqJ7Y+3zue5ZI/bBWUj1JD2O7gpRDzXwfW3l0EiRYCu
         eXO2pCvz1ktZ/9/1pSej8l7uxeEeBYfUjAM1ewUQRLNOWLKk8O9n5j30MDNZSHLWSa/t
         jh7YNq+EhtYsVOK7e1aAt2Q3TZa0IrNVvti8oAUdZV4HGop+Zf2EmaA88LjKiMjy5Pky
         P6kA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797521315; x=1798126115; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=p60A3V2xbA+nx90JZq9WcBDZ/12U5rzA3XZIGfgqxAE=;
        b=GmmPNiqKorr/7dNLSyGuW8JeA6aOk2V5CiH4VnlRocQS4q/eniFovK6X3O2eTD2PEJ
         ycItvEDOdcwCZenfzjnGm9xFfeM+d7w/W9It1rNROZZSqd2ni+tXeXP3WIrXzA5Eo0d9
         mVmtIWdjbivT2D54VmvjS2urrrDvkw1oagWVc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521315; x=1798126115;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=p60A3V2xbA+nx90JZq9WcBDZ/12U5rzA3XZIGfgqxAE=;
        b=C9sd26tM8qcPgE2N8F1DtQP7jwGRUavpcknWh3kTxXtcgaRYfQZbf/FLiVnMrrA4Hk
         gW5xUnK69nUtBtKCilaC4GhiJbVIPamyzRnxWjbK+9NyIZ9qNvgZLENsPRcHOH2+WL97
         tqpdyvciVZEXcqAY7+/h+Ycq5ejUB8B/Grp1aWUDYto3HqyQzrvGl0Gz26ZwwoDUHyjH
         88uoyOXRZDUs2OpQjL8PsRGePA0iM8SRWnEVjU8Dc/1jzpMnSpVbg5RqSuHZUQ++5+gv
         RyH1LdLca1eJp2g+NvGljAvsmFY+0GddTf1FkanNE7HXbAri+HrMjfNCHKyMOVkMpdVr
         OcpQ==
X-Forwarded-Encrypted: i=1; AL+hErEiLeI8uSVByUafpR5F2w7a76wtBCpV8SNlIkGPkqy+m2ytvEFPYTZjM3uhhCMKD114FJF5MoEGY1dX@vger.kernel.org
X-Gm-Message-State: AB4q+uEPyyYKx6OWBpQDAiS9QnXoEqdyqE4WZRQsAjJ/cf6oNthuALa6
	/wzeBwbxUjdsQb8hQl+56kkPaGrKAD5Hx0KAScib7kL12JINbI8FQjMJhWEAaDazAbBQkavrVKI
	gVeGK9iscy1DiKOCAyEQia/PLyjE6c3sr+YUkJaod
X-Gm-Gg: AZFdTZffGBnoc3ZHUqBQ+qvR0FUqI+/YW/aZXW2hPuGkt457BYK6ZgSOgdJUdLID5wT
	1xN5gziMgPwmO+AGlBPuP5tjmGljR916klmgjtmcQC9Cs6l/XC55hq30atwFh64s5Wg3/LbI19U
	dP4CgiWf4fl2ANKrD3Tv8q0UnzxXJcFNMdfZACTBRpS6ww+bJTcHATIjzUiO8dnh6yduEiwl9vQ
	UgjzxHBv4l6m2sSN5MabH0WcRJCl2o3PfyMt44cY8Zw5iGbdyOilLr4Gq8z5WaylQAQ+NQIMW3X
	hUaqomgeV7+RTMH1MB85+nG2PYQ0ttk+E/daIyzF2qyVqFETLT+/SOlv8JKGggvIRnWN95yukuF
	oeQZqfLoZrRGLXHsxlt57ZH0zsMsE94W+se6gacP2ZSzt8zP3LLstBOZo2aIZ333RrKlG0AZ8gQ
	1bwTREyyknV0S3KwJi
X-Received: by 2002:a05:6a00:66e7:b0:8f2:2638:b7ad with SMTP id
 d2e1a72fcca58-8f22638bad2mr21922b3a.14.1797521315256; Thu, 17 Dec 2026
 07:28:35 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 07:28:31 -0800
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 07:06:30 -0800
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261204153756.1926794-9-dianders@chromium.org>
References: <20261204153756.1926794-1-dianders@chromium.org> <20261204153756.1926794-9-dianders@chromium.org>
From: Simon Glass <sjg@chromium.org>
Date: Thu, 17 Dec 2026 07:28:31 -0800
X-Gm-Features: Aa3M54q6EWQHbtOsuePIZY5XO-sa8N6MuG-0sRp9-lh_PGpNlcDg9TCSvoMq_XU
Message-ID: <CAFLszTiVSpJKYhfXe6Nw_DcQ_PwG6Xjqsme_CY0NGAVVTA_ePw@mail.gmail.com>
Subject: Re: [PATCH v5 8/8] fdtfactor: Parallelize blob compression and decompression
To: dianders@chromium.org
Cc: Devicetree-compiler@vger.kernel.org, 
	David Gibson <david@gibson.dropbear.id.au>, Simon Glass <sjg@chromium.org>, 
	Conor Dooley <conor+dt@kernel.org>, Devicetree@vger.kernel.org, 
	Konrad Dybcio <konradybcio@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	Brian Norris <briannorris@chromium.org>, David Laight <david.laight.linux@gmail.com>, 
	Julius Werner <jwerner@chromium.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 2026-12-04T15:36:37, Douglas Anderson <dianders@chromium.org> wrote:
> fdtfactor: Parallelize blob compression and decompression
>
> When factoring dozens or hundreds of compressed DTBs (either standalone
> with `-C` or inside a compiled FIT with `-F`), running `gzip`, `lzma`,
> `xz`, or external `lz4` processes sequentially spends several seconds
> compressing and decompressing blobs one at a time.
>
> Because Python's `zlib` and `_lzma` C extensions and `subprocess.run()`
> for `lz4` all release the GIL, add a small `_map_blobs()` helper using
> `concurrent.futures.ThreadPoolExecutor` to decompress input blobs and
> compress output base/overlay blobs across worker threads in
> deterministic input order whenever multiple compressed blobs are
> processed. Now that `factor_dtb_files()` also reads and decompresses
> input blobs up front, drop the unused `fdt is None` path from
> `ParsedDtb.__init__()` and make `fdt` a required argument.
>
> Assisted-by: Gemini:gemini-pro-prerelease
> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>
>  fdtfactor | 149 ++++++++++++++++++++++++++++++++++++++++++++------------------
>  1 file changed, 107 insertions(+), 42 deletions(-)

Reviewed-by: Simon Glass <sjg@chromium.org>
