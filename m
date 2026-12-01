Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102551;
	b=lFPE/Oj76MXyEzHietZuhlBVwH22BWWU465FgwJ9yW+HX0RbaFb/IlVEe0iI0iPd4uG0
	 5JbazXJ0IBtFwsNTc3jbgeYKSWf1x6TwWfB90zNniYwYtGqNT0K8v2Vtsc0dE+TlSOGQR
	 ajzewPmhBgJ4nLDfvKdeQuNwIVVrkOW7XOryOJ39rYH+3lTvUcpqxLf0ncFePTEAV/pgT
	 +ZXBGOApf4DuKLwzCS51yIUlvv/oQcvQ1s+lNUD1g/gmRqFibukduBvop8D5wtc1ORyzi
	 dr8elfikPjTZxg+uAzb+YGYJYe5maqHR+1sZTg2XiOo3i53M95ice4v5pNip2tw+AgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=fG+jKIzQo0tto6fNH66QTENhDJui44rhOhZyzwhKH1Q=;
	b=tbUASp+0Rbx83iZdrdaotCtS8jDk+AOjXtd+TW9ayVqTpieBQUSaB1XidEsQPNVYRTAp
	 pflvov+PWXm2zklL5cwLB95hBKyFPbRrc93VVGgpXM6XHPBZfEk2xye2dnZ5fEH1dFAdX
	 8ZzDyP5Qg2mvinLcKDbwjJv2YfpbYiA/A4ramXxSEN3r0uQTsF3IL9d1xAqJG6LDhXEEc
	 ECBSzZ2ao20ijd+QTY4M1H7bG9v0HAv4De5Tzq53YtJxmCfN135xBJA9vg3ohxe7m0wRI
	 Jav2mmRez4zdH97yr84qXNpGpbayTsk3N/ZEBUqTd/doFGnuXPE4KTB4D1CB66GmVkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QMyGGLXV;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44B4B606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 05:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44B4B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QMyGGLXV
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so6694159f8f.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:22:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796102549; x=1796707349; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fG+jKIzQo0tto6fNH66QTENhDJui44rhOhZyzwhKH1Q=;
        b=QMyGGLXVG+ZYWSvWOOiegjmTNnVmVfDK3CGadtsiyuag1VYldvcc+b6ge/9oMoo7Tk
         pbYsSWIWkcAbcSFauDckjwpkFPBLMGpvWbMk8Xf+RbQrIQIPVcnWxtW2SQTralN+9+J2
         ddf0TM36RiuN4B/UfHF/51voSCkmK57BaVTnKNq4qUttlfWh2TrIMB5EF9i2gWrzbCWd
         ZBiglXR78qvlLje4lktfULe4Aq24NNTuRM2J4F6mB7A8O/zx3jUcFFXpAVNJ4pJry7XR
         3ozbNAVoph1ao///h5jcr6ovEpYpo+y6XPzj6y0uvvBDWqIh+fFixzGfd1ZDNsoCwD5U
         lKBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796102549; x=1796707349;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fG+jKIzQo0tto6fNH66QTENhDJui44rhOhZyzwhKH1Q=;
        b=suaDeVVUQzBkZze6bUeArdFpMHV6VgIIP/W1fWNRvtcN8bbZVSuEF8NjRNj0+GcE6e
         Tw1jveJv9fru/WsZqxPsuFLOLDLumfUmSmkLiDk+d5s25aCrytrA1At7cg7KNRcjtWJ+
         liFKTh3+WiqxMMxLbHZfAo5GRwkCWQplfu3lyVETWjBWn4Am33i+V6htgNWzyoU0qMWq
         LpKcnUPICnqOLFMENBIQctxawI6p57ouoHS3DXWK4VAa7C8s5xsgNYy6KVZZcfbhAPCe
         kpOmnOiAQQe/5tohMzuFBmj7Pl+UgJYtNyTSSjskUi6ojrJcIc8Uc/U2F+2FZvgy8y2X
         viog==
X-Forwarded-Encrypted: i=1; AL+hErFmLz0Y1pYxm7NXFTiBojs6nJU4bkaGIsTACjyoQz1t5B7uRhImDuyKuTAMM0WnyWXF1vJfqk/ORUgU@vger.kernel.org
X-Gm-Message-State: APuU4Z9qrymDsBFa0hKl5jzYnaGSOOa6xiUPL5IYGQ4BrVYTNCw2k6cC
	XKlw0g6zCbLbLEnimP/TuJXZVNsyAPvsf8yp4u65/xR73y3hHgezldGM
