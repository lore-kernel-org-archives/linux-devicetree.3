Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.73
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955809;
	b=iA4dVQw8k/Zhus5iUNaPRef+gwexJhaOdcDx+8RqI4WIcZNJfuRi4coMEnhUGH3mYf9K
	 aVFhJSfFG0o6f0fBjgP0cmfr1Mmg2zuWQolod2mDgrq1CEMll26Z3Ap6ecLjrKwypLtBS
	 YWkx8wHLaZCeML0KdLJsaoRso2winjsp/x/ecuk9TaIUUEmIDqgnU/8BaqLF++Amqwl2m
	 nwrVGkREZya2vWMiKc/XjjJonzeNxecoJuni99I7X85EA80kq9tKlxQG4zN01hl9KlsCl
	 AT9h0NTVbMRohM9TQvYJM4lsDFoGX2KiKgV2NsxodZt7bhtJ7OQhtVeJrnmGVE0MPiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=cNfwPZtlS4yP3Ix9urzD5q6Lx3rUDE+bjxgKzquZpSM=;
	b=5aMWT76YSPROJR9GrwNz5LH+DxvNpXz+vWYhxpK+KnZoEVjHKfU53E53ryGS/mqjU7qV
	 CGz+e7RBD4i1K4PawSBgYdl7HSKbI+U9qOP+pq5aV6U+h9/HANmT/kwi7aC7iiK8Bja2B
	 7usKrbG9v7u22yp21iQZj5dWXN/JohkuEryEUHYkBSRBZiDJoK7j0Mkd5qzKTvEPrxU2X
	 h9GFA0iMv4d7vBOvPzD6DqcoIF7hQQw8h+LYNIYDhEnmMhXaazo7n5PsD01K2exigoPro
	 lTXCdnUM0e5Ya1SqjuyQ9dXwnhWjJ4cvCPUCLfvEGdRQKpmpLqVfSBRZnbH7QEqaHvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LiBTVG+y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.73
