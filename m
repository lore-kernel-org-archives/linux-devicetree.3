Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977142;
	b=XcQ5c9yESclVubruSJnZyAvn5LiIRFchKuRUHeUR/vKnM0J0XVNv9z5t+AnIS9FBD59W
	 Y2aK+IicFyACDwo71UsZf78VsZSFPI8yo4l8OvRrD1RYIpMQ/n1VqWRUwNNYuUh6vcmFu
	 t8M+ZfkVVm7eZUHXO5j76E4gaqTBVyK2TQabp2ycVXyI/c/TE3B1itlRrIKi5sTHCuPY2
	 53hQDti7cNU+dj1dDz1H1uvLdkKPyS6TzE9C3aW9DDOy2YYIcDzk7LDC8galJDNIZ86wI
	 YGTJiSP/HHi84W4d4Duw+EN+p+U/ZAnc2GICltTCqFRIsv7vTwYTXD58ZxYEP86N7xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Me836gYzq02j6YkGU+CDL5IHRFjzdxmxMUjCxnxSKS4=;
	b=BZnwdregz8F/TQGIxLdpkPSYmzBh0xZC3u/xfCSibIElVD1VjN3L/97z9kgvjdBSqYqb
	 VlQzoLPXwPbNvLnFTbq0CuElwjXvwAP8kHX0uLHN1d7c3W7HJH94t8xD3OcxqbdGI3tJW
	 IiZyQEFh9wK/KeBJP6sdnw0jeuZ/1J+XCfbHrFQYOKckum2FvzBEjKQsE7WBxrHLK4dOQ
	 AdLqnHm00gRmSiaeoYPEPm5MtSz/J+h+gSm3tRoj0W/+ROyVrC9DXjVVLMJvuIq1LGp3D
	 viXCVYesZno7FEXCTMjdvEnWKG/4/i3WlQLAJlgVyeNbUQoDCxhuFx2lXbrPiT7mBiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EQRCFDfe;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7772B606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7772B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EQRCFDfe
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-49d05d51553so4075805e9.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 00:19:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796977140; x=1797581940; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Me836gYzq02j6YkGU+CDL5IHRFjzdxmxMUjCxnxSKS4=;
        b=EQRCFDfe0hIal1Diu9KCxypeGNYchIDup9InGErDom3+NscLkXBuen7lTVLQ23XO3v
         U53dWpRgIeTyzOgnBzpClVffkgqmFl31QVT2KA79gc5LMtR3Ch4xBHLnd9/+Odq4EEDy
         cK9INGuhEJtTfKvD54o5yfbwvOcd1zztmaamuzpLO7vTio4BhIbM6NBYuBqOHIc0tHhm
         BrwOfTm942kk7fd6hpWjTraQMttBWLoqu3LDvd8Q48m+8hCHkXC4IMUV2HRorrX3BEsB
         PgR1ynBq/Xh3WFaHwu6TKPNJIFcOzac1NNKogjnnemitNngnQtgTbULUorT5Fj6OTa0X
         N2xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977140; x=1797581940;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Me836gYzq02j6YkGU+CDL5IHRFjzdxmxMUjCxnxSKS4=;
        b=GZCNkfgB+s2TB5j424tm44WJoiH0xKGBq2BCEhqypAHH20OQKtdlHmluWlbM+iPeUU
         z1LKYrRw3v5p2JV1y55Br1czojYzfmFvgHpxtasKYGbCUHV3mOHAxOyKM58xm+eZwl/v
         faArJX2Ybt7/VExtW51FrMDgMCOqEWXHvu9FY9UcOZftGGyQKTAyKaJxycl1Be5BAX27
         JPkq7+/+BZdS0wlObDsBPNtf9INPDSpRSuNOFTTe9zg5sgW38068a9ujvntyg3NILpIU
         hQmX4OpEW8SHcH5O3rwQfITzva6Ube6tcTs7Tskd1jBtTQbeigidGGA1H/9PjDTvoLnk
         AmtA==
