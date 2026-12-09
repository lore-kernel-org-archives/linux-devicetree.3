Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833842;
	b=A8ITvTG33qd3Hz8mp0ONwRJySBxJ16sCeWkOElfFSApQxKxFYQVkp7TFkzeIlNwch0D+
	 UTaChD/D2CYhjB561xAlIbpHHJU+wjIiUgqSIs73shIWrztLdxV7MUsnY5XYWA+qnOfDk
	 5ku4FJV+znmy9X8f8oVcaMAGUrzzuZWtCnN8c5ldncxBrRMaUSKMafjklukOewMxJBsUX
	 Nbuo4iMOOkonF+sY8GAjdgg9T+OSdbd1VssXMZ3w4Vc1zHnsyha4GaKoGb1Rl2TXe1fx5
	 EpgEBIaHaGtpS5QAvVc1VmqQNCLL0AbJ0j/1aHcWKSHSj9fGW5LwKLzwbm1V/Ckl20A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=l1fCzgeakUxWPnEghfjJyAKAl9VrVSDgwik//VjoIjo=;
	b=MrpqJZjIPZGjNDSsk8581gONS8L9LkX0VFbz6wVwcyDK9vIdK1LVSKik6zHD3Jlys/0c
	 k9YELI74SWMQzSQDPdwg5QnB94dh72hd75I1TXiVHD+E4PIrW/jhAax7JR/QKZZKD2Nio
	 Y+IfyI4O9hx0519Y1XXAJgI7fyu1VZco6SLj2tJtCQH7DyunYAa5wrN8fwR/d7I5h5yno
	 mvsnzL7utUS4n0CwTiBdZ/NTGAE1hoSJnEV4luh4w86eJljsGAGvq+9ic38TV825pGVAl
	 92PVH47x2pYoiYnNLEcRKAN3+MjjZxuoLUFaSogKztBSEfrB60afaV0/5A2ywHpcUzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IjwJ1fuK;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D41606A688
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 16:30:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50D41606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IjwJ1fuK
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a32576da88so657676f8f.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 08:30:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796833839; x=1797438639; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l1fCzgeakUxWPnEghfjJyAKAl9VrVSDgwik//VjoIjo=;
        b=IjwJ1fuKQjiT+T8qPzkQ8LFeFef4cdg9tkIgvaueyvZQamYTRt6IXTvRNQ0xDvXctI
         O5rJFvJWNaG42xsDbS0+gptfD1Iq4FLP4JkatC1tPL72snn5ocF3KEH6lErcR4gfMveE
         bWpN+4aLSJrQb9phtMYB3kfG2kMVSpp7km/xJqPCS2iDduz0mry62Kk/ezq5jan3wYoq
         mj25A5p3UBRgKo+RLITli43ZsVPWRzsuR94sLJWV/ahlXO/UP5y6seI0X08s1c36iB+f
         H0ykDLkDsX4zO3bH+2F8zCZ9IyCWHEjBuo/Roh25eWOM/q7wl3AWTjNYRM2be5kXVCJn
         sJHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833839; x=1797438639;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l1fCzgeakUxWPnEghfjJyAKAl9VrVSDgwik//VjoIjo=;
        b=TCR7VtcrOiOLI8QD/2/9Q7jpVNvAZM4TFVo+srU0q3N/ToT6GBDOaRE8pQwi1yr2Nh
         o4sXSKw/qHo3yjV7lgE/nYc5rN/QA4asch1lZnu2CzNVzpza1KPBZeScratQrR6rDpaA
         TFjvwGjE/endoWLKGBRVIrA5+fSR/BlzzxDIUYp3pGGP8acFkQvfqRTz1jofDQcdc5Rn
         WrDxPIjMRb9IvyknCM7HzmStDGi90wLm9fTf1xah+WYqBNTe+QqDKRgWUlaTsEStWtfS
         X495Bq1/otsDU8djmy9Zm4gtPOSXe+rCwt+HyDYTM8UUBfOLYHW/yGqtmHWB3YSAuht6
         YoMQ==
X-Forwarded-Encrypted: i=1; AL+hErExyjNmDD+NA3guAMkeHCCDj1tHMJSjF0ZBbkTEtjb+4oJsL+Y5EY7khwEY9vSS9+XKReiEH/TwH3l7@vger.kernel.org
X-Gm-Message-State: AB4q+uFSlvtav6RinyHpAlV2Yd18702zCSiq4/OXAJcytJNQxK4NkOYr
	hHaCdQqjnRwMLeB+Eexkzf1SktNNjcTMxZa9TGM60qlXVD9Q87P2Gi8e
