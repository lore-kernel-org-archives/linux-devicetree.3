Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798459704;
	b=zwTxiWXeH8u7Py9qiyB9mYU6FqvPORd/KjwdCBbs6s8qYo9M4e+EeQI8slmvzoM35Ihe
	 4GUjsPbi4aawo/e0m6f6u6UGIK/goMZEDcLCBUjxIecEbndOLeiFRXzdCOwBQw4kOhCDD
	 OubEfHHW3Iz4u+K2mAL0djfNTpnQSKn4BrU3nXd5t7awjrxJwauQDtH+6sXP4jseNWQrB
	 NIEFobwlTODH58m+4aBJvTT0oX5cTfrxOEDjOH3B8geC7dZ3K52n2vK/XccowHUANrqIY
	 TmNOWkPTwnP6N4mdJzKm+bVBrZYzWXsXlhq6Eb64xMOmo8kXRH7LiphRDcfjXj6YQGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
	b=XLV4eurclSBFBoB/SfcuoUsH4b9BhM5SqDUOgNkUv9iJx5WNw11p3T1/qFf10pQSWa+P
	 QnUhlVXfQb65I4clL9n6ce5HKHrarLfi45soozR51sCJfmXDI/DcrOplh+h1at6S8aI8q
	 kLt+BB0/M0yWnbnQMyxacUrBiV6BQqL59kzAit370Pdcyn9+5kG84ZTnzqh2R5Wn/kkSx
	 zNcELfJN3XVcUgxgPcw+tFUyN5FIkxdIfDVCHBQWjK2OhLdYJBg04x2dRNiubBhvxLIzX
	 GD5XuR0OJXsfYbPYxpgZkjSMXx+I7UD0jfKz916PgXS4rBUG2yugmdm7i0+LQYlkwpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLppBd3+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9DCA606A68E
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 12:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9DCA606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLppBd3+
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-682562fe257so1004511d50.0
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 04:08:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798459703; cv=none;
        d=google.com; s=arc-20260327;
        b=VQNpXcgAvyE4H4hNwxJBcU/gKIOsJOwYJXRwS8mgwS5zGed7nwF1PQp/yO6xWkK6wd
         Hup6SdxeJGdcuxw1aKDKgiXipc7xdkfTy3e00LNWxt0s0DcREcZspvF1yrU08iZcdwkS
         +FViGxQpkniS1nLzaF++sRKMxwKOgGGhVs7bX34x1O8QrzixRNcK5M4XApDTNxCkrMAa
         T1wbErUTEJGU7ShAKDHr7sxDHXXbTA2EJvVazoBnePMiwImTKuxrCjfLHbbL7O5bM3ca
         tgzBuaNMnloY8wpekMHK1C+kYGZ9IT1RPOVVxI1F5OBQnut6m+YAcxag3+Z6Ksn53GAk
         7reg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        fh=i+G1Abs/h3TnXRdyIkoKxvuufhhGDpf/k0ogR2j0Py4=;
        b=AhxnIsMiEAHb48jn9Wzpa5eOl66AG4T81I9di5gBG7XKCGGzbKceRE3m5HOnp04XEr
         g/4Qe6fOQ/P1b2wAVThswkEJ3jR1/+GCeFNbJWNsJdnKHmuW28E1R9jUye8XCrg6hvWF
         NXKgVXMRjLTm1leHlsX60AHRw4nFmJZHF0j+tLaxdwHCQctxyfJYZYpfAIkAsKinX6QA
         hGaj1YqKe5/FEvzkxHxNMCIvs0xkRKK6u69eh1uEfVm+tbveACHSj7k72nQqXQGqm2xw
         BC1J3aSgv9oHFCVSI74EKhUVlo/w+jpsxYICDdK8MvCYJDDKOhqaZT0VG6RzkIwW3k/X
         0NzQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459703; x=1799064503; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        b=RLppBd3++Kk6S/uoWFMNw0WnSWqNVGdebhN12IyTQ2ElSCH12Zom+/DFJ0e7+SVfJb
         ZIZImFVWX3WpXqEEe3YZzark0rZGy+ykrVbsXs9ZQt0fjeP/kQz4SeSvyG9PXl7kxqAT
         agZKtUBfPcn4AeC8gdIff1Vv0ig9R9OmGYQF2wRI7MlLE978uHI+DA+iHLLOhlYTUqh8
         oJtZvipV/Na/lZkGiqiAPQCztbbuBdRJHkrEYLA4WbVD9qkXDvXFUQizOtLSfa/AY31W
         khUzJ29ZQz9Nxrtx+1UcNig07EvG2Ql3KV2qFuXkoKKV8UQX4/Xn17yhqbl/S84C/wfN
         RezA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459703; x=1799064503;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        b=RKuGjE30yKWo7nhDBeg7pRZcTj7MnHDsf1rw04mfF5xZ0O9eb9V1vrMDaf68yMrOrF
         jLX93QYX7x0Wlx1DRmD8L89LSW8CeELV/6+2rxhNaniEHPXd/v5t3xPiz6Zq5/CKRJaP
         n8F46P9yhjqt8QZWkmhu1kZBG0RZVKHBu9ZPwHJZAxHwAvAHih7FMyW5Vhzoqi/fSKp2
         9hIDBwXfCGGUvD3ifZL14Xzd4xOD8Rjb+eylp5YelVqQ/Bttso8OWNtatVhZxmm3I7fB
         GyMfS2n+PzwfbWi3o784UmRE4/1IrUvwA5IsYVs6jFSHIJhMBVPfrmR0n6Hd1nnsK63w
         ya4Q==
