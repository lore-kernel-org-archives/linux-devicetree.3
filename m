Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921947;
	b=ezZwPUEAP8R1kP+XtRqQbLP2K63gLO4POULFnCfm+1ISUPMjxnffIaHNffHg/JGs/93o
	 Rvtyzq1O+1vGT+qEZc8evx13mxdome/Ltox9sciMPfJf/CeSdvXnZ4m8ZDKrycZi1yNzS
	 U/zihD+1JHFelfE/oTZIJr6GlGyjVPeQJuHjHpyVXeSAK3GSGiio6gNkX5Yerh3PYaBJv
	 fsT9paAmB72Et6QsWuOisGJGkAnMLHCkGmnikJ3wR1eLsgE9uA/JNxXAbH10V+V8/dB+m
	 DZiq4IqE89BfQHr/gSmq7KdaJC0bXX/mVJyw8zXTNa6WSKqXwU/cgdxzmUzHy4mtGmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=Ih6EZxIlf8l1vVyOXbEXk+2hHyRo8ieBp/wP7O4cUgk=;
	b=udLWylRvfeQxCPwx0NOi8tMQiJdwe0ebbBPCkjOAmqR24OZEucGUeYXulw3nw5sKSRus
	 dRgP8XK7Y84rgieKZwLSj2V3jJFQ/BEH0aAYGMoUU6QwbvQ1DlNu5+O7jBgaT3MvFpM12
	 3EdaA56snBEMCw/9005AnSVyCQLtnGNqZUic5NoTeCTAJmzb25G05R79OwPAl7Yty/w8i
	 2GInxLeW2qnaAoskcNIterGwXnkmpyQm6QsxvYV178Ip2MtrXp0reLqLqHOLUbNm1lfYT
	 hWlYmbygjXZNInbE4t3l4OrWkwQE9rdBFx0S/hSR73qbEWtz55w+m3S8K2JPmdlwnvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOPfnwsc;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD7C4606A33F
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 16:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD7C4606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOPfnwsc
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-491971ac844so633539f8f.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:59:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921945; x=1797526745; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ih6EZxIlf8l1vVyOXbEXk+2hHyRo8ieBp/wP7O4cUgk=;
        b=pOPfnwscb5NnSzNrqwiuQ7otu6Xx6XgrpAJO5xZYz3MGk9BLc9tqW5n71imPN2nC47
         Aqj0vuB3mzXPRxCT10mehYsaqaGDRieMikb9i+TWb7AtRx4nmNOGvOsvw50+4U7bm18a
         azp8cZ7ygZWXqChrRMcUbmWS5Ofc9PLwnesEqDfTaZQwR3pe+js/dsQRNlfg4uukX94j
         ariauX24VeDZpsLFjCwl3XpRRE750eABgCauBEnFKT0HkXpZQZKnZ8R3pYoB5E0maSjb
         btWBc+U/+mWCH0niGRSiVDw6SdXtG545DISYeX+bNYJc6Aw+BAXa2+az/oLf2zMVvifD
         hfxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921945; x=1797526745;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ih6EZxIlf8l1vVyOXbEXk+2hHyRo8ieBp/wP7O4cUgk=;
        b=b7LsF++BKZTy8EfAmIUbSsUmBYkam1i2qzeoBN/UX2ja425Vot4s1wJmi7ZZTjCEsD
         EtzSdmiBbe/TfTco0jFeKu/JUSxZQHJr5nQQ9uNQviKY0ep/0f6ZqxS+u6sRBMGZqG0i
         73SYPWZdgdjgD7m0EBo2KvrXgXjTpylObYIHj6C8NFj+zpLIabCrvSisse0kPMtRxO0I
         lbEwhU1ub8rmpzb+amqvapDTSySwEqhH5/KbnO4hRhyt90gAWM9lRwEe3LieA0QFZSeJ
         AkH6QSpQK6M0h5hkaGrZgp9eUj/lyGmfdpYp3WP8ZqMD9bNYuAulYcAQ2eJ3ygfxG/Vg
         yv0Q==
X-Gm-Message-State: AB4q+uFo6p1M5Fm2SN6atJC81Gh/cfrMsIx2iZ/yUdBSK4VcWBzTRvDE
	tiYOJNUfMjja4MD24nJRkcB1RyarMz45nGd4TlsPCA9huUPKRkwlySfE
X-Gm-Gg: AZFdTZdGld1Qp2zwSov4uHwgQ3PqrLUYCk3pLKrMrDrK8MG5OIau4FfLEWnVnsYA/Pq
	EOdNr54QMOasE9Hq4FLsQcpoFGYXc+/1QalzDHjjBplKPEtoEzqJM068tjmOFYpBR03I2TaZtzT
	04veRbAcNs0OdC9q2DGsDHc2eNpoBLefD+MfDsG3/Oc57O9ShyMhSB9z1gRay2XdojNKzB7y7dO
	3nlR7vuGWvi3RQ8YLE3jfHB6Fgxiz5chvLyWDHfotIOG7yCJvCi8rRxOwDmmg8tO5fuQB9sR2F2
	mzxpdbehL0dza0vVzYaDScmVjo/rdi7iHU4MTWFB4HAEf2W1kIHS1W98/tKUYaymURXUmkVn8Mq
	azPu+iUZ3hnX/IGwYX0xksHQ3eRSlsUgckPUqEXPTVnWJem5QXgcQqw6Uy3WSH51zY0+QzyMpMf
	xNIsn+9qT0zFl0NpTe9r3QU4l5Hpzw+M/EMApPgApw6Ek3R01Wr3h0raj+xj8OkU6v2dmHsYN+k
	OErPGYA2Hgg2m10v9tjG0qT+0Jplithsq4hubSKI5JAfjFpZodD6xhS0UEBk0Bl975ZOSThE7ly
	oZtDpDMxh6FtIjv4JDHqJ6/ag3gSs58sWqkZTO+e3b3kJD8IxHvfs033qqKYX8+B5h6vMpzhNKy
	uV1BK4u2g93ZG4oAxYTHSK2lTNaiU
