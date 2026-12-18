Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582127;
	b=iMLT/NevRRslWeNC4l0fJlOZqwcYDPJEd3ArIsGhQTejRi7BJivdDThdTZGxsADBIFYy
	 cXQzhQhgnpliyznBRBvC88hgwr6GRecv0BMxkwfeNdQL6e/qvWTnuNrGGoVo8cIJZdxiV
	 0UQSQedk/qZQts4avOyoC4sjWiumMSoqifw9qf5vzL0AVmTHPju66+R5a64PDPFAu5vAM
	 weAhZmKyuge4LZ/xcZmJ2qFN+dnVSPzNhaXlcbAOvOR0DGU6nnMiYB35Z7glKQ+yma2Yf
	 UwjPDyaugyXrk6+rRGiCAqZv7+CGfw4AaOUiyprv05dSeq1N0MQbFO34jNGYgBgqy0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582127;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=CqTdETu9YaCElDLmXgHvXEtP1h0cGg+4GcNUkqhlPuE=;
	b=gs8isS4IM9k8FAbSCPK/nvNgV98nZX/o27Ja5eX5r/ZnbBIDAyGuP7RgtfhsZCM1yAAr
	 mnX52EyvhUJUBkpDf8yvkONAK6PnkmQRf9QxqQS4mjigg3FXOtlRQd9/nfvytoZj5+lQP
	 v5iGvdCltTGI3Ey64MHT90Zf97cAR4YuVgu1g/HfEqZoWpe72JDdMyKuSf5SZYkxc41Uu
	 F2ZPDC8edeNd9kmNR5o3+dTNgsIMaeE4YpmpxLPaOQCb02JQ5bSgusFEaTRne/uOayXyz
	 j6jgGnh7ukNPPPc8VXQfOfxI6HhGwsrLHH/kSNu2EoACRiiJMHRw5h7rBjtVeAr67pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Eszca1cr;
	arc=none smtp.remote-ip=109.224.244.18
Received: from mail-24418.protonmail.ch (mail-24418.protonmail.ch [109.224.244.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D72AA606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:22:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D72AA606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Eszca1cr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797582124; x=1797841324;
	bh=CqTdETu9YaCElDLmXgHvXEtP1h0cGg+4GcNUkqhlPuE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Eszca1cr4tbKh6X+7w5cAaZizVVoUhYh0chCMj8vCX7r2gO9VVJjkdJ8t6S5+56J0
	 lA8YHx8jQdc70JuqQMmRGHiym0daF8dX3YUzltYnlYqcc9dKE0R8DEnbl9CbCwv4xZ
	 jFUFdqDollJvAX6h3JPVlB+dCaEjA9plyfoQllTiSUZowF3SEapr7ZdEw/+0Bqw3dV
	 c36CEgtYIxyHX3TynpIAQxKkVJRdN2ohCP1R98FQ0ti8Zv+96IMSpylHY3wfAjcu1m
	 Y7T4X97sMPkaYrRz+omEyFrPqjG0gzTsX2D+tr7vFdre9bW/QNWPrsUUf3ISs6xd7v
	 Do/VN+f9vYhUw==
Date: Fri, 18 Dec 2026 08:21:57 +0000
To: jimmie.lin@gmail.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sean Wang <sean.wang@mediatek.com>, Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 6/6] arm64: dts: mediatek: add Motorola Moto Pad 2026 (sycamore)
Message-ID: <CejFbWhpjH3QKWnF2a8xYnxwopFXoE77HV2Re8RigZxpfTd4CRxaNmNrHuZEJwwpmMjZyj6YxkI4t8wTrQBBgDRnKB13ng1kQ9477ICICj0=@protonmail.com>
In-Reply-To: <20261218-b4-mt6835-minimal-v1-6-3020a777e8e6@gmail.com>
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com> <20261218-b4-mt6835-minimal-v1-6-3020a777e8e6@gmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: f885858750fe89dd3b2c869690c3c402b1790dc9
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

On Friday, December 18th, 2026 at 7:02 AM, Haipeng Lin via B4 Relay <devnul=
l+jimmie.lin.gmail.com@kernel.org> wrote:

> From: Haipeng Lin <jimmie.lin@gmail.com>
>=20
> Add the initial board devicetree for the Motorola Moto Pad 2026
> (XT2575), an MT6835 tablet with 8 GiB of RAM manufactured by Lenovo
> under the codename "sycamore".
>=20
> Describes the board and its memory node. The bootloader updates the
> memory node at boot with the detected DRAM layout.
>=20
> Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
> ---

...

> diff --git a/arch/arm64/boot/dts/mediatek/mt6835-lenovo-sycamore.dts b/ar=
ch/arm64/boot/dts/mediatek/mt6835-lenovo-sycamore.dts
> new file mode 100644
> index 000000000000..1856789602ef
> --- /dev/null
> +++ b/arch/arm64/boot/dts/mediatek/mt6835-lenovo-sycamore.dts
> @@ -0,0 +1,22 @@
> +// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +/*
> + * Motorola Moto Pad (2026) (XT2575, Lenovo codename "sycamore").

codename is already included in the filename.

> + *
> + * Copyright (c) 2026 Haipeng Lin <jimmie.lin@gmail.com>
> + */
> +
> +/dts-v1/;
> +
> +#include "mt6835.dtsi"
> +
> +/ {
> +=09model =3D "Motorola Moto Pad (2026) (XT2575)";
> +=09compatible =3D "lenovo,sycamore", "mediatek,mt6835";
> +=09chassis-type =3D "tablet";
> +
> +=09/* 8 GiB. This node is updated by the bootloader at boot. */

Does this device have only one variant with 8 GiB?

> +=09memory@40000000 {
> +=09=09device_type =3D "memory";
> +=09=09reg =3D <0 0x40000000 2 0>;
> +=09};
> +};

Best regards,
Roman
