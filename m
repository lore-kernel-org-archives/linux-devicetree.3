Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927219;
	b=J8jm1TgBePKle4gLEeoObWDHZli3p4TvzQltBmA9cPx9nc9fEhYt5WPgdoQGqvEFrVJF
	 OLyycvD/vhxDNLP2YBgFHMY1vRKpWdxoa+sXNCD52fJudSyqx5snb/p9DEZdLcX/GRgOw
	 T4pufcKfrCD4Tg7a3fyMZf0FmXQGhi8UD1HiV/8ejuJ7D1PT9wRNyaEfTcer3jmcdte0r
	 mKrgyHTfYCSkBf4ofJdYKFlCBsXX8rwLPYCIZrfrIDvuQsLiQK0TJOtPaDv3fzFAEMQC6
	 erKqIlQzmC/owF00F0RGEgPPXpX71x8aRkJCFKR6kZsF7toVrR7zi48VgvqW2wXvT0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AQezZ1vBLAGuZtwXMrp3th7VH1W4syJsi5F0WkoXayU=;
	b=Z1dusU2F85tDNxy0ZX1dUPrGjJctsFBRJhFbOxKNqWyNGgQHZBw8POylrMTspNrR23Rk
	 Plh0O9+mDol4+jKXTQA5CSUT/BjRPtg0JsfFws9plVA+5dD6CaW8gEttXqfwmJ07UVc/h
	 E3MCc28xqhns0M1CisjI3F9z+IidMp6cEjI62Wt5oqKVSAdj9i7yxRvI+9ANZ3U/KC7TH
	 Po9cghlwwQqJYiRSqOqdltkszai7LrJhrZ8v7qIHrDhHVMjHZeA9D7kqHXTL3WoIhb/+u
	 lazKvzzlFczM2WWlgrkHCXfy+Eq+WpxcZHETPyVX8gmmpigL2VElR4x3dfPCWkTo2Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SiHhtEAV;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35808606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 18:26:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35808606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SiHhtEAV
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-491846221ffso36896f8f.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796927217; x=1797532017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AQezZ1vBLAGuZtwXMrp3th7VH1W4syJsi5F0WkoXayU=;
        b=SiHhtEAVqBQnV9ab6xo2x8jb0ZDTGKETEYwU76e7GU9VpzYhmJs1SRIR5N11peoRAx
         hlei2kheSWpEFF3tGirFi3k3hUqn9aa06fxfTRsbx5QRitm5/nulR3tpZdMQCtFYZZc1
         sOjdTJTLT7Kyqbiam7aESk4+IwJi3+e6HrK8aIXXrRQZiT40OHe+IvXGhGyMUCIcDI9s
         ZlANvQ8e87NJ80dkdNzfpFMuo1tXWR6ahpEMvJ+WwQ9xtGT7fhu/m1Q0Buju7dfjWIGv
         FrkTvBHOQFixbo4LNMJHFXKNFrtsJDJpyC+izVLiWEZjHG3G7/BQ/lHafIUHVMz1heyP
         ydNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927217; x=1797532017;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AQezZ1vBLAGuZtwXMrp3th7VH1W4syJsi5F0WkoXayU=;
        b=FzNheDjkOaWRkKOuB6nFqQKf4ISVC/KheGp/CxmmfDnL3/vfGJ6ujeVDmCuBKvpox+
         fii5nt30sWawUf3Y6L3Lio45LIAlZwVxCovbGFfdJTUQW/HdYu/WUvrliQ5foMRh72dX
         ooeOYj7lf702cA+QYchBEHCTrtdblZnA2KMCankvmXE0m0tTP2DdTNgtxkuLA2S1G+5S
         9k9FbjUfUImba8LPtLnCECF+vSssbTpjngQn6f2aPtbQea3JJjNcnOkJGmq3t9ZwGOw2
         6M8KiRxSIRLxTaOsAzecvtwOUI9L/n8SpNPFFh3FzEJrxNCDoORQE/islx45X2fqUEDG
         D8LQ==
