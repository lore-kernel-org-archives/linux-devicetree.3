Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006663;
	b=WOerBNi5ASmgaSLbCFTT17LTsrjV33tpEQ6v8/CG+oBjremTqDhvMANEpUZQtBAfQxcI
	 v6zA1/2PvMvG1mZgoezHrTvrRwI0kLRJ1jK4AzTzFACAhbkCTRK0T2zOnttSguEQrafhp
	 9lXQr+Af7k6DERwzmtvDUsPap5RuOWwOkWNKaR3833leeg32n9ubjrMv20tj3uXPRfL5a
	 Hkv9nbsSy4nziGGPavHWmq9YAWuzDkFSlL7LomrZCbGXRUgcMHltRyAjWE2DAzuGySwgA
	 eIscKe1AOK/mwi1FT2dZLWPxe4NjqtErLZOkO8d1eQvdYSJqBmWbcITuvNWMC3iHSTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006663;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=z7yL/DOIgpamOf2YgfwvIz4ELDj2GKHyj7dTz9f9Bp0=;
	b=jxPypYjUBpujqD/eZ34NGD0Fl68aK1J/szMrr0gCrRnmtGYwnVNDcUnZpMQmsghf7bEy
	 xeQvpaPoDlNjoJvzyEUadq29Jj66X2lfGyVO4k9ARKfMYjfsdrTDkROYK3aX9Xo74RMQL
	 xSgx0nXDf6rDWJq/93KYjjSyCTapIqF5jGIMfKdaRfVMTBqLPM/agX26PXNFX4KS1Wq6f
	 3TNf/5EZ7jFsDoPhmRq50z/69nu4GlEMfdV+t/x8vPvbkXfweXbQab7JoiWvHvN22Sdi9
	 ARMbDpky6CN+F9kyqi2X02px4Oj6TghvCo7/2T7kDzpwNq6xZVwiNgU3NY6Mw4AckgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d72RsF9U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 799BD606A333
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 06:17:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d72RsF9U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8EC51F000D9;
	Wed, 23 Dec 2026 06:17:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798006663;
	bh=z7yL/DOIgpamOf2YgfwvIz4ELDj2GKHyj7dTz9f9Bp0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d72RsF9U90My/klBnhwqsWXrfxurKwny7J5klEZfhsWATIaDbV9DuXNKPGJOaGkEO
	 T/huG3OGqpUu21sWgjwXuJ+ZbDxTQq4cWDowYe4UnRJcvR9fhFXTLd2Aw72jAhW9NN
	 ZkKRFcYv/XmPHlHGdz9Os46X6E5VVbj06kLIxF73qc+R6B9npJI5dxLKqCmy2v99xn
	 JgnvnZ8tgpbRvgEnLXB4itvERu/hu8jXymHAUiKVarDxploHeUlNqWFcsm8pzO0jDV
	 1t8r/tNi1opumlsEb63Llt/fxq2PrlwTyjCtfSjj7kXFmmky++lBLPcETvcBth1G7Y
	 nH/Cr4oGEQA/A==
Message-ID: <sashiko-outbox-285636@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dt-bindings: watchdog: add MT7629 TOPRGU resets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ryder Lee" <ryder.lee@mediatek.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <6b1007058337bd9b7a8fb49567b6db6396472343.1798005764.git.ryder.lee@mediatek.com>
References: <6b1007058337bd9b7a8fb49567b6db6396472343.1798005764.git.ryder.lee@mediatek.com>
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
Date: Wed, 23 Dec 2026 06:17:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: watchdog: MT7629_TOPRGU_CONN_MCU_SW_RST exceeds
  mt6589 nr_resets
--

commit 8bd4d8c72ed1de2a4255a6e97bede2d9095be08c
Author: Ryder Lee <ryder.lee@mediatek.com>

dt-bindings: watchdog: add MT7629 TOPRGU resets

This commit adds the software reset IDs for the MT7629 TOPRGU watchdog
controller to include/dt-bindings/reset/mt7629-resets.h.

> diff --git a/include/dt-bindings/reset/mt7629-resets.h b/include/dt-bindi=
ngs/reset/mt7629-resets.h
> index 6bb85734f68d8..828919eee2982 100644
> --- a/include/dt-bindings/reset/mt7629-resets.h
> +++ b/include/dt-bindings/reset/mt7629-resets.h
> @@ -53,6 +53,15 @@
>  #define MT7629_PCIE0_USER_RST			30
>  #define MT7629_PCIE0_PIPE_RST			31
> =20
> +/* TOPRGU resets */
> +#define MT7629_TOPRGU_INFRA_SW_RST		0
> +#define MT7629_TOPRGU_ETHDMA_SW_RST		1
> +#define MT7629_TOPRGU_DDRPHY_SW_RST		6
> +#define MT7629_TOPRGU_INFRA_AO_SW_RST		8
> +#define MT7629_TOPRGU_CONN_SW_RST		9
> +#define MT7629_TOPRGU_APMIXED_SW_RST		10
> +#define MT7629_TOPRGU_CONN_MCU_SW_RST		12

[Severity: Medium]
Will requesting MT7629_TOPRGU_CONN_MCU_SW_RST fail with -EINVAL under the
current mediatek,mtk-wdt binding and driver?

In Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml,
mediatek,mt7629-wdt falls back to mediatek,mt6589-wdt, and mtk_wdt_dt_ids[]
in drivers/watchdog/mtk_wdt.c has no mt7629 entry.  MT7629 thus binds to
mt6589_data, which sets rcdev.nr_resets to MT6589_TOPRGU_SW_RST_NUM (12).

When a DT consumer requests MT7629_TOPRGU_CONN_MCU_SW_RST (12),
fwnode_reset_simple_xlate() rejects it with -EINVAL because
reset_spec->args[0] >=3D rcdev->nr_resets.

Supporting bit 12 requires a standalone mediatek,mt7629-wdt compatible in
mediatek,mtk-wdt.yaml and matching driver data in drivers/watchdog/mtk_wdt.c
(with nr_resets >=3D 13 or a toprgu_sw_rst_tb mapping).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/6b1007058337bd9b7a8=
fb49567b6db6396472343.1798005764.git.ryder.lee@mediatek.com?part=3D1
