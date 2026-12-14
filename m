Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274883;
	b=Ve5bFPveretLl7/rdSEhpsHRcsJJSp2u2bDtCZ5VMCuctMFR0gl33E2EJAs7EwRndy8I
	 Ci173S9uRedNuV4HEeYidiXrTFVz5xTChKTSmLIfWLByB4d5gfyoWV4khmYVcJdDm7tJ+
	 hTfxhcpuQS2+7WeyywQ54/p3UoTdAVstq+oX3zmTzY3PF2m2kWKeHMxQcMPRpghOxvdFd
	 WpexzC8EjxRicrEu9pFRKWOcJMlyLOqjH9zYWstFW/1hWwdF4QYhwCzogD/OWcPFRpJX0
	 +0qdIWKRQMRyYod4JgC2CW68kHfcXdzHPGyEKlS1Qr6WfnKSnS1etKWaxErqXdKdnZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=VtXCzUx2MWpVuV3jHH1zfWbq1oCmkE7aI3UEPgk3YI0=;
	b=xh2hwFNQsz95sV22ZUALvwrVWyhtyLPZBSGKH/VO4wbbuiyhhNn5HIdAkPDI/SYfy2Vh
	 2SULrULHeLAUxpPcTHu1dKpWitAqtfgM/xAOzhliD1xhCEEHVgjNcAP+lFqPcsWCQUpS4
	 BOH0d4gHqTtzyRijslmwcuM5pJGfpE4/oG66i/btRKO0jBR/NkD/dcJM5vc1/3zv8YBIL
	 4xDYVB7tPMZNAhuR7oOt1EFQEK3TG5GJ/Yzyey9kfzkwSExWVNbawv50CInA0bckBXY6a
	 9BcWqnoP4mqnvmKzOdxGy7DoX9Azqky8EbUweALbcmiJfwIF8T12S5SmLfOWFsAeIHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LgNUoEws;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77387606A338
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 19:01:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77387606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LgNUoEws
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3869865a304so11166291eec.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:01:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797274882; x=1797879682; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VtXCzUx2MWpVuV3jHH1zfWbq1oCmkE7aI3UEPgk3YI0=;
        b=LgNUoEwspp2+sCZlZo2K68GrnIBtpxYmG1KOOEuhmLxX2zYmpTar+dGLOgQuV2Ccd7
         x0hHmTUkJfutqzKRO4YXRH4P7GADwBIpH1XnhHkQXRSYDn74p2cUkySNqFlW108uUywR
         JwJrFSkIMkWv/PCnYaunAAYtUvohpRYdzRwZuQsgYoouVQi8B+FUkeRd8VaUiJP37YhJ
         zz0rZaox7ook8IHC60DSmQPjOrqRJMyyawVs57sywHyTWHzXrO7CLIPxihyMhCCf0clM
         +XCgYcam/v2qaGf0BaqBaVhQ+ctBRrRpWksJzUqut6Yx+9kX49GkBKh8RJd2yRWCtN9g
         7teA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274882; x=1797879682;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VtXCzUx2MWpVuV3jHH1zfWbq1oCmkE7aI3UEPgk3YI0=;
        b=urOgefo0ajnBg5BRN4AdiVa2NCvQ1rsH1IUejmygVLCtSNPmnJvGhHH6LdCtmKTzNK
         ELbGA8TzN/xOkFdjrxPKjt9SIoe/P4caRrsDO8k9uey3j5jh10XmwF9GI1ypV+0xYpyk
         Ip3IY0sFlIOTWQoAfBAWI3+bb07gAiVGOWnjn0faordqG/FazOgr/OcH+MNza4tvqnTT
         3PdUhP7BvjRdi39pi7tSSSIhm8ueKPt5msWpriduGoj1P/jqH++ID3P4TBlaa9AcS34X
         lIJ6SH406VXi0wmyND5/HxT3dWkEy6A7o9QuznECCkyvOXJeh/hnmu2jEyCkjBRG+uzW
         XFxQ==
X-Forwarded-Encrypted: i=1; AL+hErH7SqQjHU8ZLeX20+oW3n06rSlJai2duQmeTWJ6n8S+aZriz/OtRQxrxShgsMq/brM6NaBcfZndbyW0@vger.kernel.org
X-Gm-Message-State: AB4q+uG0OC/tB7BxwTy5lNC+bukPj6Bzk7ZMmH+ij3Qyngn+TYkTBcjO
	EOblJ3xYDRVVCvEX32QT6yq0Lsh1i6xuy7dfDZtTbT7u1UvjthFvuxH5iSi9KKWy9Kb8tr8DTZR
	YDc08oX0S/g==
X-Received: from dyw27.prod.google.com ([2002:a05:7300:881b:b0:389:e839:7f8b])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:3b07:b0:386:bb1a:bd09
 with SMTP id 5a478bee46e88-389fc909177mr9245662eec.12.1797274882048; Mon, 14
 Dec 2026 11:01:22 -0800 (PST)
Date: Mon, 14 Dec 2026 11:01:12 -0800
In-Reply-To: <20261214190113.793840-1-irogers@google.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214190113.793840-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214190113.793840-3-irogers@google.com>
Subject: [PATCH 2/3] ARM: dts: broadcom: bcm2711: Add AXI PMU node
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

Add the Broadcom AXI bus performance monitor node for BCM2711 SoCs
(Raspberry Pi 4 / CM4 / Pi 400). The two register ranges describe the
System AXI monitor (0x7e009800) and the VideoCore VPU AXI monitor
(0x7ee00000).

Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/arm/boot/dts/broadcom/bcm2711.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm2711.dtsi b/arch/arm/boot/dts/broadcom/bcm2711.dtsi
index 5e3b4bb39396..f3111e562fa6 100644
--- a/arch/arm/boot/dts/broadcom/bcm2711.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm2711.dtsi
@@ -106,6 +106,12 @@ dma: dma-controller@7e007000 {
 			brcm,dma-channel-mask = <0x07f5>;
 		};
 
+		axiperf: pmu@7e009800 {
+			compatible = "brcm,bcm2711-axiperf";
+			reg = <0x7e009800 0x100>,
+			      <0x7ee00000 0x100>;
+		};
+
 		pm: watchdog@7e100000 {
 			compatible = "brcm,bcm2711-pm", "brcm,bcm2835-pm-wdt";
 			#power-domain-cells = <1>;
-- 
2.56.1.987.g2ec0ab4260-goog
