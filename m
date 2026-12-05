Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796460156;
	b=Ot5KHej0YTY3kq5ICFHvax+B82K6rcx2uRNxpaO6kbO3uXOLyo1k/fEhXGO8AG69xK9O
	 APEEnYiiSBKFvYd0oV3R64tqNJYQ5C9/N0y41gyTdKzQafA6dF1ZdNqAnriTNdTzzwH0U
	 oD6B93r8XsoYUlWqQUwbdFbYFOGwZeEfn6y2K95vS0K4ljnzT6CB++ypxQI2PV8W63i2d
	 fywTbuZI83z999t4kye85ADsCbvR/IFGu9+blR7vq/iIk+hKxJo5sy2Nc8/IL3SWI5mLL
	 FIgdKOU9qzatXjwWn+Koo3zn/+Z/xffIReqk+sxpl/RLORzS5nvgsU5Qq7UbejDnlBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=v9kmEUOA5T51gtZRUvDcdKwW/rGVB0TUIj+yJFL2GNU=;
	b=ZOPeiaIl6fcwv/w/i98hyoY2qgcyCuVAVxDXr/0MYqUMYZfJh7yJZ9vGp61S9QOwMqu/
	 BA5tHX2J1N1a06U1T3Xo/gbzcm+k0fW+pYmKlyUbZgq8LSvNGdOOReqINx1+vv+eB8L4h
	 WeeGTl/wxorTw4X4JpsXi9H+RNqMi0rwtjiOQSwBCjrkkw/MIuh1c5xZ3zwraBWoN/mB6
	 duCL/kfH4kmyiTwhJyXYT9821ocgG+nQEXJzSQMEWvK+/nMXSkEEtQjcDSbIyBEF94Qh/
	 cWm03nX5Y0J4sk/HV9ovl0GkRVbFfPUv1DvCW0EJkBYZ9Tni55qg5Utdmjsf7yDw8Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E0uvigj6;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E924606A32F
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 08:42:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E924606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E0uvigj6
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so925641a91.1
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 00:42:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796460155; x=1797064955; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v9kmEUOA5T51gtZRUvDcdKwW/rGVB0TUIj+yJFL2GNU=;
        b=E0uvigj61ILvUQ02OCTFAX+ZwkT0HyowwXByZ6u1jGM61a0UImY+yCMHtG09dhdKpV
         s4FUqu/Zvylmb88L55d+pXRa4IG/m93goV1eq4F0KaG5dndjo22/cv3i2Ht3G6heBlzj
         eQVrvhA1ys3xUzV3AyurEL8e/iONa4nXuQ/wZOvCC696/Mk/GvuBacP1aLd9zqj+4nPX
         OsHLImPuSnd/VO6Kb+LGUndjgU4PUY/aVBJlnG+n4NnTiejyFlP6GV60dJWguFiR3NRr
         XuLCPLk4H00llKaCWbLyYfp/Il/CGonxoBrOcpPlwm7yHc9ZnuvVCbYmUPw1qczw2UVb
         XKQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460155; x=1797064955;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v9kmEUOA5T51gtZRUvDcdKwW/rGVB0TUIj+yJFL2GNU=;
        b=G1GaOgZiif05embcPfM4fjafyRE5yG1zeaIvdJ8N6qcEZdLvXz17J2JsVz79w/7JeV
         RkCVQ1KJBTvmmIwfRmcV0+L9wMAO8xjIfoTVRaYRQ/FfBEwLL6NoXB3lwXHH1RUqcIEU
         LQY8sAZ7PkdMBwmZ/ubhVGRn7LM0/NelJbZ7v5zdwJrp5sYz3sWqDxMa5ng7iT16mGdV
         kSjrHdT4Kh4nH7BW4meWJKXqBkzUoHfRn4v0KiAH4jOvS+2bGh10JnJopGj5cU2C5zRR
         735g6Tj7Xz969lU9ZGFQFc7nxH4ybl3GXlNGcRsEIu+Dna/MGEhoD95MRG+J4efaj2sN
         esKg==
