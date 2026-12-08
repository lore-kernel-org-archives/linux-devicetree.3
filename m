Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739221;
	b=eI8cnRLN+0mpffuE9EsOHmwgXgEQCO+fBN7+Pwgy9C9A7RZxiNHGjJT54wZkm3+wtPOP
	 YQjPKo/8YR52dXWl4TgvAu41Wc9gpg3lqw4vjC3J4gHv3at+mSzBbgaNoCRYFnDSYRedT
	 D7vU9Sku4iiWMw6jI2k1si6/+n2YG92igDZ5qQCGXsaG5TQlJX7Thpgm7FL8hl6x0ucCg
	 Afb0bZkz7I8XpdfmIVWBocr7lER3VZvY7VWo/oNxWthD7IR8b5sDGwsef6mk4INkk0PAe
	 gY56Lnau5FwfB9UEhZecuhrUnQgGTjidcnXAoD0Sh+f85/qucIjk6hi7a6H9S1xdMCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=v5o5/icSIpUlTYOK7tAPvjRBxbmmALhnQ2O8Gp6XBCk=;
	b=yTZw4ZoCmvNzIGpel1G9iLuA7R0ItjR+x+Cy1mIfqyKztfUBAHaSd3otd0UHKTCcS2Gq
	 NcdG3x4HqhQYenjI8dbHfw8DYb1JAF7pqBGYRlia0qkpaH1+whBaBrkqnbNNzBuYlrGti
	 81FUUGGU8RTXiPzAT/JG2mTIErOucKJLQFajrFkxnonzS26DOXpYxtnxjvCn7TsSPR4Xs
	 ytNOuA1W3BWuJ83j3dTUpIQFs1u7IZ4kfEF55VXlaSYeG7XaLN5DFc2Vy2JjCq+b7hFUN
	 r3ESICWHagJET2r+hFrndT2thSNK5Ig1LSkpUdeonBaJxN6wRC9nhIWk3Kxuth71PJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vqRE5URd;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE36A606A699
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 14:13:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE36A606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vqRE5URd
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a357b1c649so2687789f8f.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 06:13:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796739214; x=1797344014; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=v5o5/icSIpUlTYOK7tAPvjRBxbmmALhnQ2O8Gp6XBCk=;
        b=vqRE5URdc1x+RaJjkfhcmZHnx1VVRqmmq23HTU54zt1fwde4HnaEQOo8bDA96ZvFSh
         nR2rmLQrHirbNIvPqNuk7q4mZo0z+pV4nMG9Jp5efFQU9EAXiJQU7cKvrPxxU7oQD518
         abVCVZCJygUjC1RR/zmQDlyo4GyfrL2W0Qmss+TlfeRUaAsqYY9TojXrP/S423TXtKyD
         cFL/1bZCbcvHj4eVxKXdvVIkLwDDVPUq5v52VV52De+XqzhSyDkhKXn4CTfpcnNA8eRt
         L2xZHyTNHpWU3nVHaOqgIiH0pDug8vzQvqxZLEziJtd8Te/FiZFdhWHCD75OLn3uqAnv
         demQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796739214; x=1797344014;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v5o5/icSIpUlTYOK7tAPvjRBxbmmALhnQ2O8Gp6XBCk=;
        b=zbO89BWEvnR6LDUXEQ9Zl+DEZmYAbXVdWKQ5+ncKplObpDYdkjxwxgc+JgcP/qHs7M
         7lZYV5/Qg9Mr8mgsbarmWq78yvpDKLEavoINfwBclLwdJZNfzGeIGkufSL/C0XFijWPP
         +FsgXm8BJwjBS0bWMcNrss9ZByxGsA7O/WxCxApuGfYYV08wVz7uSuXWhDOW2NHrNKgS
         dMpVJolW3x5na1vTixxJCDoCe5hjsp6Vwic/iyX9/Oraad6Wo0fP1CVk1vMIIm2jAiJ3
         /DGaop/d40ve7JZkuTS9W5Xl0dJS2BgQKhnr7a5M8vcHaIaF8my7qEkI1kg/PYR8Ew8M
         HV2w==
X-Forwarded-Encrypted: i=1; AL+hErEat25fh8YODKtX2bMPlZG4QjOKLHcEsQ9r4Jf7W2XorJ5P1u2OC+vwSSrk5qYt+zJL0MHE6faXOxy1@vger.kernel.org
X-Gm-Message-State: AB4q+uHERN05IFC2HrDTmSv2laWvpOstOeHhuuXcmQjGcBu63+vtDahV
	1og30gxSA65Rht+SimRUDkzktChhwFmVdHrSaO0iBw4/jbs3uaWdzNGoWoKiYeRR5dA=
