Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798459318;
	b=1y/Kg8pqBaI3MLVRF9Ouu0J1TvWqnhZXe2IZKwUaN1IR3yvPUwULc+GxzxoyvOfx24Ho
	 lifEo7iq0VJcXhB7Mg2zdJnBgPeaqeNqWUuTEySGnUSodnvVhzS2ojOFuBGrBnKOlhMDA
	 CKHPAbx8ZcCsRG3P+b6D+czVKyj3LyTNxVA85zyH/rm0lEwCG8l27439ZcwcEoQyqeO1r
	 cOAw1cEFQ8WsUWgSGxmgnSHriuoYAF6EMUmnyP2DPIHgMFKMyqQzkYB/gVx7RiMK08aQC
	 g1vljsyFDNSSQdGnfLJgwbQJvkaxGJD0RlLw1dupH20af9vBvq9C5zp72GWLM7Lv3Vg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
	b=vjVeQodQcy4jGyYK+4rgigMSIvucsRI9NsonkLkfvTL8zcwHhK5KPxrCNTmhGY3li9Rc
	 v6+Y5mQcxg+pVRIClPtJztok4ZQXCxbDrFxXVudeNkI8u0Xung6SL1tgNpjb6JeAYcPaf
	 6C9Hnf3BMCD0mqm3nHlUcjTTucM8PTDMeTbhfrdZ+VxyrzWzfzsQJrelaasdjMM+2iBFp
	 JtoINddWM0nEIOwxl5XxelIa51ed1VFL/1RQU7vcKn0FFlnBKmTNIlvGA/Nprbn6QxEBs
	 QNFWxgFcGg1g2tbAtpc5zcajQTvySSmZJd0mF2HGZB+6h6ZqLu/Y5w73Fjul2Y0eueQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKARfW4+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C242D606A683
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 12:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C242D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKARfW4+
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-68215b119ddso3897093d50.1
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 04:01:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798459317; cv=none;
        d=google.com; s=arc-20260327;
        b=VbQn0xJFaaSVxlDac0/gPNPIgnGRmQ1U3fyUQYYSECBMQS9e2QTUi2SJWgL1JaaBpn
         koUaPtmC5z9w90Wq5zsoJBMy2s0WOlZymcUJspkXorcvA2/z4lmbZzZIq7577nD3vwpH
         60vlLK1iBZYHVyHpfPdr+qr0FwaUfn2xTDGlV7586XtaLkgs6rmA8YRWxEJtngeP43Gu
         D7eLncwmH2/SqX7fp9DglANPaIpJTKdRoqGD+WQ9FsuIYxkp+D1h8svD4kmgPdMZo53J
         zAjSjN94vEheDL09NC7KPqKxFHm1cl5hYuuIXfWHoIeyFqTeweeLi3FiTVRGyJgAWRVa
         h2vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        fh=K76jbRTCoSY7HDLqkxh9IfgnWO4bWruMgTZy64JR4GE=;
        b=DSlUxLRaKWj+qYCRMEF9TWtOI5vjYfM8gJCOwJD0nhm9vf1Y5tZR+A7klLMSNvAa1X
         HyuClxDfTAnUNq9JQljVWGO4AIWH7AIytzTdFnUlf/PNwCKOla8FuCSWkTXtb2eFCRUk
         8mRmrg0bnCa0bdaQcBRCfI+1sRahjJOZvAW57r3fLDTFTc0Lw1Zcx2ExfNWLRvmAGJ4z
         rvZLpaVeGwCXArtyjJTVsIcU41khnv+xIp+wpNdyPn/3TCpMmrSwS/WIVGpv7yBMqkxr
         YuXw4pRg+ABkK9QOiKxvLCKneIDsk3DB7j2fVMC69UDFi87IebJRy0QJiGprGQISR4v/
         owRA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459317; x=1799064117; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        b=TKARfW4+iXvh2pR/38q7SFDrwNykuoTU4P7XAlrhT+GfaPuvjEQJqtm40D3KERZ6de
         sClwEe8CE3E/b1xZXjHtXhXzRaB5VgBKUM2xu7Sz7GbpA2S5/P+pdwRRme4AGejBvn+1
         6gfLEA3CMfBXY31sVigg5K0WliPJcIqxhD7DLttR1oFpnhEU4VJ7DpyuMPhXcM4gaxnC
         pjcupk8O7/xmjSYmfkBEvfCChN0o6aR8elP0E9fWtSzCVrW/R8udXV1lN3OCPjCvajfk
         6Bz/s4Dw8wyB2oGsgEbkSDW8D71ilhevQ3b1pFnMDTzdNXTK5fTdWuNIh2VZU7qpcP9r
         9hUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459317; x=1799064117;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        b=mtnCPXnYAa8h9qJbo7+nJEhf1WbovOkSL4vPNMl7wQ03Td9ixply53HiqqyhUFoabz
         wPaB37uRUkZaDUTCGh6wAlTSzBuzfW8/6JAJ4zBADhK7SJ8Hb9szHD4nIgPnAGLGC9XH
         nhqU6JJvAmMjoaswVXT40MzWQ43uhy2eMvRx3hUwE+O+bDd/D41OSCbwsDFLErn4JuEF
         oVTZzbwK2nPAdswZYuLcr0ZKvs7FDXi1hgPTP40TgIMViRUWoXQbLW7fB0ScHY75+kNX
         OKSvI+3Qb7V75okwzXm5dlsKva1jDcQTsU6mn5r04p/ec+W+KGjdyBo9K1JjObAXow88
         tPBQ==