X-Received: by 2002:a05:6000:993:b0:4df:5d59:5dc with SMTP id ffacd0b85a97d-4e04737d7f0mr11191037f8f.15.1796921944987;
        Thu, 10 Dec 2026 08:59:04 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e2b21aeeabsm2548938f8f.33.2026.12.10.08.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:59:04 -0800 (PST)
Date: Thu, 10 Dec 2026 17:59:03 +0100
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, 
	conor+dt@kernel.org, Frank.Li@kernel.org
Subject: Re: [PATCH v4 3/4] arm64: dts: imx8m{m,p}-verdin: Add shared OV5640
 overlays
Message-ID: <crk5xrzrhez4hsbq7rig342drke5cwlf7iqewpk5tf5oak3li7@3m7hbsooglh5>
References: <20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com>
 <20261210-verdin-imx8mp-hmp-camera-ready-v4-3-cdd99c8793e2@toradex.com>
 <sashiko-outbox-261573@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-261573@kernel.org>

On Thu, Dec 10, 2026 at 04:15:58PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] arm64: dts: imx8m-verdin: fw_devlink blocks probe on
>   camera-connector-0
> - [Low] arm64: dts: imx8m-verdin: non-generic fixed-clock node name
>   ov5640-xclk
> --
> 
> commit 7a611fbbd12af6b9678230a75b02b8213e8ac5f6
> Author: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
> 
> arm64: dts: imx8m{m,p}-verdin: Add shared OV5640 overlays
> 
> This commit adds shared Verdin iMX8M Mini and iMX8M Plus devicetree
> overlays for the 27 MHz and 24 MHz Toradex OV5640 CSI camera modules,
> using the CSI_1 connector nexus and media labels, and wires them into
> the freescale Makefile.
> 
> Link: https://developer.toradex.com/hardware/accessories/cameras/csi-camera-module-5mp-ov5640-arducam
> Link: https://developer.toradex.com/hardware/legacy-products/other/csi-camera-module-5mp-ov5640/
> 
> [ ... ]
> 
> > diff --git a/arch/arm64/boot/dts/freescale/imx8m-verdin-ov5640.dtsi b/arch/arm64/boot/dts/freescale/imx8m-verdin-ov5640.dtsi
> > new file mode 100644
> > index 0000000000000..1234245f96aa4
> > --- /dev/null
> > +++ b/arch/arm64/boot/dts/freescale/imx8m-verdin-ov5640.dtsi
> > @@ -0,0 +1,71 @@
> 
> [ ... ]
> 
> > +&{/} {
> > +	clk_ov5640_osc: ov5640-xclk {
> > +		compatible = "fixed-clock";
> > +		#clock-cells = <0>;
> > +	};
> 
> [Severity: Low]
> Should this fixed-clock node use a generic name such as clock-camera
> instead of ov5640-xclk?
> 
> Documentation/devicetree/bindings/clock/fixed-clock.yaml expects
> fixed-clock node names to match ^clock-([0-9]+|[a-z0-9-]+)$ and marks
> other names as deprecated.  Using clock-camera also aligns with generic
> devicetree node naming and regulator-camera right below.
> 

Clearly need to improve my local setup to catch this.. I can fix this
naming in a v5. My classical dtbs_check missed it but it is indeed
deprecated.

> > +
> > +	reg_ov5640: regulator-camera {
> > +		compatible = "regulator-fixed";
> > +		/* CAM_1_CON_PWRCTRL, pin 24 */
> > +		gpios = <&verdin_csi_1_connector 3 GPIO_ACTIVE_HIGH>;
> > +		enable-active-high;
> > +		regulator-name = "V_CSI";
> > +		startup-delay-us = <5000>;
> > +	};
> > +};
> 
> [ ... ]
> 
> > +	camera@3c {
> > +		compatible = "ovti,ov5640";
> > +		reg = <0x3c>;
> 
> [ ... ]
> 
> > +		/* CAM_1_CON_PWRDWN, pin 22 */
> > +		powerdown-gpios = <&verdin_csi_1_connector 1 GPIO_ACTIVE_HIGH>;
> > +		/* CAM_1_CON_RST, pin 11 */
> > +		reset-gpios = <&verdin_csi_1_connector 0 GPIO_ACTIVE_LOW>;
> 
> [Severity: High]
> Will referencing verdin_csi_1_connector in these GPIO properties cause
> fw_devlink to defer or block probing of reg_ov5640 and camera@3c?
> 
> camera-connector-0 has compatible = "toradex,camera-connector" and is not
> in of_skipped_node_table, so of_platform_bus_create() instantiates a
> platform device for it that never binds to a driver.
> 
> Unlike gpiolib, fw_devlink does not traverse gpio-map: parse_gpio_compat()
> and parse_gpios() -> parse_suffix_prop_cells() in drivers/of/property.c
> call of_parse_phandle_with_args() instead of
> of_parse_phandle_with_args_map().
> 
> As a result, reg_ov5640 and camera@3c get blocking supplier links to
> camera-connector-0 instead of the underlying GPIO controllers.  With
> default fw_devlink=rpm, device_links_check_suppliers() defers both devices
> until deferred_probe_timeout expires (or indefinitely with -1).
> 
> If either device is added after fw_devlink_drivers_done(), such as via a
> late module load or dynamic overlay, the link is never relaxed and probing
> is permanently blocked.  Even after a timeout on static boot, fw_devlink
> still lacks ordering links to the real GPIO controllers.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com?part=3
