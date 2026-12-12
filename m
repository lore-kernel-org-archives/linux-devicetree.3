Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797119235;
	b=kavW4T5BTgoh6cw3v7jwdTIJtXnuoGdHVOjETs9V9j4sU1wQ7G1Kh0QPVuNpPUm4y7iF
	 35Qq5Ynvab//bL25GIbXfoo5C/0MXjkq2UMBENWC92ACrN/3qOIEK9Sg4ZXh/qgr8G194
	 RaKpLMpey//vfqpZ6/jSjbaM45Y0YIJrrxmZC6T7GnFgPCu/+vPZynntCkHQqLCAW8Bfx
	 nnVjLORhZPxkOKZzLAzx6E04Ww1uhekO4tkecaZ/sr+OyVyq7s8cZD/ldWOr3UvZmSl10
	 A9FxRMsgZfRAUTAr3GPuso5b+QPWYYdz5GipCjyZ+aQ3u0FU0+4gYtRKU54NAwsG4Cw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797119235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VCVFPYWf0CxRyJuzGiflJ0Vn/DxnppUDw0U48d2Y4eo=;
	b=ovTL1qxh8EJzbVg73rwZoPgLNyXq5TDN42YOwWbgYzV5Uhz4FdoiaHn5OwvphuLjpB1w
	 slfPYqKLOGRLaPJn6/lSZZHLRIw9g0jhMroK7oS0kcCwv2KOME1SZlyzURWVvJKiAsGXB
	 fmHJLEL/yYb0FGgmptLOXY4x72KyMo43e50rPhwFUIBx+UgCKHBDm9ZyegCC02I0BiRHW
	 8wT/9lXx3wwTq6ZVzozJOqQHpcpq6FIyh0vRkpy6QbmJLKxd8lRDkj38sdqMpqV5hsSEP
	 Ci1ObVZ4sHLaMyQCWOe3CQxIxTyhHUWqqq7A3Ma2RVZKQF1GEzAZ9QIIUFem9KzfyPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=SSS5Rwy6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84674606A325
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 23:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84674606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=SSS5Rwy6
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b76a7ecf59so11116367b3.2
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 15:47:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797119234; cv=none;
        d=google.com; s=arc-20260327;
        b=gDTt7Wj89dPlN+QxWeuW97WwNpKsik50AmvwMCsV3msrXpzPTybpbrreq/zahA7dmS
         5HulRdlxHDs+7ix5DAH8o/y//0LYEVQKdXth4Jz0sves2uxCzBpNjGvkmaoFQs2MgNWk
         Pu36y/Q6cYZZKVw9mzq3tU6mvBYz6nI2LGF7VIAx1+pkictRQBdngq8MaSUEUAFzyTB4
         uzmp6sceCHjH470K6E1WNPJWdXaCfObM2XkkdcDtiouvdrUkXqr+z4XczGFBPlbVvyo5
         26/XaQqDeeKthKB9kvNC7hYNEVzBP91071RQIwLx8PMXNQ31zlYiawsA9LVa/3a5cffW
         l3Zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VCVFPYWf0CxRyJuzGiflJ0Vn/DxnppUDw0U48d2Y4eo=;
        fh=mQa+SW6rhs2Grv3u7DJfzH4GMd3THzskNZ4+kE09tC4=;
        b=K0QkbhFgpdmzpss3OioAQprfM+SGjMmzZ8rRPa3CBrHNGyzFxVg1JAAw+f3hVwfuUY
         PA4d2LUu9uPkRp6RG6Hrt20jfYtHXpuA4KM9yGBN3Lc3/7/MnHC0MovAAVBuW8QK+FNg
         tep3BNO1f0UN0bWz/usVGs3MsSPpZ0mA1jLhFC8Ce0dBBlqHPRZ6WdoJcrSUuD2Nijx/
         MH5tk0JiykeNYdej8GloBsym0t5xCzP4wBlJDWvEyCJBgrq4k2dgsS/23WNOkfjaNbaO
         4vQoeeqrNsxb2aennN4mfkYlwPn2VAWU14kc7zThUNpjV+hh6erAgYG4CfMSx6TR4k+6
         5Drg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797119234; x=1797724034; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VCVFPYWf0CxRyJuzGiflJ0Vn/DxnppUDw0U48d2Y4eo=;
        b=SSS5Rwy6q+0p111VUakvGpNcceiNecdabs1I4oPgb4h9aXAbUqhK151bXGXcrIDQd/
         d4ipq83eTtfa9yWfiS4TCQdE+PG0pTIiud9WjKF98ZRexGbbkR2cfPzxdfWPKsWJm7Js
         YUadWp9dEQ4dNWMdF1GXIeQmL9wsRH36aLznl9EuCoeGqB8plaiXZpn3OoRODLeI9D5+
         uWJ0MgWkjjlBDQ/Mh56cup94YjfAGA/jnHdp8db45aFr1MGMyicvxx0NqGf26/ARw6XP
         onVM9azT5W3Zc6WYVWQ1YAaP4s/HxpEAiFgJ98VvHRuNJ9Onqmw7rU4hOU48u4UxFE9G
         E2Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797119234; x=1797724034;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VCVFPYWf0CxRyJuzGiflJ0Vn/DxnppUDw0U48d2Y4eo=;
        b=DA76ZQzENjFZ+jRWlA65wnD/iWxbolIIUSeitZMaCcX4GYyqk8axQpZyxcsYFDPJbH
         B//s0O9DERmQLpPI6jKaJHRb0PaEPpsNyJ0qGfI5xS//CFDpyeY1bOl8RK4ySTKVzvSp
         taoz9WI1BCJ25fcLw6/oVPCqnCxTNYpFcBLwXBdRakJVew9SE/yRq8ojGRhZr2Df/2lf
         1VKN/oBzXpMHUA7PvprIbuxI7TlU/AJ5wckHpgQaLmLjSq/JWl3umjGeZIhB++a7vigQ
         gfxoYwYMNs+lpIWaAVqqnmxUbrJbW/jEZtdoectHsANjg2/0vXmSBFMOiS2jKaw9/M3F
         fIMw==
