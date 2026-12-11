Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002326;
	b=JBEPxS/kZQXma4Ad1V7wm2olAVKGZ9QSTt23dx8IYF/2H/Sd56akg+H/SNd3IlDNEgFU
	 9cYyEMMHEm5sm4ssnnjtp/HjzgJ/xBG5dY0yAw1HTF195rWwqMJpNwi2doz2da4wG74Dw
	 k5OP0IW3/IN4IMe8g5c++iMCwC8PdjFc+AiO478K86YVyRhh9NQ33pqF4D+BDiC6FskoL
	 hzY1XYBBlCsmmn4sTb5Eh+bd4Al4hXF4NBB+idrjbfHq0Uyy2BTnn8Wc1RzAgnW09c8KT
	 nNKVgaiuLz3TvEXO86OAt+pzngv/bw7YJPZRuQSkVuWGe/qK8gaHXXAvoamB5M8g9kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aBwMlW/F7TmnTFlVXG9FEW4xHPV77zIhCBh6J6wW/qU=;
	b=RUXsYiGSdsZ6dmXpIJNGwWj5nq4pJBF2rDJB6NtUo+iVWQF4A65KWgEB3PHuRmM7KYdz
	 7owQW9+QkktdnFn+FllROP1LAQsqBOSucj0gz7W+Dp+1imypRqAN9c4ol+ll6CF1DSafF
	 oqA8xoBurbT8rSjoDAYSjAtPvMsLE+iahU/wr5/f/6mWyO0gsmOXnCaMIIsYt3Ohx19Nu
	 ZcmKftGMBBZGkxcQAmHIBRA9Ak0isFq1YroIfvQc9huPErC0gLqPxiqWZuyb2i6sf8Ujv
	 SP/B2vOMb8Hj2BSyAJOP6sUdW68mpNqiT1tYqrCGnbet2+MBsS2ZInR7VWJiwedMiMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhfdHN3j;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECE95606A325
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:18:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECE95606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhfdHN3j
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38747f42472so1512888eec.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 07:18:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797002325; x=1797607125; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aBwMlW/F7TmnTFlVXG9FEW4xHPV77zIhCBh6J6wW/qU=;
        b=nhfdHN3jPYmMm5cp8iC8tjC5aZnC3Hk8n3WYdsvy2R1qM2G5TMwyvT6b+1/U6kCRx7
         sOBK/Azfm7jOYPEI4L30CmjC+lQcXtxzI25IJWIZ/2eIRVeNVpHjbtMcXJYZ6XgdiWNu
         svJ9jyPmRJdJ+7EKCoBFYZq8qo0h7gPuIWwEHc/imTohNq1fhDO4Kzaq66yw1YbYHEHE
         zF7TI9AGWlTHKp/PuX2pWYI3XesgBOewhTnhvlC1Mm1KZBVg1KKibJuEfZxvpaqXZ6MM
         tNPtEHI4UNGGleVa9rSC6ge1lCZZLu81dAqTVVOW/ujfgaapIB/aZtE8aWFOIYjaF9Qy
         e1ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002325; x=1797607125;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aBwMlW/F7TmnTFlVXG9FEW4xHPV77zIhCBh6J6wW/qU=;
        b=SU9B7a2UdZ3P1gQ8knCs3qiENxLypLvqNeNu27rA7zPcyx7tChEurF/AFmXtCcoXts
         dlm/I745I/1jfXHOssJmNd+Veps4H0eob7See9NG2nfDPKmTB1x1yRiueg4ePX2gzdQ1
         LkM/5FE243m3/rfqMX2bXld/bccF2M/DM14w1vremJbRPfrUHd7JYkdZrIPCNJoGHx/c
         HOZu4q2jD8jEO1GxY0VwYyu6sHaXdpHRo3aSsGE5XCecBnPl3PK8ArQU31JSBg/YChOv
         B31BRUso7LohS3unLS68nrAYTWO/d19Uj0UO1PLaEPdN+2dD4ZPZIT52FrwlMySkheFk
         cvgQ==
X-Forwarded-Encrypted: i=1; AL+hErHIK6LU/YNqp5BjCEWVg1q1z3wk8nsIS9BAe8i1b9uj+FpvAjrtmDdZpH7HC7P8kWISjKNnElo86Wug@vger.kernel.org
X-Gm-Message-State: AB4q+uFT6QLH/9dL7Q7ZWH/Ra/evC77eX9TGFIsI5yQvxr0+zVl3gLBX
	RoSH+00A7HVtNtDQGyGAB6vURK1A1htcmEBOcGdk6Il8PXFrDRhXxz4g
