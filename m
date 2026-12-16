Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421223;
	b=WXTNqLVqHv2yvMhjAENeEdZNlZ6kZfcjSrANuI9Ai3w/0Uy5HS7lzOhuYOC13tdF3syc
	 F0JZ1A/besRavBYIHCcKFYhbdno7nPITAjfA6uyZvH4AYjyI2JEJtLWmLEqw41uqPGUtU
	 78uE35pzTbR+j43uewOwOYO4GRiWFDICw6uAoifZfnuef2/zhUQXnQSdsePUeIHLs0llM
	 BIDzElwOOsm3iwy30v3YnxZin2ErZyd5yaW/cVYseAscrYNxdTkTntoxyTuwSTZDErd+p
	 li1yDVceErpk0Xa07qo9MTM/ak0GN/LQ6q0fdb5Xzp7oA714TRKK6MUcDIeNy13nsUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421223;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cPS/EGQ5zX3vKEIu2o7lYFxR7q7zgfxetd1EJu1w6rs=;
	b=Ps5esNbAoaOuhAZdEoARm+t6vVhBTzVBiTxLlv/B1j7JqqIK2JsyUVyQOIJU6Ywkhmsn
	 W39kmKcfPU+YqG8R+5JtmKUj0j9RZmsOokimGvO8zmYzJnvJyCrF/Yff0/0y0DIHL87OT
	 8Oh2eVL9c/Dpw9+44cfQktjteS21OqW3uyNUgL9F8ur8lQ8gtc9as/vFgSmYN19+TKpXF
	 l2fE9J8fRA4MXlP4QAMIRhQ7LKUIqv0vY0Mq0cOnh5zwX9adkbSo0js/cVWJoIelBkIOY
	 0TiHixiNtkweQPXDnDQ6ooFufyOlHJv8Epsiwj6HHQkxbE9jrF9kmJe8wwW+dJ+6+mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C065606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:40:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C065606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67db763cec7so1615395d50.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:40:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421222; x=1798026022;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cPS/EGQ5zX3vKEIu2o7lYFxR7q7zgfxetd1EJu1w6rs=;
        b=d6KkHapMmTEcsbLBsdSDrCU/MKnDAbVkrsF3ClOqIes1lmR+9ru+2XAcuHWFnQnhQA
         XxGmhDfQ3omJAfdA/y1CdaSgVE/vUWEzvBnLvLwvP5CpR7W8GxffGDKNzyMfvvDy/ox6
         Xo5eU4hNk9o4TcaYmCrcCzvmV/Klg9j4l/KxYGcu3eLWKA3yge9kkG+yiH5Z0n+vhe5s
         WpifyK81kf0QLtgtDj+QGkU+qCwRNuTnZMmyIsEBC4eynCJ+UUI+L7Qd9Okk5LYMXvyg
         Bbrf6cGksCLAlRlL8bMtu3KFj7f870IYpQ7BluLq4mnwcOFLrRiuvXosLptQR59ErM/+
         pUqQ==
X-Forwarded-Encrypted: i=1; AL+hErHF2yDytwJML+nkhKXuEu9H0JzPFcH39zPmziCgZOORkVihbcEIxU++nUQX9QQBIYulGIXrpt1gDUM/@vger.kernel.org
X-Gm-Message-State: AB4q+uGGKBIQewha+Rm2PNI+ykLsu8mcwvla34/22aOP8VC063ty6m/W
	jHg2HmR8SOCpTefbJSgg8+QncHTZ6WwtACMESZhwwNsmv+i5Moc6wsd1t5e0ztd2L3M=
X-Gm-Gg: AZFdTZfIitQEAO9SAqiFUV2x7D/boDdVBntvBht4oOhvIljmduG8Q7Aj2i0V31OY5+Y
	l8EHN8wVwGGdGSjrELrHg/X0WLmzcrVKW6TqxCHZ7DrtkTdVzql1+dXA6X6u0pr8xNGJATIcgmO
	RfDiB26kqmgQkQ9VNEvYtA4ztxGOb030ZSTe5CHvI7gJwiJPbSsavFBWtp+e46TaEE8bulR/ZoA
	xaAgjNYCng6D5OyYnu3fAHRacMvXaPJjFKzdPJJnqoly0qyUfv3ELcdqeJQVteD5rGvA3V1eYg6
	Y3HEy8uQsUqNz8Y8IEAz8qMGG3XaLzzNQjj21hc9hLt8w1zaFmJrS/xPSx9XjQOzBsptiJJ6ACE
	dVLxA6/++hhp26fV2C+7cfT1eFX2YTU0biKCiekIxouuj54It24XnjXBGi6Rbhoj98Auq43LJZ6
	NmGXhfoUALGLYwMgs3JgdTVOaxmoeQhq+PAxLybM3HNHlfcOF4zkqQ5QuyHbhdZaa6p0T3XCAzP
	Uzj0v7N9EejZi0yJ32C8E0wsuj7sKm4qP1Ch+pX4KVbLnUNPnRRWRJELRFnpcmti71XBN/R4PCv
	pNfPUBljcusk9T91XjceVjzyVgxKGFKvlsGSL7QMESb8Q/xLScScjzjJCJLCWJuoR7fwHbi6VRP
	1kExUndG+FHEc8MW1ZjMTw+abzOXdhsmFBwZGhMTUIY2xGJnrmFFh3PRiWX7dcGoQrRmnjgCZJM
	oP+dI=
