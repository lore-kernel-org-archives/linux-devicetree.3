Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796403470;
	b=zJ9ye8CaPj5bbvj1LlinLrruzP2nrXDI162G10gjI3d1LGC2xJEXQLsFr84lBqYJlsHg
	 OSmwuJaClUqjONdg9e338UfykLOvDWecs2wX7SChCq2+E9NvbiD5OldC2kbQWVYlHRiPq
	 ioZMgQUk9Lsr01NGJ7VIgt2PQIUh+4oiyLkO2S32Lq2cRS6XH2r1ZIYERegUmHNCV1wRv
	 7m3WwImeFsZuzVFrirC93KiDYWCokWe9p0qkqS+iDudU3ErYo0U87fkErBzHr0Qg0IHT+
	 r8dzrmx0fTfksPfkm23G0wrps5+wPrVgwnWFIlynQXAHVERc8BvgPSfBov0jpSwr5yQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=JMA81eOm/tv/fxVcTlzMTuaOrUq9195NY1Wy/oS/a3Y=;
	b=B4eQXrY69Rp61pkWFTmTCJu9QuET11HzhHO2I/yp/rFbdkzjOaVwe+TEl9GYHjNIvzHX
	 DBBDT7w5cNSJpfn8WiIzg27GeIl1R8vsvpkC+7r5c/FWlgaYFeMCT2OAFg+s9TIasqdjs
	 CyrcUOK5HaYqOVJqkak3Q+Z8rg+b1WB8OtKhRQN7CAat8hjlck2Ts+cCcidCC/RwsoF5b
	 9W1pS49LGkMwwiZ2tVshfn472iuaskLNrF8PYYWP8VTJHGukoiV2SyEc0D87jMNrfzGTr
	 DClMehK2DTqzqpXxY6z4syEnIwKWaa5BLN538hZmug+0Ief0dMLRVsQ2i1dFLoFDHkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KIiBRZaQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86E73606A32D
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 16:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86E73606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KIiBRZaQ
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so1334364a12.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 08:57:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796403468; cv=none;
        d=google.com; s=arc-20260327;
        b=fLZdVDp5wCMiZtth93bCE+CNDqoZhs01pHvRO4SXhnin494LOEb6lL5VqPYOE4Oc6Z
         JUABy4iVideAIfTyV08cJdidSUY7NjmyZZY0ETI38NslnCrk/xsu+70D8OBbTOKxobn9
         4agHWuxGuxatU7u97WLW1NBCm01I4FzEZQXyK2HOpvVUGJ3XS1Xsj5ZZ6hkphWZ07opW
         9JGC6jYqPCkMQf9mEBuDjfR9RdwcWY/A8ucT2Dab+UBBBB88PyC04evOEEek5vl3HEyJ
         cCUHxMMIAxDAQBayuyuHXGjl5W4pIucNVHjLEqG2gfaXxZsLLxjzh76O6MNcMI+6PgRI
         +V2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JMA81eOm/tv/fxVcTlzMTuaOrUq9195NY1Wy/oS/a3Y=;
        fh=b52C9vHFTqMSkYxaBvu78fPCB+joxoo2JPmQgsv47hM=;
        b=LW0ocKnvfLzwrCc6ZBj2rJpYvaJ1cwvZlJo8YL+YhsEdiqwoViQlU8Q+X+yrjZStPW
         0Ekdt42LMQvX6zpKBaM5IJ2xENdkAhXPB/XbP2LJTFVcPI77XOkE2nPfnndt9dN2xeNu
         xEYaRXqURTOEM1JLdbtkhpIlmJjIK2bSeDfnM73/uc6Tsp9lkwuHuEr4dNKmfi/5Qdea
         nJXOl8Y3rDAAFcFk4GXaQJrMvt/2t4Yov1n73NGeg9zwbzlzj7oT0x9e238BdHkElBSq
         Wxl7GIyi/EdpE9Ulqo0aM4/VBtULXT9jtTV7YR2UWwSiS7ykgGrTG5XtftKkvTrrVpPX
         1PUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796403468; x=1797008268; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JMA81eOm/tv/fxVcTlzMTuaOrUq9195NY1Wy/oS/a3Y=;
        b=KIiBRZaQt4eZGePKlVp44boueWywb+mDropokSKLCzJuVCXw9/MT8xTnd4/b2NnbHh
         DD941k5kIDmELm09n2qkZqFk8Rvvxulp8m8tqh3AlI9jcmGWeI/dM0CNMrtjjjuESJKZ
         aHfCth7TH7pqgY9RLUkgms3bazk6WnnxkoP/neRHMvTpalwRM5KYmYEbJSTA+W3ir5eR
         1d9iatiQ2pfIyHa9i9Idmefv+YLCGedKW1JmGtJJ1nOJemD4wbtVJ89VyONSBiogSsjQ
         Q3NjX0DbpYtG3JrE91B0PgG9m56XhC3ei6UntGhqqVO3XwSJ01SWsuCUtrRUMX83+bIC
         6/fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796403468; x=1797008268;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JMA81eOm/tv/fxVcTlzMTuaOrUq9195NY1Wy/oS/a3Y=;
        b=N9K4a1gwgDGPoEhThw9R7Sn4ATajejBHZ16wlUKa4iMhvBPqXgZ95RqMVj0tQR7W0C
         REj13I4ra94QMm/rF4zYq5OM+AjvCNaRkEmIKsz0vEcfrSO0D72qPf77WUAlnE/dUO4T
         ApCdAnr7nEe4ai3K9us9ajiH4G6/8YBb4WbReeyzyJ6raM/KFi3S+fh2Js2lKbS3eX1+
         df/udQ2S0vdf2WPKpdIMOqY/KzlNT6y+U0TcWotgCmJtNlMYAnbeIqhQYAM4R4Dcm3js
         bXZXOJU3ls9IEvQmeglH68DYRWsWsqreAyY/+Z97fB6ecvcioMQ+JrZ7Te1BzpihKT4+
         OxMg==
