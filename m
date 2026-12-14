Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274880;
	b=IXhjqzDEGx/CjybxpxK9Cnjw691fCzjLLfzYesPYTESHtdd99fKPCnJadBcpAPxCrAvp
	 cXZgLOBLCdvqvFBdou5t23zxjytmFLxVKwRYtvirIX9yx5+ydnxANUjA2asFP1jViD6lg
	 vLJ7g4AjDCDBXKmUJf563ekbsUKDGV/hpQGgjrSC/IhwmNsJSnJyWxgeoNHgWphh7J2B3
	 86ugNybtLAMxFTXZiU8gD9bR9bSVIC27GTQ7Iscf5gFqQDdNVprSaPu2pxSfim5ROInFp
	 x0fUD9uDaiv2Zj6Px8a1johVeYO4b+Bi6A8YXZf16eThUwyF6XorTea4hHhdI5x1TPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=rU1Ry70tG2RRb6VHIEGBwABtNthZESRv1/H3VuLe+wM=;
	b=3g7RgeBy/ReKupIQGAbIf6gYehEKhv8Jg5f67o5OLjXzLW+cnklR7SkUwMwbRkio/t+i
	 P29Pt9nTxtHLlGkB0uQooDYhZCt69UMP8l79qO7JWpPayNs+8Qx7dug5zyU6Rpn/o/PSP
	 HjZymHzmGIQKM3SlCVA5sxVj3psxh0CoTqPlSqO+IvUhoqxqv6qCMj23VpFlcmLoKD4Ml
	 falrLCWQfcTpKjkYnaNPUgXAnpXdvafKC19e+LP+Rh+SqE2ZxHonrA8QryNrfNaFNr9S+
	 FTsTp4F/INrMjxCkFR02lzrihEWtD6N1hllDR16t6ri9YbnhLuPqkgiH44kM9cG+nxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kooBn0b4;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 829D6606A331
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 19:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 829D6606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kooBn0b4
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-57eb946e261so3716398b6e.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:01:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797274878; x=1797879678; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rU1Ry70tG2RRb6VHIEGBwABtNthZESRv1/H3VuLe+wM=;
        b=kooBn0b4b+Ixqd6mlKrx8ZNBZ+KHmZEOTV7VDN0W8F+J0T7AZb7iky5MWzRUx0r/kg
         dOFUPmV54qeFI9YpuaAYZU0xNOmZ/G9vpW5aQV4xVFTLGS2BDPUl1qgQWGD5IbIm1N/I
         QfP9bap3c/KuUG++2Db0gCCqQW/nrips8hyWLuHiNqERLfCb+5RyY/0vdir5Y0Sh2HYe
         CWi7OmR6VbPl/umCmTbfo5d5qEHL+BIrOgI2Xta6ApOjq30BCJbXocZJhcSJYrmwBSoV
         EPywewQi+Q1+43bmwyEVq4OgHVxPEm8uJadGmsaDAAJk1Lojq2uMSPDLf/yZZ8vGUxVQ
         GBpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274878; x=1797879678;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rU1Ry70tG2RRb6VHIEGBwABtNthZESRv1/H3VuLe+wM=;
        b=FxAyk6vOhti8p01CIfkrJDTHj/QtmYLK/iXuAna7PrXI0BEDH5SjmtJ1/z/WYT6Z1b
         mA8IpmKiaaSUS2YJhvrawvmj3euPnYafymDFJS9gjZTrDibQnSfRTTTLSiGwdkFl3Tl4
         9W/FyZbY8S0kc+gwQ7oTsTX+bPjQKirhbiRj3j8kOi2mLYQHOhgiAP94t7psm/qArV2k
         apVGwFYPUbHvcRtlbhtfXHMHF568TF+Gq3GcrH+kOeEvHi5ISVw8yz4dd2m5+bDUt9Vg
         9iE7lMvIdQBOcGlLjuF6YH66Mnd1Xb/ML1dLVjIrQ9nf2Wc6OIRG0Hk9uBM/B/GdWiQ1
         dJDg==
X-Forwarded-Encrypted: i=1; AL+hErFmP3IGaS8Ofervcr7RzpHI+mwz8jGunHN3rm3c5wlWJsaRNsH9yJ5WxW2cCFS0luZx6rfsw0Z6CMFS@vger.kernel.org
X-Gm-Message-State: APuU4Z+MPcNppLe3D7QB/Zu0WfQwzqZ1FpXNs6/421i5unpdTaMlgbzb
	o0RMX5v75M5bNeVsa25/Cmwe2DTAEjqdr/3aFfF8ctvw1CNcPObazuyqS7AH/y3UzE39ZT9dhHt
	BKsSB3exnkw==
X-Received: from oank18-n1.prod.google.com ([2002:a05:6871:ebd2:10b0:4a6:d38f:a0b2])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1301:b0:57e:b7c8:aef
 with SMTP id 5614622812f47-57fe9b79acfmr8276620b6e.44.1797274878096; Mon, 14
 Dec 2026 11:01:18 -0800 (PST)
Date: Mon, 14 Dec 2026 11:01:10 -0800
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214190113.793840-1-irogers@google.com>
Subject: [PATCH 0/3] ARM/arm64: dts: broadcom: Add Raspberry Pi AXI PMU nodes
From: Ian Rogers <irogers@google.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Stefan Wahren <wahrenst@gmx.net>
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Dom Cobley <popcornmix@gmail.com>, bcm-kernel-feedback-list@broadcom.com, 
	devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add the Broadcom AXI bus performance monitor (`pmu`) nodes to the
BCM2835/2836/2837, BCM2711, and BCM2712 SoC device trees to accompany
the Raspberry Pi AXI PMU binding and perf driver series:
https://lore.kernel.org/linux-perf-users/20261109080126.417161-1-irogers@google.com/

Patch 1 of that series (`Documentation/devicetree/bindings/perf/brcm,bcm2835-axiperf.yaml`)
has Rob Herring's Reviewed-by.

Each node describes the two hardware monitor register blocks: the System
AXI monitor (direct MMIO) and the VideoCore VPU AXI monitor (accessed via
the Raspberry Pi firmware mailbox when supported by the running firmware).
Nodes are enabled by default because the perf PMU driver performs no
background polling until perf events are opened.

Tooling & AI Assistance:
Prepared with AI assistance (Jetski) and verified by compiling the
affected ARM and ARM64 Broadcom DTBs with W=1, validating them against
brcm,bcm2835-axiperf.yaml with dt-doc-validate and dt-validate, and
checking patches with scripts/checkpatch.pl.

Ian Rogers (3):
  ARM: dts: broadcom: bcm2835: Add AXI PMU node
  ARM: dts: broadcom: bcm2711: Add AXI PMU node
  arm64: dts: broadcom: bcm2712: Add AXI PMU node

 arch/arm/boot/dts/broadcom/bcm2711.dtsi        | 6 ++++++
 arch/arm/boot/dts/broadcom/bcm2835-common.dtsi | 6 ++++++
 arch/arm64/boot/dts/broadcom/bcm2712.dtsi      | 6 ++++++
 3 files changed, 18 insertions(+)


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1.987.g2ec0ab4260-goog
