Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834245;
	b=UOcfCJiEakjLoE1QQ1nA8djVdEjBK+ZhTkGAKKbA2cu9bPRek/uRZXDqmIHpe9yZ4IJG
	 vhNhrrv6PQGuHWKIV1UwUO5BE4XAUupMviuDrtFQWYS9TRA8OgY0VxEANpb0lbBTHzH0N
	 OONeFAcSgqWYTCUPvPwJiYS2Dp6ZH18FI4zvu2YlM7j9EBkConDQDuNeJDzxzb5Oj37uJ
	 klewYsl+fRUGA5V3wMxIcV5Jkr00i62Ox9pwPUWThs7mxwVnu8WN4wk7pUu4cp4x1SB4/
	 8aAKNfbE2qBRNBhkI2e939zFJjZYQTvqy9KZDt7HY0bRC8kSbNisGrS6tzZFa1wU+Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=15FisAdfOte+U0W4smfN8hXCuktI5bnLGHLlg9KbEaQ=;
	b=OWIG1hCNA/yOvCXuajMDvYMH1pPRCREqteGjwRckonKrFbITdwiYFE0/VjaV15Ywurrs
	 DdGEJALb7Zp+tvFiGnwUDzqw1aIkcpjIGJaCHqQ/4fN+lcR3w3dvxBtuyq9umUEcQiLOW
	 0Bl6RzgFDYaoOUqgbPgNvXTFIV5LchbRDVBRbIQyye4fo7T3P3GOMP+W389mQAh1aDsMq
	 2A9iyU9QDbflpfNvZrUCZyscg1BxAfVJZ1H83mYgo1ETQIv65TbgeICGz9USVbj1nvSzo
	 IiMS2cxpnYYPKW7i1ZYdA26R/uPkxB+55v1NDZ9ITjypQ/CWBMbx+huPdmR2IwP/Q5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uBwZG21j;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F180606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 16:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F180606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uBwZG21j
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso9465025e9.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 08:37:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796834243; x=1797439043; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=15FisAdfOte+U0W4smfN8hXCuktI5bnLGHLlg9KbEaQ=;
        b=uBwZG21jiFaGsT6F9Wz3wTSzYp/Mn2g6s9aSOxwihhylRxK93MxOti0VUlqtWwsiIt
         CwQhKAxmIVqVdXENp+0sbmlFQeppMLAtLav4rQ/payJRkSDCJ6Lsux1ERO0i7apsYHLV
         sUCJK4iT8yi8BHeub6uIMhviGrM8u5t6LwtE7qL32ghpcc3M/r42h5+B56VFdwo9F+xP
         xpSfVwq5Azs+78zoPrOlvq/a7lA6SCKMz5N7xVF+QRbK1iHRcKOpsa5rK2iy7/on5vLJ
         h8WGoUZnlBBDilSbqrOv96jOFlx+iAxipj5Fpx0TMGQY0JuM1PJuEUZ13ZHlNByHAPLC
         JGQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834243; x=1797439043;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=15FisAdfOte+U0W4smfN8hXCuktI5bnLGHLlg9KbEaQ=;
        b=elq8xAAcpeuSow90/r1oPaeR7ABNmWwtN02ZGiN98XTrYNMZjf1KNHKgRvU+bfcle/
         +Jr5nI7f0Nzb0zqwQQOToTlGwZgtnUhg70uMGvB/N2ftcKQk1FoqWBxozUMQrQiHUXoB
         WsKNGpkN4Mog+5ez2VBS6k1kBAMe+2BqmwqSR0SMAwltsbqdpQ6qfPRklgFVzLn8aCGF
         L+BZ37uUsHcPvOZMFoKUqrwEhWwrkvURizNo9NFDJRxTvjHz3KFMJoQRL7AxyuI6XLbj
         inco3R9OTdLeGTrIm6SAu2y8M9axQ8e1+4nInKQEDP4HhHUcuHqQ/+nv490SlCtLYLZv
         lq9w==
X-Forwarded-Encrypted: i=1; AL+hErF6WNqtpkjLbf9WB5L5a1EGy4XRDTvXFwATJotQu4EkGtEd+ewKGib9gZA+NooafTbya2Hzq1AOFPdx@vger.kernel.org
X-Gm-Message-State: APuU4Z9rwWqj5VgNoztSaCW2d9MW5jJubdyvWZAkFkIv2QLZY7V9w6tE
	Lk/HvHYGJpXooD+7oazwzSHWeLFdyil5n6QeLYBJMxPlQPKcl9JwP62j
