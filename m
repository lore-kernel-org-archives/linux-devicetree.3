Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028768;
	b=c7K0YIZwiK6/jAkFx00kw9NEPE4kOETNsn3UCok/1FL/jVlOzs1A4PbXbEj4XuTVwgD9
	 a84QlDMmYVUa84p6rpjX90Iw5Uea4CTcXDdfJeLTw9y/hum+mPGk/HMtnl3/SGoh4IJEK
	 Fb2lBOgDxs7sIkVJjuDgbK4KVgcJUqJBPyZ6d2hZGIv/NcFXItEDfMbWTtFCJumyAubOx
	 PjtdsSVCn8Blg1U3oYO+UzS76XYkcIv1SvlrNfJwfW2byuHOIN4gAVXCCu+m2jycxnJVy
	 qlzM8HUQ2japE0P+ZLpFv8hLrIb/0mxev2x4el+CUCv6kO7c8ISrVIJaJpeQE9Ih/lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T4ASgGT2Yh30mKpwMeHeOyu6LGYLbXUheZPs0gnpjCs=;
	b=GxSwvfFjp2SW3RON4u7Cy9+Igdn9vVGjSjIbvitWfndvQMircoBcNPkjkXcOrh+EhpYO
	 zGUD9bvhICfj8tY3owYh3wmtHyBswIk6p6ggkSxfDpGZg+FfyQtfXKWpQsbWFo+Y16XMP
	 yAZsxELRGWYNzxK1O604MMYEyvEGHCcfQehqlQeued/2SiByKakow/mUt39kozSAqQLP8
	 GLes/K6oFApruNCk/TQpHhgjT7E4HL+hh2yYFsVCwBhYIQw2fpZwcebLOmIAIRG1jpKAL
	 uCIsMY/gOFtUiKMh+H7OCC9Rctx+0pJz1Fd1VMlOQvi1PV2Fs2vqV5CM+5MZwCvYQtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YIzyXlsy;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF939606A32E
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 22:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF939606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YIzyXlsy
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so955468b3a.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:39:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797028767; x=1797633567; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T4ASgGT2Yh30mKpwMeHeOyu6LGYLbXUheZPs0gnpjCs=;
        b=YIzyXlsyU2Q+OoyLsASV+TmRH4+zkgMLSm9I+RAy/XayO/r49zXKU86Ps9DRmX6PeQ
         m1t2s7m0gmI9Wlgfb4oe0SxVdWhFZFQBS2HQ31bRq7mIx6OQDhqqjyJ23/HHdj048/OM
         bJPC6VSVMucuY1WAlv1ErhhZii4X8XCkqqq+cWPgQlV2lyR4IVoJqF2SCYpQ+L4rHgl+
         advGWc7GhiplB2JfdmpLMn1HSMEmIKOk1F1LRwy7AfS685w1kyuVXHgxFIj1WW1janBP
         lUcpf58d3WCAceNmceQ38X50QUIIoFvDGkwGiOrL1zZEyHFukCGVyVF+8eiYOGIn/hvX
         EKNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797028767; x=1797633567;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T4ASgGT2Yh30mKpwMeHeOyu6LGYLbXUheZPs0gnpjCs=;
        b=PoEnX0kQrQh1epUk8UHuQj1Yh15+EgMk6n/AuWrcs8MA+T9iCFYMDW9oxJlMrPrBHG
         LOaMbJzI/0pZWzJ5Dy21rlplA5Cm2LK9Y8bvoPzoc+rp1YiolLQlBbsVuwGdJh8ExEAS
         ABAG1xbKgejpsQiQrAYfQAWvPt0UQ3ixnWBQNXSRaHVTX7VF5Q8B8wUOOkn2p5bqzDgI
         89cXAlAEGDM99BhFwkZqMT/OZo1SRlZfz/V86tZCoWYLTf2yImHB1pT6VoWYic81v7QZ
         ix1+c2+Ne3QPt2G4lwwraXlfbLB3POPMhKt0R2DhtUTwR12RGp+jktmGgYVGubpjbHrM
         pApA==
