Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552030;
	b=qigOKCTXdzio/3cECkpnnW6lJYJouvHYJO83pfF4zogWo0Gpp5NauqhOkzDtIlKVuIG3
	 xP/Tkt1wjtupgrVqkakKTM1x3mlb5gmrM6nJSE1bwGXzIw93ec+Hqtp6zQ4dHuvng3+Hq
	 j6bGk1W2dwfi2OP3RkxFsYe2WvFPxU2TGKnUy/2vlwSeGKfVXyNtxZf3Utwb8O9051UQq
	 zr85/G3kNCTWaglDo0oeYm0SygykEGQvVZ1UiBKYXsuW16aCU1wU28lq1bXQ0gTjEmQy7
	 iyMQ/6EWyucAMqrjpgKbVxiCgpyJdmyS8nuiZpkKCaeSO0+CKiecCmYJQe1/z3BzA4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=7oGwFurqmDSuEq3pGmcq0clph9PXximlLVsrfQm1kSE=;
	b=rTNkLlCEHWEX6JkaMeEGAZOcB+fiGJCXHzNIV31DwszXRmHCA3fjeH5D6mslo6yez3Q5
	 3CKuw2fv868/wmZY6oAuzxAGFK7WHGAC+9/EQW/xb6PyL778vHxSVVwGUIv7f5EbPAk5d
	 qycl1zK8KF2MOlG48EooDUCIAmy0OkRIkwIjE+0zRR05DvVEm8Rc0IGG2bwEGal5fQwJa
	 lptAuzMvw/42X7UcDFVtPP8lAh2ai6YjoIA2zsuAZpdCKvP0OEKH8ipes1xuLMkgTIwiR
	 HdD5sB6s3Tn5sa9jXI4Rw8+yXNzTkw+IShjls3tc3UMZDbCb4J7QunaPxAAMBrW6FFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="kp/Z1lGX";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2B46606A335
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 13:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2B46606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kp/Z1lGX
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso55223285e9.3
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 05:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798552028; x=1799156828; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7oGwFurqmDSuEq3pGmcq0clph9PXximlLVsrfQm1kSE=;
        b=kp/Z1lGXXSff3KIzbRJhvZ96isMBW3BuhnbfQfBPS6OHTyeMLe0ZfZsE3bsTR3w2V0
         UntrhO7PZSy9HNp4Hv2MJZAgOopgxrow261JnLnXVyUG+hdvYubOdDUeZ49m9J+U5fS2
         97zTciIhy2hzMgnJKkywPT1ScmG/1wvB8uD85x+o+DJMig/Yh8AFQxabvdy8kcdEOYHI
         oJtwwtygt5dIGKofEdM9PXLuJdfhQmvLJqzXPP9D42kkYRKqCDDxwmEKuWfsJLQ5D3XK
         i6aTimNM6weywC44MqFaqb+MV8fRK1Mn3nx7PZ9lEdiyn55n+cI7AFnMx/E4z+hkhsvh
         2Ssg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552028; x=1799156828;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7oGwFurqmDSuEq3pGmcq0clph9PXximlLVsrfQm1kSE=;
        b=RgUk4sonPM//xV8Qzq2gJrQkguU40xtc+uOkYdE8EulXX5zoAzgI37l9NtE8vzT6o6
         SgovbeUryZCtisWoC7qamKw9KFxZsxCZz07ULr6OnRQt9t6TS8dKmrDyJr6Gdh6LSMAA
         3rkzlcH4/mzErfvGyuF6odC/zYLCsOjA1TLo4GyzaREbORzflTd52BtrBLDoOZ7Rgmy/
         rfkYockZkyWVZ4OnVubv5nGZEmWA2MY0xwH/FDef+AcVDIusaJOoXE1rrKGNT8ci4Hbs
         f511BuEb5p0jrro1cKZQ+CD9BlYOV2iQMIn+V61bmeCDuSLW+IiVnfm25I26AnMyU1yO
         51Pw==
X-Forwarded-Encrypted: i=1; AL+hErEBDugSFAo68w8Bkz+oMFcfT+lK3QQZqHvuv/sboO1x2bUIh7Rjh/9KAgkU4Xj00UjFVg1ljYdmw/b5@vger.kernel.org
X-Gm-Message-State: AB4q+uEHmzT3FD669UtnVPiiIifj2D6vzeFodlN/g/Sln6eleO8ftXJL
	gdjPBCEp1LpdxJuG/+adJPu2j8P5Z1p2LJX3+A7lNJm1MHVkRHyansnlkj1CysQWH84=