X-Received: by 2002:a05:690e:1c21:b0:67c:2674:6992 with SMTP id 956f58d0204a3-680a3df0d31mr625090d50.2.1797421222113;
        Wed, 16 Dec 2026 03:40:22 -0800 (PST)
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com. [209.85.128.181])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68095361c96sm1795710d50.7.2026.12.16.03.40.20
        for <devicetree@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:40:21 -0800 (PST)
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b502b9b702so18290977b3.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:40:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFkWlRkRO3FSlnKXRWjTkaGVw5vyec099arynpm5w3wxWDjH8i4W9QI+SVFvUD9uESwIqXcIyAxUOGe@vger.kernel.org
X-Received: by 2002:a05:690c:e1da:20b0:8b5:9aba:d381 with SMTP id
 00721157ae682-8b7bafe448amr5680817b3.2.1797421220672; Wed, 16 Dec 2026
 03:40:20 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215103611.49320-1-tanure@linux.com> <20261215103611.49320-3-tanure@linux.com>
 <53e18a8c-251c-4db6-b5c9-9fad33fc1e97@amlogic.com>
In-Reply-To: <53e18a8c-251c-4db6-b5c9-9fad33fc1e97@amlogic.com>
Reply-To: tanure@linux.com
From: Lucas Tanure <tanure@linux.com>
Date: Wed, 16 Dec 2026 11:40:09 +0000
X-Gmail-Original-Message-ID: <CAJX_Q+2TCB418L6U2GUHdYF6B1Qce9dZrfKwnHE3pcogk_eCTQ@mail.gmail.com>
X-Gm-Features: Aa3M54o4J5OH_cMmHpPJVpcV1Obbdq7hAticDTfi0YTfOZvGSIkes9wFpCZTCB4
Message-ID: <CAJX_Q+2TCB418L6U2GUHdYF6B1Qce9dZrfKwnHE3pcogk_eCTQ@mail.gmail.com>
Subject: Re: [PATCH 2/3] arm64: dts: amlogic: t7: add the Mali GPU
To: Chuan Liu <chuan.liu@amlogic.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Boris Brezillon <boris.brezillon@collabora.com>, Steven Price <steven.price@arm.com>, 
	=?UTF-8?Q?Adri=C3=A1n_Larumbe?= <adrian.larumbe@collabora.com>, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 12:02=E2=80=AFPM Chuan Liu <chuan.liu@amlogic.com> =
