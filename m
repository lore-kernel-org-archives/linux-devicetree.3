Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797742240;
	b=IMEIL1sS2L46hlTEKzE+bnk6aHAU/wX7+kBfR+C0f4c4mZY1ETojJClPLUHJ6bMakG3o
	 kMJkbZuzy+SK7A6PRtlVFRd17UV9jSBwGtY2hb3/ibMMVY7s+9DRiijgqaMnOQc9lGAbH
	 T1Ig0Y+GXbU7HiDGGHEfxqC449Gs3D4MoQucafOth4v00H0FLnqTQV+8nEy8EbuIdpbzE
	 QAC6szOzwF1ObCXqsPuJYz6ovz8MwDQzV/3DwzyL+fnfydOxaJ4mIz2h3gRW8TvqCx5EK
	 COKlNI9YVI3qfgWfy1QBQ2oflfVVbZ3PN6pFykgTx8QcnkUgP9kBe1rotsqRma5I2YA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797742240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sPJgnHNdVG9Up6/efCheUnIbGX+e7ACNVljMVEIsNLo=;
	b=teNhGd5+xRaUP3Bik0dGYHHAZrysa93DtNhH1ryL3ivekG3Ng9Z3L39nr/17SK2ais2W
	 bOZE7/znuEThDeBZc6gz/HwWKQ5R6rrVSMvbKCW31YlN0hQ2TRHtBXsEIgYGI0cmHGXeu
	 HSynDRqiJUw+l+bUFIG02JkxUouhhMqu8W+1+8cf1qURzgV9ODsdETdNFl3gIZET/OFXc
	 Fl0+CZ6dpbeM0kSpzqVv4fDMitHJvWfRgBLIecem2YYi2bUIXKDoew6lYWuglcAQZQIlw
	 lAIhBDy0VhV6g4fJsBvKaz6SChqhwBpKgNesoyC6JDy/4xIrJIXbZPcC7k7Mb9K6PZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z6sQ4hUS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B40D606A325
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 04:50:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B40D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z6sQ4hUS
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-681edb86d64so86020d50.3
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 20:50:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797742239; cv=none;
        d=google.com; s=arc-20260327;
        b=aGFZ9X4pQ+Gzx+2HOGnZJKFotk5CrWnR6XVrmmwwOb5g+4cs7CMqNI81HsqlRCE2bl
         CRpL9uLGXMXNVvVGc52iDVSpjgACelROLOQdotBnndJcBlSrk6D/TTRYwZ9ATMud+I3a
         4C7EKfn+xMlpmLhEH5Qwo1IrBNvouM/Cr3apzt66cIUcvSiAqsOAoksAKelFROQp5obc
         Bl7Y8vT9KSO5cR8tVo6STsyJLYEDKd5PCjKe86SuvNaYOqWW43XtSGfNpRRyYJDBLK3u
         6oKMIIupDrZRXcYkUa6cEo9r8DFqaBU4/N7hhP/4B+LoONfVQTEztq5Go0OtI6UYnKZb
         DOvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sPJgnHNdVG9Up6/efCheUnIbGX+e7ACNVljMVEIsNLo=;
        fh=WaaraRnsrivD476Y/ITesjWCqDkv8vU2Tcq2uBnSKkY=;
        b=gPVrSjSqCb0ZoociHmkF0OsH4PWD0bnMjPVxojnDnQCEYpMNNCuRAAUC/8uYbBTAS7
         eSiOyW7sWGjDWeBWPOu7ph+3U+84S+YlDHsuFVfTGoKLL3Voo9qgLFVs3XKTro3kqJBg
         uVLM8oeEOq+dzUNQlTpPZwxZBu3Pv6GE3AK1oVAi0XDlzD5U+iV8zoIeWrCCtcaEU2+N
         jQm4HYV4xTsGZPDJSX8zPa6uuMt1TlT9kYHFHmbEOW2yWld8wkxUDC/2ddpu7FUsx7kY
         4wpTiYbF27AnqCI+WOUj6H5a06OUemB84ueyBTDxh+ypnGfcX74Po5zenmkKN+BwbUMa
         UTVA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797742239; x=1798347039; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sPJgnHNdVG9Up6/efCheUnIbGX+e7ACNVljMVEIsNLo=;
        b=Z6sQ4hUSKzsX0abbJoG6Q8jH7585RyJf8UDEJHo3rDdhnCfMxWCcDwhl6Meoae5bE6
         S8sek3WGCsQJaNmcbxCv8MGhHjlbJ9auvDlsAz3cXIqhBciTp4Ux0FAjOaNRGFJWLtRx
         LgZ2BuLnHsFZ0U2W1yGUp0k/SUHgUbDVkZVsZYauk1LbsZYtpTszHT/VV45Nmuxpyhlr
         /sSEg4E6cJR2hqIhUnK/1fwDE1S+Myn2SwYcg+UCA7AdQPDCj+t4MU1C+9MkqAZa3Qhz
         RQT6mKpYFq1IBcUVv+W/qD6bFIWpCJF8vRK/cQkmCYu9tC44uZw92400/uAljnomTttm
         tnPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797742239; x=1798347039;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sPJgnHNdVG9Up6/efCheUnIbGX+e7ACNVljMVEIsNLo=;
        b=YYVNXrbq+iX4v4nUBm/EJo7pktf+t1vCdyUKG8Qha5Mb3D8VNN4N47CEiso6vcXj1h
         T1ZsyqWwxtExywwoD2ZqdExO/WwAgbGjvt6FBVtR7gfC+Okpqi/ZcrIiymwUVNJlWdSN
         0Q5fQl1/dZc9L4KJRmYhDnKE76JcO8NUq55eOFirUWdAzV0v6h+EFpQBbi7qpyN4syvA
         QtzLYh/xBp8lIbTCN6l2cNJLgPO8JOMhK14CsykDlGsKOG/7eAjq4N/4JEdsaRe0xqWG
         4wz3/p2T2l3EJGtUcQiZ2ne6Ufzu9FJHgGvv+10pqqhukdxonmIeAm3ZMJ+4PsvxZurG
         4wdw==
