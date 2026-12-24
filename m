Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798124265;
	b=Fsje8e+ZL3wtOpfbq3D4/z5GvFQCv/6tBwBg0xKC1qrV2+0/A2y/4XCwOv2I5PbjOoAU
	 vGW+GoKuOHG9bEiVCuB3mbiINfcBpqrV1CPRQYhiePXMHSkpSPgjJ9ewv7mKyXMYQ+8NJ
	 aV0A2zxeT1P0EktUufvLtH4edmWxtUAEfoZ6bc2Futja8vUD8X02UeFQL0j9G1fL+kjzH
	 Ony1IU6MVgvdreW1zWSxqbXYYDF3+R5Nx7YlJ/pyQIqrbFtzl2J2bqrv4QEoJ+v22iUKc
	 4di5yTIOlmDBclhBEOKd+uHHlaahaiCpuLHqvSv47aGkAH8sDO3ugrQpBQh6z9RnmNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798124265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0Q+nfZtEbP0T8r84iGLrqcGJQm46eMcD3Acn1JoaHv0=;
	b=kCs0b/jLunRaYwno2L1fSjXg1LYN/4F16V2HeOoHI678F54uojuH8VXCBLV1N5TJZA9e
	 WV6IGOYHhIGAfaSH5zJD2SBjyyuCsdF0SorabAz2c72kLfwL8zBy7VKn1Y/c4kAXyGIgA
	 WYKDGwIlpwSdRYZkQ0eG4K4hg3q73aQjRkxRpmSOgGe6Q3KcuE0gFNzzgNDfqpTUC7t3a
	 kJ9I6ynLivW+D+F7Wc881Lw2Bz5WO/luK+h/d4XgpRsVEqYeK4hx0VH3fxIwpozh81bpu
	 mmJSNZWLF5oSE8cH587HvjJwthMNdDvcqi15qderFJX6vV2K6ffTI/myvnTcShJzI8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ba2qLJ22;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1278C606A31F
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 14:57:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1278C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ba2qLJ22
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so1526753a12.3
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 06:57:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798124264; x=1798729064; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Q+nfZtEbP0T8r84iGLrqcGJQm46eMcD3Acn1JoaHv0=;
        b=ba2qLJ22O+8Sz27evXuPAnQAv+06c1jv65zT7/hcZk1r9VWgreOhkdrI6xkOASXZTi
         9D3n1d4zjqWpQeN41fVBICA3pPpbY/I6ZYXr8Zb1hyiPQYUhAMwNQ5q21pM5ph0GL1Rz
         p3AxuKfs+g/SNYc4PBuYsZQQBd5q0IY1k+VxiaWgYsYQuhsv1JXLbHD7hbVN6gWnuQoW
         QCXDFrXu9WdIa0RF1d4xHX7PrnA74DG6mIJiTECvt480wjx2fHFZapDXGI/N1ojTZMXc
         FKF0yz3U9pFdO4EgyBNE2m48CFEVWNYB10T5tWl2lCR8QvRsPoQ8cW9Z5saVMw/UZsJf
         Kjog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798124264; x=1798729064;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Q+nfZtEbP0T8r84iGLrqcGJQm46eMcD3Acn1JoaHv0=;
        b=nDKqXGMVmDhYX83S+UONHqeM3+LtupC47d+fTqO6yca4dBwFOuoeJ7qjTYPKt8IOQY
         gSB4q7Zpo3mU/3XxELEiARLi4xC4iVxTDSKRCZG8DPDMFDJmt+jUPpbqiXcXZZf/pV4R
         oxetfi8ff/ugeH+s6/757TyHRjvCt57aXC9yKhKTtoLMnpqZtIJDudwCuWQamqZhAXMv
         /RqdMlL4K4UQ8p/75EutaHjV140ZojgTQ2gj9TJUj/z062Av7z71bH8fZqqSZUI/Xi8t
         rAV/2+Q3vKx+k3dFOFg3nBw3RvrbRsR3us0oZpsPGuIGmRgB7Qo2FSeW1NOKeRXRCCa5
         WsXg==
X-Forwarded-Encrypted: i=1; AL+hErFTFGvlD4vPac6Ys8xuROEfxp4c1GHnAx9+1NYxVruqXZsEKbim6hAo8oFt9g5covzPJoW95jggtnAm@vger.kernel.org
X-Gm-Message-State: AB4q+uHEF6o0sHjYVsb1Lzi2CPb4WXpxlUT9gF6W34z2Ne/nZL2wM963
	3M7lMM5gut315/fcPm5jhrrwtASVhk9fQcqc3mmmomAe8YVP8ufUIWoE
