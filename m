Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796435067;
	b=eSRTXmIhtocWqEfOYs69VY+kevHCZNdU4etVSzNlAKLTH6Kx/0WBVSsWrpwGrIVby0gr
	 Tkxq8eQ0gb5zxdoEB8gF7vw7ll7RgisGVrAkEgFPsLarFukVsdtcsnJddGP3S88r18PBR
	 H1+4JyGrxwzMB30Fdy6+4/DP2Et2G94oQwarEvvoTG1Cs00uYPVGQc6Cwd27uoCfHZP4e
	 deNLUbzyZO3ayRYErp5xRTxOu/6J5w8VPZG2htdJvHsCquIBViy7Hae0fJoy+Ivv26Pwc
	 /cijiVpo2jUlxLadvEWfSnz1mm2g3hsBxJVylkamO3lwNERmVSu2HqxOoHEnUHCJDNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=G7hS8RHZlxlhrhPMCC8i8uY59GJhHDeWeUg6Uw+aU+c=;
	b=qRITBCIcOniEuvClJoGKH2cZa3fsC6fkUmWnGxbPn3iEbNULOmdYj+TqTnH6le2NPSKx
	 gIdOaVBrq7I49MDqtGRUeiE6t72Etti6PAOmEMM/aWW/IE0XRrubpB61KX+Q6sTzVChIr
	 rjHuBcp2qq6VSOX2dxOFIUZUCI9h2L99DAdWaIkhag4vCo/ikegJ3AmsP29hP3TSljRJs
	 W5vjHY46DUkwGlBw06g/dUgXmXzd3Dl+bdKCz2XWucFKqPb+GC+5eyKkp1zxb0MDycmbh
	 fq+cJSQEV/oaFe+W4eYTnM+qPIT7u+c+LMs2vzpS+suD5JJQDsQgBymk73Lc5gBG68A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bZtaecTk;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 431AF606A32D
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 01:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 431AF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bZtaecTk
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38190551625so1850079eec.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 17:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796435066; x=1797039866; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=G7hS8RHZlxlhrhPMCC8i8uY59GJhHDeWeUg6Uw+aU+c=;
        b=bZtaecTk6GR6SgQ66Yysh1Xh2T59xHye0nK8VvVxMoN22DTxYkx30/yzd0hWY0kAUc
         D+6Ln+IBeorb/VbVUUcHArF2Tb1HNco6k9wvIgZ7ldMSyaOmMg0xs47+4asVE82uvxAM
         aSVvQLoylJRkj39fOqt1JsPezQj5fP4nulV8Uc55PhA8q5arXLENoCbdk/eT1+rWiEOm
         PWeRUXPJ84Z4Zr585mC0PfBwXZNof1okKcwY1fPvQxNMQoelEjact0N7358iaxSfBhj9
         MwLVhzBwJNhJF2R8Hvqih4NFly6gg9K5zdHeWAKWKw3OIIfiFOkTHDzUcaHT26jrFwEJ
         mj0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796435066; x=1797039866;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G7hS8RHZlxlhrhPMCC8i8uY59GJhHDeWeUg6Uw+aU+c=;
        b=uPrhIetTT0KlelioRq92gAxE2kgOCfzDaGb9gYFWhWVrPmpIdX3Yv8mIu0MsuH8aFC
         IzO8rkw8GzsY2/cCSyhOIXXZ96BZpkNCuPLx+dBWsaj7PcT7rvQPca0vktC2JHGUaF7S
         HhYjBazjkILp47MuEBbnBa7ja0RG3h0ajDDv43kRMH+AG8oMA4LhDk3XL61F1LBJlVSU
         +NJ/XlaaXkHiMmreXgPBTfiq2eV5qP2+Sz5tzMzi1dNmWKLDttZgoJ7MBgKtfzk5Spij
         pnRvrFExMf7I6dCRUvuOVw+trFAPw8cS8TavrcUAvrhW5kUP1JGcJUg2Y6qIaTICyFv+
         ryRA==
X-Forwarded-Encrypted: i=1; AL+hErH2S2mmJioWtVLFUVg9R2IaRVHscBbizHxfevGs6i2qnqkjDkjzDqM1DHxpVoCVHQAr0c2yP06PKVe1@vger.kernel.org
X-Gm-Message-State: AB4q+uE11gAf7cxGX1ZrzCECC9+7Xyu5hcBGGJ/vbh7CGxWgcnqRzpyA
	sHz8JURhLMvUiBnH0j9pNPQxcgRUTAiHIF8gTlpvvNZPcz54vb4xji/Q
