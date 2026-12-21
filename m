Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797876745;
	b=aheG12JlHBbnSFDVBbyv5leCvHFxMSsjoM4vrifpMM0qcE+4HkqLZP4RmWIrmkXfGhVD
	 T+JB6WIKwxonhzpIy/XQHVVd50aU06yvX0yATKbpUqFseyUWs+oWFrLkx5blJeTA+Ja3X
	 Mc+Yi07VDJQrNtKhmqh3yPjVHG0GPnMldWr/2lmut/0PzgtaP0KHO+1rme//aXGH7xAgQ
	 r4BwvmLCfpy1s09UkUN8s434l5M3XDjTF1brYddpSG8CHhr29PBoiH8hxUhiw5R3T40DW
	 6J0WR7ofJtd8ELAwyO6sidN41+hNk8nZzGvA44dk7UohTZVd8pyM9KDm3Tmx4F9QdPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sWM1SaR1OTwZjiFbPzCwtw68zBcn3U839eDG+uW/lB0=;
	b=pl04ka7l0SO61gyhuCBo4uUHe2l6Wa8w9mhJlrChYZhqJxyS+gVRxGnILzadfNWN7gHz
	 hSxdkeJY5yztgG1q+wuJyhF9ilEFPSnmoQBtTZFqBZrWI2V3FtCkJOSQS770paCmhj/kl
	 YWFSoGHnXHlX+zQhuLq74d50dkAMMN0FtjGzqG/XUnWa8pBBuPgo5uwsocB0i/rSXUmQR
	 WWInrebETjOWKZ2OpXwDJoKJfZWvmJ/2Fb3M4MAFxDZLMeB4lGZcxNOoQyzwbC3BzincD
	 VrxiEUTvGow6/QmoPBKu7r1H1wBCSau0V3I0Cbv2Ada3KzgpNUmIFXfBf9p7tROnbIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wMfiV34b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F21F8606EB0D
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 18:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F21F8606EB0D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wMfiV34b
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-681ed1a6cf0so108084d50.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 10:12:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797876744; cv=none;
        d=google.com; s=arc-20260327;
        b=KznaidKWYN8Ar/K3o+RWhTGzIWUJQEpClUcgPVj2ame3t2/VuKsq5//D1cU9ETws03
         6vI6u7u3XGU+T/wYQ+k4Sqz1CyvcTNZXuAz1scPQXdNUpoCqBFGXfToASANGGrsGTbiR
         HUy2/DoPYO0XSdSZu3rFZqd6Yn+7gOmF10/kLJabB/IEavthM4A+ZARpP67MaeVdlh8r
         lxukNZin0VXT6c+FPSnSyP746XX6SlD+5Vnq29hkzpuk2riXUPHDSAIciSV2drSLuc8C
         AXIvxD5mE5FtDSlBMGQM+vtqW5Ig/oWT7iZzmyea0tWUOq04YukvzVguLa6Xee5B+YzX
         SmRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sWM1SaR1OTwZjiFbPzCwtw68zBcn3U839eDG+uW/lB0=;
        fh=bNoQSMgze22lA4v1uZc9HGOsi7qguRqcYwMyrvBJRQc=;
        b=A1SfaFgRianTA1HtjN1KzD3psuCheHWDUHcnUC48sk4/el/aPvE2cpGQ3VALN+7T7P
         CRI9rlZt04EXk4e60FJc0ljAmzQSd3dGGm5XQHJYjdDaKl1Lzlz82J0pTS5a4IrWhH4D
         wa+RYcNlCJGJsd0diTZXI8Bx9yurR4lQA7T2O5DQMiCjfXoOEEigjzSwsnHwAF9g4QzT
         8ejn74NLdqT4Zb1GvYyavZ5z8x+BWcqZwXl1gqoLuTH5luK9Hk6joHMEMn1IGcxYSKNl
         6OrUAhDixRJBSwOrmxs8IJF29YZJPYhQr6DI1F+ZfyDr97JrFWz9xyS630Km1KomoriJ
         RD7Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797876744; x=1798481544; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sWM1SaR1OTwZjiFbPzCwtw68zBcn3U839eDG+uW/lB0=;
        b=wMfiV34blaU46OYnd6z9ZA7TUbXziyV92rBkcKTcprduZdSAVSNX/1Y1OcjpIQqOVh
         J1M7U+te9cWoBdXALqVyl047gyicfQ5Q7o7iaqa9mmk+X9Yw+gP625Sth3wk/ZeG7LdV
         Bk7IBKaWeNvAqQZurvXeE+L3sG68qYFx5rlSjMKaXnG5T2VTZyjvU6bbyHOOt8+gFmC1
         QuttjTKnCKidvuFNx1pAx/pYAQ/KPBeF+M55wQVXofp97FaroZNxvP6MlhgVK/o/3R45
         OickVtv//QGZiyZLY6DwvrorWt8QyYXkFndl5xA0au5uF87G3lVOAFo0cF5lVVRwCCQZ
         WyPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876744; x=1798481544;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sWM1SaR1OTwZjiFbPzCwtw68zBcn3U839eDG+uW/lB0=;
        b=GHf8QfLWe+RZgDyyk5WjJTpvNIwJNo+VG0nDzZXnA1QRLNR4mmauQdjbTFGKTzT5HA
         Dh7WrpeH88OTVgwdv93YXz5pre3cGGCh72o9GECz7OLmwnCXur68sHvw07zvrHd2wQr5
         VXzqdCXqIf4VuUlq2kgb/1V77cqZGaNyaZcc7apL2yIO/Ewr5/flWUSjE0o2E/yTeH7v
         4OdX1Mc5uuVOilPATAwi54B4nHcgSVBiFoooJfJI5B84QshiVwdC29WkqCBO8gGpZDfk
         VaaNRT7fOwLmDFS7WsSGkC12+yRSF09vtHlI1ZewDlVRRZ0m/6D7cWVeFxHAqtDDKxm9
         6/xQ==