X-Forwarded-Encrypted: i=1; AL+hErEIEQz6HxzKxsoLIyrwZmh+LzqvOuAP+7lpb5/k008OFyWlmMdpbe4nxoiNjm5Z7sQT3CmWt1Tkbh3Z@vger.kernel.org
X-Gm-Message-State: AB4q+uHziDXvRJLuct0EdKi2DEd9M7FEbKYNVqQF46/G3x+5J4e9lirZ
	LICT2Wgm3qALFNB8PBLeT2Ty+QOwzrbuYnb6HHlYIffNmEM4mIwYF84y
X-Gm-Gg: AZFdTZeAdXinazYLYbHXsyW7TzpzpIyU2XXgZ2QRnf74Q5gmHFhibrwHDCoHnNjnwBE
	m27P1zBTYSPA0aK+HJUGE5G6AEL649I2QDAtz0KbJewEOV2YY8G4DLFZQHSsnNiZ851Gze2k4yT
	88vAfVfQ6NpTKkbdk143DqXZ5gxH9SLebqW+llkjfqFW/nVWclQAZExfoVZgHnZaDfF5Aa6oR8O
	gZmWKm3iZw2DQghiyzDtf7t88x6OqPBmP/vwsSbVca4B6s5JnVnueYuIisTypzjsoQk5Hp2E8WM
	HR8gHNqZaw3SymqekSmkpEQ1BPkMl247h5W8CE/kokJj+2zBz1WRgJDhieCPbjU0cGeiG+sY60h
	/moQ4bp46Ocdue7U2e8llBmnFTaSc3lfvHq1yGLJ7BcLgonDcTi2u6fHYM6hLJH0WOMKUGbWQBg
	Q9R7Jn73mtjDZLkB07cAp0litojIc4JLuFMmqqEHAIBWLKRkGCMk6PVquZrN7KiPFTfFYtVukmZ
	cN0CNK0nljs/xVsG1WQSItvNvFB6WUmX+w/ihcYIPhdEakI55hAks/uMkIX2IdRrE5bsAYAIhnk
	5I2jNBbId2j40w9jHvTFbZB9MzrXetd/CtmGyeBolA7PJIMmyptiogoF
X-Received: by 2002:a17:90b:5644:b0:3b4:f92:adec with SMTP id 98e67ed59e1d1-3b8ba862fe4mr3620248a91.56.1797028767303;
        Fri, 11 Dec 2026 14:39:27 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bedf0949sm5537475a91.2.2026.12.11.14.39.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:39:27 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: linux-watchdog@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Wei Xu <xuwei5@hisilicon.com>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3 3/4] arm64: dts: hisilicon: hi3798cv200: Add watchdog node
Date: Sat, 12 Dec 2026 06:38:46 +0800
Message-ID: <20261211223853.1543818-4-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211223853.1543818-1-mmyangfl@gmail.com>
References: <20261211223853.1543818-1-mmyangfl@gmail.com>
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

Add the on-chip watchdog controller node to hi3798cv200.dtsi,
backed by the new HiSilicon STB watchdog platform driver.

Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 arch/arm64/boot/dts/hisilicon/hi3798cv200.dtsi | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/hisilicon/hi3798cv200.dtsi b/arch/arm64/boot/dts/hisilicon/hi3798cv200.dtsi
index e5010c9d4c39..c0fd60665b8e 100644
--- a/arch/arm64/boot/dts/hisilicon/hi3798cv200.dtsi
+++ b/arch/arm64/boot/dts/hisilicon/hi3798cv200.dtsi
@@ -254,6 +254,14 @@ range: gpio-range {
 			};
 		};
 
+		watchdog0: watchdog@8a2c000 {
+			compatible = "hisilicon,hi3798cv200-wdt";
+			reg = <0x8a2c000 0x1000>;
+			interrupts = <GIC_SPI 29 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&crg HISTB_OSC_CLK>;
+			status = "disabled";
+		};
+
 		uart0: serial@8b00000 {
 			compatible = "arm,pl011", "arm,primecell";
 			reg = <0x8b00000 0x1000>;
-- 
2.53.0

