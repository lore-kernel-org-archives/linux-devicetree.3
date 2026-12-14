Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797266814;
	b=krsztl2skzS8Mq53aHAZZGp4EBL72K5I9yXNy5XKe+mgQqF8DTPWZOFtp70iu5BjT+7V
	 H8/gEDNOdXMWHkHz3vInyfnDc0nOUunuYSPkrVmlj/HWtA0wuDDxtXYCbbGbJctD69dFE
	 Y3Ypw/JU9Ic1sfVYkzUsOK1vUXSR7wGV0MVoIQBi6TqfV3JIOlCQko77sO5EPPe7Xp0yn
	 QO68EJ9+RKytbwbrhTtINwvHxLPt6l4VtA9PJ4NBmpuCsexwM/P6tN6BvumGGgLmzIckZ
	 jTOJITTstlkqmcfg+VobuWwnwhUrVwz/FhfA+5iWlnjwGwNHq9YT2tOfx7jbTXG0RjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PzbWajRDk3cD6F4ff9Pqjd2kp5xrxDqCgMYrwBQxpeE=;
	b=ytxPUoJ20ltLX8bWy+jgYRcbz/ZCAlfO7ZzqB+2gBWYdW6knpGMtYnN3zvic1OeHsAue
	 9QRoWsF804mvVmfCKYUpoEwvtc+V4DZsQrC/A0AfcjcBLOuD+qRXmATYRN4eQaBGosRfe
	 ybhGAmgxs3HsxgrgHuUAyiLCqNUGWyohvPmEs7JOGl6a0HqfNrtf4oozBXpuVe4m0qDRe
	 fsrxub0CY0q1E9vaUUKbQcDGOfzVKqeEY7qXvOfjeqVAzPsAaY1XOxQMZrhCA3jpDa+yx
	 Wjdkq4Fyg+kH6u3SeDk9EdPjS/u63q8QPbC8G8jtuhp4HYTwUVzhf60e0ELswfyTmRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDpvsCkv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D578A606A68F
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 16:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D578A606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDpvsCkv
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4d26094beso28817377b3.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 08:46:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797266813; cv=none;
        d=google.com; s=arc-20260327;
        b=Rqmg9NIcLna2MssCrYlER6X2Lo+Ymlz8yAyS0pN+jFh5/YtcUXzj0bb4tJwnkmiyEo
         1kWZW1DNdI9FAYU3ZvTc3YMQAOrZI/xUXASMfk0pI9LWTvo4ZpiB8WOhkGxTAPxetxRL
         eObLgnN95hmcxIGYQdrU5ZzpxaqtxVv/+mntqQEBD3CSL8c1sD0tvHtMjH+yToQUji0I
         WHkN6nWqbf4vvTWKyhmWyR0gnEv+uz5aeLPcUVHSPf9bPgPiJzAVSroD0fAJT7b+C9Tt
         2+RxeW7zdOBD4+LYZaOi0dS0NTzHLqh2HvgGY/K6aZNPHiTl1Ong42IIx/6DXGfztlOx
         FC+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PzbWajRDk3cD6F4ff9Pqjd2kp5xrxDqCgMYrwBQxpeE=;
        fh=pWgG3uU95hanyJV1Qjh11O8PbUMvNvRyFgwVSNmIrE8=;
        b=anzahECkkfg92yKVhyBx4ut1AEKUH1oMO47aU5EglZxerGA6QrQ2EdEg0JHVWPfaJz
         mjG/3MFPxvrMI6zCK0ySaFF0F+jMME5pyNrYjsFyF5V6x1e0OSFA+7rJ0asLzXHS2I5A
         aS52ATJ+QHS/fH4BpeQHtd3KJZQiRgy1tbbqH81Lct1/hZ4Fb0Kd6TMwvSLU0HTMTJSl
         n+Iiemf3MKqwrN1uFYRlXaSSAH/Bj/ZWwm/BleNbGXOuIk8siHgOsJW6PB0Xmp4HScUM
         mLIfkhS+8bIK6QSKdogR5z4d/ADtzv/6oAtZnAiFbZfIJBA24CS5aS+B/Bj/0YrDKu4T
         bTBg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797266813; x=1797871613; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PzbWajRDk3cD6F4ff9Pqjd2kp5xrxDqCgMYrwBQxpeE=;
        b=YDpvsCkvlZyHT7ytbfdN6reEfF22r0RPmREFzELTomciU9Cw9cKXWSOG/ndJpp7fze
         4t0OETyrvXhvURU4NKrfERW7W6/3hLnJjNZtM5FGBe64tgT1mKAAi3pJGDym9sHxKkym
         LFkbAv/SiHUoI+43CIw8V7uVtaG8r4SljjE5A299pMg3jz1HiiCTSamDRjg2MXyHUsVV
         RTfR6TLm8xK22kH8K69/CnX0ejdSJOU+hItR58gPq2z6X3KT0Lg8e520ffu1QeUNipEN
         61Pynglf6w146vyobHBkAz6GIRkcsBNZKF6yloYHq230pcpYqQeOFSl50qFqgS3aXPL4
         fBQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797266813; x=1797871613;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PzbWajRDk3cD6F4ff9Pqjd2kp5xrxDqCgMYrwBQxpeE=;
        b=WynG0neCAdxlGugb47dlE4zT4lswPMfWBb3KkaTXKO+zNPH/c5B7NWMVqbLORxt/9M
         rjEjht53F6dwkvad6oIpbnGY2xy5GPoM9JSr1aeRPoR6PjxMY5fBTL08pPJtQOl+K5Hk
         58s3hfBTfaZviBSMcnjC3KUp9POLxtd6U+Gi9Qwlem6xEZtAt8NYS8x6aQdSXeHJZIuT
         u84DREx1ObuvEqaQy8/lwKoSUEkK4uPFxvOA/cLlApW8tvZ2erDitisEgjlZMCfO7bBA
         fZrXypBUPaAtJD+8rtz91G+aIP2Rl5TeNTLzrjMU9S5HReg/ACfeOwejVdZWPaEuqR8E
         W3sg==