X-Forwarded-Encrypted: i=1; AL+hErEauNCQfPpyHMWnihxcAT9iSJ9Pui9vg4/TaH+2Nhpidf/lH7SXYGjHslhgLYeT0UizMh9hnhHoYPCG@vger.kernel.org
X-Gm-Message-State: APuU4Z894/ZpKcOIzrPXNzombBZWcwix/d+7B1AkcDysVAGtovg/9K8S
	jsZGoR3pswgwdldPl2cCJTZd6vR2EIEwvFsR+LgsC581WfUV/pthHqK4craK6M7likm8Cb4+oDh
	T47lBbCTsqNeHJLhtWo2o7ZiHGVwWmc1e9hUIXdxizw==
X-Gm-Gg: AZFdTZc6ejX0Pvg9gMkLp3xvDjYKLWnfwAZ4ILF/i2AtQycYbOrDnYtnRNw/Q1JwlT4
	CXrJdNT77u4w0PFBNl+gpX5JJz014lnA0c64pug0+7oKjEB348kFeSWqwq/MoOmCN9t/bgzEph7
	PlciHBXB1TdWEe9p7TJIlRZtvKTR02IPOt9eDW4d27Kz4vuDHdzhcicHbUxbAFeeXnSBEVudsE/
	ORj5m6SO4TIVYt2Zcbt1lx8GvEcX1YLlbxkXajTHsZUv6mGstzq8NS7OqVPWPRogsO30jhy/rq4
	69v+gCF3ssr9npuun6l2h0kvGEtQiz8qZx6J3rEjWcdy3lzWEsE55o6yYQyJiTKzEO0NWSTGThY
	v7uv9zB6f03qreVsPgxCmhuq9jjScoziNp5MfPYUkY4PmWQih5o4JRnnIr3fqXiaipVKSTL8=
X-Received: by 2002:a05:6402:2812:b0:6b8:ac39:bb96 with SMTP id
 4fb4d7f45d1cf-6bcc1d0a4a0mr1582552a12.12.1796403467752; Fri, 04 Dec 2026
 08:57:47 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CGME20261203145325epcas5p4cbe000c2566285b42739adc780ed2812@epcas5p4.samsung.com>
 <20261203151046.1562399-1-raghav.s@samsung.com> <20261203151046.1562399-6-raghav.s@samsung.com>
