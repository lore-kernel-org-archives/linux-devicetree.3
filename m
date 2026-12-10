Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921879;
	b=Pm1psX5LREY4tkK4nPxtdNjZfelaXK7aBUzG4TMMqsk227kgB2FBx0ln+bqe++hGvlhD
	 F/raVC7qCY7b6573F3Csw/PCZj8zJTqkUL6b5woM1Wp/YT5BNGlig58I8yw8j+PZ7wq/P
	 JuWYPwxOG2MyIDRkm8poj5lZowfStdlGaJHu6+rfyD5gNA6n0OTJb/sXxjnLxoIUML/Fi
	 MU6hvZB5BLK5gFYZ/yGpsrQX03ExeDf1W+BmgYbOj1NX3ZMwXS3yKNHvBW6mqK3uYjIEp
	 OAFbDKHCvv3D/0DHNKnySsLTSyQDMAiDKuS6q88joOP6sObfrQjWxcyzxiYwu3EcUVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=Zk7jref8rH4Nk5+cwm4LgZRGVovVTD8ICV9PhgBibH8=;
	b=q7Cdn+W3Z5aLL2RYx0Bv0ND3vRIlmGNr7NI2vc190NDUwrW+6lwCNEe5X9TdXhhUpy2z
	 tsjaYy9m1p5senljqqW5H3AWIu/DweUhjffr5PhrLQN2HqYPYCWw7HpeNeh4uu808aKIT
	 Yh7Z31qVnyYU2Aku7mPQRP1V20EyJSXGywZCG5bRgbJHndoWS6A9VyzpYvFAEW32P/piI
	 7zFFBltuyfIdyfnmV4aaTXugnOp8B0Xu7wPfCnSfCOGPxTOsBhxQdcMV/yEGBzJEaisJg
	 0NpH9KyFhcXZJ6pGCUycH0IV8rpikpONYBqOiqdG0vmSO3vi7M4RdeA+DwLNVGrHPvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U4548zfb;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E069606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 16:57:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E069606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U4548zfb
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso468655e9.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:57:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921877; x=1797526677; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zk7jref8rH4Nk5+cwm4LgZRGVovVTD8ICV9PhgBibH8=;
        b=U4548zfbmfnO3KACTy+kZInmyHq73dRYv1sWTviNLX6ocUzgi3CYltX1mqVJdkNXZ0
         RWu/kcvyOdtlrAjl9YWQGmJMU9OnCbbIm17vq0AaaSFzdebvjl2Am8gkn34DSMshM+XY
         Ud/fjPMC78YbErCG48gVnpgurF68Y7Fb6+S5jqQTb5ETSePfPncU5d3AlZP32OilCbLo
         wVW5xrhoM6eKY9l5CzGN2FMxVbxxhyOVDxDQfiQ1mnjJcHPOnOHdNT4vlcucvZi3yO5F
         7fk5x3a2L3Uw4sWQDNlhV6qHQtX9cSd+LBGNTuo0AwCfL7uNxsbjW6Nnc1+BtIGF5aAo
         ra4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921877; x=1797526677;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Zk7jref8rH4Nk5+cwm4LgZRGVovVTD8ICV9PhgBibH8=;
        b=iaNFalxAXACM9upgf5VXQxXdrZDprd2TNXUEvTd3x0hA0CmAGSK2pRQIrnwKqrcHuP
         pTC2kwCMo5oj/Ovus0P4qWazjk6y+kuUOZLN1P9x0KV+m2aUUG/wgC6XgzM/ksY2ru7M
         XyOutZ6QM46Ar3/hN4nCaaiM5jD2iJdZwQQudvg8gwTYbazbiOtfSP0ZYXOWeoiItGGD
         V12KN1jWSTq3CZPuXMCO+0D027VYAz2pKxgA70rmHMu16jdT8pt/bwp0KTMTgSliThuQ
         3OteQp07yD2SQR3FgWo9S0Ip8cU/Ufd0zfUFfzcjDg8RWl9rLKB29k6nmEnVnU+GoVZs
         u7ow==
X-Gm-Message-State: APuU4Z/f02/x++OiJcbCC2cM5984Cxhw9lNHdDAf3W/KhxnkLVgrO80W
	TvMXKq7vtDre8bGdzonHZnioMLW3L6AFFfLhx9TvIbSJy8nHN4ni0y+k
X-Gm-Gg: AZFdTZfyIJ6zK+iIbwtxxvTCjjixTP64oDtLv22yMhrF1DX6vH2WSwEaP4MAelP7bMo
	ZXj9zUoiznipG54jAQD438Gsb7EDkRlN0ue94reeoPoIYCGZ8Qd9GguQBevb3q9YcTQklarbbUH
	suiCBJHc1i/e8tg7tIY3IW4LnsDfvNxiYRMh1Bplw65FzseNkfMyBlXLQeYxaqsU/u6I5Zotuqw
	TOV3P5qEdeJ+kPn+IEvNyPnFbqJB7y02/WzKgozGNuAVSStzSGPAUfvrxidSmf8f4JKTyHjx3MJ
	uMnqNij/o8tviAt2nQjQppa2lqlyiv4iuWTHDUkmH3zGnfeY5xyC87wZYe8UW++hftR1JnpJl7L
	VrCwkNTz5kLFRLA79ZtD5aiKIUzjYPVIVvwj6n6CRObZOSCmsI/NLk/Thtq63P9vt3nvAJ83RAW
	LpWDwVrVD7hvDdiI+FK2hAs7NduszA2XaZrJm5LLpUcN3sXsRlJgc8vNwgEos6TPU8EPTDKd+pR
	WKzMxHqm86w5fvI6EeddnxBXjwybA4hZXmtDWeZ6ilRo154K9Ki6LCkwix2v8bp6FDB2lPjdp26
	QpWXLITb89fv8eREGC3KlBAhMPm4oTEk/OB8pAGBjg91K3BDnZe/qbRd+joBSySgPY1vcUTkNz6
	lcQfqaTc1zYo0l0Zt3srWtf2d8Aeq