X-Forwarded-Encrypted: i=1; AL+hErGP5aKfrc1uHfBZH8zCgTB1P8uUBBbq2ibdAo5JFWG+Xpk2pM5eIg1YzagTmIFeuzpgjQTH8xbLSEnX@vger.kernel.org
X-Gm-Message-State: AB4q+uHOtZSw8pScQPBuA0Sz1SO4XfGfg0Dj2K5XaM3KMoLxd6W0BrEh
	Di1RMAumtNRkMD1F+outVZJpf4j0oacASMi+s8Buh6zF8Ac+xXKD67jGLCUEIckvfkQddPCmaO8
	O2LvERwrrkS/KDa8Oat4exSTCU0SfGG8=
X-Gm-Gg: AZFdTZdgi3a+CPOmB1ccNS6vloP6HO7QFh3V7YoC2vHNyk69eaLAUWYVTxohks+tKDO
	ev7D5GRR6/b5KuFCn5lDmYXP8xqhBqrRR8X077DfTq6Ds00RCRczqzv3Z6ODh1jX2Vd2GFtEGbk
	j7UpDDJqfDQ+jTs8zdhvZI4wLH6nOFFuyVRyRGVsIJaufTs4qte4PhMAkaPTGKuwb2fXVuw0P9A
	o+YSS8WsHhosnDucY3ZeWZdRoJMCwO7Gn0GTpzE72RStg9Cbc29t5cIBbc91eYOtaIzZjAT1ijp
	tpJOrq+oZuhlm2Fm17ZlmK3HgtDc4JZI8LrHAEgE+PObK+qg8EIxwjRewN/YCUhGs3aIz/XcLH9
	IAsyRHk4Q5P9ANkQ9DI/3HmP7qSm2ktDOMu01DZtzvCvgM/rJ8frbmUzsMeWVdih9jOTsZxxZwg
	T9oVtuCdrPpprnoBlto6HnBKQ/6QGi58uPgwbuYRfpvbq8SbeCXo/9iCYZJeaRkysUSvX+m+RTk
	UPpUY6um5d9SH/2lyFVt8/JJk6WaN5GvRlFfRNVxrJV3PqhiJlH2Ctf5csSXw==
X-Received: by 2002:a05:690e:12cf:b0:680:490a:47b with SMTP id
 956f58d0204a3-68064381918mr3734813d50.15.1797266812718; Mon, 14 Dec 2026
 08:46:52 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-b4-bma530-v1-0-4fc743693cef@gmail.com>
 <ax_NXTnmzUnV3o9g@ashevche-desk.local> <6fdcda10-eb60-40be-9859-ced11c465597@gmail.com>
In-Reply-To: <6fdcda10-eb60-40be-9859-ced11c465597@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 14 Dec 2026 18:46:16 +0200
X-Gm-Features: Aa3M54oA_xXyPSYvjRE99LGzyokmklPYAGEB2jkowyYsuWNcFvgDhnoRRijEZWk
Message-ID: <CAHp75VdaCCy2AVqs7PZAbYSSEBOR-83_ikCJqM-HHCrDjSPzmg@mail.gmail.com>
Subject: Re: [PATCH 0/2] iio: accel: Add Bosch BMA530 and BMA580 support
To: Haipeng Lin <jimmie.lin@gmail.com>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>, Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 6:32=E2=80=AFPM Haipeng Lin <jimmie.lin@gmail.com> =
wrote:
> On 12/14/26 6:05 AM, Andy Shevchenko wrote:
> > On Sun, Dec 13, 2026 at 10:13:27PM -0500, Haipeng Lin via B4 Relay wrot=
e:
> >> Add a devicetree binding and an I2C IIO driver for Bosch BMA530/BMA580
> >> accelerometer. The driver currently supports acceleration, temperature=
,
> >> a mount matrix, and selectable range and output data rate via direct
> >> reads.
> >
> > Why a brand new driver?
>
> I considered implementing BMA5 in one of the other existing drivers but
> none of them seemed a good fit. BMA400 samples are 12-bit and the data
> and configuration registers differ (BMA5 samples are 16-bit).
> BMA5 also suspends through a separate command register.
>
> BMA088's accelerometer is closest but the data, configuration, and
> power registers are also at different addresses (0x12, 0x40, 0x7c/0x7d).
>
> Folding BMA5 into one of the existing drivers would need separate read,
> configuration, and power paths, which wouldn't share much with the
> existing code. If you had a different driver in mind that we could fold
> BMA5 support into, I am happy to explore the option.

Keep this summary in the cover letter in the new versions of the series.

--=20
With Best Regards,
Andy Shevchenko
