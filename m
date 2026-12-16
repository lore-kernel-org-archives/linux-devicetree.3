Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797406088;
	b=RBjjKJmorK5+jUoFT/UZedg1gt2BvdA/tpA/fjCaFM64SHTsU52TSog40RE8pBU7Ws8T
	 dpMo690IgKKenV8HHpzid5PES0xF/BQDf1C5wA2S85U9ZplzU5KGTy+8I7UDP7oeDDIvG
	 H1myclZ04S8akBQr70+lOKrah49OUuZ19aSGtNGT+/a2yDGBoXXcHvwySYe1A0o1hIZbh
	 AEUuf13u4qGqQBOPKmzmZwOc4X1aCyvMNruyn94CD/DMPos8w+jemfDHytEBNwqvukVH1
	 YHOXlOHEjSmyMt3skVa49sT3bfvLcHnVxO85vc8FalBTpxBi4p1jbWcnk77TwBk7CAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ulCYhVh1uyqawuPhIyT56Hnnx/cuXSoBrliXo5pDCZA=;
	b=obPnJS4R+fOsEiv5yx2YsfnTdsmNmyaxROg8Nw8YNbTGXtxRyH5/M7YgzP4/U0rToqO8
	 nLzjWVgE5M8PY2gWESbQR+UbVvW1j6QRsHa2Qp0MIFnPFm7PQ8bSb7jn9X93K7e4en7j1
	 NP9OwoGYpiEcz7OHZISLRLPjsOzFP20LKq5Mi9VlwfzK+bUtRKbJB+wijWZzXcwF58IV/
	 yKDG9Rgn6n9n6/n3HppZfURNMkAm0ceEaNnU4L5180Ja6OEu7zib9PIoKQL61NdlKEWYo
	 qzvGh3pzdgeUUl+Il0dDa9/5f7qCyNQ/pWGs0Qr52jtaAxkJBaRnXVYFHVnJZFIsMcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rC2Q50i0;
	arc=fail smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21DC9606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:28:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21DC9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rC2Q50i0
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-48ed0b68895so1125226fac.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:28:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797406087; cv=none;
        d=google.com; s=arc-20260327;
        b=CxzCzrsHbn26HmnmXdpuo5vjOxqwlfQ4KOHKWSzKhkElZ8bQFGq9hop5DdI1u+WfRu
         gtO+rgyYrfg7EipMJXbO58YtRNDXi7SRgBGj9DG+JqF49Zda/S5T+Px9yTgrg4Ud1kXF
         WPIeydK5uYEWG55/6siy6Z2bhB6Crw6pF7CVSd0u3ys4fq0Uy+2vTTeduFIcepNNdrz8
         aH2M1fR+l7kytLSaopjnq8XAz+j/flWyKHQPVqehIpSAMWviE4SAtCQytDqIz5d2nBsT
         AYWhn0+8ZtflPabXQDguO3nMnEBWnGZUjp07i77qdRW6hobMbcseqpS4RhsRT+OYspTS
         SP4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ulCYhVh1uyqawuPhIyT56Hnnx/cuXSoBrliXo5pDCZA=;
        fh=qf8U18tZG4eM+84r5ciKkXOvmaeWcRHn+7qeiI/YuIY=;
        b=irdFpmhH/9LS5NhGaeQWNYlpsCpvb3llpWpTUyZQMFCQOAs3rDM6WcV1XeGmqqiBzw
         GqkICR7JzcDEtID4HkqEs1q2xb+Vv8MEKcOTGP6yONNDQr4OLoHqy1tQyAEDS2jHxHOT
         Q7Wi3BF9SYIXO53iB6a/a+sLTRY7vvDNiXrfA16ZYAqZoOZ8TWxxAHvYAc37fRa5kaq2
         stesYA0bU/4NwHRLQByvrOO2X3fhYiFLVDx4SYb66RA1tHdXugZPSP/qbIXDpprlf71c
         wlcz44s8C9gsmxQq9gEVHOdD86NN3AUQzlmVyS79+vpYNozaoF67xPNA9MZO9huDcp0s
         RPtw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797406087; x=1798010887; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ulCYhVh1uyqawuPhIyT56Hnnx/cuXSoBrliXo5pDCZA=;
        b=rC2Q50i0mcQzZWiJKpJNObyYdbvaIBCWQ2IcpX7rfffwOJm+vkMwoM3puQcIzyypp0
         7Oc21UyKhlmpyAWhqYCNxkO8i/vSGYwyLoGV0JcaOZDZvxDpM9DJFvlwIlRmlpaSnal7
         /c+8yG9/oGfJ7YyAcBTVO+yUZrOz4ISCdmYv7og6uhg2n0aMWoS0OM6geT0slCmAIeOP
         FHIVQnNV7L1qvjIB730DAPACM3jKqZPDptd3HrXcN4RqG9S4dqLChxKqu6638+/YhWlm
         dVCJnls5knoRCqobn0/7gsio9DNj6o0dJpGSKvQaFKqQ2GfS3NuXMGMaalbbAB6AVDOb
         2J+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797406087; x=1798010887;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ulCYhVh1uyqawuPhIyT56Hnnx/cuXSoBrliXo5pDCZA=;
        b=IAn4Qzrm0ojTIRTAT1NRTfh3L+fMUqo7RmSWrraDMNzNNCTyBXegpcUXiwyObJWq5Y
         GtR03yqEXlbox6Tn8Z+U/Njq//aKr7bqktqr5J+qUKDVmc10+V8KK3IJbQcwdGm1ilN8
         gpVnT8iIOk6i9GBI72Tl7IM6cNYb56AgAC8YRrf3He1n5uk2z5WD6y8jHMUpBYpUp6kq
         gNf0/gHBhTx7wKFb548SJBFGMcmwwrh+RhuBW4qbSoPlY7IF7x3jqQa6CMLoIUS6+MSi
         7DWl7jSZ+j/p4klxSsxrcagQREuIZbXfWJ9XZfm8Pu+UyQAWPbBPW0ZeQ+oQpOxC56bn
         Qn9g==