X-Forwarded-Encrypted: i=1; AL+hErFTAAIRciyNyZU6uZn6GsYv1w06gFK/AeVNhMgyEONGve4Xj/vn16fZrhpVqhKmSZVTyDJi8zvnsFZk@vger.kernel.org
X-Gm-Message-State: AB4q+uEnXdxhWS2OvQt38+yICzHXpjguW2Dhmx66agYSxWRE9r+Es3qi
	Ujt/Dl93SGFNHRquchjt8fyzQaSApiKB3j1OWxYEZTRq9rgTGOuS64LPRf94M4/SiOF+gqHFuYh
	AM5Z3KooPzpFZHjeV1D3ZqUGu/eHiSvY=
X-Gm-Gg: AZFdTZfuZFZUCijQWIqbgka9ekUsnuR1lDPXJadHk+3Mej0pInRQtTfy744VBlhjYZQ
	o380p+IwiUmsQZaX4A62V0ipqDXB+cNTxxzSTjNVBfIZlyr5FBUKMV0IkQ6F33BXMt5CYPhgVq2
	cln5wYfCAN7MC8VBWERHW4/sHxo0ErKuew9bMrLLPsvn0CHnKEEKiox/+RTAN47Lnqlt0IBRVV1
	G5K3v18upqu6uZY3S8Pc1Md3dqo+VUtHlHQQuSDMJh0MoHBiqXNkEmF/z+vni5XITWWMLFkKtt8
	vlbkwmoSbpc49rJZ2SNLRktWSg78bnLbtVOdRDgrysNno1xxdSLfOUO2O3ZROdfuoceHZXlCTsm
	id6dBirSI+APijtJYF8w2uzRBgPq9e91ZXiBIbxZAUqsoZJbE5OGtN1hrZlXYLSzC/Aknfn9cBk
	I4zXxqww5/KkpN4L740Qa+OCtR8piajrYQz/g7rerp+HvKcJumOOt1BHViKmW+OMjGuwiZDY441
	40781wLc1Vhm4PSH2HH07+9Fu+x1vMhA/W5rMJhHuDv5zCaNXiMKSb9tbdVCqwo6bvFzLBhNAHy
	7XeFLtfowhXRYyCuINMjBYlvKtzdK1iMdXs82x0=
X-Received: by 2002:a05:690e:4006:b0:681:f5f5:3ea3 with SMTP id
 956f58d0204a3-6820eb723bbmr6153248d50.37.1798459702649; Mon, 28 Dec 2026
 04:08:22 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-5-b3488aad9392@oss.qualcomm.com> <20261228113320.30109780@jic23-hlaptop>
In-Reply-To: <20261228113320.30109780@jic23-hlaptop>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 14:07:46 +0200
X-Gm-Features: Aa3M54pkHcfDxmNy-8sOirGOKkkxZTpWqf2ldsrdy3S4no96dvfQP_tazPZ7-cg
Message-ID: <CAHp75Vdtm6hwy_DwNoeb0vxKgBEQRX61Ey2N_DTh9qqRsJtLgg@mail.gmail.com>
Subject: Re: [PATCH RFC 05/48] driver core: platform: Add platform_get_match_data()
To: Jonathan Cameron <jic23@kernel.org>
Cc: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>, 
	dmitry.baryshkov@oss.qualcomm.com, Stephen Boyd <sboyd@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
	Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	Konrad Dybcio <konradybcio@kernel.org>, Srinivas Kandagatla <srini@kernel.org>, 
	Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Sebastian Reichel <sre@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Nam Tran <trannamatk@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Jaroslav Kysela <perex@perex.cz>, 
	Takashi Iwai <tiwai@suse.com>, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org, 
	linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 1:33=E2=80=AFPM Jonathan Cameron <jic23@kernel.org>=
 wrote:
>
> On Sun, 27 Dec 2026 05:55:09 +0200
> Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@=
kernel.org> wrote:
>
> > From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> >
> > A platform device can be matched either by the firmware node or by the
> > platform device ID table. device_get_match_data() handles only the form=
er
> > case, so the drivers which support both have to look at the ID table en=
try
> > on their own.
> >
> > Add a helper which checks both, similar to i2c_get_match_data() and
> > spi_get_device_match_data().
> >
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> Good.  I've asked a few folk to do this as part of various driver submiss=
ions
> over the years, but it never quite happened and I never got to it myself.
>
> There are some sashiko comments on possible use after free, but I think
> they apply to paths that don't matter for the ways this will typically
> be used.  Maybe it could be hardened though so take a look and
> make your own choice.
>
> For me this is good enough!

The very similar code was already submitted as a part of some other
series (and I believe Jonathan in the Cc list there as well). Since
that one is not an RFC, I believe it has more chances to land first.

--=20
With Best Regards,
Andy Shevchenko