X-Gm-Message-State: AB4q+uFhkKvef+ZaFW2lGvwQ6pzV72k8GwH4NfM9pYURJP/Q/OjYg+jI
	tTxiYop6q8nwnixCYXwq+5mNDCie8AHYZN3Dl/u6pIxDn9yfrroWFqwN
X-Gm-Gg: AZFdTZfijAmpM2vJicNetnPEtkJXAgrrPwzDVbqc7LnN4u1Ry+AW2WAhqllLf4K8amH
	LET1cbT8WbpjWdEu347JaTfH6j1gpyg5yMvuFWsEGm/ezizeQJk/wZiKYl8LVAcdmOTNRs/x2Vt
	QJgn0lPopiWTqBZQ2PQAZgOzXJjpKeWS6qzkDsO8OB0nftafp+HNz/iFQYGPgm+g5eDavX9cwTt
	eVJrtiOeL0hj53ag7WMXj8B9zKds1kcIOp1brgTXVIvNpDMFPQX6aGnrwOHV9RB+X2+1r/iuVrc
	qmD7cJWRKesEySLJ8tqw5oXYFpCcwKcvB9BDnnJ1VpreXAkAnTbKFE+gL7ZgtmAiosRwZ+cP/qk
	5A0z4a1Lyzbv2ktXk/qvmd6zxTEEVmwLcN9oLT9NTMIwWAhxuQov18Vdke6AVXaFwWtdulMdDEm
	m9pLGirTIK0kTsnTDSPxPy+iTn+iAmJ+U4nhMGUJWG37jy8dpF85A+9k0rQsu8L8Oy7YMhji60H
	1UNJOBzCxRsZAoh5k+cZqQlsMbrRl1GgO4HUj/aw1MZ8iBsWE/shmDIoisHNFxuhh0llv2boNS/
	JhYoDN6CJwL4RXOohJXMdz32zhsMzNK4+5OHLFqq4Otv6/jaKPiitRTwJyFxanVdSaCc5iv7HDQ
	oti1osU8RPEaNnci10ohFgIbUDW/TQO/wVHgyZSKuyWs=
X-Received: by 2002:a17:90b:274b:b0:3b4:d22:85fa with SMTP id 98e67ed59e1d1-3b5e0600e4dmr3648468a91.14.1796460155302;
        Sat, 05 Dec 2026 00:42:35 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:4635:cacc:386:30e9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc15f49sm7753670a91.5.2026.12.05.00.42.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:42:34 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH 0/5] ARM: dts: bcm47622: Add RNG, GPIO, I2C, DMA and crypto blocks
Date: Sat,  5 Dec 2026 16:42:16 +0800
Message-ID: <20261205084221.1564842-1-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series adds the blocks of the BCM47622 SoC family that existing
bindings already describe to bcm47622.dtsi:
- iProc RNG200 random number generator
- MMIO GPIO banks
- BSC I2C controller
- ARM PL081 DMA controller
- SPU-M crypto engine and PDC mailbox

Not included:
- WLAN

Note that on CFE-booted SoCs, the RNG may be locked to the secure world
and every read register returns 0xdeadbeef, so boards booted by CFE
should disable it.

PDC mailbox and SPU drivers does not build on ARCH_BCMBCA for now,
since bug fixes are needed for it to work correctly.

Tested on an ASUS RT-AX55 (BCM6755)

This serves as a complement to this patch:
[1] https://lore.kernel.org/linux-arm-kernel/20261204151052.393800-1-wafgo01@gmail.com/

Ho Jie Feng (5):
  ARM: dts: bcm47622: Add iproc rng
  ARM: dts: bcm47622: Add GPIO blocks
  ARM: dts: bcm47622: Add I2C bus block
  ARM: dts: bcm47622: Add ARM PL081 DMA block
  ARM: dts: bcm47622: Add SPU-M crypto engine and PDC mailbox

 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 84 ++++++++++++++++++++++++
 1 file changed, 84 insertions(+)


base-commit: 32c2ae169607225211092a0cfa58eb84e6fa0778
-- 
2.53.0

