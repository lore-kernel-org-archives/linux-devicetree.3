Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798496545;
	b=nojMqkHxh362Pplw9bkm2FTn88d0D311HC73Zj6vDIT/YtbJquZLfvLrSHZ5GSuxWYRR
	 KrNgmxSM0tIb8PvqCQ2ZLO0nBBstj/tyiBoTevxubmozqGLuhrOaWi43nz3GudyDMCV2F
	 iqR0dse9c29Ygdtk2WYnpIxdP+yLDaZfAa8hKGSz7mxL+Ds8rPTYpw35WmATeznTzU3r8
	 dFPnNL+YV582tfj49y17H4KJ6oSvgelCkeA2YMF2Grlob8LvK4dzGiiDuE2yml8mZF8Nf
	 dXYKoYOZzxf5AUYwhzBbO8+m5uQ3+5CVPi3VGxADz1NT47o+08I5OZi4MGHa8D3fHWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=YWoBNmndFtyPJ7HRMAVFZAB44dJnpjFJ1heP8vL2iNw=;
	b=2U86O+QKS/fqqlIj7RO7CTPyxSP5/dVefemh6p4TrDUtNVVN9j54Jv2XSJrfZXG63owq
	 5rYouUuHJtRCKIcCqKPAHAHKIgk9h7SH3obl+jYCXXJaywfeYQpq6IlfM5fFw7Gr4byLG
	 Q9k5rfLQRBYDK37KL0oQk3qnZ9u+xkWRHYNOZZnq/2l9kUwWi4NJEKRQMlHGX0+ANFjtk
	 OJIUNS/7gKwdjrXnge1kqMeC2l8/gWTCoZ8tk/v8sCkx9V7OmL0ncU5D5Vn2cnWnO3hKh
	 GCE09S1d8P4qXoYmo+f++63V04KX16UElNkzSZhwjZ5fKxxfK8nTzyXTa3Y+VYvDHZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=To592zNH;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 094FB606A693
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 22:22:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 094FB606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=To592zNH
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f738ca2c22so33802995ad.2
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 14:22:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798496544; x=1799101344; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YWoBNmndFtyPJ7HRMAVFZAB44dJnpjFJ1heP8vL2iNw=;
        b=To592zNHEnBUuuxQn/YvM/XApQ/eR1XewmcltP1TaIPqJ4ywJAWnJQ3TihMdIm0WEs
         xxScCxgRWcEkwyq+ttvQALxCq+y/XPJRjOZfLwdadizSat3lyUQ534CXANt3ohryfBuv
         FzJ4Ph4DdjxwKMmywE/FKJfmzHb7Xse6oIAqER87HOVwvB2AtRUjV5ERd0SBaaf+xOgX
         GczpCpgj9NoA6Mq5ag8KA0pD+PLEWE73V8OMZKVGUzSqGW2PVrJ0PZsx3XV8RQOkOv7U
         ipGbEl9gR6ngMHnkSAI01zZrT6GbElh6f+Blid4vllwQVivnsl+w7nQRNe8clrq1+yBh
         KrRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798496544; x=1799101344;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YWoBNmndFtyPJ7HRMAVFZAB44dJnpjFJ1heP8vL2iNw=;
        b=w7ASjwKkARpAYqe8hhK8bw0oxiGoe0DP2K+KX00qLlWMQ6A0tBE65W5Ymr8VI49pnp
         arQxc6QpL/No42J7WIfTbcGTzb6J45lUmHqkof2k+vtDY/9cC1N002jkCG9XTtP3MkKy
         EQd7k02pM/Esc4M/xVEUWkDpRAonfzSuYDhrhABb6KeAliUuyklUaNQvgbHLkGJMVo7f
         TXDBd+YOytChYSDPczh/Cam/cI2pH5H5Mr9p9He5ToRud/ztcQygpq8jUdNFgY9OuxnC
         heXqdymUPwEQKCsDBQODmFlNXKrQvhWIGQ1rCT++ZU06oYvde7z105f8mCc4bsuM7NjF
         /oLA==
X-Forwarded-Encrypted: i=1; AL+hErGi+Q5De1DIE52OXxUZASnZksRXTCnkVUYAR3h3NoM/W+f9umBbJ07MQkJB4yGTqEJIk+wFdWyio0o4@vger.kernel.org
X-Gm-Message-State: AB4q+uE9MzeSnzKVRH0GYQVQ8ZLGsXu3nNdTx7rOPLxX47FRuKJSHjNu
	EAqhi36TV2dAP1xJNkVmsZLjjTjS+VYUCeVKVDN8Q2St1p1uKP0KGgbP