X-Gm-Gg: AZFdTZcm++aHVe8mVzZiXgaOuS0GC/4+3tXk2fZD7jAlw01uJwJqs3iO+ZYHC5VL8lU
	xChdspYj9Mm6ScFrncRtohNtLw0GepUwwkWFknOcI6MOgMMPqrunrh2qPh0kIpa1QUb0zILcuSy
	9TknnYHK3YAqjEVX76XnCR88QDT8JYlK6QztIxcV+Ls4erslLbD4tAaBzDMX6Y67K+Tn9EVtSYG
	/GQJI2iAbhzx5T5urxAKezKJFv4wGge82FVt/539D8dEf2JvVpQMAhpCp1yQiqWIG4d1nCkHmJS
	zS0wu8FsnvnPcc6Qk1oL8rC8wXFTIpIJ+vT0kGd/WJiIPn2kiHRwodJhaVZfjrjd18A0Ts49Yy8
	M8bJgSy/O6+1rdWkqemt+zLbM23lrQBXht7fIn/Oy3MnyMU809tjeNM0Xfh2Ygf6xSiDV7ufsqA
	hVgWITu7IVr/JIb48C/rqYsRpPTKTtAEEBmhH30romPI+NFkgnb1w3HmMGD2E1Xx9oPN48LGCiw
	KlPxNIxMxIusTTuC0YzkggQkFu+e6CUbpWUAF5XHo+T7lmd2rX6qDDsEx+NAyLdYwp/TF9BBTLG
	qx4YzVoCh/xPvpze8MW+2F43pybzCr8GZGCobmBnqVtIr6DED49vsERvza7lRUsDitgH0SqH0FM
	9evTAAtR5giPtXDsWiEWBnndbK+LDh8Fa/gg+yB7cb0AfXliS91E2gdwxKHkCKfo4i+tJ+6n/Fa
	ZKnh9WiaAnFCF6cFSOEHiAILRXR1bpc9i6MQBFzOULH+yHErkCpHcg1S9fTtapZtArlxGMEgMVF
	GS6pbEyIGB+Wt03MefqfNdbCcmr5KX//Md9mHv50dZk6mOBmE7/S3x/
X-Received: by 2002:a05:600c:6296:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bc0ed24eeamr56860915e9.18.1796834243428;
        Wed, 09 Dec 2026 08:37:23 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm7477515f8f.17.2026.12.09.08.37.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:37:23 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Chen-Yu Tsai <wens@kernel.org>
Cc: Andre Przywara <andre.przywara@arm.com>, linux-sunxi@lists.linux.dev,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Cristian Filipescu <filipescu.cristian@gmail.com>,
 =?UTF-8?B?T25kxZllag==?= Jirman <megi@xff.cz>,
 =?UTF-8?B?Q2zDqW1lbnQgUMOpcm9u?= <peron.clem@gmail.com>,
 Jagan Teki <jagan@edgeble.ai>
Subject:
 Re: [PATCH 4/9] arm64: dts: allwinner: h6: orangepi: Move HDMI hvcc-supply to
 common dtsi
Date: Wed, 09 Dec 2026 17:37:21 +0100
Message-ID: <Na9TaYv4RByvojmnBrPOZg@gmail.com>
In-Reply-To: <20261204171319.745792-5-wens@kernel.org>
References:
 <20261204171319.745792-1-wens@kernel.org>
 <20261204171319.745792-5-wens@kernel.org>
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

Dne petek, 4. december 2026 ob 18:12:54 Srednjeevropski standardni =C4=8Das=
 je Chen-Yu Tsai napisal(a):
> All four Orange Pi H6 boards (One Plus, Lite 2, 3, and 3 LTS) power
> VCC18-HDMI from AXP805 BLDO2.
>=20
> Move hvcc-supply into sun50i-h6-orangepi.dtsi and drop the now
> redundant override from sun50i-h6-orangepi-3-lts.dts.
>=20
> Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
> 3 LTS DTB is identical, and One Plus, Lite 2, and Orange Pi 3 only add
> hvcc-supply referencing bldo2 on the hdmi node.
>=20
> This patch and commit message were drafted by Antigravity (AI coding
> assistant) based on the board schematics and user direction.
>=20
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>


Confirmed on all four schematics.

Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts | 4 ----
>  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi      | 1 +
>  2 files changed, 1 insertion(+), 4 deletions(-)
>=20
> diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts b=
/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> index 4c500ccc34ba..7e3c8e88d5f4 100644
> --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> @@ -82,10 +82,6 @@ &emac {
>  	status =3D "okay";
>  };
> =20
> -&hdmi {
> -	hvcc-supply =3D <&reg_bldo2>;
> -};
> -
>  &mdio {
>  	reset-gpios =3D <&pio 3 14 GPIO_ACTIVE_LOW>; /* PD14 */
>  	reset-delay-us =3D <15000>;
> diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi b/arch=
/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> index 0fe3e417f134..f1ce38fb3e04 100644
> --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> @@ -88,6 +88,7 @@ &gpu {
>  };
> =20
>  &hdmi {
> +	hvcc-supply =3D <&reg_bldo2>;
>  	status =3D "okay";
>  };
> =20
>=20




