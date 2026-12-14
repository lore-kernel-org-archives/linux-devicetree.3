Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236973;
	b=hFNOPzEpQnio1TpSj4mhbXHqzJzn0fb5hiKVy2AFLx/9q0kKvrZf3mOZBS37W3DDOUqP
	 cAWPsLG0+5JGAav6XYy/7ifg/4c7B5Qsyk3B6VKMB01BGIPf82DBYiRhNOQojnYzAEBVw
	 +GScgFVuZXG/cglE+Ae2ZCbcw56nkVyPvTmdPj8T42p0BwwqqT0HXHwfADdnyg804Iyqv
	 Puv9h9IKC++VJvDrVlJvIFvxVtndPs7q1030K2ECC8KgbrAq6/qKXUOrfY77yvcpnAZ3B
	 xJuGhzsJ/zQyugiNe5rn3hZrJQyLfFjjfyvJarm40ggMjw0z5S50E09c1nmbS/Rqf/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236973;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1Mv0u0cwtYWVcHJFFo2yz1VEmLOR+V10j3JU3jlXatg=;
	b=hWDenR2202u8UcHjTB6/kCkGqjl9VULwPMbPo7SCj89jpG/u8U3mwsv+gUBw1bXXU0wX
	 41Jyuvizbk2VNUEPKuFuOd8EEPorMFb9WYjqCGRfUHYP6qMtjAv4yoLxrsn918sUp1MKn
	 hOTuiZJ3kKfAUtLwCrUhywuuPbhA3hmewEPooroOmDzFrzs1PkSUadX2XBxpPHpSN3xys
	 VaXb0h3qzf/GVaz5vsg6KEh47Mzt0Ib/ro73xQJr0c0MnM7bgH62sHI3xAyg90UWclYVY
	 E3jTvwPlHzrNrSti+atxElQKU/f1vgCPd+l6q8XeW5+9QJtsTJNpKr6upNC18q7RyAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fx1JssD7;
	arc=none smtp.remote-ip=91.218.175.4
Received: from mta0.migadu.com (out-4.mta0.migadu.com [91.218.175.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5167D606A6B5
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 08:29:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5167D606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fx1JssD7
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Ve0XA4aLTj+a2Em63av76w/cBYX5jE9i5RbVN4ANr1c=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797236970; v=1; x=1797841770;
 b=fx1JssD7Vw3/gpMHul41Stabt+N+iW1GqwWLnMxsGzGs0zt2vWuXf4bWxnpj8j9vOaDMh2q4
 ItBTOP7lcC6mNCn2mRBtQMhdSPFJLDWQ8o32DSM/6HvHW3j4IYLGn2rp2CUDPsjPI+xrY8LE3CX
 z9TTSj4uLjM2C8E/yVfSX7fE=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ea57a5266dce6115;
	Mon, 14 Dec 2026 08:29:30 +0000
X-Mizu-Trace-ID: ea57a5266dce6115
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 16:29:19 +0800
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Stefan Wahren <wahrenst@gmx.net>
Cc: Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Stanimir Varbanov <svarbanov@suse.de>, 
	Andrea della Porta <andrea.porta@suse.com>, Phil Elwell <phil@raspberrypi.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, Chia-Ping Tsai <chia7712@gmail.com>, yphbchou0911@gmail.com
Subject: Re: [PATCH v2 4/4] arm64: dts: broadcom: rpi-5: Enable RP1 ADC
Message-ID: <20261214162332.baf5@ccyhp.duckdns.org>
References: <20261213171445.85910-1-cheng-yang.chou@linux.dev>
 <20261213171954.86438-3-cheng-yang.chou@linux.dev>
 <0529c9b1-7fbb-414f-85f3-92c9529ef52b@gmx.net>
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
In-Reply-To: <0529c9b1-7fbb-414f-85f3-92c9529ef52b@gmx.net>

Hi Stefan,

On Sun, Dec 13, 2026 at 09:30:49PM +0100, Stefan Wahren wrote:
> Hi,
> 
> Am 13.12.26 um 18:19 schrieb Cheng-Yang Chou:
> > From: Stanimir Varbanov <svarbanov@suse.de>
> > 
> > The RP1 ADC on the Raspberry Pi 5 takes its reference from the 3.3V
> > rail. Describe that rail as a fixed regulator and enable the ADC.
> according to [1] & [2] there are multiple 3.3V rails on the Raspberry Pi 5
> PMIC. So we better use the exact name VREF_3V3. AFAIK the reason why we need
> to use a fixed regulator is that the PMIC is controlled by the VideoCore
> firmware. Please add this reason to the commit log or maybe even better as a
> comment in the devicetree.

I'll rename it to VREF_3V3 and add the comment in v3. Thanks for the
review.

> > 
> > Signed-off-by: Stanimir Varbanov <svarbanov@suse.de>
> > Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
> > ---
> >   arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts | 13 +++++++++++++
> >   1 file changed, 13 insertions(+)
> > 
> > diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
> > index 75b262e292cd..e387d6df3d9b 100644
> > --- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
> > +++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
> > @@ -16,6 +16,14 @@ / {
> >   	aliases {
> >   		ethernet0 = &rp1_eth;
> >   	};
> > +
> > +	rp1_vdd_3v3: regulator-rp1-vdd-3v3 {
> > +		compatible = "regulator-fixed";
> > +		regulator-name = "vdd-3v3";
> Please adjust the name (see above)
> 
> Thanks

Ack.

> 
> [1] -
> https://github.com/schlae/cm5-reveng/blob/7fe61ca8/README.md?plain=1#L124
> [2] - https://rpi.dpetzel.info/pi5/pmic/
> > +		regulator-min-microvolt = <3300000>;
> > +		regulator-max-microvolt = <3300000>;
> > +		regulator-always-on;
> > +	};
> >   };
> >   &pcie2 {
> > @@ -41,6 +49,11 @@ dev@0,0 {
> >   	};
> >   };
> > +&rp1_adc {
> > +	vref-supply = <&rp1_vdd_3v3>;
> > +	status = "okay";
> > +};
> > +
> >   &rp1_eth {
> >   	assigned-clocks = <&rp1_clocks RP1_CLK_ETH_TSU>,
> >   			  <&rp1_clocks RP1_CLK_ETH>;
> 

-- 
Cheers,
Cheng-Yang