X-Forwarded-Encrypted: i=1; AL+hErH+/O8LGupqLIFNoe2SAGMZBZ+ElHPHT5HhpVlnmspkKEuSxX3Jw0DA4VcUkaZacTRRD3lO2eeuNiNt@vger.kernel.org
X-Gm-Message-State: AB4q+uHmREwubdp3TlXFU6PBDowaOfkwrViCuPrCMxXHJ4eLo51vEXD1
	ngB0ZDcLSYn6e0uUXp6RZQu6WH5AyvhoonHvonUv394IZeeJcu//xG0LrVH19uJE9FkhXelC0Gc
	6RVqF1g9LKwMjNv141O0unLZTnjjznDM=
X-Gm-Gg: AZFdTZcsX6+H9VG2DFDZ1HEPMckSd6vj8+pqCRa9s72aRBy4zLqdj1bVsSJYm+mGluw
	7YxbsLmtbsAnfJeFcHICinx+8zQi2jswFCdMacPJwrkMEdYGxR6UiVsr+RHRqSSaYslxKLDkpuC
	V+zSNcErpe+TdM9QWp5qqJeZl29/uzB/7QhB1iy3guPK0pvDJ9X4szCr1Ss9/E6y5J7fWznl2En
	HYi2cwJVyES4pU5M1M1gKFz8pjyIwS8uR7LfOtwtrT8draBkLyIkPY47m8rqJwNeoySTWTx0MWm
	CeCjDYz4HLX/EVHcpKT5DxX2x0QG2kgLugXLtMuGANwJiDf1oAU7fNOlGdHzvPK9P8clWy8isAl
	/+9yNJ0vUkUOn///rUArQShiBaHltqkb8rbHMugCy6KSoX7N8ylcai6YNXXu+TzAy8zo+bvULLN
	JE0ndYAGkbh77wExCJ6W1mFdxoPlY3Xg0QVtVvwxxlVNt74w8QhkzR8jt9iagr67TPtx+5+CGm6
	59yaTcgjtGTXIb8RDSDui3sbn/0g3o5cYE969MlU8lvNkJW9AgD3DmYOGKAIqHd0ybIORlsNuzZ
	rotFfgK2PJtWC+yeKA==
X-Received: by 2002:a05:690e:1919:b0:682:f1b:680c with SMTP id
 956f58d0204a3-6820f1b6a9amr5744454d50.35.1798459316680; Mon, 28 Dec 2026
 04:01:56 -0800 (PST)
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
 <20261227-b4-spmi-pmic-flat-v1-4-b3488aad9392@oss.qualcomm.com> <20261228112652.21317503@jic23-hlaptop>
In-Reply-To: <20261228112652.21317503@jic23-hlaptop>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 14:01:19 +0200
X-Gm-Features: Aa3M54rTrtVoq80pDXNL2DO73ViIgIvMGAanHyNvumClvFGdJ10a1ugBJRtrh8M
Message-ID: <CAHp75Vf5zCyiwsRDi4kr7WBqCK2amL0Gi68bMqP2tHnE7598GQ@mail.gmail.com>
Subject: Re: [PATCH RFC 04/48] driver core: platform: Prefer IRQ resources if
 the OF node is reused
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

On Mon, Dec 28, 2026 at 1:27=E2=80=AFPM Jonathan Cameron <jic23@kernel.org>=
 wrote:
> On Sun, 27 Dec 2026 05:55:08 +0200
> Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@=
kernel.org> wrote:

...

> >       struct fwnode_handle *fwnode =3D dev_fwnode(&dev->dev);
> >       struct resource *r;
> >
> > -     if (is_of_node(fwnode)) {
> > +     if (is_of_node(fwnode) &&
> > +         !(dev_of_node_reused(&dev->dev) &&


> > +           platform_get_resource(dev, IORESOURCE_IRQ, num))) {

This might issue a warning message if there is no i

> >               ret =3D of_irq_get(to_of_node(fwnode), num);

This looks like fwnode_irq_get().

> >               if (ret > 0 || ret =3D=3D -EPROBE_DEFER)
> >                       goto out;

I believe if you invert the conditional order, you may make this less
cumbersome.

--=20
With Best Regards,
Andy Shevchenko
