Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578292;
	b=dRl23970TkpJc3oYJYsJ3wI8nZXrEIZLwTzd3lhprE10p48U0M2ecgIax9mg6G/4m7uz
	 HMOK4r/m5Ypt70kiVfqKJVx4is5eQoV0+BupWvwSRytXqIU4Wgw8DL/lSaoCHTkGgZeL3
	 2mQaEMsdTUyGuoxQ9NonmR+1pEl4m06cfJ7Lf8WKv2Azkcpd2akMo2LRc5BQyRIvW5W/q
	 2BfyHqbFmwNVUQg1g/S5RbGRyN+pDOZbiWM200C7QNM9dJAauNzJV8DryDqSVFjI8d9Bo
	 Q1+QoIxMsDQDg7ZF0eYxixtjUaFJGzgI3MB2H6+2GSf75mR+G3TsioVG3+rEJyrBjvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=+ykbfpjaQUT7Unnc0RrJ3dBKgJQbBpfd/FxzHWZS7/Y=;
	b=K85VT95bi9M1sPxq6W5TVA8BaNcSk3PbljviTbfRpQxpZ/rvhDla1a8RnrYxpXHS3BJ5
	 9mOaGG4cHi+uZ93K/cKidHGAnQXBRUiSco9KhZ4PIX7QJG1x5+NgO2YnTK/lfTzhZFHpK
	 51PMSPgtcIcnNJ+6UfdYrSbaai95AyyYE3l/FANAw03xDQMvE7lTUubpLtOovNqqdEP9N
	 ObEcBX80CXjHSI5QQYbZjnt1/bdfFcdmkGGBB6ZDFOKtEsGZMrjKf8SzlkJXPtCgA++BJ
	 upXZtGQ3MZT2oCMr4VYQks3/kC7M84YwQN1ualrT8MnXH8mALrUf5yR8riYq1PmGv4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pVpn+zxk;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B339E606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B339E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pVpn+zxk
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so15973725e9.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 23:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797578290; x=1798183090; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+ykbfpjaQUT7Unnc0RrJ3dBKgJQbBpfd/FxzHWZS7/Y=;
        b=pVpn+zxkfpM2Xtc1y4DHdXZ1S/vr32Yik553AubcQc9HGWDQ8y4HS934WrazewrJ+e
         Brw1QDXkeapQfCoPOlNvIrYeRWcuPgiUIIfW92QPiaQBP2dhrUnHbuwxGJ9NV90Vjd8j
         4AtLyWTQSTXYAKJoqqJQTZTm2Wga2GOmI08n/XmQURtYXJRpARrf5HiP7m6nJ3A7g9fH
         JC1yxhB835geyR777LL32mj4HMwxWpLyVnHU9xS25oRiMRQAo2SgySUIQn+qrNjlcFLw
         8kK+fc2YH2sdtgsw7MjBMCXZuYXnvuRlmRsplpHLX4shVtzdTu1/L03UkWhsOIE7gadL
         TCOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578290; x=1798183090;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ykbfpjaQUT7Unnc0RrJ3dBKgJQbBpfd/FxzHWZS7/Y=;
        b=u3OwCNrrd6azH5XXGpNxGZbj4b4T+0RKdgVKu1IYYNTcKYiyywdWw9oTZX4Tv9Gjt/
         Gmm/tCcTZNzF8/jp1Mt3T91YvUz4jFSXoI7vT7ZLR1qbdGrIDe4GUnSpM0sG7vMorSuy
         DaMYCvbWIq9Sojj8aJuSOM5K2Cl7CieT6VVCfOYfrjHOdWm+97MLbCyqcTFSpJvC1qa4
         CFJhv1G6qwXEXCl6Q4Q9os7UEscGqChXcULtknHEQkd4oAJKKTSU16DjuJ+1KMRvD1mV
         DE0C56zdvJf9uKzwsFrQnEOOd3VH23pPvymCiqVV70DeLU0cQxfotW/I69CmajXrP6Gm
         /gwA==
