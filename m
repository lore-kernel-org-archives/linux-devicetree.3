Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375167;
	b=MwdMq3RluDKRSJ89p2wZFrhxlONR2+ZCUJCAWEUm3Ug5+UhVbtcSOqCigSp+PW8CLLta
	 RJoGIizymMNP3tHO94D1IzvaPF2BKvyAJNxslJo9B4jt1QpyFpzxcACGMg/qfKl11TebK
	 rbPH+oF4rh8vkdyokknfw3dB1e932CtC/SKtbqoq4tFAgR5qaiXKUHXGBb+inEdKZqMZo
	 Y3WJ2rIp08pMNrRoOvL0Db81rfoe0VDzXDe1ivbUaiTArSKQSXf8JH1iVVgGe97ySfhZG
	 VvxAzQk8TWpuckg5zYtfTwIOb2nHlsdQ+zXB4C6WHKKJFwSFi0Tcxx6C05DY8xqF20g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OkNoKWy877QGR7c6+/WphMIgRsEKotIhQH7bYjh4nIg=;
	b=euy/3dF1y9E4+g3KKFopLiHIYHrnBfAcLvki4fzL/sSAdNOdyWYl8KkUEnxZtYBwXrKW
	 xYOn9oU6Hy5oowWRVOT39rpFWu3+e75hpfwp1zUrXY5B4mNLTZwnXIH8YySPiw4LfKzzk
	 /OQP5mhRfN2t5SdiRpLxEJXMNUuv3qBVHyyStmvlYLydNtLQI+QMQweLTLn1dEoeABLNN
	 +QU7dotmQqASbMYXvxZCZZl5GE0iW2DDQBamRp/uEfRj97SVKo+FT76bbqYE4E8aULmYA
	 SyTDjgHglMF280byUT5Z4MC8xxKhfQYU2eViT4ji6ytheKtJFlN36EmgaznC5Z4Ar2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytesatwork.ch;
	spf=pass smtp.mailfrom=bytesatwork.ch;
	dkim=pass header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SugwwORC;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7FFA606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 09:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7FFA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SugwwORC
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so631548f8f.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 01:06:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796375164; x=1796979964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OkNoKWy877QGR7c6+/WphMIgRsEKotIhQH7bYjh4nIg=;
        b=SugwwORC3nVkBtc5j1zEiZxODuT74fFYbSEvsRY4s3j4D6/4dgSmX0zKWYOUUCrEML
         HLH6EidcaKzwkzjjJpO1AYVd2eUzduc/sSgElqrQLOffGYelKufuUsFtga9VlqE/85ev
         lHGP4sNw8P4+UYYK3mLm15MbYO1Wpc1ze0Hx2vvfExf52V7h2dGD/D54WiM9quPCkUdm
         6hZUrN/xFcgzsHQoqy79Vy0Ifzvyvfs/oTBH8eqwwy/iRo7jmRG87yKD9wkq5bKjT+NF
         3dGIAxNrcVJmPls173HE7m8szxwfnouKcBezizIHtiDmzr++yAurnhPOYPgRXN8lC9ia
         SHig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796375164; x=1796979964;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OkNoKWy877QGR7c6+/WphMIgRsEKotIhQH7bYjh4nIg=;
        b=XdmQiY7l8YFZvdy91Xj9OXrNM1MmADFRv2r1tKodQ0LN0bjYeDLt/8kc4Vooxy2OAU
         sEjNWNXLxu3SDoZ+HV6CVtqFoIjCDTuo0Nj+y0uy3AYLf0JpagYEl7IUWUJdG8G4BmnH
         12lPkghOF2eTRKMn2ZGtdNlXST/sJwZ0WHanusa3QzLcTqLjUZVayS9g8q+Ry+BxPYVK
         Mplmxr8D0qr8gHTAiEiYoyWURTMlKCU/Dus4tlBCPsvHTT7dwYOVLurHx4oW/Sxq6DYb
         qwVniFU2xRDpw44/4tPfbWDkkCLszio01HI6xUyM6vbAV1UDPJUu29XjCJOwVBizuNiP
         MBGQ==
X-Forwarded-Encrypted: i=1; AL+hErHmadfatAju/v9x4qUmLmAlOa5MEPKshFqxtbZ+/AJbRzpbkzPzlt2W8X/DT0CUGcN5Jt5xoUOy/AtE@vger.kernel.org
X-Gm-Message-State: APuU4Z/7cGSrwfYTbnR8ixp0cfxpi/Q/NtvvVaTkIicTAp1vMAxAaTKI
	5OyVoTC0ECcmePAbOtUlPC/1iQjA+5msfBVuosAPWjPcutwpWl4mugIYFyQZ1nzXEjc=