X-Forwarded-Encrypted: i=1; AL+hErF73SxgOlI/HvPiRUZlyeQwTph1oVhmyUzJJFNKDK7hLolnpe3/kcPPXVPENeEpAeT58v8WYXysVKyB@vger.kernel.org
X-Gm-Message-State: AB4q+uHUbnlV/kDW11EZKMnICtI6P7dumBTV143xGup6bIb7UNbh+qMn
	xM38vtA+YZr5F5/fnyPPG6R41wLCOmJbJlU7KdGjqfPm7uvyWsS94dLTzcXMNin3u3/KVbkQRlz
	wr5a6Q+Audxd1zi+5Xn+vLrMRbzrYOHU=
X-Gm-Gg: AZFdTZcB0JWBJnG4EvPtO6z9HhUUoOKg2eZiCN+968R6hcDbEaHEN+YXTsFPN/3NUe0
	43fOD8AJB3Cr9v4zr+lcGfx1f2NO+mfvjIPjDKLcjUSCkhgoUKgQSOFwSLjVQ+iQFM9H2DCQ1RY
	EEjOBdn46nQ16gSMUAM66V74n5FqFFlBqvyWmgvpOsp+6fL6bcs/D9EyurlXC+SQMZV8fhbupIW
	ibde9vb2a3Sc5OPn2UWxYohBTTdypBG2/rMkkIgpEBCLlum7RV/IfJErbxv5xY8tqQQM9nV8YtC
	0Nfo8aKy8lOK22f5cF8Yl6UwUoJ2dekoQ8Oi2GPcvyfmmgFd5m8ltZbMzrTnPCh0r8WrSIjbfLZ
	NSNHw1ZP6ovi06oIIInUZEeUonezi9J0bqUvRA3iesGaHvW/pUd5Vbl0jGfqHlf9NvESyNQ==