In-Reply-To: <20261203151046.1562399-6-raghav.s@samsung.com>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Fri, 4 Dec 2026 16:57:35 +0000
X-Gm-Features: Aa3M54oJY03NLXWzx-bdqV2Q3ofAKMmSYu32UgxEFcQg7yMsIVVd1p4bWSH_Tw0
Message-ID: <CADrjBPp6TUzQ1UvqJsSqDb5ac7dvaNgHK=PUEDVodqeOeWhUJg@mail.gmail.com>
Subject: Re: [PATCH v4 05/14] clk: samsung: clk-pll: Add support for pll_4313
To: Raghav Sharma <raghav.s@samsung.com>
Cc: krzk@kernel.org, s.nawrocki@samsung.com, cw00.choi@samsung.com, 
	alim.akhtar@samsung.com, sboyd@kernel.org, bmasney+clk@redhat.com, 
	jbrunet+clk@baylibre.com, robh@kernel.org, conor+dt@kernel.org, 
	linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, is.gandhi@samsung.com, ts.amit@samsung.com, 
	pokala.reddy@samsung.com
Content-Type: text/plain; charset="UTF-8"

On Thu, 3 Dec 2026 at 15:10, Raghav Sharma <raghav.s@samsung.com> wrote:
>
> From: Alim Akhtar <alim.akhtar@samsung.com>
>
> PLLs 4313 are found in the Exynos8855 SoC and it is similar
> to pll_531x except for PLL_CON8 offset, so re-using code for
> pll_4313.
>
> Signed-off-by: Alim Akhtar <alim.akhtar@samsung.com>
> Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
> ---

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>

>  drivers/clk/samsung/clk-pll.c | 11 ++++++++++-
>  drivers/clk/samsung/clk-pll.h |  1 +
>  2 files changed, 11 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/clk/samsung/clk-pll.c b/drivers/clk/samsung/clk-pll.c
> index 3d837bd74355..7b0756127306 100644
> --- a/drivers/clk/samsung/clk-pll.c
> +++ b/drivers/clk/samsung/clk-pll.c
> @@ -1306,7 +1306,15 @@ static unsigned long samsung_pll531x_recalc_rate(struct clk_hw *hw,
>         u64 mdiv, fout = parent_rate;
>
>         pll_con0 = readl_relaxed(pll->con_reg);
> -       pll_con8 = readl_relaxed(pll->con_reg + 20);
> +       if (pll->type == pll_4313) {
> +               /* Offset for PLL_CON8 which hold FDIV different for PLL_4313
> +                * which is PLL_LOCKTIME_OFFSET - 0x4
> +                */
> +               pll_con8 = readl_relaxed(pll->lock_reg - 4);
> +       } else {
> +               pll_con8 = readl_relaxed(pll->con_reg + 20);
> +       }
> +
>         mdiv = (pll_con0 >> PLL531X_MDIV_SHIFT) & PLL531X_MDIV_MASK;
>         pdiv = (pll_con0 >> PLL531X_PDIV_SHIFT) & PLL531X_PDIV_MASK;
>         sdiv = (pll_con0 >> PLL531X_SDIV_SHIFT) & PLL531X_SDIV_MASK;
> @@ -1729,6 +1737,7 @@ static void __init _samsung_clk_register_pll(struct samsung_clk_provider *ctx,
>         case pll_309:
>         case pll_531x:
>         case pll_4311:
> +       case pll_4313:
>                 init.ops = &samsung_pll531x_clk_ops;
>                 break;
>         case pll_1031x:
> diff --git a/drivers/clk/samsung/clk-pll.h b/drivers/clk/samsung/clk-pll.h
> index 2457cf47c109..4825e1f5b9db 100644
> --- a/drivers/clk/samsung/clk-pll.h
> +++ b/drivers/clk/samsung/clk-pll.h
> @@ -49,6 +49,7 @@ enum samsung_pll_type {
>         pll_0718x,
>         pll_0732x,
>         pll_4311,
> +       pll_4313,
>         pll_1017x,
>         pll_1031x,
>         pll_a9fracm,
> --
> 2.34.1
>