X-Forwarded-Encrypted: i=1; AL+hErGqsUuncTcoenyF35wMhSPA8WSL5lMmq3hpfjHkDF5HU5K4mjzaVdGLmLlkxZVjs5aBAxA83aU6IZuY@vger.kernel.org
X-Gm-Message-State: APuU4Z8CysN0p85JMTepxdltSYUXBH6Gxj8qCom/QY3fK5eRZtT153eQ
	fDLVuW5jJWJyjc5kL4cCv/9/5zCnhs1qe3ZroAnhTGGsma4oyrJKySofujy+wKdMvF4=
X-Gm-Gg: AZFdTZfGuRv1ZBfuz9T7LMdRtJN7zkVMbLLl3p/tx8O4Da4By2UC0NzDQI2jyD/o23R
	0m75As2ZPbT3Cmkh9+hwPFhb4hGigA+9ZWSWn304oQ9d2MT1L+hrOaiFiJ1Phm6fCe6Yqutc+67
	yBqI9lZ/4W6sH7M4K1tiB0VLB+oxV7mVply45LRXd29Td7Oh1cefcvlr6GWfvsAX4zHQItwlS/p
	aM8ib37wma2n8jM+eFaMi3vJcDfkGqR7lGxX+WoPPski8c8KCtsgGEE58DQIUTiS9wRWXX+GH6t
	1YE6ZhITi/maLEufObsJFROmAXcLaPYlhklOgZsblqpPguQuc20cC5EedmpHAO/xPUdm8CiWcH7
	mF5Z56BmFOkiUSetbTKkirpEhp0KU9xJX3oiLMzmUDfj3DCwOFmtoZu4qnsIW1lQoP7VH1y64iw
	godskElsEaRM4zN4KLVfYXFWauSK55utdDndyvJ3ri080/E21zRlmKP0nzCwj4S1M7JYHF8XDNT
	w2Yujdp6Iqv6oSK6iAINO/dJ2gqadHdX8ncfcX6eH/MwkeyliwMGtOcHpUylPoDapxT1pIk2Cgp
	1tN+XQELkjbE8P5iXH3E7ngW0RbXSqZc2oIIbHcBmaH9XgHa4auXmN7YdZZFh6u0aBSrpfs9zTY
	ECmclohRvS97H9fjo/Gi9EpGJojJHhlLlE3ot
X-Received: by 2002:a05:600c:3b07:b0:4bc:450:d973 with SMTP id 5b1f17b1804b1-4bc27b6b49amr30460375e9.13.1796977139865;
        Fri, 11 Dec 2026 00:18:59 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7824d4sm28334755e9.7.2026.12.11.00.18.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:18:59 -0800 (PST)
Date: Fri, 11 Dec 2026 09:18:58 +0100
From: Carlo Caione <ccaione@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, 
	robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
Subject: Re: [PATCH v3 3/4] arm64: dts: amlogic: s7: add the peripherals
 clock controller
Message-ID: <axux3p3acAvbbucK@macbook.tail959722.ts.net>
References: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
 <20261211-upstream-s7-clk-dt-v3-3-3ec9796b557b@baylibre.com>
 <sashiko-outbox-262838@kernel.org>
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
In-Reply-To: <sashiko-outbox-262838@kernel.org>

On Fri, Dec 11, 2026 at 08:05:11 +0100, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] arm64: dts: amlogic: s7: adding clkc_periphs leaves uart_b
>   pclk unclaimed
> --
> 
> commit 6b26a8f7abf64c34323dc327ac104196c960645e
> Author: Carlo Caione <ccaione@baylibre.com>
> 
> arm64: dts: amlogic: s7: add the peripherals clock controller
> 
> This commit adds the clkc_periphs peripherals clock controller node to
> the Amlogic S7 base devicetree.
> 
> > diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
> > index 79bfa03ced9d8..d692b77acd325 100644
> > --- a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
> > +++ b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
> > @@ -162,6 +162,40 @@ apb: bus@fe000000 {
> >  			#size-cells = <2>;
> >  			ranges = <0x0 0x0 0x0 0xfe000000 0x0 0x480000>;
> >  
> > +			clkc_periphs: clock-controller@0 {
> > +				compatible = "amlogic,s7-peripherals-clkc";
> > +				reg = <0x0 0x0 0x0 0x49c>;
> > +				#clock-cells = <1>;
> 
> [Severity: Medium]
> Does adding clkc_periphs without switching uart_b to its real pclk break
> boot and git bisect on Amlogic S7 boards?

it does not.

--
Carlo Caione