X-Received: by 2002:a05:690c:6893:b0:8b7:6073:2114 with SMTP id
 00721157ae682-8b7775757acmr6327797b3.28.1797119234508; Sat, 12 Dec 2026
 15:47:14 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr> <20261212-aml_pll_clock-v2-11-e23b60e8a3d8@aliel.fr>
In-Reply-To: <20261212-aml_pll_clock-v2-11-e23b60e8a3d8@aliel.fr>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Sun, 13 Dec 2026 00:47:03 +0100
X-Gm-Features: Aa3M54r1LOfe753yBKdWQiUmQQdxNv9da-5e1E7E56udmu9KyNji_Usywq7hn-c
Message-ID: <CAFBinCCFR5PFMz2jGqFQ9y_Ca_i2twbDfHaq1sPbGyysPjQ8aw@mail.gmail.com>
Subject: Re: [PATCH RFC/RFT v2 11/18] dt-bindings: display: amlogic,meson-vpu:
 add clocks and clock-names
To: linux-kernel-dev@aliel.fr
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Jerome Brunet <jbrunet@baylibre.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Kevin Hilman <khilman@baylibre.com>, Jian Hu <jian.hu@amlogic.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ronald,

I'm happy to see this!

On Sat, Dec 12, 2026 at 9:45=E2=80=AFPM Ronald Claveau via B4 Relay
<devnull+linux-kernel-dev.aliel.fr@kernel.org> wrote:
>
> From: Ronald Claveau <linux-kernel-dev@aliel.fr>
>
> The VPU driver currently programs the video clock tree (HDMI PLL,
> vid_pll, VCLK/VCLK2 dividers, ENCI/ENCP/VDAC/HDMI-TX muxes and gates)
> through raw HHI register accesses. Converting it to the common clock
> framework requires the VPU node to reference the clocks it configures.
>
> Add the "clocks" and "clock-names" properties describing the 25 clocks
> the driver selects, reparents and gates depending on the output (CVBS
> or HDMI) and the video mode, and make them required since the hardware
> always has them.
>
> The driver keeps looking the clocks up directly in the clock controller
> node when the properties are absent, so older DTs keep working.
>
> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
> ---
>  .../bindings/display/amlogic,meson-vpu.yaml        | 49 ++++++++++++++++=
++++++
>  1 file changed, 49 insertions(+)
>
> diff --git a/Documentation/devicetree/bindings/display/amlogic,meson-vpu.=
yaml b/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
> index 3ae45db85ea7..98f955b2a9dc 100644
> --- a/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
> +++ b/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
> @@ -74,6 +74,37 @@ properties:
>        - const: vpu
>        - const: hhi
>
> +  clocks:
> +    maxItems: 25
> +
> +  clock-names:
> +    items:
> +      - const: vclk_sel
> +      - const: vclk_div
> +      - const: vclk_div1
> +      - const: vclk_div2
> +      - const: vclk_div4
> +      - const: vclk_div6
> +      - const: vclk_div12
> +      - const: vclk2_sel
> +      - const: vclk2_div
> +      - const: vclk2_div1
> +      - const: cts_enci_sel
> +      - const: cts_encp_sel
> +      - const: cts_vdac_sel
> +      - const: hdmi_tx_sel
> +      - const: cts_enci
> +      - const: cts_encp
> +      - const: cts_vdac
> +      - const: hdmi_tx
> +      - const: hdmi_pll_dco
> +      - const: hdmi_pll_od
> +      - const: hdmi_pll_od2
> +      - const: hdmi_pll
> +      - const: vid_pll
> +      - const: vid_pll_sel
> +      - const: vid_pll_div
Can you please include CLKID_VPU_INTR in the next revision?
This is HHI_GCLK_MPEG2 bit 25 which is still poked by
drivers/gpu/drm/meson/meson_venc.c
It seems to gate the vsync clock. IIRC with that clock disabled the
vsync IRQ never arrives.