wrote:
>
> Hi Lucas,
>
> On 12/15/2026 6:36 PM, Lucas Tanure wrote:
> > [ EXTERNAL EMAIL ]
> >
> > Add the Mali-G52 GPU, its OPP table and a GPU cooling map.
> >
> > The GPU is cache coherent: the vendor kernel sets its port to ACE-Lite
> > coherency. Without dma-coherent, it reads stale data and its jobs
> > fault.
> >
> > All OPPs keep the 860 mV set by the bootloader, as the vendor kernel
> > never changes this supply. 285 MHz is left out, because switching to
> > its fclk_div7 parent caused an SError.
> >
> > Signed-off-by: Lucas Tanure <tanure@linux.com>
> > ---
> >   arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 64 ++++++++++++++++++++=
+
> >   1 file changed, 64 insertions(+)
> >
> > diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/b=
oot/dts/amlogic/amlogic-t7.dtsi
> > index aacdd0db1ca2..c44828d76ab6 100644
> > --- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> > +++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> > @@ -241,6 +241,35 @@ scmi_clk: protocol@14 {
> >                  };
> >          };
> >
> > +       gpu_opp_table: opp-table-gpu {
> > +               compatible =3D "operating-points-v2";
> > +
> > +               opp-249999996 {
>
> Nit-pick: Could this be defined as 250000000 instead (similar to the
> opp-table defined by cpufreq)?
>
> The unusual frequencies are mainly due to some SoCs having a
> fractional-based fix_pll, which cannot generate an exact 2 GHz output.
> For example T7 here, the fixed PLL output is calculated as:
>
>    24 MHz * (166 + 87381 / 2^17) / 2 =3D 1999999969 Hz
>
> Therefore, the actual frequency corresponding to the expected 250 MHz is:
>
>    1999999969 / 8 =3D 249999996 Hz
>
> Some SoCs, such as C3 and A4, etc, have an integer-based fix_pll that
> can generate an exact 2 GHz output, and thus provide an exact 250 MHz rat=
e.
>
> Perhaps using rounded frequencies of 250, 400, 500, 666 and 800 MHz
> would be more appropriate and provide better compatibility between SoCs:
>    - For SoCs with a fractional-based fix_pll, requesting 250 MHz can be
> mapped to 249999996 Hz by CCF.
>    - For SoCs with an integer-based fix_pll, using 249999996 Hz in the
> OPP table could result in selecting a lower frequency instead.
>    - Using nominal frequencies also allows SoCs with the same GPU core
> and process technology to share the same OPP table, regardless of the
> fix_pll implementation.

Thanks for the explanation. I copied the exact rates from the G12 GPU
OPP table in meson-g12-common.dtsi. I will use 250000000, 400000000,
500000000, 666666666 and 800000000 in v2.

I checked it on the VIM4: each nominal OPP selects the same parent and
divider as before, and devfreq moves between all five.

Thanks,
Lucas

>
> > +                       opp-hz =3D /bits/ 64 <249999996>;
> > +                       opp-microvolt =3D <860000>;
> > +               };
> > +
> > +               opp-399999994 {
>
> Similarly, 400000000
>
> > +                       opp-hz =3D /bits/ 64 <399999994>;
> > +                       opp-microvolt =3D <860000>;
> > +               };
> > +
> > +               opp-499999992 {
>
> 500000000
>
> > +                       opp-hz =3D /bits/ 64 <499999992>;
> > +                       opp-microvolt =3D <860000>;
> > +               };
> > +
> > +               opp-666666656 {
>
> 666666666
>
> > +                       opp-hz =3D /bits/ 64 <666666656>;
> > +                       opp-microvolt =3D <860000>;
> > +               };
> > +
> > +               opp-799999987 {
>
> 800000000
>
> > +                       opp-hz =3D /bits/ 64 <799999987>;
> > +                       opp-microvolt =3D <860000>;
> > +               };
> > +       };
> > +
> >          soc {
> >                  compatible =3D "simple-bus";
> >                  #address-cells =3D <2>;
> > @@ -885,6 +914,33 @@ hevc_tsensor: temperature-sensor@9a000 {
> >                                  #thermal-sensor-cells =3D <0>;
> >                                  amlogic,secure-monitor =3D <&sm 5>;
> >                          };
> > +
> > +                       mali: gpu@400000 {
> > +                               compatible =3D "amlogic,t7-mali",
> > +                                            "amlogic,meson-g12a-mali",
> > +                                            "arm,mali-bifrost";
> > +                               reg =3D <0x0 0x400000 0x0 0x40000>;
> > +                               interrupts =3D <GIC_SPI 146 IRQ_TYPE_LE=
VEL_HIGH>,
> > +                                            <GIC_SPI 145 IRQ_TYPE_LEVE=
L_HIGH>,
> > +                                            <GIC_SPI 144 IRQ_TYPE_LEVE=
L_HIGH>;
> > +                               interrupt-names =3D "job", "mmu", "gpu"=
;
> > +                               clocks =3D <&clkc_periphs CLKID_MALI>,
> > +                                        <&clkc_periphs CLKID_SYS_MALI>=
;
> > +                               clock-names =3D "gpu", "bus";
> > +                               assigned-clocks =3D <&clkc_periphs CLKI=
D_MALI_0_SEL>,
> > +                                                 <&clkc_periphs CLKID_=
MALI_0>,
> > +                                                 <&clkc_periphs CLKID_=
MALI>;
> > +                               assigned-clock-parents =3D <&scmi_clk C=
LKID_FCLK_DIV2P5>,
> > +                                                        <0>,
> > +                                                        <&clkc_periphs=
 CLKID_MALI_0>;
> > +                               assigned-clock-rates =3D <0>, <80000000=
0>, <0>;
> > +                               resets =3D <&reset RESET_MALI_CAPB3>, <=
&reset RESET_MALI>;
> > +                               power-domains =3D <&pwrc PWRC_T7_MALI_T=
OP_ID>;
> > +                               operating-points-v2 =3D <&gpu_opp_table=
>;
> > +                               #cooling-cells =3D <2>;
> > +                               dma-coherent;
> > +                               status =3D "disabled";
> > +                       };
> >                  };
> >          };
> >
> > @@ -986,6 +1042,14 @@ gpu_critical: gpu-critical {
> >                                          type =3D "critical";
> >                                  };
> >                          };
> > +
> > +                       cooling-maps {
> > +                               map-gpu {
> > +                                       trip =3D <&gpu_passive>;
> > +                                       cooling-device =3D
> > +                                               <&mali THERMAL_NO_LIMIT=
 THERMAL_NO_LIMIT>;
> > +                               };
> > +                       };
> >                  };
> >
> >                  hevc_thermal: hevc-thermal {
> > --
> > 2.56.1
> >
> >
> > _______________________________________________
> > linux-amlogic mailing list
> > linux-amlogic@lists.infradead.org
> > http://lists.infradead.org/mailman/listinfo/linux-amlogic
>
> --
> Best regards,
> Chuan
>