X-Gm-Gg: AZFdTZfgY8ooIdpdH5WQhcP73392oOCOBKD5n6up7b6rl6Hp+goZhK7TLMmS5iJlT8q
	J8kiODTD9OW5dLH7s5jh5Fzi1DO4Yc6ADEw4B2SdpL4j4MvZW0yKrXf2Nf5O2mayK4uBtCJLsPp
	nl4tNQmMZxJEX7W7yQemjwbuxeMIlmlpbHAsFuijHqaCYmtOWkd5HTiw5OZQnt4qkRuFVzgC0kc
	tlenUmndHAwhcAy6iv/3iLUFLIwQtg96s+LeTNE3M+6Ss/z40Q0bcjoV7tim7vfPtlJlNsEktPN
	hp1AlQbuwnzP5uJyMvsnqpU6pxrxGmNaWpdK1v+NWFrQgzQTPy9nDOvmAjeNQgAm+PkEnMYXplr
	IHsbb1VdqYk9tEFIX6kiECemhM6hugyBVaJevZkkjHzRiAngLmboJsQ40VfGZZ0hDTuoFjr3z6a
	Rj5UOOdc4xth1o2skwPbFZW8sn6muiP1HrpbIZCFTFjA+1hEoIbQ7yY+gp5nXK6UmbbJCny3rfP
	HeL0Km875k/3AjZa55AmfS6vWC1q4nz3Pqp8C/3KI7PGvfu3bV+i5LX7f08OGIAUnE/1hETDp5L
	+/pAQWuQIkuVM12PVYjmG7nDI7+HiP3k+js3VwLp+VmCYfcoKSajGlBNtUj1tcPMpEqzocIT88+
	DDR0QfrKNfM37VWh8J0Rw94ZY0lU+3zid7eNTa3CXCaIqgH2bqD9xnnzcwkajQncIgDFcqHaXxk
	fsr8IY
X-Received: by 2002:a5d:5888:0:b0:4cd:ce7d:f3c with SMTP id ffacd0b85a97d-4d1e8dbcc7bmr27455250f8f.9.1796739213871;
        Tue, 08 Dec 2026 06:13:33 -0800 (PST)
Received: from localhost (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17426825csm29803174f8f.46.2026.12.08.06.13.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:13:33 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 14:13:32 +0000
Message-Id: <DNFEW78WAR8L.18QG6EZI441T@linaro.org>
Cc: "Peter Griffin" <peter.griffin@linaro.org>, "Conor Dooley"
 <conor+dt@kernel.org>, "Alim Akhtar" <alim.akhtar@samsung.com>, "Tudor
 Ambarus" <tudor.ambarus@linaro.org>, "Rob Herring" <robh@kernel.org>, "Sam
 Protsenko" <semen.protsenko@linaro.org>, "Sylwester Nawrocki"
 <s.nawrocki@samsung.com>, "Chanwoo Choi" <cw00.choi@samsung.com>, "Stephen
 Boyd" <sboyd@kernel.org>, "Brian Masney" <bmasney+clk@redhat.com>, "Jerome
 Brunet" <jbrunet+clk@baylibre.com>, <linux-samsung-soc@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <linux-clk@vger.kernel.org>
Subject: Re: [PATCH v3 0/2] Initial Exynos850 ACPM support for exynos-acpm
From: "Alexey Klimov" <alexey.klimov@linaro.org>
To: "Krzysztof Kozlowski" <krzk@kernel.org>, "Krzysztof Kozlowski"
 <krzk+dt@kernel.org>
X-Mailer: aerc 0.21.0
References: <20260929-exynos850-acpm-firmware-support-v3-0-473a69fc8a3d@linaro.org> <b8270c62-08fb-467d-9cd3-af06a70ad1ee@kernel.org>
In-Reply-To: <b8270c62-08fb-467d-9cd3-af06a70ad1ee@kernel.org>

On Sat Oct 3, 2026 at 3:08 PM BST, Krzysztof Kozlowski wrote:
> On 29/09/2026 04:11, Alexey Klimov wrote:
>> This series adds support for the Exynos850 SoC to the Samsung ACPM
>> firmware IPC driver.
>>=20
>> The Exynos850 contains an APM co-processor that handles IPC messages for
>> clocks, power, thermal management, and PMIC control. While it uses the
>> same underlying ACPM communication machinery and protocols set as
>> the GS101, the exact implementation details vary between the two SoCs.
>>=20
>> Those protocol-specific differences will be managed individually by the
>> corresponding protocol drivers. However, a dedicated compatible string
>> is still required for the core IPC driver because the Exynos850 firmware
>> utilizes a different initialisation data base offset.
>>=20
>> First patch updates the google,gs101-acpm-ipc dt-bindings to include the
>> new "samsung,exynos850-acpm-ipc" compatible string and adds clocks
>> descriptions for clocks that can be controlled via ACPM or by Linux
>> directly.
>>=20
>> Second patch adds the corresponding match data, base offset, and clock
>> device name to the exynos-acpm firmware driver.
>>=20
>> There is a dependency for driver changes on clk-acpm exynos850 series
>> which seems to be accepted/merged:
>> https://lore.kernel.org/linux-samsung-soc/20260915-exynos850-acpm-clk-v2=
-0-ffad4a6b3fb1@linaro.org/
>
>
> I don't understand this dependency. Why does a firmware driver depend on
> clock one?

Sorry for the delay. You're right, it looks like there is no
dependency.
Originally, I thought that=20
acpm_clk_pdev =3D	platform_device_register_data(dev, match_data->acpm_clk_d=
ev_name
						PLATFORM_DEVID_NONE, NULL, 0);
and adding description of clocks in dt bindings constitutes a dependency.

> You do understand that mentioning fake dependencies only stalls the
> patchset? I would have applied it now, but because of this question, it
> will wait and due to conferences might miss this merge window.

Yep. Well, we have now more understanding what is going on with ACPM
clocks, which ideally need to be fixed to know what should be in dt
bindings.

Thanks,
Alexey