X-Forwarded-Encrypted: i=1; AL+hErEdZIMheykTzXyynwKiI42AKjOTCs0FJuif82oVgtW/E9onOtRaLrcWfa76iWHaY4tUyQH+Vn0wMTXX@vger.kernel.org
X-Gm-Message-State: AB4q+uE5BP96ObeP4wcXm8GvzAjECbEFcLW060/u71xDcBgAQX46pCmA
	CN2ujO4WPUCUZNir8DsddGvOB3eSfuQaEnmg+8F7Q1FR47xwGmcHbXsZ
X-Gm-Gg: AZFdTZd67FdpZLrsCAGPnqvtXYXA2GxDaU/+tRIQutfMRcDgIXVUD4S8q6UUSrd86pI
	rcWWdJYbIGbyvhHwbZ60MHkTycS/lHfgxWD39lBhvWl5upyb1JBMLZshX9/kq3cEcCZg1l68iXz
	qtTtdYcT3aAzC2zjwZSpYFwkj4TtCTgew2Qs2dLZXeT3/CJDvgjUpm0yxcQ5eY1uHz2xiY9g5hz
	oMeE214GPlC3r+ulwxovk4z0ewrk4+cxCHQC/4kriMH+FBsfJA4eOSUTGxABDjoeGmTVOglPkKN
	5cldofuv6eSLQ8zm89BzMIGmbRCZdeo5l3lETqa1FL7JLDur4koPF3b6dVXkZQ9Emfa8d+uHE2z
	dnQIbb+XZU8KqeHFMyo5rU2CVo0MJUr3d1Zy32wMAZoP0nRySc0myt1Ud/NkcM2W9waJm5tDlCw
	lPORojW8g6vVlAnO1dq8O7HmG5nLQCmiWybGvqDrmUdQsxeIyOw392XuzNw07yd0yNfNrnOZxyo
	xbfVfuqC6qUWsuBaGOYCr9ASHaJLGmvPawuQnbdH+0m3uYG7eJ0Sol9fo187RTL5kFNUKPU2hTS
	yzYcvM0YTaIBfcLPAAL2BGHNB68TnydZkoR+KAJ1KZZ0ycEG1bNR46GjwOJ5LlZbIk6Z1gSDJec
	/
X-Received: by 2002:a5d:5d0d:0:b0:4a9:df02:6040 with SMTP id ffacd0b85a97d-4e33a14c8aemr209001f8f.3.1796927217379;
        Thu, 10 Dec 2026 10:26:57 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b7315sm29692f8f.52.2026.12.10.10.26.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:26:56 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Norman Herms <dockseed@proton.me>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH RESEND v5 3/3] arm64: dts: allwinner: a523: drop the PA GPIO interrupt
Date: Thu, 10 Dec 2026 18:26:19 +0000
Message-ID: <20261210182619.377618-4-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210182619.377618-1-pmazzini@gmail.com>
References: <20261210182619.377618-1-pmazzini@gmail.com>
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

The binding now lists one interrupt per implemented IRQ bank, and the
A523 has no PA IRQ bank. Drop its interrupt.

Fixes: 6b81aa0c8a4f ("arm64: dts: allwinner: a523: Add missing GPIO interrupt")
Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Reviewed-by: Andre Przywara <andre.przywara@arm.com>
Acked-by: Chen-Yu Tsai <wens@kernel.org>
---
Chen-Yu asked for this to go through the pinctrl tree with 1/3 and 2/3.

 arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
index 85ef492ffeae..fc4d714a96ea 100644
--- a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
@@ -129,8 +129,7 @@ gpu: gpu@1800000 {
 		pio: pinctrl@2000000 {
 			compatible = "allwinner,sun55i-a523-pinctrl";
 			reg = <0x2000000 0x800>;
-			interrupts = <GIC_SPI 67 IRQ_TYPE_LEVEL_HIGH>,
-				     <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
+			interrupts = <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 71 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 73 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 75 IRQ_TYPE_LEVEL_HIGH>,
-- 
2.53.1

