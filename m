Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795897120;
	b=0MTyUa2TL0M9fbQqI9Vg5MYgUqMo2/4Q8tjCN8iRMIvcpH4L7udPHrsTj+J8xnEGzZY8
	 cEy0CL+8+IEMm8tVnEt9QoIiNuswsdSYbKIPi2IPPvaEsfcqPb8N571PaTAoEc+Sy/T5Y
	 sk9yJd9sO9erd7g+7v5s75/jQYSE9BbyyMnNCoItv43p/GJLmogBaTejD+jyT1YAHeJni
	 L9PSaOFN/0L8N7isk2GQVy5jYRWqj10id7yFQExehm0nYivlWegg8mlK/g2QCpTwiwjOL
	 AqjwVgXyeZV9j/LtsPFQaxbl3Sn5wp85H0Ix56XFNAltPuo9QBy4Q9CCS4Jt9wFUD1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795897120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=PDJ2ODlu7qz8vLMzUQQTIbFjvpAdtoMIfAo9B+P0yIE=;
	b=aWvmSJbCjiSr58s1FJ6qCUABn8NTE4YbSlI+aNqP9tYitILAd/ESMSyLswU4nq7vmEyN
	 Xh4rO2LoKR6S3GfRdYi4Z8VwkDw6dvdGXVmd1YqpckSvE9ixropdBMK9f2pd/sMG/ye5Y
	 D9KZTEvlhlitW2oD1q/sO1mHpsuMgVhPR0BMQg3gMnt4M71CJ/HoZGpx5DyAczxkHBqcz
	 qbe4kVDA0r1L1LWNFbPa1AG58yFLbG3iqxCPsih3gZztcB07WeYmL91S/t4itKWOWH96V
	 NnVwZQBFQwSLviiGAs/hO9g4jCUtvnj4AxamacydBDBHcpH64VIw5M/MwULiVj4GROQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Ni949Ga;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4828C606A321
	for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 20:18:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4828C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Ni949Ga
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-6aa9606ddadso5943633eaf.0
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 12:18:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795897119; x=1796501919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PDJ2ODlu7qz8vLMzUQQTIbFjvpAdtoMIfAo9B+P0yIE=;
        b=0Ni949GagLpiXXlNs2nhtKjxonGhrw2CydIqimweVHHpWLqHaSe7YpWnJt6Ffi7eoj
         q17Bnqr6udAOjIgudQLJzw7psDo6myAXZ+ohS0PmBAoxC0oUqf3X7nJs6CFjpMsfBZQV
         xyREyR33tD7cgEPWBrz1CEa81E+F8aSQr+y3DSW8++3IHapB9o3gRYBrNPCbZiaFAJ3S
         HPyPD68T+QlVG+bB39QzSXYBiQwEF9LuAMoEWExOt4Y1eNy5PWGBIb4Y545LjzpJie2l
         +YW6XUIvH4FINFw39Z6YJ3H/p8FCvWM2yDnntPt835Ma7sMlKHeTivF0bXIvyu+cT8s9
         gisQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795897119; x=1796501919;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PDJ2ODlu7qz8vLMzUQQTIbFjvpAdtoMIfAo9B+P0yIE=;
        b=XvoH4HmPMtZppqrmzr1YzEU6KR6KJ4+hC2WTNUG9aUjSFQ0juEfF1npDjs0/dWUMDE
         igO/k3OBo0q8cZraRDMr8X/6FK/Z3tGPEOh9aKjWKZG2N3nMwvSeM617hYzCBZ49taqw
         yUIKkAbTqGrcEI43YhRwkc/8ZSuCRs5By0Wth0Iq366g4vl8e4TJtVw/QMAgYrVS+Cs0
         38L5e9FoK2pjcYGsLQL6agWot7cP8XIv3Rudz2vr5LjJjyGHXeI3nWG8zpx+6b5PJjrg
         bYLIvu5vsuiDR5AUvgx9SKiyaDHjQ1/O/X3QOJVq5y8EP+eNNIRXIB0zwM+QOSH3UAAb
         Iolg==