X-Forwarded-Encrypted: i=1; AL+hErECPnHRG6O3n29A9Uasog1dqydcH1RaRLAFWE8TuqsIwq4MGtWyggclguP0tDayap8Py7pO2LcIHO6a@vger.kernel.org
X-Gm-Message-State: AB4q+uGFVoOdZh3LmKXnrSK3jgks+pIBbQNjeJ8s76A58oZwzFnXlOa6
	Ad0Xx48YXHObsvk/4p0wjamMeBm3bEdMTUd4y0qwgKJ/lVSG/+PsFN7kmhMcm7AY9legDQHLSFX
	WpUqcHCJ55zd5TrvETaHBMJr5hoZ0sec=
X-Gm-Gg: AZFdTZf9GbxsE/YDxnzaWcYproDYBtyqBslkZ4Hqn0u9OTkM/vQrlI6nuPQZPfp1zbI
	SDd3ZmT8G3cQIWgeO1OyIbjs5qjGofgM9uFf4skCVlb+vP17zP8y1JdnWjGE3YMM2KYyHjYLQYt
	4dn9a04fK5O+p18E2Sfv86rOGuDeSRfCtHXftbFcoM5upygXzAmAnUO678A5LXPfL11Lqd4VhcH
	wSSGajMp+lCdUxd52CCuksA+1LZ/sUR5QT3E1siVZbLOd1WUKsezgFcMFXBFzEB3dSl4K2wq6EW
	PmbK91PV6JXzm7Irwp3CUTFVBBeXDincx6sfrCLHCdwGvTTX45pQSUovCEhSrAsypVl60TgzV/X
	AtIN7MO9SJvaGDgpVVhdES6PJUfifAcZSJ7RiSF9MLKKRmprCjNqFbIODRNnJIzcIZC1vndNw9j
	ayqfKO42qaXcGJQ+1HdFnC4wpOtxVB0PSVnB8RQ8BXaLBNVR3JiQ4=
X-Received: by 2002:a05:690e:814:20b0:679:ab08:5285 with SMTP id
 956f58d0204a3-681da904a03mr734010d50.82.1797742239540; Sat, 19 Dec 2026
 20:50:39 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205-tle493d-v3-0-19fc44f81339@gmail.com> <20261205-tle493d-v3-2-19fc44f81339@gmail.com>
 <20261206235153.6fa0be86@jic23-hlaptop>