X-Gm-Gg: AZFdTZciPPy2WP6mHCfAvSVUWNPiA65eIbVH6cnb+lY1A58oTghEBEkOphVWIs7Qb1a
	e+4sj0aJS5qqcmi0HcWbtPIlFCk7AUNSkyLi9pf+X8z2CLkEDz0XbmJB+pvjBKE4bRKtwskbUqF
	sdAhdupr00ANwaF/JVpHvr4N+CArIAtrb7W/o1Mtv1LjQv4WV92qdXnyE8E7WBYncSvw3tpwxPw
	o1o0ukvykU+4tzWMTXFcLEiBJ/IKz9piPw822OOCyScgdLII11LvT08KwctE/ZyG7OYnQYUkngo
	g7yDc+vUZ5CvM/uSpPyFzlvwip81eqpmEoxtRwDZ1LcKiBY3TynjWwrlIO00EpNg7wJXUl9ZLeU
	skJZroMWZ2/u6HhNX68zwO/hmQWOBDctm2d1wGfvlkU/CcdEN+HatpXHfAZ5AS6vpzO8TiaWhfq
	FZamlbbte5VeVDz/MPkDSO6dfTz3DAZ1yLoipJrHO0PPCrjopKClC2rymEYbPW5uIErbg4pEmFK
	0Q7ELGu9SjtHypEJXsKfwACMMmcPvy/vmfqsQzf+bLlPUXDex2yPedJjeDDvEgbKBRkWQetYYNI
	TpPQMzgk5scTRtZsGEPdlsqRHFSNIdlmu+EZoU0P2hEpuHB3YqPh4Ee6TQim0SaY5bZQwIywaII
	A1J90HsdoZRcsQgA1ktydNWCoNGTcFTiaCi3lPuUuGGakMxK/vJt4PEADcxgQkB1iosxWnPIbWT
	/Gu9vgMekaOCylx3D6t1v2TeEiCqXha4p0vmoFKVR8mC31AiUaOAtRi97egtfxlqofdC8AcGae2
	9mBxifmXJ8F+hUsNfKVKJedKKKNwgywp8kNom+Yiv2VuHq4a5yktQXj
X-Received: by 2002:a05:6000:4411:b0:4d3:8d53:3309 with SMTP id ffacd0b85a97d-4e0483c315bmr4323498f8f.31.1796833839247;
        Wed, 09 Dec 2026 08:30:39 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5dc3sm6422699f8f.14.2026.12.09.08.30.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:30:38 -0800 (PST)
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
 Re: [PATCH 3/9] arm64: dts: allwinner: h6: orangepi: Fix VCC-PG supply in
 common dtsi
Date: Wed, 09 Dec 2026 17:30:37 +0100
Message-ID: <2ZP4UpZsRt-e3Z_Y_3EjxA@gmail.com>
In-Reply-To: <20261204171319.745792-4-wens@kernel.org>
References:
 <20261204171319.745792-1-wens@kernel.org>
 <20261204171319.745792-4-wens@kernel.org>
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

Dne petek, 4. december 2026 ob 18:12:53 Srednjeevropski standardni =C4=8Das=
 je Chen-Yu Tsai napisal(a):
> According to the schematics, the Orange Pi One Plus, Lite 2, and 3 LTS
> all power VCC-PG (alongside VCC-PM) from AXP805 BLDO3 (1.8 V) rather
> than ALDO1 (3.3 V), while the Orange Pi 3 overrides it to its own 1.8 V
> vcc-wifi-io regulator.
>=20
> Point pio vcc-pg-supply in sun50i-h6-orangepi.dtsi to BLDO3 so Lite 2
> and One Plus configure Port G for the correct 1.8 V bias, and drop the
> now redundant override from sun50i-h6-orangepi-3-lts.dts.
>=20
> Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
> Orange Pi 3 and 3 LTS DTBs are identical, and One Plus and Lite 2 only
> change pio vcc-pg-supply from aldo1 to bldo3.
>=20
> This patch and commit message were drafted by Antigravity (AI coding
> assistant) based on the board schematics and user direction.

AI attribution should be only in cover letter.

>=20
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Patch is correct otherwise:
Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts | 4 ----
>  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi      | 2 +-
>  2 files changed, 1 insertion(+), 5 deletions(-)
>=20
> diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts b=
/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> index 06d872a78ee5..4c500ccc34ba 100644
> --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> @@ -125,10 +125,6 @@ &mmc2 {
>  	status =3D "okay";
>  };
> =20
> -&pio {
> -	vcc-pg-supply =3D <&reg_bldo3>;
> -};
> -
>  &r_pio {
>  	led_green_pin: led-green-pin {
>  		pins =3D "PL7";
> diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi b/arch=
/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> index a6e9731b4e2b..0fe3e417f134 100644
> --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> @@ -116,7 +116,7 @@ &ohci3 {
>  &pio {
>  	vcc-pc-supply =3D <&reg_bldo2>;
>  	vcc-pd-supply =3D <&reg_cldo1>;
> -	vcc-pg-supply =3D <&reg_aldo1>;
> +	vcc-pg-supply =3D <&reg_bldo3>;
>  };
> =20
>  &r_i2c {
>=20