X-Forwarded-Encrypted: i=1; AL+hErGu4Y6gDaLyyDEKb46UZ4wBT0DN2362we6w7kmpfEnA+dDARX+c5jUhbsB+Nx6wuh2aMapXedGutfs7@vger.kernel.org
X-Gm-Message-State: AB4q+uFmyKbPOEK9ObEU3iSQWDVAICgL8I/hyJRsskKGiOBk9Uway6U7
	09QnvSKKXd/Z7k0B7cO31NbGsfnHYczzuFmgOuAYSuGFX+1uuASl64S8GvcAVP2myqrhOTW87wt
	J/hpRXj/YFjic7fOT3Z8p2poyGLu2uJ4=
X-Gm-Gg: AZFdTZcW3iFwiev/srYFQJLZZ9NJD3KWySRuQEcHTlrSDNgV1QZXRGfCLNcimw5OsOT
	/TfNW3Eahs6cEm2qMXBxQkX1JagIZqSCjeTi0zWXqBT/Jrgt/uDSlhbX+5FfyQhKL2o8Navwm1I
	MCEqywzG4Nj8grMIUQkIW++eiUfBY+60eaTX7i5B5fYqsq/fx0C2hG52cURZSDnm5z2mvBDtOJO
	KBDc8Z+TlPA3h0BbdOT1LOAelkZVXZE70BPjcKnbSwOLE0I8mVfq0NyTOFqNzDCCV2TsnNRHfnI
	Ujgq8una3kqbwYIfcdKXwozHzCT9S1lZB3J7phgslfV+0ZCQPiYl0TwoZSXTuIIi916qt1YJIXC
	LXgq+iCtgxylPewCh1Y2wdU7tvaxo3+1fVc8Dze1P7kxl4AlHU0BtFVs6PQEGxnGr2j6L1vFApj
	a1PYejEGs1EED1Ww==
X-Received: by 2002:a05:690e:d53:b0:679:a03c:3cef with SMTP id
 956f58d0204a3-681da7b2f80mr1672883d50.102.1797876743796; Mon, 21 Dec 2026
 10:12:23 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-max17135-v3-0-812e15abee9d@gmail.com>
 <20261218-max17135-v3-1-812e15abee9d@gmail.com> <20261218162238.765007e8@kemnade.info>
 <CALcvxfH0sdgeO5ODYqEDD_V7W60CR5==WAmE0U6yYV28ksLU5w@mail.gmail.com> <20261221-determined-elusive-smilodon-b91bcb@quoll>
In-Reply-To: <20261221-determined-elusive-smilodon-b91bcb@quoll>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Mon, 21 Dec 2026 19:12:13 +0100
X-Gm-Features: Aa3M54pEEtPLoeukANnH6JowdI8UyyOyAXlY3Nbt0lF_U61iSM_m6ZSr2XBHfGk
Message-ID: <CALcvxfHqUdZd7XrFsMx4Qzgrq30zxCd-PQC-St1PYwoeTdYTOA@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] regulator: dt-bindings: Add Maxim MAX17135
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Andreas Kemnade <andreas@kemnade.info>, 
	Michiel van Beers via B4 Relay <devnull+michielvanbeers.gmail.com@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	Pablo Mazzini <pmazzini@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 12:47=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.o=
rg> wrote:
> I still don't get why do you need to express internal supply
> dependencies. I don't see DTS, so tricky to judge overall usage of it.

The hardware does not need it. It was there because the regulator core
finds the supply of vcom by name, and my board renames the rails:

    regulators {
            max17135_vposneg: vposneg {
                    regulator-name =3D "epd_vposneg";
            };

            max17135_vcom: vcom {
                    regulator-name =3D "epd_vcom";
                    vposneg-supply =3D <&max17135_vposneg>;
            };
    };

I will drop the property in v4 and let the driver follow the
regulator-name of vposneg, as axp20x-regulator does for its internal
supplies.

Regards,
Michiel
