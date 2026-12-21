Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855858;
	b=0ZyYUfa3/SOaiJlxmQxsgzOMV5ShIcmrmXD5O6tlsyrFaujCoWrtrfft33ajUlglxaiE
	 +/LGONVRk3v0chtBhuqBLnJ3lFi+mYEo/6oEMW7rIOuU6ZsWXioSkgXp5cKmHrIP002Te
	 EplOykF0HGX/oB73PnUeqXq2eUc/FhlzftZF6bQcQwlYuxAX1lRRmpI12snErUGqKPg7j
	 EanPdH5koFRkf3TIlbNxi4GSELArR7/RVIXU9P4djnitLeTN6VfNh7p6iaS0NHKvAfs1H
	 lgrKWpI4rE9lCJ/DAjgfyrdSNJdd/ak+8CwB8N5DxjNW2Px+SUBRr3P44CZOc8tP/Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855858;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=1qIuITo0b/4OiUMG92pMlwbPonAewymwr4O1LdJCTjw=;
	b=xVriyqQKeWNtm78bveXshwStETQMRdDIe+qtWBhOljZsDaAl1kc0thl+WRW6SSFyCBds
	 YgifoVNuxqJ3+Nz/Tndy9aB+aqmjd4/A5jOHlXtUAvGX/Cy0YEUawfARWwMXofKafz8Mr
	 70qk7O1jAIE4FjW2xi5vGHRlXQ1STtU5HfBppwDhW66D1wfrS6AHElXtibizpAQ7VdIOb
	 fSiIGPFIw1RJ7FTYtXYgdc3uhw8rZBlNbnERIi8c08uHG6JEeTp1FK0B8G74wcaNxYrYX
	 RCSKF/e3PPGFy1rzsPPT9ui3ajJ4fouBs0Nf0yMvR9MWyPSpmOnBV1VMAORX6d49qbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=HsxPj8II;
	arc=none smtp.remote-ip=109.224.244.123
Received: from mail-244123.protonmail.ch (mail-244123.protonmail.ch [109.224.244.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA0FC606A332
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:24:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA0FC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=HsxPj8II
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797855855; x=1798115055;
	bh=1qIuITo0b/4OiUMG92pMlwbPonAewymwr4O1LdJCTjw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=HsxPj8IIh38DSHvoj9A5jsX9HqDmb3WJdjTk0EQbQY46Ycf8pXMZ5JSbP2oGpekXo
	 OL/uKdWdniA2Exy2a/IdPpz6q0wv4HQjwtOzn7H70VI8SuRw/rFVdtHhE22C/vnTlJ
	 Glq9fbGcdIzjuF/sLCCR4AK+qYaooyFIwe5MH2JaZDy4rZ35EUuR+7Skc5FXVaatb5
	 Rw6aTKGdz0wMLq3TrwFtrSpO57ASG4SRsqZNI4HSzQKboXWyIFQe78RVS25l0dD61I
	 ldyAQqDaofwXlqSzMUfHCqGb1oEcuf3mhPxlnRZsFA7pjbRRdPdP8JHX7jWqFQuEDV
	 LuT0rXGqUA+oA==
Date: Mon, 21 Dec 2026 12:24:06 +0000
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, Sean Wang <sean.wang@mediatek.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, Philipp Zabel <p.zabel@pengutronix.de>, Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, linux-serial@vger.kernel.org, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 0/8] arm64: mediatek: initial support for mt6768
Message-ID: <cYCBxSlTrFfWzcZbGL7udkazT7XVAFfrM9xsBODQtOCEVYrRZGiiw0JD3xyFZUITQv3HQaYD9E4NjdkUaioJzF6rWm-Rxm47x_pCaaNGcy4=@protonmail.com>
In-Reply-To: <af676d90-23cb-4df4-a02f-0679aedb02ec@collabora.com>
References: <20261126-6768-init-v1-0-abc364a2447e@protonmail.com> <af676d90-23cb-4df4-a02f-0679aedb02ec@collabora.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: c1da40478fb86feacd7655d1b2e1d001a35b35ce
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

On Monday, December 21st, 2026 at 2:12 PM, AngeloGioacchino Del Regno <ange=
logioacchino.delregno@collabora.com> wrote:

> On 11/26/26 13:39, Roman Vivchar via B4 Relay wrote:
> > This series adds basic support for the MediaTek mt6768 SoC and Xiaomi
> > Redmi Note 9 smartphone (codenamed "merlin").
> >
> > The mt6768 is a 64-bit SoC featuring six Cortex-A55 and two Cortex-A75
> > cores, typically paired with LPDDR4X memory and found in low to mid ran=
ge
> > phones.
> >
> > This series requires custom TF-A and U-Boot forks, because the device
> > shipped with broken PSCI implementation and bootloader that pollutes dt=
b.
> > TF-A: https://github.com/mt6768-mainline/arm-trusted-firmware
> > U-Boot: https://github.com/mt6768-mainline/u-boot
>=20
> Define broken?
>=20
> Is it as broken as literally all MediaTek SoCs from that era?

No, mt6768 is a bit better, because we have SMP working. However,
even on 6.6 vendor TF-A cpuidle would cause RCU stalls, and hotplug
requires invoking SiP to properly power down the core. DVFSRC init SiP
call doesn't exist on 4.14 TF-A.

This said, I would prefer to not rely on stock bootloader. The older
SoC (and device) the worse firmware it has.

> There must be a way to get this booted with the stock bootloader... perha=
ps
> remove the PSCI support from the DT for now, so that you can upstream it =
at
> least with basic serial?

I really don't want to go with stock bootloader because
1. it's not possible to boot without having SCP and chosen nodes
2. it needs device-specific dtbo with nonsense which shouldn't exist in
upstream
3. it injects root=3D/dev/ram after boot image cmdline, so booting from
eMMC without initramfs is not possible.
4. device name gets replaced with generic mediatek,MT6768

Best regards,
Roman
