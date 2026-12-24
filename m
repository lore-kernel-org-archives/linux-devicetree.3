Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798084763;
	b=soHPWkmVzNtpLSuN2Pr4pdt/UZMHFbqhOFORlmOKZL5OLwQhcHcga0bZdbZAoTnggMWl
	 pH8y5tt4ftC3fUPGJT9aviw4I7xI9OojemvlsUL1CEAathhTqhWE5YvPqjEpYT5BT/Vb7
	 bUcUhIZlGINbKzcEIoD245O7m4PuNgQGppxsG3ZYVdoB41XbO5OCLT0kIxBCuA375o6oT
	 Zgjpg2I2msHKO5ZzzR//PUHRj/L60WlVgzMkNMmV4WtSdpjWMe4Iyg6UlHjPRLSiKiLxN
	 6FWXLmb9sAV4zd2dYeN7qLyeNgYqbX5ZE4Y/3WCLylZiYcj7UEco9jiftKHLQnn5IkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798084763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nuSA5UL41dzoC7gPAH3DyIZ4cCslk2yKWgu9grmaAV0=;
	b=x55JY1u7gIqBzA9iW7jDrZ7TnxbmetZOv84P2mIYZxzhEPvmVAyaziq/IOZ6IyDbBvDH
	 yYQ5VDvOQV7Giw+9x63wXZnsB0OMT2pVgszYTPYR4vUF9cN/aM1Kdj8bJBVSnortKKAsz
	 gxunF/sa0cPR4SYfvnEpMZr2dqXO6K9O6/6bsYf/s9joiy3wn9hw+nGIqH1LGIW6dni+4
	 RxeroqDcAqFCtaJQuf20Plx6GtfO/CglhMaYUH3l7H5LFYsbvZfvI4Tj7ASFptMh73tzL
	 1OxcXFkluVIPhnMI0jGssO7+a+iHvBMe83qxMWMnAsECcRn/M5y8qRcNZ5BXBkG4F4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sgEe/BL2";
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57637606A31F
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 03:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57637606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sgEe/BL2
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1b324c772so1470488a12.2
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 19:59:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798084763; x=1798689563; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nuSA5UL41dzoC7gPAH3DyIZ4cCslk2yKWgu9grmaAV0=;
        b=sgEe/BL2SEUKaZ3EYn0gcGj/4uEZ5hliWGiUq3so25oVmOb9PbuU28bReKKmd74XA6
         J4bCzbi9Pwi5qJnJ5Q/tggHlil3/ubFNusbNgmEdmBaP2XKr5lMYwXpooX/PtlbtYvAf
         gZ9DF6OzKEWBPsHd8V67fUockfxvEl3ycuQPr/i20qIB+T0/DuggRPoEkf7h5HWqhrp4
         HGealdj3el1DlBuFXpbCoDd6qU0ddtE1Wo8EYEdD/S6yQhM4NxDnXorgOO03dcuWwjZ5
         z6mGk+0NfuLaKTNHXVF7g5K6BnV8t4JWw8RFhE9ztaHPKHgmLG/2nacZO+++ehQy9yC5
         8zHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798084763; x=1798689563;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nuSA5UL41dzoC7gPAH3DyIZ4cCslk2yKWgu9grmaAV0=;
        b=NOnoT1nT2Irn3M3IfCfppXrEI4TIB0tpA1tin1T0tQeXtslivwR9hMOzmK9z4Hesfi
         fEjrvUonJRgPUudydn892HK+SgdHkOzdrepD87nzOcm1IGDVYHjihz87Ydr+FjNAT/OB
         kcxwWG4Www0DDEfkPEaG4aFCDR63jakTOvcWxWJZyLsisWRv86hLH4L9i/Xm34f/39NM
         Xw+bGQoJ32qaasrLMaL/DHEKBZTK7juQyPYyA1P0EPqe3XB4ZHgvc2REz1MRCFBEARv4
         WrQj/5qXPgA0oQuD8S4S5O/dikY6YFjG269/1DbDDlkhCo0HYySz+QNgUi/WR+bJUmwF
         3dGA==
