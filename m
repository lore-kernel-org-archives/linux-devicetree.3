Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798800762;
	b=mpN4/qGh/861ZpSEA7cKhM3vFS3qEb9o2Q+Nh52oh2uQHz6IYO2WSS04rSna01EU8nV/
	 FYpWqCHBu+0UkZWEwrr4JOK/mbgGifLqvrHi52PrmRXgbmcYWS9uoMvDe0qg4utt3xxSN
	 9ETFV/UwqSxwPMyZ37yrbzsir7bcq+JCBHPyD7xvFkBvOcqhj2fZarwaL9iWsbzRYztKk
	 RI15jlz+kWeavWoqCYeSYZT04o8LLOy0F4UqG3yAzcwbC/8Wl7j3dMlFuXldSg2/3ygVC
	 8KNUcDMoTikTTzMj7VW66pUJwBaHr4f1V841LP7eivSkOCJ7r+3RpZVsRjF4GY0cj1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798800762;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=h68Q3T0Zco2F02s8yD0yCQUK+8OLoGnp5oIqobtVACg=;
	b=t9XegYbwoo4eY3inOHQDMwyanWgTBT/GtLdueZq3S686RRWXq1ydoFzqM0F8rasJsMjK
	 SFhVjO97WtvGwcchN1mjX6PIMEuFNsMR2l3XPbFUTezJ1JFXRA/oEFsi4hD7xnUFSdvzM
	 6nV7Ga/PQraDhAsjrSiS6Ey07Bnjj3jk0P126X/mnQCZb0P8VAtvPBlmh5Cmn+JGEjmXf
	 IXHl9r12IMUjVCiYLxGN847NlKzcijvuhBfyatdJC8SxbYCbn3AaEpEGVnV++6sEvFVbX
	 CE3HKm+e1iL/PNpEMdUQobDlB5FaSmLDGr/My23vZP20x8w6hgEQT2lH7NPquUqj9gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b="RH/sIZ14";
	arc=none smtp.remote-ip=79.135.106.118
Received: from mail-106118.protonmail.ch (mail-106118.protonmail.ch [79.135.106.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB388606A684
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 10:52:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB388606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=RH/sIZ14
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798800759; x=1799059959;
	bh=h68Q3T0Zco2F02s8yD0yCQUK+8OLoGnp5oIqobtVACg=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=RH/sIZ14TZA+7umt95Qfot53xBcOLGval+XxPgCVvhk1TlwHMPC6h5VuKYB0ofYA8
	 RVMvj0yMReE7VIb0T8F+1QMhcDb4FJZKXw2gLxE9376xnM5cl2W5vfAXcb8NQutkaz
	 vEtD1HuyLNAsytZMZudIaEV78z8y1g5BLHuuXQcIxEVnK1jpRSvzdD4DPqmlbLMPGU
	 vVzmkRKcvdpFe+UylHidqXgYscFXeqw7i29UQSc+2+7L+Yp9x8P7Q/qqJ6xugCCe/L
	 kDj+yovli+1HFKgAqkqVeSWmKcyMgNPlG8U8PaXhyOzJ51T05pn2Aw03c11l0uzDM5
	 s/3wReP3JQMIw==
Date: Fri, 01 Jan 2027 10:52:34 +0000
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 06/10] dt-bindings: timer: mediatek: Add MT6763 system timer
Message-ID: <IcWoDwlSK0cxkJtRpCLX7xAy9s7yOY3gGoEbPbNs-NnfrRpx94oGjUUMAVyZbB4i-lCGV2v-VCCjQR9MDUYiR9VgdsQb5XGq_wbEEMeK0d8=@protonmail.com>
In-Reply-To: <20261231-mt6763-initial-v1-6-5511d03af302@erikinkinen.fi>
References: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi> <20261231-mt6763-initial-v1-6-5511d03af302@erikinkinen.fi>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: badf2d3ad72eb31b57d9dd4d9a94ecb5e6dcd701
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
Content-Transfer-Encoding: quoted-printable

On Friday, January 1st, 2027 at 1:46 AM, Erik Inkinen <erik.inkinen@erikink=
inen.fi> wrote:

> The 13 MHz system timer on MT6763 uses the same register layout as
> MT6765. Document the SoC-specific compatible with the MT6765 fallback.
>=20
> Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
> ---
>=20
> The MediaTek timer binding uses both -timer (MT8183) and -systimer
> (MT8365) for system timers. I used the more common -timer suffix for
> the MT6763 system timer at 0x10017000.
>=20
> MT6763 also has a general-purpose timer at 0x10008000. On MT6795,
> -timer identifies the general-purpose timer and -systimer identifies
> the system timer. Would you prefer that convention here?

There are 3 types of timers:
APXGPT (the oldest one with 6 timers inside)
SYST (since mt676x)
CPUXGPT (also named XGPT or CPUX, since mt6595)

The -systimer on mt6795 is CPUXGPT timer. mt6763 (and almost every 67xx)
has all 3 timer blocks, but in reality you need only SYST for cpuidle
wakeups. APXGPT can't raise per-CPU interrupts and CPUXGPT is managed
by secure firmware.

-timer suffix is fine here.
Reviewed-by: Roman Vivchar <rva333@protonmail.com>

Best regards,
Roman