X-Gm-Gg: AZFdTZfDQt0AX2Gq9NehqeepuGdlOpTgKRXrZejQOT8QOZ1KNJRZYcXrbM4EsphrJOd
	cGbgk1PPuCn6M7Ap2QodvbDnyXO8mw1bI1+C+OrCcaT5UUxXVWky2Ou29cEMTfayHVzHnOqVM2/
	XdlTiPRwiQzHFCGFC1pUcBcydfGLf4R5CFeSkRhA0+Axv+R8nOo8ZaKgN3dducRWYFhdP5l4mdW
	wkulKyu/pQ3b4hyENJRbyhV/J7/IRa4iKFa3BhUKgxuXA0JpuUBpa5IfazK6YTeWHmP83LMhoxe
	pWSFo8/wm10sXe82DUag8BJa1yHjce3xPINrlVGVfcztRCZmRlUiDZ72Mm42Br/HG5tCULAN1vg
	5dawMMTrDao2h6tShD/OnXLVlK+xYCJFUbWmvs12mfC8vk/+MZJCbeg+CguxrRJ2O2zib/W0Yiv
	oSeBFaNkne0WbtLiL88knkpzFwY99+K5y0cDFat9BBrVZS1Au56EHmgpLG7f7atdL3q85Q3pXhV
	Ty7DXn+TTweIq6cn6cMwmxWDJQ3z57xhck2PXD7NQpoefbq0mgodsoICM4UIP2u2qPZmr5TqfUY
	yqFKGgEEJj33dCdlWtMkFUr1L6sYpopJPnjOaxoIkMxgGfgwqfucEhky3cTfHG29Ouw/rpi1CxL
	hAD2wd3yFJYJdYhOCVVt8F8Q=
X-Received: by 2002:a05:7300:6c84:b0:387:db0:ed7d with SMTP id 5a478bee46e88-389e361240amr2882195eec.15.1797002324912;
        Fri, 11 Dec 2026 07:18:44 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a800:cdd0:dd60:6cdf:dbc4:2f17])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77f1dd7sm6483332eec.28.2026.12.11.07.18.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:18:44 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: Frank.Li@nxp.com
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	stefano.r@variscite.com,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH] ARM: dts: imx6ul-var-som: Encode Micrel RMII clock select as <1>
Date: Fri, 11 Dec 2026 12:18:31 -0300
Message-ID: <20261211151831.898287-1-festevam@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The Micrel binding now requires a value of 1 for
micrel,rmii-reference-clock-select-25-mhz. The shared Variscite ENET1
and ENET2 descriptions still use a bare flag, which triggers the
following dt-schema warning:

micrel,rmii-reference-clock-select-25-mhz: True is not of type 'array'

Encode the property as <1> in both includes to fix the warning.

Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
 arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi | 2 +-
 arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
index 6b1e34347bec..083a13a19180 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
@@ -39,6 +39,6 @@ ethphy0: ethernet-phy@1 {
 		reset-gpios = <&gpio5 0 GPIO_ACTIVE_LOW>;
 		reset-assert-us = <100000>;
 		micrel,led-mode = <1>;
-		micrel,rmii-reference-clock-select-25-mhz;
+		micrel,rmii-reference-clock-select-25-mhz = <1>;
 	};
 };
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
index b29fcdc079e3..d410dcca4866 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
@@ -34,7 +34,7 @@ ethphy0: ethernet-phy@1 {
 			reset-gpios = <&gpio5 0 GPIO_ACTIVE_LOW>;
 			reset-assert-us = <100000>;
 			micrel,led-mode = <1>;
-			micrel,rmii-reference-clock-select-25-mhz;
+			micrel,rmii-reference-clock-select-25-mhz = <1>;
 		};
 
 		ethphy1: ethernet-phy@3 {
@@ -45,7 +45,7 @@ ethphy1: ethernet-phy@3 {
 			reset-gpios = <&gpio5 5 GPIO_ACTIVE_LOW>;
 			reset-assert-us = <100000>;
 			micrel,led-mode = <0>;
-			micrel,rmii-reference-clock-select-25-mhz;
+			micrel,rmii-reference-clock-select-25-mhz = <1>;
 		};
 	};
 };
-- 
2.43.0