Received: from mail-oa2-f9.google.com (mail-oa2-f9.google.com [74.125.231.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CFC5606E178
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 16:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CFC5606E178
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LiBTVG+y
Received: by mail-oa2-f9.google.com with SMTP id 586e51a60fabf-515f81158b5so373234fac.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:10:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955808; cv=none;
        d=google.com; s=arc-20260327;
        b=h+l6i8BLOTVJyMsK6AzL9ZsLEsWGZKZXfrqg5Dy1dyqBg78Yp3aB/6FLBKkc55KQc2
         5p3imhXYh9gkqR+4KWWeRXlPUGXRT5mI8uudvQIGl3gojgjPflNXqdeJnQlBwmLwhh/i
         mVHfULOFJrq4Zn3RSTlx22S7I7pjIBaX3cRYFiC3v+U1H+jxTN8L97x7jhYuY+fyrKDg
         fOT8C7rjspblQMuAXT0HDWB6CRqOIiedUK4hvntqr0iRclmNN8v3FX8WhZBWvm6FXskW
         nC4Z7RldclUujcmQeSgnI49fNwa4UakXcAsODr/kce4Ke989wtLErlbO4vPhQwhPG0sl
         wxTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=cNfwPZtlS4yP3Ix9urzD5q6Lx3rUDE+bjxgKzquZpSM=;
        fh=GbXKb7+UHv46p/I22JNQeqcZi8mEEmjBloezoEG7YKI=;
        b=RKa1zcjiCxvDxvvCGXXE73k1X4S9TtzDJabmvY0LS8sv/vgnk7mCfFf/T7680b3llz
         rzn9cX8P185XttKttePfk8i9NAE3/q2ASVw1iWhEuHm5H81JZ2/mrQB/52SkW9BP59yZ
         gUUaN5vkjHdDmDcELqf0lw8aqDBzx+ogMGobqCTLcMEl+TMzebrzfQvkGu2nwqCDMlEH
         1umdO2OXypuPVd4mPM85ZFSB/DKUInDDd9kohK3azoMstlTvbOFcJqYWMPxHgv91KnSO
         CB+oLJtUxPCKkREhKLiiZtPrhmvwofts+kCJC7wxAsBwBfRsxr/fsSlvrLtfgZUJ/g/K
         CEHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955808; x=1798560608; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cNfwPZtlS4yP3Ix9urzD5q6Lx3rUDE+bjxgKzquZpSM=;
        b=LiBTVG+yZAvowUkwOCoaMgCz54YW7Qoykv1NB31S2OE78Jlm0EpnobTjACUe8WTNat
         JrnzShKBOxIibapNQHK9QmTuZQDhacezdDi/9JEn0ZFE8Z53xlQA4M2t4hkriHFQTX7L
         cGNys+n+y4qr8EEYIrLBTm20vqEQbhHvFrc+gldXQI+zYucxt/WY6UiuZ+YF5QqmatmM
         QlflVbprMCZdQOc+tQe3+HAj2qDDrXEXXzN4MGPdCKr6rBnCwOKxjlUTbyosfLyX70Po
         /td0uAKNoZo/IcCPx5RDYcMQsTChn2lUmGf7G2sB+vBUUZLPafhprBJOS4ELWdg1kWZN
         nssA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955808; x=1798560608;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cNfwPZtlS4yP3Ix9urzD5q6Lx3rUDE+bjxgKzquZpSM=;
        b=qtBwroBRlMmAJqhVsV9RU2NJDInhtFwOoySs3VP+F3HeGSOYbSJ8Z6c8U1ljDXDHvf
         GfvQEPKgCb35lWJILzTkU2bxAOjT50bhiz1y27gi4EdXkNYi45F94UbtuEyCb46CZ1Q1
         /WOK1eyY3zk3KQuRvjKO9BCgKoEpwuZV0epDUUyINsl9ykzpDNSZWfvtgVjGRaF14jHM
         xN6+rdwRCLxVBMokImVEnwITAjSt1bc2J17JaBSHDn7Vh6BS7sx7fvIDO8Y+WminV6OZ
         4jtVIL6unjSRN6v0hoL3kZFjxS/cSapxU2OATfPz31p09UH1Zqii3XBJbWBDwQYtb0wG
         llUg==
X-Forwarded-Encrypted: i=1; AL+hErFJhPQ9O6gwry/RgrvYCIcKS4rzUod9a7zvfAHWtx3o+vg1/qOt+NVsZADWzFv+LnWheMvDm4/5eWoR@vger.kernel.org
X-Gm-Message-State: AB4q+uEWeGPORXo/aICujAyumz2WIpoSgqvzUyUY69yJzzGbdXG+am3C
	C/tSr2WpR5PgFxbdYgc4q6NKDJAFy5hBBMdWPDpngCygTc6UxW23LBOkzDgD0l7yHdcPUOSNlsS
	7zozgHJjR2giFXsoqrZR18h/Ai6K8RjI=
X-Gm-Gg: AZFdTZdLCwNEI+4pySM/2VSBSt/riHjHeKbd90gTgU6qwam9P14VLUH0ZZz2NwJE0NU
	wqG+0VjVAEdbJKzt8syt5l6sdhY6LBjTRwsZI0qqOGkN04ryqX7hlP5/KkZCpyahKN57vM/yo0q
	LNPRC4XlyjzHSUKb6D8/kDlmbKzbMJ2Cqra/5ccMhtBxDiZii2RFZwS9jl0syG7auet3ffLNosh
	dbqxoUa+zL/8Ns+RexPPUoTCLNVekGoqiMnKO8wqIabU/n5tZjAIScn3ujm5ncUU2NpkYgzb4so
	3mqkOo7SGjM1dhKV68QD5KFKAHgkqkqak9llFeXCxkJm5c6Y0WYw/khwGt67kU8rtXYJ5o7xQYC
	UJ9M9Y6OIXVfK+WDHIxLaS0RycbHzkJl18Z1dOuEkqKxpf1Ha9D2jAqj9
X-Received: by 2002:a05:6870:678d:b0:465:8554:94b7 with SMTP id
 586e51a60fabf-51a77afe564mr2766141fac.12.1797955808325; Tue, 22 Dec 2026
 08:10:08 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:10:07 -0800
In-Reply-To: <20261222-cherubic-artificial-cockatrice-0fe68d@quoll>
References: <20261220-mfd-exynos-lpass-exynos7420-v1-0-76a3c0d303cf@gmail.com>
 <20261220-mfd-exynos-lpass-exynos7420-v1-1-76a3c0d303cf@gmail.com> <20261222-cherubic-artificial-cockatrice-0fe68d@quoll>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Tue, 22 Dec 2026 08:10:07 -0800
X-Gm-Features: Aa3M54pqT2MYQu71AUrZSOzUYgEr6UxOFuHjea5L7AhQdeKuuIEp4B_5kMdZrvA
Message-ID: <CANiBRxfdok190dkt0ZrmMsUr8zNdOyij2x=znUvT6w8+pJrxFQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: mfd: samsung,exynos5433-lpass: Describe Exynos7420
To: krzk@kernel.org
Cc: robh@kernel.org, peter.griffin@linaro.org, lee@kernel.org, 
	krzk+dt@kernel.org, s.nawrocki@samsung.com, conor+dt@kernel.org, 
	mfd@lists.linux.dev, linux-samsung-soc@vger.kernel.org, 
	alim.akhtar@samsung.com, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

> You miss PCLK (sfr0_ctrl)

The downstream Exynos7420 clock enum lists pclk_sfr0 (411) and
pclk_sfr1 (412) [1], while the downstream gate table only registers
ENABLE_PCLK_AUD bits 25 through 28 (uart, pcm, i2s and timer) and
omits both pclk_sfr0 and pclk_sfr1 [2]. I need to verify the
hardware gate bit for pclk_sfr0 before exposing it in clk-exynos7.c
and referencing sfr0_ctrl here.

> And DMAC looks like you merged DMA controller here.

Downstream exynos7420.dtsi [4] and lpass.c [3] list aclk_dmac and
aclk_sramc on the LPASS node and toggle them around the MEM, I2S and
DMA resets before disabling clk_dmac. In contrast, mainline
samsung,exynos5433-lpass.yaml puts CLK_ACLK_DMAC on the
dma-controller@11420000 child node as apb_pclk. I agree that putting
dmac on the LPASS parent node looks like merging the DMA controller
into it. I'll check whether dmac belongs solely on the
dma-controller child node and how the Exynos7420 reset path behaves
without it on the parent.

> Quite incomplete.

Agreed. I'll expand the Exynos7420 example with power-domains and
its child nodes (dma-controller, i2s and serial, matching
Exynos5433) before sending a v2.

[1] https://github.com/project289/android_kernel_samsung_universal7420/blob/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/drivers/clk/samsung/clk-exynos7420.c#L80
[2] https://github.com/project289/android_kernel_samsung_universal7420/blob/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/drivers/clk/samsung/clk-exynos7420.c#L3320-L3332
[3] https://github.com/project289/android_kernel_samsung_universal7420/blob/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/sound/soc/samsung/lpass.c#L634-L641
[4] https://github.com/project289/android_kernel_samsung_universal7420/blob/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/arch/arm64/boot/dts/exynos7420.dtsi#L525-L550

Best regards,
Jiang Tianyou