X-Forwarded-Encrypted: i=1; AL+hErHYKN4mI2Rb3kzJl/n0Bh+UN40yz9F79/y0mXSv2/FWNlojXVIe1HEpnaZVRxmasqyYyjc4D9+gwQhF@vger.kernel.org
X-Gm-Message-State: APuU4Z/p/Xpr7A7+Y645VWkm5pRjHCrSbvQewismBm7F5gUV2xUoXjGp
	VlexbkM/XCKXOsVwCnSfcHEHKlNM9mDum+p+dopAGJ0GzQlpJ3SskfmP
X-Gm-Gg: AZFdTZdgS9EwEEoKeEdv4GzOcCEmBPg85vJtkW7XKR03K6e4Uk34jWsjvlhoe6FATbp
	6ji9bJXWs6myb7T10n7MsZN8cKktR2/i2z3wKYOh707dQWpHfdJTf0IPXoYhOCsF15BxgZ83akq
	9PIspM+OURpFCeKang0Bwv37jAwQ6x246o6xSUL3/n8RTMi4z9OY1LLNpUJkdkBdH5wnzKrHC9J
	NgtKVBUF3Qp4mRdcnYvXtLq7taDQHhQxF5FwIkQdrvnFjYdMdzZTNvNY6o4tPLt5rVLA1kQ0Gzd
	RnzQV4grf49wMRtwFvnG18Gb8katiNklEQmDxbbp66hVVULJZqRLGD4kN/oqOQINW1gMhCBXxJM
	+G5zYB6c2IFvTs5aNCaVb3+VTlijdL+Yh3a1jtE3A8HJhwIhQ77w5XAmbM2AFQJlCOBMimRZ31T
	dZtZ5d/k1AEmaWQqMc0UAydFEJknz20ccZtavVYYAETI5E71ewfiQa9LUrJR/+ewdIHf4T9dUeP
	WG6CqwJxO3DowtiOamWS8LZcs94HTbaRIsAvGOYjzJB9wpGImZ8pBjpPETu7ALXggJiHTu7aes3
	ZHJaapEVPY1QMZoYzBRJkYUBQI3FvZLlNq1mMNOXKYUmJjSYmIQo4EwtE9RT3aVRQ8vwcsH2XyF
	ECVwa/w==
X-Received: by 2002:a05:6820:f021:b0:71b:7f47:4ea5 with SMTP id 006d021491bc7-71b7f477464mr9878661eaf.83.1795897119246;
        Sat, 28 Nov 2026 12:18:39 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-8-156.gobrightspeed.net. [9.244.8.156])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dde05sm21011285a34.13.2026.11.28.12.18.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 12:18:38 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: daniel@makrotopia.org
Cc: andre.przywara@arm.com,
	jernej.skrabec@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
	samuel@sholland.org,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Norman Herms <dockseed@proton.me>,
	Alastair D'Silva <alastair@d-silva.org>
Subject: Re: [PATCH v6 2/5] arm64: dts: allwinner: add A733 SoC description
Date: Sat, 28 Nov 2026 15:18:35 -0500
Message-ID: <20261128-a733-dt-v6-06-reply@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <awrsYdpvQe15l8KX@makrotopia.org>
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com> <20261126-a733-cubie-a7s-dt-v6-2@gmail.com> <p3YaXlLJTguQBGnWyMpb1w@gmail.com> <9ab5f851-1b56-49ed-bfdd-46abdbdda1c0@arm.com> <20261127-a733-dt-v6-01-reply@gmail.com> <awrsYdpvQe15l8KX@makrotopia.org>
Content-Type: text/plain; charset="us-ascii"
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

> Please keep it. The Xunlong Orange Pi 4 Pro has an eMMC module socket
> on SMHC2. Alastair's posted board file does not enable it yet, but
> the socket needs &mmc2 (8 bit, HS200 at 1.8 V, hardware reset), so
> that board would be a user soon after yours.

v7 keeps mmc2.

> While at it, the mmc2 pin group misses two signals the eMMC socket
> uses: the data strobe on PC0 and the reset output on PC1, both
> function 3 like the other MMC2 pins:

Agreed. The A733 User Manual v1.00, table 18-30 (Port C Multiplex
Function) and PC_CFG0 (section 18.14.6.18) give SDC2-DS on PC0 and
SDC2-RST on PC1, both at function 3. The A523 dtsi has the same pin
group with both pins. v7 adds them.

No board in this series enables mmc2, so this is not tested here.

Enzo
