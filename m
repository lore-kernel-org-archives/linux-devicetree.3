Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796174274;
	b=sdsiIx12LupKOocGxsMwWPqdsC0780d+naJJnFGzX5srpdm8sTfFLLcVk2XauTe3/ljG
	 kxQ0dhdMTaGL8IjqjLi21Vs7QTCmmwtth4BdWgY0dMNbP5kDgUonjvbGRfd5f8GAJGhou
	 T3wt1mg5a0kXm064IkGAJyMwPYqp3WA3iTnJ0RCRLOeZbCAwq3/lCRoAPgVps09EEJVyP
	 ZFUBNEnNM4ipBKYrhJNw7DqIoC227h8tn5oKfE8Ag3loGWsRYv9kNjyAmYE7V28qNc+6D
	 wts5Q1YYEqAwLFlCinrZdmslgzcTQErgYPwshOxTJv6CSYPhMaFrdzyCtYks5hPdeLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=IEfg43uDqFqpoDQDLAgU4EdY1sBu+lUvAK3CgSOCoOA=;
	b=vJc9ZEhzSRho97sm7Y7cer63z5Ekb/rcq0E7/XmhXwGlBfYQHQoPfXu3yv/chXjfdJ7U
	 oNhiTdF13nHbuCkLGn0LEKtiDc88mxBHX+f4GGgmYjbSNy3oUPqwFt53tlGWSDgNX2F2E
	 WM3X7LM2R9qXqfD1kt78BW0Laa/MwVy5U4eSkT+N6T1TT2QnNBsDe/PIyUAnDpMkpEvha
	 dwms+/KWGtuVvnCysrQl8XzZSxCV6aifAJBs7tdUWyM8K9961CN/2td5NCAb3SSAfDQOV
	 PdCTMYu1XYlntw31OlR8Zo0phhanZufiakJGJoh2ShdpZX3KH9gcA9pA6UU4hx/vQCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=d0QNzRiW;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7299A606A323
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 01:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7299A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=d0QNzRiW
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso7324530a12.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 17:17:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796174274; x=1796779074; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IEfg43uDqFqpoDQDLAgU4EdY1sBu+lUvAK3CgSOCoOA=;
        b=d0QNzRiWRf8ZHwvLqMpykGLdoYTu8nxZ/+d9/h39qzcusohV9TSjNjk5WGgjPK3YVF
         2uFyBKCWEyN5sds6RQAExj5xsdlIPQykBW0nn71wqS54kS2Z02HRixnOif9VTcQkzTwa
         nAqJEO0yWkgnz2R7SvwkJvPXxsRuB6oxAWAE6OcMUpUbmH43sU4GALH6RV5GuRieDaoI
         8j64BRuHvaIO5wXbiRYwew6oUW3L0NYP3O565uP6uDpnCxrjLa4p2YzgXu2R+IsiwJCz
         Gy2VrGFbK4Df94gbFFjoAUgXwmuOGvWBKDHsqadHIBhJQ08FHKHwegwwZokypbjZl37V
         hecQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796174274; x=1796779074;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IEfg43uDqFqpoDQDLAgU4EdY1sBu+lUvAK3CgSOCoOA=;
        b=ctpk7lyXaP+mzNfRpmG308MOLwdAYan5t6O3vU/YUx7dVejBC28yjHp8JBejg7cXZf
         qpavJ0Esmapxkb81oH5ePPrO97vD8pUUSlp7ixgdkAMz+BFPokLzXuVBkR+758xco9yd
         cpHgODQ1VSeOZ1SLaE1+l6Az21NaleeuwQRQY1z60RPEPHlc9qB1hNHJ6NpXwqyR5c7b
         A3xiSbm1lRFrpSLzKVn5DyQ3yqjfJxYYO1phhCwapmznVLcmUwqPTd0Y6VbTaVf9oxAJ
         G5xHgugdpQ2+Jv6gfzlj3capvzJbyjBUO7hkZ2sVzXBkLePcw4kvxEHROG/TapWcGenC
         qYSA==
X-Forwarded-Encrypted: i=1; AL+hErFXK7nE3Qe8D923BPMunQt0suHxoKVB/C/Oy81k0CyFmAnwManhpHpg79BavVMlHLD6owUXS5s0Gq1G@vger.kernel.org
X-Gm-Message-State: APuU4Z93Y8U+wzwp1IewZF7YraK8CYV5LgKc32VxIE8GnxZYqVozI4Xg
	G2vTfKNGq5Bu1NtesLw6kHDnd2lLaINAH6nBhLpjZLtrZYURNM4CdYNAPvOOOmpRH1w=
