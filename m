Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652886;
	b=fEtxmL98Dh/kG/zcvv7x1ZsVp+NRtvrJfURf3RviKxVBmo2CMzXc6CRhJ6hEib0NPJ+t
	 0KX+xCNIqNaTSY6asqel4Qx3e8agh4t44l3mw6Xkb4JAh11bwxFgkSKp6+z2newy7n61E
	 fN96jA74hjiwFDn7zD09+0wUVgHygtHpukMlKrLjMTpUx4rRuiLNK4x/Sa3LN+UOskLv1
	 TSKQn+IorKCcmk/OGUAttoo4lVPmyqUQZFS/yzK2/o0fo61oOamSiQa8O6OKNX/yrahxE
	 +7SIS2gdz1oPCb216Lz1SKc3jgcA1yvqsrpF5ZAVyYKt/a6kgi2hoR2PlBSIhX2bzaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=0gf/xuPrUUY70E9SAPpQbp+8M7VOlIdcnqH8ufbWVQQ=;
	b=s6xkjukWfap8vsLlreUia5Xzo5CzZgde7z18SyNL5VYno/AZJ6+5dpXML/WDFofb/Rfl
	 vcrtRpl762XBv+0b9/BJ0U7oRq7NsJQ3f16KEGx6y+MSLWjAPaBofNeOWPP4jiFucQW1y
	 0tU2DFXb17ZLbY4YeAwEnTGdFEUFeLrWkzM6ULXfrpm8RDl3N2HuPZK7HFZxXhRzVJgwz
	 pXKt34eNuutznisUwPoMZR7Owv4hXxV0HLXqY2luxamDc8liPMYjRn0zlpm4NJsPZrD8q
	 /vswEe6fZH3lsAILjRtAW2Wnw9KHeSHpUpKOJmEIteKb1MKgfbBfvxhb6Z8pT5wDHqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xPkR96hP;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB88F606A321
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 14:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB88F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xPkR96hP
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so26676745e9.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 06:14:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796652884; x=1797257684; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0gf/xuPrUUY70E9SAPpQbp+8M7VOlIdcnqH8ufbWVQQ=;
        b=xPkR96hPHqOGv2zuq/KoQC7LIhGDudBsHHXtFlSNUivPBHV5DajlmcEp/NbKExh/IA
         wYll6NbocxUPNCzbBdLxZn/YfMeuRqAs9WBjBsFiheEa5Cq0LlDH2TtcAFnPNCJRE/eq
         IkVEae32huST5SKPf+LPXoRZhUeVboXfvBEJYA53lF3n3mkARP8io38Go0DsUs+07el3
         9RUcvq5D/iTHPUg/WlLgiIHZDXhlmwUyrHZbySrA28N/c/Wsa8VQvzNN/Ql9dp5DSjfK
         7KwUVctyAfOmbKW9LMU5ez8/IDODuRY1aB0CeklS94nKtTzeVMyAJeeGiKlYOTvBfWik
         ggng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652884; x=1797257684;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0gf/xuPrUUY70E9SAPpQbp+8M7VOlIdcnqH8ufbWVQQ=;
        b=z8nBxtJFLPuX5zp4rBygVk5c56RCQBPzeCTVR6Mgr2fvL9IF79Q3eAyzIDrjoanF36
         WUX7iL1OS14dPMQqzu+/AfZ5ZeyLtebFQjOoz3OKmYgoB195TfpUY4u3AEmOWnA+8K9A
         qCDXfQXPGH+aPwckWjALYP9s1F7wCN2M80sc8wUFCH123Pm9IsjRuISe0kSifW9RK/C1
         Zyx0di3nTDlJOiSXVD1yPy6j07chlH+MmjiJjgv/qOV96puJbwLWKOPMExnDYz33xZo2
         QApjcmdqG3tB2IGQfdBwG+GaNJPsz4OfTOyA9sIbVA3Xd/ca/uo9qJJcztyW8V1LxrqP
         ZiDA==
X-Forwarded-Encrypted: i=1; AL+hErFUW1fmZ7Pj1gnvT1YLNbtGY9br1wt7BnJRb6nOujkJj5Vc5VcFQo/aj75+Ip7zKx1GZkwbMqh/Sg9q@vger.kernel.org
X-Gm-Message-State: APuU4Z+pvIQEMSrN/fLnUHwu3CShEFuAEExDmyUBgn/Z5xGav6JIc3ly
	BtjseDhRRuuu3x2loEeCecQGAsXtI/vloHKXEuzwZuQwzZKf7dNhaAjd
X-Gm-Gg: AZFdTZf1n4eP1wBqJdgk1KX7W+lad77/GVgD+tqeRIjqjLPr7nedlsiAZQO2c3VcOzr
	iBWpZiAm/EGrKawFWR2ipcG8g7kpW4cCNJb4AauPyISvzP8PNSdaBeWqw3aL4frYD8j7XRd85WX
	2gAxbubsXLwv1pLz3goUif7Zep1WtGhqUAOThBBXyvAkbxUqXAA3cJlY1dY/bgLW8W4MKJEqYvq
	iqhpYeMHdH4qo6J2q1DoiY7uCUA+EQnd+R1pqayGwyf7fVDvFPRlfn3m49FG0WlekHrL3/nArAo
	r6uzLfuhWBeDNd8SxQz3Z5cY2YJNRH+MR0RvHbaowQpXE9sVezoGsp7txTZkS1slfHoHc5o6vGf
	sNUIid0/HS1Ja8Vnsx22NRdsZ6J5Wa7Qj7jHhZN6zNmsHyfrfzSkrcttuRJQ3vL99KoOP1iqQQY
	00yx5ifKbCp6AK3yjl+jO3trQslj4ayecoe23JRi8L8LHyOsjzO7FhfIhLCaFkHkxOX6axqZKGB
	1I53ad5GzrRNRci69FuONdVdoa05nXs9QqqeFUTck24vFLikaUPznz4FLcekGHiiSKZSM4rtPOP
	Tn7eVGXHnIzoV+bnttuY7kuE4bh/CuXlwLAROAwhdHxYfqf2g0FN4gtQnemrK5B8dROFZFgU26G
	1LydTiRuU8ZPnYBYmHA9KGr0ynoey/mbqi57kMp2sbj0+E4Q+
