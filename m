Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197669;
	b=sS5HUFxJUsmMz94hcxsyseNUQkpZHyL9N53P7C+5M0FHufRWizkr1PyOtLkKLOzP7i2k
	 oL/l4GwdLTaMZwCPDrp+gNyPlKOC6av0shxSwJFz0nafpn9xKbkFp86BJEVszEUpQTjqm
	 MgI0iUCq1fvLVmsRWkkxLXTBGfR8ncWFN/zR1VDjSthF+ata6JbqCvBCRisebiA6DHn9c
	 EzUNmitvup+cmwYOKqMwN0E7GfK0FZg2KXiawxfBBfazBP7jnGfiGcl/LsGDkjgtGO4rc
	 YckvnFTf0lDydUNshb32CMmTdK87/wb1dLNh3gnAAB/prtcAHquwAhFoThlrh4/rmPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qlHvZtWTPCvlFYVBL1YmpJn8Ymg1THyKBVExXP/CN4c=;
	b=BhWVqI6f0p0hLRJxBK7M3xyceGw2KNIMYsTnW8TjAjcDNnqU2jVIzF5Dt0N13nYZQZBc
	 9ITPSfod/hUoTkBSnVi+qOysM3BvZiq1R0YSL1tDwd34rIbRgwNxCgTUy44nL3ycRg3Xn
	 woWLCtkzQ4o/euRL9vzH1GKtxIOAoC/OvvznWxDTpqWsPEARsnvMsGDJqaG/O2a6qsHKB
	 bjZ3pRm4c9pG6L4TUN5+vmxBw+eM+5L9TQBXi0oIYjY0AEaXhP5U3zCL6uQsOn5F5UvGL
	 kR4d6rSSX/DVN02P5ut4ZHM2M01uO4wVbWd9dGlUm3CWXUfu1mhvcAu0RThAZmn6F6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v80ZfCxq;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA46B606A339
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 21:34:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA46B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v80ZfCxq
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso3927399a12.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 13:34:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797197667; x=1797802467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qlHvZtWTPCvlFYVBL1YmpJn8Ymg1THyKBVExXP/CN4c=;
        b=v80ZfCxqIkUn8N+slUompoV+9rGspv7sgjRGQ8jQIYicNMvKR4p+m5nlYTuioiC5X9
         tNDa3jAXjfI0IZr8DuL2NE0taHlfoYJ2dO6GSfOdD+SyjQFfzBC7XghULPKOb64WxxIg
         ysBZtWaRnneV6OAJmRPDK1JkddU1SiR0Ws+Ugas5anO8GJ5z+kPLCEpbQhLclEuHbEVr
         Czh3vPsI38hzbw4T3IOn7JFWbC0mlmDNoCyV3ybMflqt0I5jc6tz2giRZquHegG+cVs+
         Tc4aN1fY3/ZWtzo/qNG7h5TKrqgzwQv41CNKunK7Un4v9TH/nkTd/OJhDletQumFOFgQ
         5A/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797197667; x=1797802467;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qlHvZtWTPCvlFYVBL1YmpJn8Ymg1THyKBVExXP/CN4c=;
        b=h300Ubey8ESQ2atRes7O8u8t+wnVcp91nFw7hZAy/y6Frhvvoqkkugt9rq/IOlrfS2
         uObD2JOOxJqT/WteFtWZVfRh09mL+XSVQ7VMnRgNZXT2cyKJHbFA6xfhdghd+UxbWJrF
         MBgIENAM3/zXYEQqDtqUt+M8FznXHxMTQoRw2LH3nF90PohmQjV5BLLoVGUc+xP1zKVx
         X67o96vtMsUq262jj7E35nZJAY3psS01k/ff9VoZv+2/eheWxmpGbQ+O8iu2o43zGRdI
         T1Qs2ECimiC3RAEH1ohj5+z/8mymWJpesOa6Cu9C5f7tulf9IL7pzy7DjD9mKQYtn2EB
         OhvA==
X-Forwarded-Encrypted: i=1; AL+hErH1s5gWpcaY8IloSSSh8r+q/xSZ6kLwhzlcJ3X4XEx/c6BCoL3A2d+KRkiCK4PeiDmBwPA+RZTkH7Li@vger.kernel.org
X-Gm-Message-State: AB4q+uERvCQ/WcokLIo/zvW0PrLeLF/rcQtGBPYFUcTDYio/lmgFog8Q
	m6k8LgXRu/JhYI+19xOngRG7FGar/XYWhobRra0HO1zzfBwlwa2TZv4=
