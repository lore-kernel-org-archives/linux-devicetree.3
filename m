Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632202;
	b=XqmvwDDTOYyeMWmCoh2SBtZSki2a6zkHvGYgFBch+pNRZlRki/ba6//7R1aRKFvm1om9
	 uuqEu+JNla34QtMmFU/lRQp73BhWhcVM+y7t2jGqEePRhpgsONEK+fPbiZ7+qsr4wSi0x
	 EEiirew45C1EsEHFZwzs2wXIZoOwWu4hrkPA0p3vIU/jiYgxXC1r5ZF+UdMPKURgXOGc5
	 0i7QfxgD6FmTGqdYLMo0TsoV/+EOYXN3LNw9Fne/ECgpNC9RojUbP6xyQm3sxEaaLBuyg
	 aTXPjUBQXAoyRFc3ziwMesPRxMLo8FeGymWr3JkYDzdwj8fQHY9Sc11XKejXokM06sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=UQFKdP9iFW+A60qTTTz77/PzMW9kclyv749AkotQiNc=;
	b=FYUNlqwS1clusw3nG47VFDfQOlgz9VrQdYmwXJsLNaR8oXS4XR+Eb7rNq6bkyI1pnWMM
	 DY91Jy2xnXppOKPyAzFfsOey0s7xdRG7KiiS0czET78KuUIGKCBErHPWYzS1L/D7VMCxH
	 lxqP/3E+o5I8JZyy6yuAFOYq8emMFvAc66m7HiAIJWsi1gFIltK0AWA3FU/Q0WEAM66wh
	 1LihjRV8T6yvykFcE3fhCkehFMZhMPXSkhBFkLZmBizaPk+486OJL4OQIcCPAwsOn12kO
	 uP4QpcgYlOfqCuQxtoA1bAbmvfP60g99QD01v97OYRdBzfbKlP/FpaXxqNqbvyqPslA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X4AizFUT;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50A47606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 12:03:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50A47606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X4AizFUT
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8eeedbd7ae3so3266628b3a.2
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 04:03:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798632202; x=1799237002; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UQFKdP9iFW+A60qTTTz77/PzMW9kclyv749AkotQiNc=;
        b=X4AizFUT7Z3J1n6wq8jncL2NJJ3X4JFhawUfuu1sZse1qr+PNRNro0hsiSB9TYprjs
         rLMr4diqiGw9nuAz2UrRSAkeEMiF61w0tG8LZFeb3oZUkfPHql5dj24PeL7qcQU+KDwb
         05nsoGx9jMo0CpT7Sb8fMeVeFAKo20cQRzg1UZQzhyqZMp62KMw2zHSkJZ5XVMzmQemk
         yj7hOGO2J9UBRdnb8PTiRAx2K8iOOj6TRgrh92tHKc7/iBdq8Gmvd0zokpLkEvR5Wajp
         lOtTsQxUkjIlQFfOh9LydAQWKJZQ3rX+923pRiQeaK/comKQ6zap0ggDdCXSlJF0XCE/
         a6ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798632202; x=1799237002;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UQFKdP9iFW+A60qTTTz77/PzMW9kclyv749AkotQiNc=;
        b=v5BTnsxW7GONjnA0QGriWomTMjZCHlt05+xCe+TOhSCwXPD+O7L558e3oJWgEpfSLd
         uqR/RiblU3l5mRv5c1LpdvnQzJ/Y5NoGaBZgRgLSii7/TM+wLha9zxibJVxvBvuF0FE7
         FFpUGR0/RQvYmOmxTaydI0xC66oQBb7C/eWcS8nKykUXCi2S7cSZfFW/gEVn5Kvv1yAI
         //BFtI4d1j9hQnQVufGRI/PS9VIIOdMb9HbfT5tzcrRslsDU71961uXaxJDTsIh0tpYn
         fAW+1sIPdtzLeFDwb91BJLDNNvaXV7cYqZ/6EQW43EluTb6ozZNpEdhUnSgJn24HVFT4
         88Cw==
X-Forwarded-Encrypted: i=1; AL+hErGt0COtleA5oVmQo8h0/3j1DbYj5KL6sjNsWWoBMalkhQS9fvQT8EH2pbO22E8WGi/ISoYFn+gMWJ2L@vger.kernel.org
X-Gm-Message-State: AB4q+uF2kVwJuX7AOjhfQjfFPppD77A9kkh2GDbth7Tx1z5lbSjdDvER
	K0/kMnvamy9KxXeNNahPWO1ofM+m+8y/PDT+FD64TqTuFjF0xCWet60N
