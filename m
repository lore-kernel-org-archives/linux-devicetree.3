Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798125192;
	b=3t9vNE+MG8yc3TGbs3ajHHkVHfKlXapwFv0LS6l17T291A3q6GTaDQXt6xDn9qeOsDm/
	 RtUTC05znREka+x/grXVFsRGkKCX9KqBaVKWrLJ7cmMbuR15/8eSkXMLwsLSDThyrSGSt
	 JZrYJEeByDyjhgI2H1PRVI2L5YH9wZKyjjEKzNCSJ47gmfysQfA5xkDG+7CwMg8aKZW6O
	 i5ZKBGD3UYJdcin5f95lVE76wigBEM4RlxZfwNX+7oEm52GfhvAiFZTyrAzB3uZyb3zWL
	 80T5iSlRsNLvjxYmMPgbmHY7ghMjc8611i0NBKBbid4/dUs3jFN5TW3Cpg9Cee/bJcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125192;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v0nAequaX0YDmTNwtR5fmvjDcfyQ/oSB53pSqH/CHmo=;
	b=R3SvwSaKfDApeul/1FkvLlRhrPuDYd2pK8n129Q2ZxBFC311Jso/isDotilHYow0Ebz3
	 oK866SaECG5e1cyfVHhRHsaBwtUwFSRNjltGblAQP4yJW+frUaL7nbgSXOfETSs/93EHZ
	 6w/tk5p0oAkZ1vY/e93hqoSzs0KOt+4jd7cbFfqkDlBjDq+NJJ83VDGGzMK+DmmOry9Ay
	 yiVBZ9IPCsSfLPXAisoR9HzROO0FLng7dRRisjEd1TPulLosTpu6GK98UN0a0HbKEVED1
	 Db9WOzWvijcMVZFYVGMR/KPjl70Vkc1mvH3sMr16kK/mkyUUzynSwpE5HjDmdSwx2Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8ZPK7bW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08EBA606A33A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 15:13:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8ZPK7bW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 563551F000D9;
	Thu, 24 Dec 2026 15:13:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798125191;
	bh=v0nAequaX0YDmTNwtR5fmvjDcfyQ/oSB53pSqH/CHmo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j8ZPK7bW/9Zvu009ip+3l/A6StBHvYxFyUgP/zB+wEoC8SWAEVzG4tTTyH7IsEr67
	 nfIpY67oJ0m49XLLJ5xvna+JmesJzaDNReH64O3rZ96TGdZ6hdNodBORvIqlIkDsuI
	 d5TkHewwgT0a7NB+og3hZ/BDsCLIhEMQ+kadpIwTzhZ5IxHRADJKZBU/Vd0zqGJtHB
	 6Vxs0ohHOuGRFy1jGCWEmvBJ06Dp7ksZcNKnMc9ksUZJNbN4OSbdu0iG66S0O0Je5L
	 Hf/3evXK0EhtfDsTc52jfDXOxAeD2G6WIBtqok8iQW/EFXZIjvk3i5N7iKe5Xgm4Zq
	 a1pXRnHH+BSow==
Message-ID: <sashiko-outbox-287455@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] arm64: dts: mediatek: Add MT8189 Skywalker
 platform based Tarkin
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aryan Sinha" <sinha.aryan03@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <78a3461b9677a186966c8449955429c66a0d5e93.1798123859.git.sinha.aryan03@gmail.com>
References: <cover.1798123859.git.sinha.aryan03@gmail.com>
 <78a3461b9677a186966c8449955429c66a0d5e93.1798123859.git.sinha.aryan03@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 15:13:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: mediatek: missing mt8189.dtsi and mt8189-pinfunc.h
  breaks build
--

commit 7bddc37d1603c2f25982aa10fa3a00f475ff62c2
Author: Aryan Sinha <sinha.aryan03@gmail.com>

arm64: dts: mediatek: Add MT8189 Skywalker platform based Tarkin

This commit adds the MT8189 Skywalker common dtsi, the Tarkin board dts,
and the corresponding Makefile entry to build mt8189-skywalker-tarkin.dtb.

> diff --git a/arch/arm64/boot/dts/mediatek/mt8189-skywalker.dtsi b/arch/ar=
m64/boot/dts/mediatek/mt8189-skywalker.dtsi
> new file mode 100644
> index 0000000000000..45b97cf231974
> --- /dev/null
> +++ b/arch/arm64/boot/dts/mediatek/mt8189-skywalker.dtsi
> @@ -0,0 +1,438 @@
> +// SPDX-License-Identifier: (GPL-2.0 OR MIT)
> +/*
> + * Copyright (C) 2025 Google Inc.
> + */
> +
> +#include "mt8189.dtsi"
> +#include "mt6359.dtsi"
> +#include "mt8189-pinfunc.h"

[Severity: High]
Are mt8189.dtsi and mt8189-pinfunc.h missing from the tree?

Neither file exists in the repository, so adding
mt8189-skywalker-tarkin.dtb to arch/arm64/boot/dts/mediatek/Makefile
breaks make dtbs and make dtbs_check during preprocessing.  The MT8189
SoC dtsi and pinfunc header need to be added before this board dts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798123859.gi=
t.sinha.aryan03@gmail.com?part=3D2