X-Gm-Gg: AZFdTZdYrt8ANw8+oqwFPvp+1FGyrxR5BYQ68j9ri5gpFNQf7dmzRoBQeORObNei4Vk
	YCMFa2SKj5ERUJ+eSHvkM9VeC4FjmNPNnNpopd24lPlcMyKprnwTQXDKw1OU8jGzOpyWS/wTRkw
	QiUqDAiiR5WsHEgGlVHTrBcN6dbXuo20Pn8wk3STEdaWymC8OkvdaMkcOtHieUktbPNnscsZINB
	zBparZyiYV8yoQFej2N6s2UzBm0Gd94rHJ3pZ1Qh5S/YBLXRLkZImMifyxd+nJsY2161jb7K2Kp
	bMz5mvLZTmOsb5z0kPm+iS2sbLzbVfZDBytas1y06DhuV6kdUgrf+r5MlpgmjjPSwUTPye3gCGW
	Nopk760pA+XY5zqudjEsLLLM+TpvJBCQmJN+IZsn/VsUdz7DCmgjoxpzZojV2rmGXsMoGXUgKSx
	rhKl9Set2CKoD4tBMJPUyMZ0DSpfPPFUUEw4dPB2vKND3eUDt3M7ozCrKvL7GVy5sK5uoptIk5c
	30CHv2l4uXC4CIzj8zmmeP1WwxVgIUyRwBUN7NGzS86VUtYturG8kdNmtdiEqGkfoy7SjrsM7Fm
	PUQzH0XbZ17/nbh902KifMEw6JxSAipmmW95kA4auTwGgWg=
X-Received: by 2002:a17:90b:1649:b0:3b1:2810:dfd6 with SMTP id 98e67ed59e1d1-3b41cb50c4fmr40056809a91.64.1796174273445;
        Tue, 01 Dec 2026 17:17:53 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b40578dca0sm63189207a91.2.2026.12.01.17.17.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:17:52 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Roger Quadros <rogerq@kernel.org>, 
 Tony Lindgren <tony@atomide.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Christopher Obbard <chris.obbard@oss.qualcomm.com>, 
 Andrew Goodbody <andrew.goodbody@linaro.org>, 
 Paul Walmsley <paul@pwsan.com>, Russell King <linux@armlinux.org.uk>, 
 Rouven Czerwinski <rouven.czerwinski@linaro.org>, 
 Ettore Chimenti <ettore.chimenti@linaro.org>
Cc: linux-omap@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Christopher Obbard <chris.obbard@oss.qualcomm.com>
In-Reply-To: <20261102-patch-ektor5-dm8168-dts-v3-0-9bd6d1d128f2@linaro.org>
References: <20261102-patch-ektor5-dm8168-dts-v3-0-9bd6d1d128f2@linaro.org>
Subject: Re: [PATCH v3 0/9] ARM: dts: omap: dm816x: fixes and peripheral
 updates for DM8168 SoC
Message-Id: <179617427255.4194226.12120671775670671430.b4-ty@b4>
Date: Tue, 01 Dec 2026 17:17:52 -0800
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0


On Mon, 02 Nov 2026 20:52:46 +0100, Ettore Chimenti wrote:
> This patch series collects several fixes and peripheral enhancements for TI
> DM816x SoCs and the DM8168-EVM board:
> 
> - Pinctrl: add correct pullup/down enable defines for DM816X SoCs, which
>   they appear to be inverted respect to OMAP2/3.
> - SD: explicit pullup disable in DM8168-EVM SD card pinmuxing.
> - Storage (MMC): Update MMC node settings, dropped mmc1 hwmod.
> - USB: Update MUSB node, enable multipoint mode, dropped usb-otg hwmod.
> 
> [...]

Applied, thanks!

[1/9] ARM: dts: omap: dm816x: Add specific pinctrl config defines
      commit: 91bb0a92239fae81352fcda21af4b5b6ecaa07b0
[2/9] ARM: dts: omap: dm816x: use dedicated SoC pinctrl
      commit: 8f8dd3ae72ebcb9411e720fb98b5f3e1f30219f8
[3/9] ARM: dts: omap: dm816x: Fix pinctrl range
      commit: 039631bb1d1871fac8312f78e6f5a58a82e740b5
[4/9] ARM: dts: omap: dm816x: refactor and align MMC node
      commit: d71b088dc1d3d5cff0c80a3f1a6f4b02040f0713
[5/9] ARM: OMAP2+: ti816x: Remove mmc1 hwmod
      commit: b427c226ca1cef4805df5c8c6ccc72739b292840
[6/9] ARM: dts: omap: dm816x: Update USB node
      commit: 569296291bdc0e984de8f235cdf6058687f7b17c
[7/9] ARM: OMAP2+: ti816x: Remove hwmod code for USB
      commit: cbd26c6a4ee2605a3ffbde95d250792f11a05def
[8/9] ARM: dts: omap: dm8168-evm: Correct SD card pinmux
      commit: 339bbf47e050412f82fe9e024c8f0d6d65903aa1
[9/9] ARM: dts: omap: dm8168-evm: enable MUSB multipoint support
      commit: 15b20a6e0c673491d68bc6425f58ced2bd6c5059

Best regards,
-- 
Kevin Hilman (TI) <khilman@baylibre.com>