X-Gm-Gg: AZFdTZdBHTFc7EFJj+MCL8eP0A0m+cma5yJ2vVHIabDFSWojmUtyApGn3KVwdX9Gc28
	VDNubOjydMTl6+NwWwCi2g/LgH3kacjpbHDm0YApl64Fwm0fHJWq7dH7rhIhgDrlGcBRnjecfQe
	YzqIXb6V69wDCANzruq55H8md39YdaHWPCO1b+liUWpwJy4+4PzyUX2awu4kOTZM3ZN9yR0Wj8I
	MLG9ODCGnikfwmtxTakVapXUheEvV9nnBgHlhX97KeHz6pjzpKsUU45DfZEBj9qNLRtEWIZoHWY
	0LLZL2ctSy6h+jt+81Dr9LzQ0ex11nR7YqhV08s1yieLNYtkUfEtnLaynwkPWSnZBZrzLt4Aj9l
	s6g5RxGPJIsIH28jPgCt2HcvPyQRk387FHNCEtchOLWv77oPxdsXqUwJB0iBcyY5MuRN/91c7ji
	1MnTVmNOxY7VgX5E8w/D7mBM5d8/HqvRnUUXWBEiN9KkqSVpq/HyLgb5+e1W+IV8JsER3nDQGpc
	2cBLWaZ5iZDpUBcLynPjfSa4RH/lCOjA0X0jHkjr5gsmYCow6oNUMe3O4tqoi+o+idRpR9tFkGH
	MErUUwr+2QVTY4PkNxTNXFgaJoMk3HsihdXgZexjIQqQYXNRjzorj0p1MLDhMhTvee7Scf/PlUg
	NI85gWfMsBA63MfCi4n1VgbjjXj2bbyQRiWxiFWh/vnqLtW9P7EiCW4Uzba+39BFVAcrYJwhsYj
	LiZ5gBQtBQCIR71VO58VtS3SW66sN3oG+03pGVZih5Dw3FRfr4zakl/bqFPzwfHHAZqAP3SGDCF
	ea1EYzG7aMtInGyOsJYuhbZKvCtQt7qpgLhZE3yDTPzNh8fzboEuIIAHSqZ728rHGVSNylujyE=
X-Received: by 2002:a05:600c:4e0b:b0:4bb:6f45:2a79 with SMTP id 5b1f17b1804b1-4bb88817920mr781727835e9.22.1796102549545;
        Mon, 30 Nov 2026 21:22:29 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-7-250.dynamic.telemach.net. [77.38.7.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm1800562175e9.4.2026.11.30.21.22.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:22:29 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: wens@kernel.org, samuel@sholland.org, Tim Douglas <me@timdoug.com>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, Tim Douglas <me@timdoug.com>
Subject: Re: [PATCH] ARM: dts: sun8i: a33: Add the Cortex-A7 PMU
Date: Tue, 01 Dec 2026 06:22:28 +0100
Message-ID: <cACh7CoRTFCbwq1N3-gbSg@gmail.com>
In-Reply-To: <20261201025741.74939-1-me@timdoug.com>
References: <20261201025741.74939-1-me@timdoug.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne torek, 1. december 2026 ob 03:57:41 Srednjeevropski standardni =C4=8Das=
 je Tim Douglas napisal(a):
> Add the Cortex-A7 PMU with one interrupt per core, GIC SPI 120-123.
> These match the arm-pmu IRQ resource (152-155) in the vendor 3.4 kernel
> and the PMU node in sun8i-h3.dtsi.

This also matches the A33 user manual, which lists PMU0-3 interrupts
at 152-155.

>=20
> Tested on a Miyoo A30 (R16) with perf stat.
>=20
> Signed-off-by: Tim Douglas <me@timdoug.com>

Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  arch/arm/boot/dts/allwinner/sun8i-a33.dtsi | 9 +++++++++
>  1 file changed, 9 insertions(+)
>=20
> diff --git a/arch/arm/boot/dts/allwinner/sun8i-a33.dtsi b/arch/arm/boot/d=
ts/allwinner/sun8i-a33.dtsi
> index 36b2d78cd..7348fb110 100644
> --- a/arch/arm/boot/dts/allwinner/sun8i-a33.dtsi
> +++ b/arch/arm/boot/dts/allwinner/sun8i-a33.dtsi
> @@ -180,6 +180,15 @@ opp-384000000 {
>  		};
>  	};
> =20
> +	pmu {
> +		compatible =3D "arm,cortex-a7-pmu";
> +		interrupts =3D <GIC_SPI 120 IRQ_TYPE_LEVEL_HIGH>,
> +			     <GIC_SPI 121 IRQ_TYPE_LEVEL_HIGH>,
> +			     <GIC_SPI 122 IRQ_TYPE_LEVEL_HIGH>,
> +			     <GIC_SPI 123 IRQ_TYPE_LEVEL_HIGH>;
> +		interrupt-affinity =3D <&cpu0>, <&cpu1>, <&cpu2>, <&cpu3>;
> +	};
> +
>  	sound: sound {
>  		compatible =3D "simple-audio-card";
>  		simple-audio-card,name =3D "sun8i-a33-audio";
>=20
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
>=20