X-Gm-Gg: AZFdTZcjyery0Ckp9V0MoUB64AQs7vCbAQRyWgW7zQNdAiC96LsE8DhWp/Rjy48jJ/N
	bgIGeFGl9+aB+WbdWaJse7ys6blNtLlxuxj89Bs6wZFRqZmcgbH0/CaGrzFb3/0wd3xnj+OZaIV
	7/K+w0rc28df93mFzeAXdEYNb7H+V1pRpFybqmCsw9xDhUFqMvE/MLUvN5HOgXOq843mPtlLkoQ
	Cgu8Ruqn03X/tbAWoSGissaup1DR2rTbbHObcc+OVK+3ZjnPmoLYb0bRizNhD/ykKD6oQAw6Tbo
	DiCmi+dFU0gBU4spKoRVrsIBfuNESdx+o7e1f9im6S49oQUkc3Rr1bxGwVoxa77T509OZzkfj6d
	v/gtfeFtvh2HArwMp7IuJxliT2TZQOqtxuXTiVlXQ+Fyq65mXIDP672Eai0VnES90t4U/2wAPhi
	CWwryM/gY2kZPuPVicq4sGLIbSH/X8JCD7F0O/SzrUdoqfbxJ2OacSMpHoSMxWrIa+hFLOdXS8Z
	7pyKE+QNb8/dW87METtMLWAmGQhJsJD8Zod6lZJKrhdWl8FeJzvppbwVSSZXixV/J4mVg++eVs6
	WYM8fofZQH1W9F5D90/hmUfExic0H3FlWf3aXLni7a+KOeMRqB7/DljEc35ANIxtqeJ+lQ==
X-Received: by 2002:a05:7300:56a7:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38752162d3cmr3724597eec.14.1796435065818;
        Fri, 04 Dec 2026 17:44:25 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm17197487eec.7.2026.12.04.17.44.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 17:44:24 -0800 (PST)
Date: Fri, 4 Dec 2026 17:44:21 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: marco.mattiolo@runbox.com
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Andi Shyti <andi.shyti@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, linux-input@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, David Heidelberg <david@ixit.cz>
Subject: Re: [PATCH 1/5] dt-bindings: input: touchscreen: samsung,s6sy761:
 Introduce reset and mode-switch GPIOs
Message-ID: <axNsBVyU9JV0I6I3@google.com>
References: <20261204-crosshatch_touchscreen-v1-0-9f76ff10eab1@runbox.com>
 <20261204-crosshatch_touchscreen-v1-1-9f76ff10eab1@runbox.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-crosshatch_touchscreen-v1-1-9f76ff10eab1@runbox.com>

Hi Marco,

On Fri, Dec 04, 2026 at 11:13:12PM +0100, Marco Mattiolo via B4 Relay wrote:
> From: Marco Mattiolo <marco.mattiolo@runbox.com>
> 
> Pixel 3 XL (google-crosshatch) features this touchscreen using reset and
> mode-switch GPIO pins.
> 
> Suggested-by: David Heidelberg <david@ixit.cz>
> Signed-off-by: Marco Mattiolo <marco.mattiolo@runbox.com>
> ---
>  .../devicetree/bindings/input/touchscreen/samsung,s6sy761.yaml | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/input/touchscreen/samsung,s6sy761.yaml b/Documentation/devicetree/bindings/input/touchscreen/samsung,s6sy761.yaml
> index 1ffd17af3c53..6f9af51d8461 100644
> --- a/Documentation/devicetree/bindings/input/touchscreen/samsung,s6sy761.yaml
> +++ b/Documentation/devicetree/bindings/input/touchscreen/samsung,s6sy761.yaml
> @@ -25,6 +25,16 @@ properties:
>    avdd-supply: true
>    vdd-supply: true
>  
> +  reset-gpios:
> +    description: Reset GPIO (active-low)
> +    maxItems: 1
> +
> +  mode-switch-gpios:
> +    description:
> +      Selects the I2C bus master on boards that share the touch bus between
> +      the AP and the SLPI sensor DSP. Asserted gives the bus to the AP.
> +    maxItems: 1

Does this really belong to the touch controller binding? This seems a
board quirk, completely independent from the touch controller.

Maybe pinctrl can be leveraged here somehow?

Thanks.

-- 
Dmitry