X-Gm-Gg: AZFdTZf/hL25xlLj9fbiu8IKIUZqF/VKtJobQtBfHlYks518UnxPdRsz9g/Qc3QcUmb
	MHPAbDtuwEStRTvbvUTRqUDTL4uVVMOgWoqRZkQhbld/dl6Sdkjm7ysHZQZli2L8StW8dCjIoKQ
	V3qzR5CMYyicbIqStpSRbgMc/WujoaRVA0iMOE/NHht84kSgUe0BbO5igGMVj3KkoerbmkS/QV0
	G4o5jbAOSOf1ZsBgHRCFAjRYod9LmoYlYhC+3WLIOqEuKTzbJpA4+j9A2BBUBmWmR8gqddCwD6i
	X3YSh3tsldEYhKXY9tXp9VAkqGA0f7ITvsh0sP8yeZ1D0PQ5XlUdLZSSoijIHU+81EKK20Sys/2
	Gd8uj3w9ElcfregF0+ifRCol2CgKt1UjJ3kJiHzK1vuMDm+CxaAAxuV2aST5btQkYFD6V8CfeyK
	WmtAaRGL1nl3WqGXcijnFXrJWYpgZE5vNrs25nQGWG2VeIPP6lvjnHuA5U6x+Wemcrgc97OxaOg
	xRF57chtKnEKUlGzEaEeE3xCH3XuyHiVCR+m7+MHPMPy/rOIa3mtqfWOixgR5lG8mA69+W1ujzb
	ByEApJqYpSHknnUCblF+7gDsG0vX7/JWg76ASGk+cvkgJuZrvhDGtqe7KBGaEtywqhdAhHh9L4R
	0zDl9SIKmfehq8XNQxVJ+7ZB3DdKNKmNDNAvi/otOi4VUTH35EzFVsQPLqw==
X-Received: by 2002:a05:600c:8b85:b0:4bf:320e:f87 with SMTP id 5b1f17b1804b1-4bf320e1018mr151253445e9.11.1798552028111;
        Tue, 29 Dec 2026 05:47:08 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e2bfac3sm40809904f8f.39.2026.12.29.05.47.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:47:07 -0800 (PST)
Date: Tue, 29 Dec 2026 14:47:01 +0100
From: Carlo Caione <ccaione@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, 
	Jerome Brunet <jbrunet@baylibre.com>
Subject: Re: [PATCH 2/2] clk: amlogic: axg-audio: Add S7 support
Message-ID: <azO3Mem_b1PxagZb@macbook.tail959722.ts.net>
References: <20261229-s7-audio-clk-v1-0-3e46e97f5e82@baylibre.com>
 <20261229-s7-audio-clk-v1-2-3e46e97f5e82@baylibre.com>
 <sashiko-outbox-291466@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-291466@kernel.org>

On Tue, Dec 29, 2026 at 11:54:04 +0100, sashiko-bot@kernel.org wrote:

...

> [Severity: Medium]
> Should s7_audio_hw_clks[] omit the SCLK and LRCLK clocks for TDMIN_B,
> TDMIN_C, and TDMIN_LB, or restore their missing pclk gates?
> 
> AUD_CLKID_TDMIN_B, AUD_CLKID_TDMIN_C, and AUD_CLKID_TDMIN_LB are omitted
> above, while all 15 of their SCLK_SEL, SCLK_PRE_EN, SCLK_POST_EN, SCLK,
> and LRCLK entries remain registered.
> 
> If those blocks do not exist on S7, these entries expose nonexistent clocks
> backed by reserved registers (AUDIO_CLK_TDMIN_B_CTRL,
> AUDIO_CLK_TDMIN_C_CTRL, and AUDIO_CLK_TDMIN_LB_CTRL), which CCF reads during
> registration and may write in clk_disable_unused().
> 
> If any of those blocks do exist on S7, the omitted gate slots stay NULL in
> s7_audio_hw_clks[].  meson_clk_hw_get() returns NULL for sparse entries and
> clk_hw_create_clk() passes NULL through, so axg_tdm_formatter_probe() would
> accept a NULL pclk past its IS_ERR() check and leave the gate disabled.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261229-s7-audio-clk-v1-0-3e46e97f5e82@baylibre.com?part=2

Nope, those registers are not reserved: the TDMIN B, C and LB clock
registers are there on S7 and the clocks do work, I measured the three
SCLKs on the board. Only the pclk gate bits are reserved and that's why
the gates are not in the table.

Also nothing is going to request the missing gates because the TDMIN B,
C and LB blocks themselves don't work on S7 so they won't be in the DT.

As long as maintainers don't really want them gone I'm going to keep the
clocks as they are.

Cheers,

--
Carlo Caione
