Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797475499;
	b=3ouI/dz9oPVi9rs4QAmG8z5AaiUeH2xVYRCl/GOhUW8Ir84sIoKNl4Nb/BRQY+USVJlH
	 RT2o5u8VASB4btUMuZdSdkXbqEh0phQwy6kDJhLa7pZ4UF6w1TNUzuq8JKQAuUcyU97H/
	 JesZVLTjE6FQLkRz0wO/jWzjWA7+NcHJmKuh3/z81kFpZtYP6wpmlxu+Eov9P0FZGq8Aj
	 lcOy+vYrPMfuLyqxzAJ8hm3C4C4MVBWixBDS/HlxM5EfHMhjpZUdoivKBneBaEQqAFiPA
	 jn8PPRUO99t93O3LXsQVuAQuSsgpIz9sox+YRd44Iu+fnvIOKpuQvN2oTbjPWMsmzXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=u/Qa5GpHJGl32psSelKjdnB8DMYDUQIbzLRwYGdBH4s=;
	b=nzdyyt0z3NX1meWn0mVtgaFxajarkbkjqo6jtwEB0nBvoW3GmDM3U7jN/VXVP0vvxohx
	 HwGwzicRL4iYlxONMAm0l/bS7oxijkUH/iEbwCbVaj7pwpVQrbUC8oQ5Eh5pZIjxySQfO
	 NUj8N+Nb6LuRaR/1aJ43J2WJNhcFriS5lVh/9gJ4HOCUCe4PJ+EB2EU6WA9S9UxuThXCf
	 TQGJupI9KyCUeTT7Z25qZTaaXtJjBgyBqgYKa76XmF0Y20fn4s3zurI3SQPxxvfSLvwdE
	 7OYuoBhZJj5QcN4V7LTnpezOv5n+fGGUbU4FR3m1x+YzwXq3KPi1ug8mU1gVDFKCOfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kH77UFqp;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BBB7606A321
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:44:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BBB7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kH77UFqp
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so2176925e9.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 18:44:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797475498; x=1798080298; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=u/Qa5GpHJGl32psSelKjdnB8DMYDUQIbzLRwYGdBH4s=;
        b=kH77UFqpHA+qyhG2TcT7XOnm7CfJB67kG5kV+yfl3VYcRsIvyteID87u2JejSLVdY+
         Q3cUSP8XOpXclcuuuzEj7mQy/QkG9AVMaidTXhDZlOEdyzGxBom7epVAPQMWcMS4zg0A
         3UBM5FZXh1kdurfrNF3wQ2O67ReH5EmsA2UT+4D4TA8j4dnuaNqQkTu6zuchX93rccMy
         44ZpP/1MDV6FuLoLj30SGfDjgiDso9EPwJeEms5wmiv+0cGNGYpgDYgiWK9NQiG5G7hi
         dgEODoEdI9W9yZowcZisj260mY/hA+R5v8/0fMYjtltU15ZekmOteKSfo8NGkT39ltz8
         acgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797475498; x=1798080298;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u/Qa5GpHJGl32psSelKjdnB8DMYDUQIbzLRwYGdBH4s=;
        b=kM+EkM+iXtXHFS1HQl20JkRYLogvM3wHt4ABLqEbmjHdbOd1VZzBAW8l9jMzLpB7Cg
         nVkX3vfVfTJ/ux5NqAKHtr6w9HUkWWvReSLMcW4hCHqtVLj3ghG6Cp8ioKt7S8g5MU3U
         yKDrx2MjMIf9jvaX/+d6Tz2ORC536CUtdjIW8pC88mEhWFDE6XxYS9iA/jeZxjIDV7S3
         BUAUYVZIi+5Z9DkW4vyPkQvaBL39zT5R7kH249yO7FBCTDUJm0Fx8GPnbRgz9RHewtqh
         i9asuW7pbx0zm8U1S2pB5r6TEwvrC4U/4e4EFASEu/hkFyO+lDyStipQvz0ifQL8aN+e
         xS6g==
X-Forwarded-Encrypted: i=1; AL+hErFhgBNFefSn65rpe08SWmoKuXtqLg/6KCWeeM47Ioo65ldMb7giFaGLnhea7Jmb/d/lismkttCko2lO@vger.kernel.org
X-Gm-Message-State: AB4q+uHz67AEGXdK6oIPkOnqJn8PpfndJHl34hRnvWyHpKJV8wi0w44s
	oeXzSA+lOTUwhgHeGcXgVQ9oP4XJ7Up7GqUoUXmYHwERW5IfpZqG1zivyXu/bfP5470=