In-Reply-To: <20261206235153.6fa0be86@jic23-hlaptop>
From: Viral Patel <viral8854@gmail.com>
Date: Sun, 20 Dec 2026 10:20:28 +0530
X-Gm-Features: Aa3M54pUbzZWZftG68OwBfQUPwBMD3g-6ouowq4Kvrk_xKZuZr5vLaDUfoDNhDw
Message-ID: <CAFkCdFz6-X9zJdpj0KtjbDL0HBDkx2A13iOy7-m3ZfB4eynYFw@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] iio: magnetometer: add Infineon TLE493D-W2B6 driver
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Dixit Parmar <dixitparmar19@gmail.com>, 
	Victor Chernyakin <chernyakin.victor.j@outlook.com>, linux-iio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, 6 Dec 2026 23:51:53 +0000, Jonathan Cameron wrote:
> Please take a look and reply here with a brief answer to each one so that
> we have it for the record.

Thanks Jonathan. Brief answers to the four Sashiko points:

1. [High] The broadcast reset in probe resets sibling sensors.
   Valid. The user manual (section on reset) recommends the reset
   sequence after each power-up before configuring the sensor, as spikes
   during power-up can leave it in a wrong state, so probe sends it.
   But the 0xff/0x00 frames are not addressed, so with more than one
   TLE493D on a bus (up to four with the A0-A3 variants) probing one
   puts the others back to their reset configuration. A single sensor
   per bus is not affected, and that is the only setup I can test. I
   plan to handle it in a follow-up together with power-loss recovery:
   when a measurement times out, re-init the sensor instead of failing
   until a rebind, which also covers a sibling that was reset.

2. [Medium] No I2C bus lock across the reset frames.
   Valid. Fixed in v4: the four frames are sent with __i2c_smbus_xfer()
   while holding the I2C_LOCK_SEGMENT lock.

3. [Medium] A torn read is possible with clock stretching disabled.
   Valid in principle. The driver waits out the typical conversion time
   and then polls Diag, but a conversion that finishes during the 7-byte
   read can mix old and new bytes, and the single parity bit only
   catches some of them. The fix is to read the data once more after
   Diag shows the new frame. I would like to do that as a follow-up once
   I can test on hardware again, unless you would prefer it in this
   series.

4. [Medium] No power-up delay after enabling vdd.
   Valid. On my board vdd is always on, so I did not hit it. I will add
   a delay based on the datasheet's power-up time in the same follow-up.

v4 has Andy's changes and the fix for point 2.

Thanks,
Viral

On Mon, Dec 7, 2026 at 5:21=E2=80=AFAM Jonathan Cameron <jic23@kernel.org> =
wrote:
>
> On Sat, 05 Dec 2026 12:51:25 +0530
> Viral Patel <viral8854@gmail.com> wrote:
>
> > Add a driver for a 3-axis Hall effect magnetometer with 12-bit
> > resolution and a built-in temperature sensor. Communication is via I2C.
> >
> > The driver runs the sensor in master-controlled mode. As /INT is
> > combined with the SCL pin, the interrupt and clock stretching are
> > turned off.
> >
> > Communication uses raw I2C transfers rather than regmap. Once the PR
> > bit has been set, a plain read always begins at register 0x00, and the
> > register address byte of a write also carries trigger bits.
> >
> > Channel data can be read through sysfs and through a triggered buffer.
> >
> > Datasheet: https://www.infineon.com/assets/row/public/documents/30/49/i=
nfineon-tle493d-w2b6-datasheet-en.pdf
> > Datasheet: https://www.infineon.com/gated/infineon-tle493d-w2b6-userman=
ual-en_dc6d4e62-cde1-4d4b-87bb-c3368e25e35c
> > Signed-off-by: Viral Patel <viral8854@gmail.com>
>
> https://sashiko.dev/#/patchset/20261205-tle493d-v3-0-19fc44f81339%40gmail=
.com
>
> Some interesting comments.  Not sure there is much we can do about all of=
 them
> though given the unusual nature of this device!
>
> Please take a look and reply here with a brief answer to each one so that
> we have it for the record.
>
> Looked good to me btw, so with those minor tweaks Andy asked for v4 shoul=
d
> be ready to merge.
>
> Thanks,
>
> Jonathan



--=20
Best Regards,
Viral Patel
Cell :+917359748089
Email : viral8854@gmail.com