X-Received: by 2002:a05:600c:3b0e:b0:4bb:6847:791f with SMTP id 5b1f17b1804b1-4bbeb8bd481mr224888115e9.7.1796652884093;
        Mon, 07 Dec 2026 06:14:44 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a604csm19537689f8f.4.2026.12.07.06.14.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:14:43 -0800 (PST)
Date: Mon, 7 Dec 2026 15:14:42 +0100
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: imx@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, Frank.Li@kernel.org
Subject: Re: [PATCH v2 2/3] arm64: dts: imx8mp-verdin: Add Toradex Capacitive
 Touch Display 10.1" DSI
Message-ID: <mqsxp5k324qrb2tto2hj2ztupnmp3rbvij3rvdtfbrzm7b66s6@hy7cmbke3any>
References: <20261207-verdin-imx8mp-non-camera-overlays-ready-v2-0-2b083c472ba6@toradex.com>
 <20261207-verdin-imx8mp-non-camera-overlays-ready-v2-2-2b083c472ba6@toradex.com>
 <sashiko-outbox-254011@kernel.org>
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
In-Reply-To: <sashiko-outbox-254011@kernel.org>

On Mon, Dec 07, 2026 at 12:24:47PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] arm64: dts: imx8mp-verdin: missing CTRL_SLEEP_MOCI# supply in
>   DSI overlay
> --
> 
> commit f078f92e289e33d6a7daccdf76bdf7aea8efb69a
> Author: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
> 
> arm64: dts: imx8mp-verdin: Add Toradex Capacitive Touch Display 10.1" DSI
> 
> This commit adds a device tree overlay for the Toradex 10.1" Capacitive
> Touch Display on the Verdin DSI_1 interface and combines it with the
> Dahlia carrier board device trees for WiFi and non-WiFi SoM variants.
> 
> Link: https://developer.toradex.com/hardware/accessories/displays/capacitive-touch-display-101inch-dsi
> Link: https://developer.toradex.com/hardware/accessories/add-ons/dsi-display-adapter
> 
> > diff --git a/arch/arm64/boot/dts/freescale/imx8mp-verdin-tdx-panel-cap-touch-10inch-dsi.dtso b/arch/arm64/boot/dts/freescale/imx8mp-verdin-tdx-panel-cap-touch-10inch-dsi.dtso
> > new file mode 100644
> > index 0000000000000..93eac76a06a79
> > --- /dev/null
> > +++ b/arch/arm64/boot/dts/freescale/imx8mp-verdin-tdx-panel-cap-touch-10inch-dsi.dtso
> 
> [ ... ]
> 
> > +&i2c2 {
> > +	#address-cells = <1>;
> > +	#size-cells = <0>;
> > +
> > +	status = "okay";
> > +
> > +	bridge@2c {
> > +		compatible = "ti,sn65dsi83";
> > +		reg = <0x2c>;
> > +		pinctrl-names = "default";
> > +		pinctrl-0 = <&pinctrl_gpio_10_dsi>;
> > +		/* Verdin GPIO_10_DSI (SODIMM 21) */
> > +		enable-gpios = <&gpio4 28 GPIO_ACTIVE_HIGH>;
> > +		vcc-supply = <&reg_1p8v>;
> 
> [Severity: Medium]
> Can switched carrier power be cut to the display on Dahlia because no
> node in this overlay holds a regulator on gpio4 29 (CTRL_SLEEP_MOCI#)?
> 
> bridge@2c uses reg_1p8v, backlight_pwm3 uses reg_3p3v, and
> panel-lvds-bridge has no power-supply.  Neither reg_1p8v nor reg_3p3v
> controls gpio4 29, and imx8mp-verdin-dahlia.dtsi disables
> reg_force_sleep_moci, leaving only reg_pcie and reg_usb_hub on that GPIO.
> 
> Without a PCIe card, imx_pcie_host_exit() disables reg_pcie.  If
> onboard_usb_dev is not loaded before regulator_late_cleanup() disables
> reg_usb_hub, gpio4 29's enable count drops to zero and CTRL_SLEEP_MOCI#
> goes low, cutting power to the bridge, panel, backlight, and touchscreen.
> 
> Defining a DSI_1_PWR_EN regulator-fixed node on gpio4 29 and wiring
> bridge@2c vcc-supply (and panel-lvds-bridge power-supply) to it, matching
> imx8mp-verdin-dsi-to-hdmi.dtso, keeps the rail enabled on Dahlia.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261207-verdin-imx8mp-non-camera-overlays-ready-v2-0-2b083c472ba6@toradex.com?part=2

Unlike the DSI to HDMI adapter, the Verdin DSI Display Adapter used with
this display does not connect DSI_1_PWR_EN, and its power rails are not
switched by it. There is thus no need to define a regulator for it.

Ernest