X-Received: by 2002:a05:600c:c11b:b0:4a4:4d57:8487 with SMTP id 5b1f17b1804b1-4bc0ed2f058mr91728825e9.5.1796921877044;
        Thu, 10 Dec 2026 08:57:57 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2728498dsm1833555e9.15.2026.12.10.08.57.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:57:56 -0800 (PST)
Date: Thu, 10 Dec 2026 17:57:55 +0100
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, 
	conor+dt@kernel.org, Frank.Li@kernel.org
Subject: Re: [PATCH v4 2/4] arm64: dts: imx8m{m,p}-verdin: Add camera
 connector nexus
Message-ID: <ztvxjg2kyrrt3igtotouch3nrubbdtqz4dvbz6irkdpvg72km6@m3q6v4dwidpe>
References: <20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com>
 <20261210-verdin-imx8mp-hmp-camera-ready-v4-2-cdd99c8793e2@toradex.com>
 <sashiko-outbox-261578@kernel.org>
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
In-Reply-To: <sashiko-outbox-261578@kernel.org>

On Thu, Dec 10, 2026 at 04:16:52PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] arm64: dts: camera-connector-0 breaks fw_devlink GPIO supplier
>   resolution
> --
> 
> commit 0abee0ad8aca800f34f61fd609e1dbfa7d013330
> Author: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
> 
> arm64: dts: imx8m{m,p}-verdin: Add camera connector nexus
> 
> This commit adds a camera-connector-0 GPIO nexus node to the Verdin
> i.MX8MM and i.MX8MP carrier board device trees, along with labels for
> each module's CSI_1 receiver, capture engine, and I2C_4_CSI bus.
> 
> > diff --git a/arch/arm64/boot/dts/freescale/imx8mm-verdin-dahlia.dtsi b/arch/arm64/boot/dts/freescale/imx8mm-verdin-dahlia.dtsi
> > index 3d0b149681310..a09e8e8b178b7 100644
> > --- a/arch/arm64/boot/dts/freescale/imx8mm-verdin-dahlia.dtsi
> > +++ b/arch/arm64/boot/dts/freescale/imx8mm-verdin-dahlia.dtsi
> > @@ -4,6 +4,23 @@
> >   */
> >  
> >  / {
> > +	verdin_csi_1_connector: camera-connector-0 {
> > +		compatible = "toradex,camera-connector";
> > +		#gpio-cells = <2>;
> > +		/*
> > +		 * CAM_1_CON_RST       (pin 11) - Verdin GPIO_5_CSI (SODIMM 216)
> > +		 * CAM_1_CON_PWRDWN    (pin 22) - Verdin GPIO_6_CSI (SODIMM 218)
> > +		 * CAM_1_CON_IC_DETECT (pin 23) - Verdin GPIO_7_CSI (SODIMM 220)
> > +		 * CAM_1_CON_PWRCTRL   (pin 24) - Verdin GPIO_8_CSI (SODIMM 222)
> > +		 */
> > +		gpio-map = <0 0 &gpio1 0 GPIO_ACTIVE_HIGH>,
> > +			   <1 0 &gpio1 11 GPIO_ACTIVE_HIGH>,
> > +			   <2 0 &gpio1 8 GPIO_ACTIVE_HIGH>,
> > +			   <3 0 &gpio1 9 GPIO_ACTIVE_HIGH>;
> > +		gpio-map-mask = <0xffffffff 0x0>;
> > +		gpio-map-pass-thru = <0x0 0xffffffff>;
> > +	};
> 
> [Severity: High]
> Does adding camera-connector-0 with a compatible string break fw_devlink
> supplier resolution for GPIO consumers referencing verdin_csi_1_connector
> (here and in the other seven carrier dtsi files)?
> 
> Because toradex,camera-connector is not in of_skipped_node_table,
> of_platform_default_populate() instantiates a platform_device for
> camera-connector-0 that never binds to a driver.
> 
> In drivers/of/property.c, parse_gpio(), parse_gpios(), and
> parse_gpio_compat() call of_parse_phandle_with_args() instead of
> of_parse_phandle_with_args_map(), so fw_devlink links consumers to the
> unbound camera-connector-0 device rather than gpio1 or gpio4.
> 
> With default fw_devlink=rpm and CONFIG_MODULES=y,
> device_links_check_suppliers() defers overlay consumers with -EPROBE_DEFER
> until deferred_probe_timeout expires (10 seconds by default, or never if
> set to 0), and no supplier link is created to the real GPIO controller.
> 

See my reply on patch 1, should be fine.

> Similarly, gpio_shared_of_scan() in drivers/gpio/gpiolib-shared.c calls
> of_parse_phandle_with_args() and skips targets without a gpio-controller
> property, so shared GPIOs routed through this nexus are ignored.
> 
> Core OF fw_devlink GPIO parsing and gpio_shared_of_scan() should resolve
> gpio-map via of_parse_phandle_with_args_map() before consumers use
> verdin_csi_1_connector.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com?part=2

Regarding the gpiolib stuff, here Sashiko did find a gap that a
follow-up might want to address.

We're not affected, because we don't share the GPIO routed through the
nexus, but if people do start doing that,this gap needs to be closed.

Kind regards,
Ernest