X-Gm-Gg: AZFdTZchzpYu1JpjZm5kD5JwfB7QhoFGEhNFlwc0+8AqTUsJnntbSxQhm1R7UEvJeuS
	l0ld+LbPjusOHw3AhVjSH1AHaQNsUoOn1V7rbBjKg2rXvGjpyjcvmvn8/xYDgKfDsInpoQDG+1K
	D/csCjTED2sf76muKsNWj7p/wEKbJMuFNBgv2gDVjfahnHS2rxOfJOQ3SxI84LleXZWXuxEWBAa
	+gOGZfOG4ts4x0Ox56dmuLkVYKuplqEkUYdUoKw6iOpfURFfOvetF4sbU84BAkawLALY2QZiGb8
	zRQ74kDoANrB8snt9aVrSeHQtCqnmw19bUoKb31o7b1fRRv88bOHZYRzcRMtyk6CynQr1PLyUK+
	KWqJ8PsoCTFviVzQ0kxNm90wRsJJJU8/Yst2AO6wl1ucp5XATtDfsqsdDukD7NrIisJ3gq6SBfC
	0sZ9n72W6i9VxXatDzX876tXH6C0jyXD6wOFES8g7vJPZJRfJ/YCSMRjsX0nNnSVodTltmgg7OM
	anZeLZ95cjKky6vRChyUdrkMEYM3TmseJ+tWE8Io3SaZOKDfibIAQ9HUh3tpv2Iw98sDcx4aB+N
	nebD9kuNUqpUEadZvw3bOESkbjeRHdZ6lZ4arFsl9IqbiJVlF/KOhSiKMH3p9vf0Zb3cfZBZBhZ
	KTU/bmtrfKZVPoS05kaKrcEIwt0gQjwoR16C3VMrYJTl+WOiiAddTBD4Bnw==
X-Received: by 2002:a17:907:5c7:b0:c55:64aa:921a with SMTP id a640c23a62f3a-c55e936c158mr371607266b.3.1797197666810;
        Sun, 13 Dec 2026 13:34:26 -0800 (PST)
Received: from sohrab-omarchy.taila18b31.ts.net (2a02-a44e-4ae7-1-c0e-6d5a-8ae2-915.fixed6.kpn.net. [2a02:a44e:4ae7:1:c0e:6d5a:8ae2:915])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56011595a2sm102867766b.0.2026.12.13.13.34.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:34:25 -0800 (PST)
From: Majid Hajiheidari <majidhhdri@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	=?UTF-8?q?Barnab=C3=A1s=20Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] arm64: dts: qcom: sm6125: Add UART9 node
Date: Sun, 13 Dec 2026 22:34:21 +0100
Message-ID: <20261213213422.81366-2-majidhhdri@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213213422.81366-1-majidhhdri@gmail.com>
References: <20261213213422.81366-1-majidhhdri@gmail.com>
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

Add the QUPv3 wrapper 1 SE4 (0x4c90000) GENI UART node and its default
and sleep pin states on GPIOs 10-13 (qup14) for Bluetooth HCI on SM6125.
Use interrupts-extended (as in sm6115.dtsi uart3) so board files can
append the RX GPIO wakeup interrupt without deleting an interrupts
property.

Register, clock, IRQ, and pin muxing match downstream trinket DT (which
dedicates this SE to Bluetooth in its SoC dtsi, so the pin states live
in sm6125.dtsi alongside the I2C/SPI states). Active and sleep pin biases
follow QRB4210 RB2 and QRB2210 RB1, keeping RX pulled high in sleep for
GPIO wakeup.

Signed-off-by: Majid Hajiheidari <majidhhdri@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm6125.dtsi | 72 ++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm6125.dtsi b/arch/arm64/boot/dts/qcom/sm6125.dtsi
index 5f558b54807e..55f44c000e65 100644
--- a/arch/arm64/boot/dts/qcom/sm6125.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm6125.dtsi
@@ -669,6 +669,66 @@ qup_uart4_default: qup-uart4-default-state {
 				drive-strength = <2>;
 				bias-disable;
 			};
+
+			qup_uart9_default: qup-uart9-default-state {
+				cts-pins {
+					pins = "gpio10";
+					function = "qup14";
+					drive-strength = <2>;
+					bias-bus-hold;
+				};
+
+				rts-pins {
+					pins = "gpio11";
+					function = "qup14";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				tx-pins {
+					pins = "gpio12";
+					function = "qup14";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				rx-pins {
+					pins = "gpio13";
+					function = "qup14";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
+			qup_uart9_sleep: qup-uart9-sleep-state {
+				cts-pins {
+					pins = "gpio10";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-bus-hold;
+				};
+
+				rts-pins {
+					pins = "gpio11";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				tx-pins {
+					pins = "gpio12";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				rx-pins {
+					pins = "gpio13";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
 		};
 
 		gcc: clock-controller@1400000 {
@@ -1191,6 +1251,18 @@ spi9: spi@4c90000 {
 				#size-cells = <0>;
 				status = "disabled";
 			};
+
+			uart9: serial@4c90000 {
+				compatible = "qcom,geni-uart";
+				reg = <0x0 0x04c90000 0x0 0x4000>;
+				clocks = <&gcc GCC_QUPV3_WRAP1_S4_CLK>;
+				clock-names = "se";
+				interrupts-extended = <&intc GIC_SPI 312 IRQ_TYPE_LEVEL_HIGH>;
+				pinctrl-0 = <&qup_uart9_default>;
+				pinctrl-1 = <&qup_uart9_sleep>;
+				pinctrl-names = "default", "sleep";
+				status = "disabled";
+			};
 		};
 
 		usb3: usb@4ef8800 {
-- 
2.56.1