X-Gm-Gg: AZFdTZdTtNss/xaJuFnZQLdoY0IYeuluTia5gIC0GhxpPUf2S/hpdm9qxStsCyQW6hU
	5wtwxFeu1kmmsazwyYids7Z4FxKimfHKv6hnu95hv6ldnEFUpna7/+wezqDV5URZwfeNG+hD+x9
	AU7ZV+wa10gS4EMuTw3PJSib2FUY0rkKIObYCwxsLHJn7TzyOalsDCAlfv+IaEK60X8PxNpmAy7
	XeV++SVRIPgtr0G5CfB14j0KLTZfIrURqVTvoygpzmhwxSwV57xlLXvkzHsX1TvX8/89kUc+oxd
	zRVFZ0l7r1cyXEtiXQ+gMNFgj0XX94yVf5jx7+8HlM5KebvrOcGpHAXktdM70lWVcMHYmYIVYd1
	vrpfE7QEFLl7rrHTaGig9lnUsfn3k9H4y0LxLRsTUd/gkUh/XzlolrX9/goN+EMyFJUPdKyD7KB
	+c7BtXdrVqNUbgnEi2JYjMuWKiKOK+O/ereOTrqVlCT8WS70JGotKkITCUw3frCFUdI0dreE9w8
	92S5613Dcog5vA4JK0QeT8P6W8BYpGXsW55iRZGbBp+d8iMcRV+fM9mvNKfOGQJdcAM3V6QG1vD
	1BwXPOAQnm/8qIYov3CzDyDZY/sIx+OkAzKnvdQ77FXqnxu5TxksDn5NaF7PX/deD+glsyZyXY0
	+o+JSNUOz+wOF2FQvzOatIMcsE4DjOuSm45jTZNUj+XimEnlAhiY=
X-Received: by 2002:a17:90b:3f4c:b0:3bb:aa61:3bf7 with SMTP id 98e67ed59e1d1-3bbbb486d31mr6884291a91.19.1798124264271;
        Thu, 24 Dec 2026 06:57:44 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:18ea:31bc:2e02:6ee1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm23778185a91.1.2026.12.24.06.57.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 06:57:43 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Sean Wang <sean.wang@mediatek.com>,
	Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH v3 0/2] arm64: dts: mediatek: Add MT8189 Skywalker based Tarkin Chromebook
Date: Thu, 24 Dec 2026 20:27:13 +0530
Message-ID: <cover.1798123859.git.sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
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

This series adds support for Google Tarkin, an ASUS Chromebook (CM1405,
CM1406) based on Google's MT8189 (Kompanio 540) Skywalker platform.

Tested on an ASUS Chromebook CM1405

It depends on the Genio 520/720-EVK series v4 [1], which adds
mt8189.dtsi, and on the MT8189 pinmux header [2].

Changes in v3:
- Dropped the hw prober patch, it is applied (Tzung-Bi)
- Use IRQ_TYPE_EDGE_FALLING for the GSC TPM interrupt (Sashiko)
- Use bias-disable for the eMMC reset pin, the pull was already off
  (Sashiko)
- Dropped the vaux18 and vsram_proc2 always-on overrides, mt6359.dtsi
  already has them, and the vrfck one, it does nothing on the MT6359P
  (Sashiko)
- Fixed the comment on the always-on supplies
- Link to v2: https://lore.kernel.org/r/20261211133756.18950-1-sinha.aryan03@gmail.com

Changes in v2:
- Rebased on the Genio 520/720-EVK v4 series, which now has the SPI
  nodes and the watchdog label, so those two patches are dropped
  (Louis-Alexis)
- The SPI binding was sent on its own and is now applied (Mark)
- Picked up Rob's Acked-by on the Tarkin binding
- Link to v1: https://lore.kernel.org/r/20261128141443.13065-1-sinha.aryan03@gmail.com

[1] https://lore.kernel.org/r/20261211-add-mediatek-genio-520-720-evk-v4-0-4f5a980f5f61@collabora.com
[2] https://lore.kernel.org/r/20251205064357.13591-1-ot_cathy.xu@mediatek.com

Aryan Sinha (2):
  dt-bindings: arm: mediatek: Add Google Tarkin
  arm64: dts: mediatek: Add MT8189 Skywalker platform based Tarkin

 .../devicetree/bindings/arm/mediatek.yaml     |   4 +
 arch/arm64/boot/dts/mediatek/Makefile         |   1 +
 .../dts/mediatek/mt8189-skywalker-tarkin.dts  |  62 +++
 .../boot/dts/mediatek/mt8189-skywalker.dtsi   | 438 ++++++++++++++++++
 4 files changed, 505 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mediatek/mt8189-skywalker-tarkin.dts
 create mode 100644 arch/arm64/boot/dts/mediatek/mt8189-skywalker.dtsi


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
prerequisite-patch-id: 7aeee7d452186b3bc1c11722b7ddb7dfbae7d396
prerequisite-patch-id: 7f2d960cde2f0e0a307721150e83b7b05b9a60d7
prerequisite-patch-id: 056bc0dad2858fc30824fcaf2bc55c71ecf4a22b
prerequisite-patch-id: cbb095d95655a5f03ec66e163313544cb6f684ef
prerequisite-patch-id: 2f24de41c48d02650f513b1f32d8a6538b70993c
prerequisite-patch-id: 3496dfffde507d9e03bf5fb33722e6151db089f9
-- 
2.46.0