X-Gm-Gg: AZFdTZftdUmJrhVpKfchWok68mxVpPIHIBJe8METI6CTt3ahhuYiJQnY+0wKer4bT0/
	7YUAQ/yGBX9qheSQwQ+7P+ke/HV665CPhhMYNt/IppQwkxrY8EEIZCEt4O1MvHB2T5KBJQsThFJ
	HxArGg7ycwRawXJ512Ma2TDhKUdn9yCpqFkV8CJ2cizsFoed3BHDWrAXBgUs3QwDxPLkmwDJ7XH
	s5TCt/n0/Di7/x2WspNYEU/1ufBGcU/r8zhawgUtpku4srS2+PNYGE9LaK4zuu+LSxGL5Mlh11t
	u0lRtoN3r+ucecH+gamuh+TUu3n1A7JEagqtsZU0JBRw/oJiCeAh+XZkZT6W0WAfKw7WY0tv86w
	3uEUgJvrHnhy702CxRr0VA+9qBWy67cUX7AK01ir2Dlc7PPLiizUcEE1oF18clYKUmdsdDPxLt0
	tUh5Yw8bmDbZf4e1PSYTYt9V0oW1KLle2qwx4Er21WQcqjrmVpT3dExmb+ocqBX3WuxtJEkj4d9
	bmqGXXPvMDua9oS9uQGygunpHEx/Dv6n60JI6nKoVfwH56j+8fXeDtF0vpQY60v5CalF60ph+Tb
	N4AdmHYfWvHKOb9lXe8wBVCj2G37TKlQjW6wajhXV118sltdtw==
X-Received: by 2002:a17:90b:2749:b0:3b3:c00e:56a7 with SMTP id 98e67ed59e1d1-3bbbb7d5318mr17049803a91.42.1798632201681;
        Wed, 30 Dec 2026 04:03:21 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcaa9cb2bfsm12038823a91.3.2026.12.30.04.03.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:03:21 -0800 (PST)
Date: Wed, 30 Dec 2026 20:02:44 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>, 
	Inochi Amaoto <inochiama@gmail.com>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>
Cc: Junzhong Pan <junzhong.pan@spacemit.com>, 
	Chunyan Zhang <chunyan.zhang@linux.spacemit.com>, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/5] phy: spacemit: add K3 USB3 Port A PHY driver
Message-ID: <azTyEARkeDs4jrC9@inochi.infowork>
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-3-afedf9d632da@redhat.com>
 <azLf3PPkPsRtY9p5@inochi.infowork>
 <918fcadf-53c3-4558-945f-4f38d5c26225@redhat.com>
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
In-Reply-To: <918fcadf-53c3-4558-945f-4f38d5c26225@redhat.com>

On Wed, Dec 30, 2026 at 11:26:24AM +0100, Iker Pedrosa wrote:
> On 28/12/26 23:17, Inochi Amaoto wrote:
> >> +static const struct phy_ops k3_usb3_porta_phy_ops = {
> >> +	.init		= k3_usb3_phy_init,
> >> +	.exit		= k3_usb3_phy_exit,
> >> +	.power_on	= k3_usb3_phy_power_on,
> >> +	.power_off	= k3_usb3_phy_power_off,
> >> +	.owner		= THIS_MODULE,
> >> +};
> >> +
> > 
> > Shall we use k3_pcie_phy_ops in phy-k3-common.c?
> > 
> > IIRC the type C phy and the normal phy share the same backend
> 
> Hi Inochi,
> 
> The backend register init sequence is indeed shared—this driver calls
> k3_usb3phy_init_port() on both register copies.
> 
> The phy_ops themselves cannot be reused directly, though. The common ops
> operate on a lane group (one mapped base with lane offsets inside the same
> region), whereas Port A has two independent register regions (two reg
> entries 0x10000 apart, 0x200 long each). 

IIRC, I have left the room for initing the type-C phy by registering
two groups. Is that possible for you?

> Additionally, the common ops only
> implement .init, while Port A also needs .exit and .power_on/.power_off
> to manage the power-down override and the LFPS RX filter via registers
> the combo driver never touches.
> 
> Because of that, the driver keeps its own ops wrapping the shared init
> sequence.
> 

Good, this is fine for me. According to my knowledge, the combo phy and
the type-C phy share the base things, maybe you code can go directly to
the common ops? So the common thing can also have this feature control.

Regards,
Inochi
