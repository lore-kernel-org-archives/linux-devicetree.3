Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.183
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798534565;
	b=2EfZSA40lfDkXZMoc4h59cwPHq7uau4H2IggNHaGDXE8vUhM+rh7PPH6ihe8nzAASDhH
	 m9HWtS2QRjO5RjYcvgtS3Wpni1XlMD3BYDMG3GCECPGlNzVn+9WngYjjjiq9GcVrzT1Un
	 DsmDtUrTeWAccD1MPAmNCIHJ3jHB/CGr7akym6sMGjg8XD4xixYReGzPICeHbC2X8W2Bg
	 6FPCqfPSmokSg9AEC5pnVlBiGeTyOxzdlzpUA8Zq94+hf3xCtiik87cJ9amMFqUjVXLvQ
	 ZEmQUL66ETtK7nm4h4Fb9GJf4cc+kogpVqQc1ZdPJGq+YFJB1344dhVn4poRto95xPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534565;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yAYS7M/hudZ4IeByLA1wK9X6/f4dWJUtRYNMk0a2DMw=;
	b=mU7PrFXjJe2W+OawoLGLo8CQEgmdO2RqTYI4ykH+KtM8uXG0fV3GZ0YgMj8MpMJj9dyd
	 RMmlPMiTZeOxEqI8SreWxkmvpPtOubX+HDsNH+sl09VbxDUb5dPXBRb2yoNOkMyPfOJEH
	 XnfA8NpNqtuy6IU11zp8qz8bt4lyPsTQpbSFKDQFT4E3yBV7ermS6pYDaAwzUUigQRePT
	 dvYlocEGEaOWXcU3kP+dORvHNXvh4AD/dqfioBGJ7uh8/YP+XSqL6eacN/vCWlHYYy09L
	 2RipV0gnoe2MmkLP0ZaZyKsZ6HDYWctrQaJOYP0tqLpVIamrHNNNS1y+gBloZis30SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vG81sE7N;
	arc=none smtp.remote-ip=91.218.175.183
Received: from out-183.mta0.migadu.com (out-183.mta0.migadu.com [91.218.175.183])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACDE9606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 08:56:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACDE9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vG81sE7N
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=tahOyoeLOLH0pYuWedwVh+Ogm5ZhrCcr6Jth7uwTnPc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798534561; v=1; x=1799139361;
 b=vG81sE7NCmP5asIqgY5sLGzclFAJs3EEPdisMU7KaAWHEWO+bWm2SHCzxXdgZNesutZlaQ1h
 BMDkOV6pBvxf6dFReC50wRGawoFi+gydJUHPo8nSLsJn+D4Vj6pe/7bXrg9bUuiWHRSj540IUrk
 tRbkUVJmTWEBVb7k4umkwwcA=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5c84b51e7f4078aa;
	Tue, 29 Dec 2026 08:56:01 +0000
X-Mizu-Trace-ID: 5c84b51e7f4078aa
X-Migadu-Flow: FLOW_OUT
Date: Tue, 29 Dec 2026 09:56:00 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: Krzysztof Kozlowski <krzk@kernel.org>, Trijal Saha <trijalsaha2012@gmail.com>
CC: Sylwester Nawrocki <s.nawrocki@samsung.com>,
 Peter Griffin <peter.griffin@linaro.org>, Linus Walleij <linusw@kernel.org>,
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Alim Akhtar <alim.akhtar@samsung.com>,
 =?ISO-8859-1?Q?Andr=E9_Draszik?= <andre.draszik@linaro.org>,
 Tudor Ambarus <tudor.ambarus@linaro.org>, Marcus Ramberg <marcus@means.no>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-samsung-soc@vger.kernel.org, linux-gpio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_1/5=5D_dt-bindings=3A_pinctrl=3A_samsu?=
 =?US-ASCII?Q?ng=3A_Add_zuma_and_zumapro_pinctrl_compatibles?=
In-Reply-To: <20261229-healthy-courageous-uakari-6a3bbc@quoll>
References: <20261226165841.95848-1-trijalsaha2012@gmail.com> <20261226165841.95848-2-trijalsaha2012@gmail.com> <20261229-healthy-courageous-uakari-6a3bbc@quoll>
Message-ID: <5B003C25-B525-4B15-ADDD-F5970A3671F3@linux.dev>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

Hi Krzysztof,

On December 29, 2026 9:29:17 AM GMT+01:00, Krzysztof Kozlowski
<krzk@kernel.org> wrote:
>On Sat, Dec 26, 2026 at 11:58:37AM -0500, Trijal Saha wrote:
>> Add the "google,zumapro-pinctrl" compatible to the dt-schema bindings
>> documentation. Like on gs101, the registers are only accessible while
>the
>> bus clock runs, so the clock is required.
>> 
>> The pin controllers of zuma (Google Tensor G3) have the same banks, so
>add
>> "google,zuma-pinctrl" with the one of zumapro as the fallback.
>
>Naming feels odd - I see no "zuma" on Wikipedia as model name, so
>probably you wanted gsx01.
>

We used the names from Google's device trees. In zuma.dtsi the root
compatible for Tensor G3 is "google,zuma" and in zumapro.dtsi it's
"google,zumapro" for Tensor G4. I couldn't find a gsx01 model number for
either SoC there.

https://android.googlesource.com/kernel/devices/google/zuma/+/eb90f286/dts/
https://android.googlesource.com/kernel/devices/google/zumapro/+/23fcad2b/dts/

>Anyway, please provide in a reply the link to the SoC patchset because I
>cannot find it in my mailbox.
>

As far as I know we haven't posted the SoC patches yet. Trijal has the
initial Tensor G4 and Pixel 9 support here, including the pin controller
nodes in zumapro.dtsi.

https://github.com/Trijal08/kernel-mainline/commits/zumapro-boot-1-initial/

Best regards,
Luka Gejak