X-Forwarded-Encrypted: i=1; AL+hErFaRm/o5gCIAYpV3YXP8HsRIZiJsi+ni4dKIp0aEMQOtlEJoXkw0eP7GUYt8M01UlGI/16P1f5RNVvk@vger.kernel.org
X-Gm-Message-State: AB4q+uEp6S0XaR9IO38YwsvLSi8wSOYKZkQb6vFfYl33nb7b6cZRr81k
	X1hFlIY3Y/WjdvqaCT/ICCeLlpARyaZiK+J0jJCsOgH3KWjueK6vp4WAgCObpODcfChCB2R7FYW
	Oh0vgF5kpOqcrDj2b/beD2vPtzG0jqEo=
X-Gm-Gg: AZFdTZef++0Pp1evOlSDmiQIXDjY5X/jba6v67MjiW9nvD+wMv/sF+GCT/DIL3onXlX
	CtuUi+bs/jb+PDWbVAGYuUuhwMxnjZy76uIb/b8X8JRGzy/Q78JkG7vKcAGol42r70/pVE38vce
	Se5cIcfctYRYwiEhZGSsClSXailNwhzOeBW9jFvnfovnpl/HCU8UcyFu4C1Rm5LREIiB9gq2htO
	rb5Pdt0FyJbJxZurjpSzwI/QpZ3kFb5zEy7bm7DQ4R65uDyYQqdN8R4/iWoPwSAH4PY5whjq27t
	Ro6cmtTL8pRs0B7UlHld1FiAygrQV2dr5zonSuygUKGnHLWjkpj0Y7UIRz3F+Lxkd+ir22qHp70
	5BUdcbopkZhu7hdXaM+WkXrCFBLMrdq4kSt0LJ5ukHVyqlpYMjLCV76hf9Yx92cOoB7wdli5Occ
	e6FVhiJONIyNVTDbOerSuFNj0uXt08VkZw/p3rx5GS+NI00s8=