X-Gm-Gg: AZFdTZeTBcuH76chYY58Vu8sr3qsZQwwWCKEFkwZANdXl4SI5ox/Zy9ptKBUFPHnCpQ
	bnpXD5AZghPA7KuQENkRM71bL/Lpd8Ei+kJTivWzK0T8tb9Vmc4JIVxUyOhmjCDP/ic1FobUKrc
	XNujSQ3koUhQ9tNxXDHaWJT2c6HbxTXgd0usUfMY14y6LdvhhbB8b1EpzTcfZWKaE128kP+RSaQ
	+jBocGIicVD2/jThyV1uU2dax3Sqd1xTv9+ufwHL1c3CXFyVoKK9yXZEOk0fKOl16IVntZ5wZLA
	Dr5M039QvNFjGvr0hVIk8YL7NmQ0Xn1XQN2vq59EpaN5Fg3QGSTyQhBG571RltDxRrtI7hc3n/3
	sS2QfeHBAFWL9m81XM1eEZvfaPnEFxvlp8S+cOdAewQ2ZqzCtKb21dcECQT1BF1e19iGn1dwKWK
	daqpS/E4JtAzFFJmyyaewr7YivmGA66XUh9he/k6vFzLUNYJmSeERcuYc1MDyn9otYyYmC2DcVH
	IBm2XtfDjjGOWP0j74kk49fpuc9MjDnxmCo0+9CapPldC52j3LavTVK+b/79c28Y7lUElagKo/E
	OFKUBG0KxifQAqkm3MJNjg8TN4/AH0VZz3gDQyAWuFbaOHSOxzF3ur3qNzDxZsK4v84Sfb040E6
	6RCZ3PKwE8rTiG1PquvShXCTJGlY4Ru4WqsXvjuHrUsD3/AukSQJeSwkPIZRiGeBPxjvtiaE=
X-Received: by 2002:a05:600c:46cc:b0:4bc:3ac9:31f1 with SMTP id 5b1f17b1804b1-4bd9e139c9amr6810865e9.33.1797475497836;
        Wed, 16 Dec 2026 18:44:57 -0800 (PST)
Received: from [192.168.0.10] (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9281374esm46556505e9.0.2026.12.16.18.44.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:44:57 -0800 (PST)
Message-ID: <3ba843337e865b11718f41720c48bf9010569c44.camel@gmail.com>
Subject: Re: [PATCH v2 2/3] watchdog: s3c2410_wdt: Add Exynos7885 support
From: David Virag <virag.david003@gmail.com>
To: Paul Menzel <pmenzel@molgen.mpg.de>, Wim Van Sebroeck	
 <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, Krzysztof
 Kozlowski <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim
 Akhtar	 <alim.akhtar@samsung.com>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Umer
 Uddin <umer.uddin@mentallysanemainliners.org>,
 linux-watchdog@vger.kernel.org, 	devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, 	linux-samsung-soc@vger.kernel.org
Date: Thu, 17 Dec 2026 03:44:56 +0100
In-Reply-To: <20261214211201.1020786-6-pmenzel@molgen.mpg.de>
References: <20261214211201.1020786-2-pmenzel@molgen.mpg.de>
	 <20261214211201.1020786-6-pmenzel@molgen.mpg.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, 2026-12-14 at 22:11 +0100, Paul Menzel wrote:
> The Exynos7885 has two watchdogs, WDT_CLUSTER0 at 0x10050000 and
> WDT_CLUSTER1 at 0x10060000. Both are controlled through the same PMU
> registers as on Exynos7 (DISABLE_WDT 0x408, MASK_WDT_RESET 0x40c,
> RST_STAT 0x404), with bit 23 for cluster 0 and bit 24 for cluster 1.
> Select the variant with samsung,cluster-index, as on Exynos850.
>=20
> Samsung=E2=80=99s vendor kernel for the Galaxy Tab A 10.1 (2019) uses onl=
y
> the
> cluster 1 watchdog, through its "samsung,exynos8-wdt" variant (mask
> and
> reset status bit 24), and that kernel=E2=80=99s log on the SM-T510 shows =
it:
>=20
> =C2=A0=C2=A0=C2=A0 s3c2410-wdt 10060000.watchdog: DISABLE_WDT reg val:=C2=
=A0 ffffffff,
> MASK_WDT_RESET reg val: ffffffff
> =C2=A0=C2=A0=C2=A0 s3c2410-wdt 10060000.watchdog: DISABLE_WDT reg val:=C2=
=A0 feffffff,
> MASK_WDT_RESET reg val: feffffff
> =C2=A0=C2=A0=C2=A0 s3c2410-wdt 10060000.watchdog: Mask_wdt_reset set fals=
e done,
> mask =3D 0
>=20
> The cluster 0 watchdog runs from reset (WTCON 0x8021) with its reset
> masked by bit 23; clearing that bit and letting it expire resets the
> SoC with RST_STAT 0x00800000.
>=20
> Tested on the Samsung Galaxy Tab A 10.1 (2019, Wi-Fi, SM-T510) with
> both watchdogs enabled and `s3c2410_wdt.tmr_atboot=3D1
> s3c2410_wdt.tmr_margin=3D60`: both probe,
>=20
> =C2=A0=C2=A0=C2=A0 s3c2410-wdt 10050000.watchdog: watchdog active, reset =
enabled,
> irq disabled
> =C2=A0=C2=A0=C2=A0 s3c2410-wdt 10060000.watchdog: watchdog active, reset =
enabled,
> irq disabled
>=20
> and DISABLE_WDT and MASK_WDT_RESET then read 0xfe7fffff. Closing one
> of them without the magic character, while the other is still petted,
> resets the SoC 60 s later; in the next boot, RST_STAT reads
> 0x00800000
> for cluster 0 and 0x01000000 for cluster 1, against 0x20000000 after
> a
> software reset.
>=20
> Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>

Tested-by: David Virag <virag.david003@gmail.com>

Tested on jackpotlte (Samsung Galaxy A8 (2018)/SM-A530F) with both
watchdogs enabled in DTS, both with soft_noboot=3D0 and soft_noboot=3D1.

Best regards,
David