X-Forwarded-Encrypted: i=1; AL+hErFHVpbgUk60fNcOmAUpGIBCWbvEecBbY/4Z14KpSWJGiJO1NndV6/Z6tjO5ZHsQaFHgAgSC15fNrpfl@vger.kernel.org
X-Gm-Message-State: AB4q+uFA5ebSG8Jz2awJ4cccMrVcT4b1OxlVuxkeBLSx5Vas2B36bTzd
	LtuUSWih/EVFjWnMK9x2B0S2WNdEpwM8l/I2NiGHvDix5qqoU6hAmVlx
X-Gm-Gg: AZFdTZelAozqW1vXTiO5FqCA4xFSRmSxSaWP3TkppPAs61YGGpop/VdGbcDpaJqVK6w
	jkcRP/GGaojuNYW6nTzoiUfmUeW0B382m37TVjw03DahaPfeIGm6nvIjoy3HUSMIgDJcvAFANeb
	pUU4IrMWeY1GSIImVJFnxFn1Jk5o/Loe0fps0G8AS0nmpq4CipoixKI5s2BG6dncthPE7LUpxe5
	D63WH1hT/WBFEfBHRb25BqY6AzACBj6R+IksFgABZ+zMpYkkLEZLySjEjoOp/7elSdeb+kGQ86N
	oG9AQFEXNzKeRp/MvidMsRLRU0aAzHDirhmr5wYhjfoWtEVUa30MVel5zEVJ/Nog28a07U50ncE
	+cYMerRII4CJAp+T02JdsNiGoXqAvbLwsvO5IOtb7zDpFIffHWISrFdpUm8Rt54vH8j5ii+FQf6
	arDH5Te6ZbIoGkYM6wVD6z8DkKt673ri4IgrUNp1yxdxNFKUDdOLHkX/N1nH6p2/77TQ0mTpF6L
	VtnPG64OYat4BjFWFauFFi0yuNAZz1mUC2CDqgDSQnfxFEItb8CusG6xIihAGVp78x8AOn3/+r7
	G9V91rvOnMkSBNv5mGKh6Hnx3/1rxJcMe+2S98sjl4/ObyzCeXWwmJ2pd4MRs4LgqDWTrP6r4M1
	VMyzahjBDBd4CtddDJl/rKjgCkvWS6n2mwP0p/m6CbvsmW42DhfF2dWCSQSsq2azJuyIC/D14gT
	vuVcTQ0DVsgf/3
X-Received: by 2002:a17:90b:4b89:b0:3b5:32db:12d with SMTP id 98e67ed59e1d1-3bbbb4a139dmr6561198a91.16.1798084762550;
        Wed, 23 Dec 2026 19:59:22 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4ed87bsm16684990a91.2.2026.12.23.19.59.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 19:59:22 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: dts: qcom: msm8916-ufi: Enable GPU
Date: Thu, 24 Dec 2026 11:58:51 +0800
Message-ID: <20261224035858.3782329-1-hjf3108@gmail.com>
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

The GPU got disabled by default because hardly anything uses it without a
display, and because the driver only bound it together with MDSS.  The
latter isn't true anymore with msm.separate_gpu_kms=1, and these sticks
can work with Mesa to run OpenCL/OpenGL.

Tested on UZ801 v3.0.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 arch/arm64/boot/dts/qcom/msm8916-ufi.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8916-ufi.dtsi b/arch/arm64/boot/dts/qcom/msm8916-ufi.dtsi
index 5719933fa8e0..1224235ab5e3 100644
--- a/arch/arm64/boot/dts/qcom/msm8916-ufi.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8916-ufi.dtsi
@@ -83,6 +83,10 @@ &gcc {
 	clocks = <&xo_board>, <&sleep_clk>, <0>, <0>, <0>, <0>, <0>;
 };
 
+&gpu {
+	status = "okay";
+};
+
 &mba_mem {
 	status = "okay";
 };

base-commit: 457855803966543b2fa0d6407e87df50820ec572
-- 
2.53.0