X-Gm-Gg: AZFdTZfBN3rJu5TvnJtczja9fKhmTeMZ9gvC1p5IVw86YW2fyhNSnuMqCOUhPIPe8b8
	ulXrVTdNMbceSO1SeAMYcoqBkSCFl4LWkEUiF3ipCSFJnsRiBHjfGRde1tVChEp/dKt2NstTXjt
	kq+Ks9PPm1deF0XUqAai2WcA65G85cF/fgtJ8WaMuKTHFE73QNa7y5wTMMCiNXR+Wcrcp3L3/gA
	4LTIBoLlco1sVJ4Oaj3WkEnkCWVg47kK7imEUrG4hNmvEkc8VjwwAM0XsL8dtBhFUbjMKsY14rn
	MjUcKndc2n5cPzZgxHqbmy/e8GqOYg5ZYUNF1HqG6ADuWsffi4c5JhpD4oRRGK8VXBT6kPTw+z0
	HD3RuIPyN5M0pt3Cxea9+tu48/yHJ3HGi6zlUaihkUTCsDxCGTnaIWi/5Q5qKDZwWR7tusUvNlw
	JNWMQcsQ5pGV2EQqJnVhOQdpQBBb3qUBB/HpFuNkA+aWiHddzoDYl8YCAce5C1ll44oJGAhN2bC
	yglyRfwEP7NjqEwyJOLhtVczmKlaHq1DMje1ixINDjTxYCFkqX3jyEabSOJUdDlB1jujeNqT4NO
	ZBEltGVtMBjUQGweCyvNjIUeJrtAGqGuS1skn6J+WW0RcA73
X-Received: by 2002:a17:903:98d:b0:2e2:e3aa:7a35 with SMTP id d9443c01a7336-2f7723259fdmr170200815ad.36.1798496544264;
        Mon, 28 Dec 2026 14:22:24 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7ced1ae2esm73673765ad.6.2026.12.28.14.22.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:22:23 -0800 (PST)
Date: Tue, 29 Dec 2026 06:21:44 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>
Cc: Inochi Amaoto <inochiama@gmail.com>, 
	Junzhong Pan <junzhong.pan@spacemit.com>, Chunyan Zhang <chunyan.zhang@linux.spacemit.com>, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/5] riscv: dts: spacemit: k3-pico-itx: enable USB-C
Message-ID: <azLgK88XQBQBtgh1@inochi.infowork>
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-5-afedf9d632da@redhat.com>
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
In-Reply-To: <20261228-usb3-phy-driver-v1-5-afedf9d632da@redhat.com>

On Mon, Dec 28, 2026 at 03:23:16PM +0100, Iker Pedrosa wrote:
> Enable USB Port A, the board's USB-C data connector. The FUSB301 CC
> controller drives the orientation mux autonomously through its DIR pin
> on GPIO86, so no orientation graph is needed. Until the CC controller
> gets a driver the port is limited to peripheral mode at high speed.
> 
> Mux GPIO86 to its usb30 drd dir function. The group sets no
> drive-strength on purpose: the pad is an input, and setting
> drive-strength makes the pinctrl driver rewrite the bank-wide IO power
> domain register (pins 76-98), which the pcie0 perst and clkreq pads in
> the same bank require at 1.8 V.
> 
> Tested on the board: the port enumerates on a host PC as a high-speed
> mass storage gadget (0525:a4a5).
> 
> Signed-off-by: Iker Pedrosa <ipedrosa@redhat.com>
> ---
>  arch/riscv/boot/dts/spacemit/k3-pico-itx.dts | 19 +++++++++++++++++++
>  arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi | 13 +++++++++++++
>  2 files changed, 32 insertions(+)
> 
> diff --git a/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts b/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
> index 18d299b0f7fb..3a072090ae88 100644
> --- a/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
> +++ b/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
> @@ -375,6 +375,25 @@ &usb2_phy {
>  	status = "okay";
>  };
>  
> +&usb3a {
> +	phys = <&usb3a_u2phy>, <&usb3a_u3phy>;
> +	phy-names = "usb2-phy", "usb3-phy";
> +	maximum-speed = "high-speed";
> +	dr_mode = "peripheral";
> +	status = "okay";
> +};
> +
> +&usb3a_u2phy {
> +	status = "okay";
> +};
> +
> +&usb3a_u3phy {
> +	/* PHY copy selected by the FUSB301 DIR output on GPIO86 */
> +	pinctrl-names = "default";
> +	pinctrl-0 = <&usb30_drd_dir_0_cfg>;
> +	status = "okay";
> +};
> +
>  &usb3b {
>  	phys = <&usb3b_u2phy>;
>  	phy-names = "usb2-phy";
> diff --git a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
> index 94b9d6698265..81dd3702bed1 100644
> --- a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
> +++ b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
> @@ -821,4 +821,17 @@ mmc1-uhs-clk-pins {
>  			power-source = <1800>;
>  		};
>  	};
> +
> +	usb30_drd_dir_0_cfg: usb30-drd-dir-0-cfg {
> +		usb30-drd-dir-0-pins {
> +			/*
> +			 * Input pad: no drive-strength on purpose, setting
> +			 * it would rewrite the bank-wide IO power domain
> +			 * (pins 76-98) that pcie0 keeps at 1.8 V.
> +			 */
> +			pinmux = <K3_PADCONF(86, 6)>;	/* usb30 drd dir */
> +
> +			bias-pull-down;
> +		};
> +	};
>  };
> 
> -- 
> 2.56.1
> 

I have a doubt on this DT file. IIRC the PICO-ITX uses the fusb301
as mux controller, and the type C port will has stay idle if no
driver for this mux. so I think there is a node missed

Regards,
Inochi