X-Forwarded-Encrypted: i=1; AL+hErG0hGTVdvxjjg/phhhGr8N5v1wl1MRouwVM8ZSnmHEhLKyRF5DQcEOKgQCS22xbzvSYhoWC2vnC2LX2@vger.kernel.org
X-Gm-Message-State: AB4q+uFd1XYqCG/p0PlWsgzYJgvtA6Ot6sfBtcQtBcIh7EVXxYNwBKZv
	TbQBSsc06MACSq2rAELm6Ze2Z72hbQmHv1R3ZGLxRcw39TRDoTkP8y924PtPCxqXX/Q=
X-Gm-Gg: AZFdTZdwP0hjbQ1LNlv6cwK9HiUMKcVLU+Oj5tlWgkGL25Cx2g/t7gvbhrDHW4C1oJr
	3B9KmU/tegb3o6UUbSrJcpHtgOM29vBLQwtHujosQChrjDmTShd1VeeO5TuQkNUQLf3xp56MNfV
	n1hqcCSRcKT0cWhj43dpLcJXoy4Xi43JdjHdpzHXF3MXQoT5fHE6MANUSeCqLkyaevbKVPyJpga
	kYzEqN3Oq6q2I9kRXSXXCQ2eKq98/+10wVTkKScmDqLM2aEGO6LnaTNofHooFSIkrzQTn1T4jTz
	+yFCEqnE51lzfKWo80iZW8iZ42DIp4XEhXV+52uRJLgF5SrqUUfQw0717xO1krqzVCfxU2tCF8z
	fW626guEuLDf2Y01h2cLQYx3c5tzlXY0fxfEIqVrCxYm8V7F8JGO6cajihYAtKeV6Pf62W0VZsT
	Wqa08GqVDL/I+bM+FiHKGzFkuyJHCcSGWogsSwKvI05jb+D0q9CXrOid13ElsdXkQCOoKwDj3/X
	7ohAnUFqzJ3YvCgcjJfC2ZMzUSydEHvAWNeH5ynATu0WXb2WRMNvsake+zhCll/OU/vm3aBZkA1
	B3H8wa1gUNhBaZB3Z7cxoWOD1gd3oDxF9e7KFL5fo9hh7YqgHKZhNNVZE+bGnzpAkm009WIeewI
	b
X-Received: by 2002:a05:600d:1c:b0:4bd:7f34:689d with SMTP id 5b1f17b1804b1-4bd9e0c085cmr58858425e9.25.1797578290109;
        Thu, 17 Dec 2026 23:18:10 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283edsm16518380f8f.42.2026.12.17.23.18.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:18:09 -0800 (PST)
Message-ID: <658e25bfa6561bf7c7eac1dcf87faed14da9784b.camel@linaro.org>
Subject: Re: [PATCH 07/11] iio: adc: add Samsung S2MPG10/S2MPG11 power meter
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, David
 Lechner <dlechner@baylibre.com>, Nuno =?ISO-8859-1?Q?S=E1?=
 <nuno.sa@analog.com>, Andy Shevchenko	 <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Peter Griffin	 <peter.griffin@linaro.org>, Tudor
 Ambarus <tudor.ambarus@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Vincent
 Guittot <vincent.guittot@linaro.org>
Date: Fri, 18 Dec 2026 07:18:50 +0000
In-Reply-To: <ayHQrCAtM1DkzFXJ@ashevche-desk.local>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
	 <20261215-s2mpg1x-odpm-v1-7-4e28d6b77caf@linaro.org>
	 <ayHQrCAtM1DkzFXJ@ashevche-desk.local>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Andy,

On Wed, 2026-12-16 at 01:43 +0200, Andy Shevchenko wrote:
> Nice, but please, split this most likely AI generated code to a few phase=
s.
> Start with bare minimum to support one type of the device (I see there ar=
e at
> least two supported) and add feature-by-feature in a form of a patch seri=
es.
>=20
> 1700 lines is hard to review from scratch.
>=20
> Also make a commit message readable, and not a Dostoevsky novel.

I thought it'd be nice to have all the info. Anyway, I think the new versio=
n
is easier to digest.

> While deleting the code for this email to be shorter I briefly looked at =
it and
> it is not so bad, but due to length it's hard to review.

Thank you for having had a brief look nevertheless. Version 2 is adding
this driver more incrementally.

Cheers,
Andre'