X-Received: by 2002:a05:6871:c687:b0:494:8220:8349 with SMTP id
 586e51a60fabf-508c2e34f70mr1828494fac.26.1797406087122; Tue, 15 Dec 2026
 23:28:07 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215223908.177979-1-wafgo01@gmail.com> <20261215223908.177979-10-wafgo01@gmail.com>
In-Reply-To: <20261215223908.177979-10-wafgo01@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Tue, 15 Dec 2026 23:27:31 -0800
X-Gm-Features: Aa3M54ph5htoXj2tlTURhaXhrG1HB8UAk6I60-rvoC5nmU_eqQVRZuJcLP0YBQU
Message-ID: <CABOQOSXgp1RWbsW+JUeAUB6p1Wvk5mDf4iLoH132TRFjcYxyMQ@mail.gmail.com>
Subject: Re: [PATCH wireless-next v2 09/10] bcma: core: Pulse FGC after reset
 on d11 rev 128 to 132
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-wireless@vger.kernel.org, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Arend van Spriel <arend.vanspriel@broadcom.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, bcm-kernel-feedback-list@broadcom.com, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 14:39, Wadim Mueller <wafgo01@gmail.com> wrote:
>
> The vendor ai_core_reset() calls _ai_core_reset() for both master
> wrappers. For d11 cores rev 128 to 132 it clears force gated clock
> right after setting it, and pulses it again after the reset is
> released. Do the same on both wrappers.
>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---
>  drivers/bcma/core.c | 22 ++++++++++++++++++++++
>  1 file changed, 22 insertions(+)
>
> diff --git a/drivers/bcma/core.c b/drivers/bcma/core.c
> index a38a9fde140b..cf544525a1bf 100644
> --- a/drivers/bcma/core.c
> +++ b/drivers/bcma/core.c
> @@ -88,19 +88,41 @@ void bcma_core_disable(struct bcma_device *core, u32 flags)
>  }
>  EXPORT_SYMBOL_GPL(bcma_core_disable);
>
> +/* d11 rev 128 to 132 need a short FGC pulse around the reset release */
> +static bool bcma_core_needs_fgc_pulse(struct bcma_device *core)
> +{
> +       return core->id.id == BCMA_CORE_80211 &&
> +              core->id.rev >= 128 && core->id.rev <= 132;
> +}
> +
>  static void bcma_core_enable_wrap(struct bcma_device *core, bool second,
>                                   u32 flags)
>  {
> +       bool fgc_pulse = bcma_core_needs_fgc_pulse(core);
> +
>         bcma_core_disable_wrap(core, second, flags);
>
>         bcma_wrap_write32(core, second, BCMA_IOCTL,
>                           BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flags);
>         bcma_wrap_read32(core, second, BCMA_IOCTL);
> +       if (fgc_pulse) {
> +               udelay(1);
Existing code uses udelay, but I think usleep is better to avoid busy waiting.
> +               bcma_wrap_write32(core, second, BCMA_IOCTL,
> +                                 BCMA_IOCTL_CLK | flags);
> +               bcma_wrap_read32(core, second, BCMA_IOCTL);
> +       }
>
>         bcma_wrap_write32(core, second, BCMA_RESET_CTL, 0);
>         bcma_wrap_read32(core, second, BCMA_RESET_CTL);
>         udelay(1);
>
> +       if (fgc_pulse) {
> +               bcma_wrap_write32(core, second, BCMA_IOCTL,
> +                                 BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flags);
> +               bcma_wrap_read32(core, second, BCMA_IOCTL);
> +               udelay(1);
> +       }
> +
>         bcma_wrap_write32(core, second, BCMA_IOCTL, BCMA_IOCTL_CLK | flags);
>         bcma_wrap_read32(core, second, BCMA_IOCTL);
>         udelay(1);
> --
> 2.56.1
>