X-Gm-Gg: AZFdTZfRGf//+ydRaqVlYkNC/VoXBqnyfMVIfGcE74tDgCE9eASaVzHT0nH2FlBYVBE
	fyZjuzTjbOvc+lhhaDVszJFQIIbe4dqmuNXPUonAO62FF18/PkeH+b3O04O7YbX1GhZ+hheaNky
	G9XGFujzwZ4wJp6N1YOb7q+4MNeqdX1+y3Dp23pY+HYcEVJujJJo8gH7APOiHmL7tpcEMJgbqul
	SFYxioKlOTEFHrh6nBw17xBstcPPhe+qZbHEec/LdMf4/w9TP85o6T8rLZJ/8YUQdJ9mmX5VOp5
	/0GSZ+eBfhDRFBK7y3PogcsQFw0Tr3q6z5wsu0OfJJ5gnuELIbXUpM3mGqxUXvLk7H967hhMXA6
	huPK9pzvEXtpFhZhMGQqmzMreBEMbWxw+umgc3FSYkH2VdXXEqtrThYROQ/KmtWytJJp+G7TzLS
	CDtmTeayL9lG6cu1AT1CKP0w9GLWWMTRDP8VC5jJuZQISwGej7SjEoC0iaQBhgpTtuyy7IaNKvM
	VyNN5xeIKzF5eH/9NZPZxbFOLHty/LBBJJRjyrOqu7vYCTBaBU2nh7qfROHAbBLD7Kn/m7sA8l3
	TyDUHqnRvkXiWF7TBUOvtrCgQhwj8ZGWE3aLO7mPQqOErEsMQds4m7U=
X-Received: by 2002:a05:6000:609:b0:4a5:33ad:8724 with SMTP id ffacd0b85a97d-4d1dd3af2eamr2756894f8f.0.1796375163980;
        Fri, 04 Dec 2026 01:06:03 -0800 (PST)
Received: from frobdeb.bytesatwork.ch ([213.55.198.19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8ab8sm4093852f8f.20.2026.12.04.01.06.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:06:03 -0800 (PST)
From: Frank Obergfell <frank.obergfell@bytesatwork.ch>
To: Nishanth Menon <nm@ti.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	Alexander Forsch <alexander.forsch@bytesatwork.ch>,
	Frank Obergfell <frank.obergfell@bytesatwork.ch>
Subject: [PATCH v2] arm64: dts: ti: k3-am62l-main: Fix sdhci0 clock parent and HS200 capability
Date: Fri,  4 Dec 2026 10:05:36 +0100
Message-ID: <20261204090536.347095-1-frank.obergfell@bytesatwork.ch>
X-Mailer: git-send-email 2.47.3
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

Without assigning the HS200 parent clock (<&scmi_clk 124>) to clk_xin
(<&scmi_clk 125>) via SCMI firmware, the eMMC controller on sdhci0 fails
to initialize the card with timeout error -110.

Set assigned-clock-parents for sdhci0 and enable mmc-hs200-1_8v to match
the existing ti,otap-del-sel-hs200 delay property.

Fixes: 5f016758b0ab ("arm64: dts: ti: k3-am62l: add initial infrastructure")
Signed-off-by: Frank Obergfell <frank.obergfell@bytesatwork.ch>
---
Changes in v2:
- Drop unverified DDR52 mode and TAP delay properties (tested with HS200).
- Clarify that clock reparenting is handled through SCMI firmware.

 arch/arm64/boot/dts/ti/k3-am62l-main.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/ti/k3-am62l-main.dtsi b/arch/arm64/boot/dts/ti/k3-am62l-main.dtsi
index 5ee30565b3e3..5c4356a7b44d 100644
--- a/arch/arm64/boot/dts/ti/k3-am62l-main.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-am62l-main.dtsi
@@ -286,7 +286,9 @@ sdhci0: mmc@fa10000 {
 		clocks = <&scmi_clk 122>, <&scmi_clk 125>;
 		clock-names = "clk_ahb", "clk_xin";
 		assigned-clocks = <&scmi_clk 125>;
+		assigned-clock-parents = <&scmi_clk 124>;
 		bus-width = <8>;
+		mmc-hs200-1_8v;
 		ti,clkbuf-sel = <0x7>;
 		ti,otap-del-sel-legacy = <0x0>;
 		ti,otap-del-sel-mmc-hs = <0x0>;
-- 
2.47.3

