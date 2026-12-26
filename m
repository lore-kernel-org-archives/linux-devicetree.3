Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798297571;
	b=x7MwX8iIPq+00xrFQ+RtbbJAnd0qruTMHzJhmvbvOPLKGhcmwd96PrZfP4nfV5UJwPGp
	 eSckzFf5emujyk8DCM/04PFURufWYLIbTdXNeW+7IjYK7Fma2+D7oQbNPLFUU71lLlnua
	 gsUci9p6FQseqOKVV3VAj8VTSttvsF4vKqyaX5fg28WaVGD4/CzooBKWSc0Ti/EI2MM80
	 ONaTtz/R7OpOLXm4fZX6dKdcuv2bxOQFHq+TQiIN/1ojkeXwS9M/zRCWXTYUZhuuBJrPi
	 3LU0mCIy4lU5dgq5tgDgi5WKRfrZbWH9zjgvrub2kTNJet5wZuKTcR48S9ECXC1QR+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798297571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lxgm/0WK1Y4DvNIGFUpM1UxA59CCT7xMBYURPJgcwKA=;
	b=w8+DVbRgpBrSOZUAaZ7g2g/KFu1JHQgxV7ErkTtJXA1npe6I+HxEpX415veGuAj/cSz2
	 2SD/zzAPQRS7uXOQHEvUR2YlxPkFmnsdYQWL+kc1/e7pWp6IVZmDvJbdDLsJfiqWK/cb8
	 dMhv/yVgfoksdrZ6hNTe1WexSsjVM3/WfOKSlJC+Xh4iA60okXAUbsan0YuS4kP7P1t4F
	 Z2ArKx0+5QJv5bQTxepoELuRu7W6jJp7/AY1bmeBwrHNoIkWp4yGbIsHmyR6gcP7o8d5G
	 I7qWM4llNULpvShqugVnKKH//VKxAdD8B32XtHCJW8NtvPRC5WpOqVG5v6v57WCfdxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=D834Hq5l;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E868606A320
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 15:06:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E868606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=D834Hq5l
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-9524f0aecfdso519238885a.2
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 07:06:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798297570; x=1798902370; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lxgm/0WK1Y4DvNIGFUpM1UxA59CCT7xMBYURPJgcwKA=;
        b=D834Hq5l+ZbjhYF1kQz0YVGexonE5seZKlhzItk8QUPpIrHI0ysUG85eUrrZZvW/vT
         qNtcAMezhJN/lqGYdlF902/DfdQOytttsXdEXj5/zCSHu8YMtJvMwRdpIwPtzeWRl06W
         k9CH4PPDXbV5MvDYxpFBLG+6nWsfRLlzF7mU7/6xX17g5a8wYU8v4wwDqu/AWNX8ngZD
         wow+FA3jjExwD3OpUWJhCeHgH9o1SnmeN4Rxe3v0CGL3w+Iz0f4PbXR9V5AZqMZL0kiX
         Xbi4GYm3TVgHA0ReK3fgJbderThGK+gJbGRwt/sqdQtSXjF7+FVl0cNmZK6QMBPAx57/
         Dj7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798297570; x=1798902370;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lxgm/0WK1Y4DvNIGFUpM1UxA59CCT7xMBYURPJgcwKA=;
        b=Bw3PcGM94SDnCiAi22IQiJh1l/DmYCyW1QKM/yeMxqz4kTyyDZd42OB78cvmzX2uzr
         2etMizc5UV7AFs3SRNtJzk7NJblUIbQs8Q9TGZkEQMjXZ9SfHYBmX8SyZLgrTUUyKaZl
         OshLM8mZHHBSxZ926OsaaywTIUkMVRXGmzhDn6Bdi3CD276cwOgWWsfGsKyveGjVksnp
         /t5HxL7XRdV/Sq5XBjkMFgUwa6dQP1RQg+i7uV1QQTetc9QnepALUVjRGzbH01+WyMn6
         xblubnt8vrkdCX2YIED0i3l6OYyQM6qdfEjUlIHtc+EYcxkcokZ6meCFAoMIN9R31sbD
         AMAw==
X-Forwarded-Encrypted: i=1; AL+hErFIX/nGsA5vxUEvRWDuN3UEz+4r7QpB2LYDj26PwR5gkM35iaqTd/HTN3T3rMOnwP904BeMUt4AB0pP@vger.kernel.org
X-Gm-Message-State: AB4q+uGOOpbWhD7VDxtDjpa+F9wKrVIJ7svE0pGiPj/66YhzzvOaqua5
	22Sa/ps20bOgHoDw1M7J4UAKWMWg8WPK2KyYSbNB1gjHPpy9AFyH5X+0sVS7PPQebEM=
X-Gm-Gg: AZFdTZezYOzsDabfc4wpg6PnE1JvNna4LBdTf4K5uF2+5iz22vBF7pu/JnmjAki1c7s
	C3l5HDe2EIRXW7UvGa6y846D6PZKbZDvuanfhjXXVh1ClkD18C3EHpAGmdimj9kw7yc1RiwPTiw
	9aZ23Yuc/g19Iq084epl0wMUy3fHgmkTu5vgfzQX2ZQX4vrFqjzBd/59SNiUSJbaSIJRzO1jB5e
	UGm6LCm/u39tpWJvptun3INUFI1yyCEPw5Mbx9gJgHtMnuEOO5VEhsiBZxQTC7CuZxH6pnlqZwU
	P6ke5Z+d/2g7M/ffZe/xUzvtFGlwU8LTUutQkTDZVkrQNLm6/R/pI+8SXedsRgJSotbP76IiG5a
	CTd+m6ZDFPP4jbtkKO3VkobENnyWCjUOdDZD/3jtaP7oHCsGrgNcYaMbNLIadUMcR5Ixh47F0uO
	RQty7A/46YGevAQnUSEu5n8/q2dZhy6jmj+MRzsVgFfKnp+r+raWKB6NO94hNt7rbn+x25mTvcg
	NZz6Kle6WsEUtbrpk2p4/vJJFF9u0lmTb2aKEI3BtElfyXZv1oEoPny5YdXjSq8A2Viopegi63T
	pRBkwTBAzywsDvRrpzp+9kTsRm97pZNChTiKtTqat0WrYHD0
X-Received: by 2002:a05:620a:4150:b0:95c:5f1f:88c1 with SMTP id af79cd13be357-95c5f1f8a4cmr1038047885a.27.1798297570044;
        Sat, 26 Dec 2026 07:06:10 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42a410sm1733173385a.16.2026.12.26.07.06.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:06:09 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Aleksandrs Vinarskis <alex@vinarskis.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] arm64: dts: qcom: x1e80100-dell-xps13-9345: wire touchscreen power enable GPIO
Date: Sat, 26 Dec 2026 10:06:06 -0500
Message-ID: <20261226150606.10779-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.1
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

On the Dell XPS 13 9345, TLMM GPIO 75 controls the power rail for the
I2C-HID touchscreen on i2c8 (0x10). Currently ts0_default pins gpio75
output-high permanently, leaving the touchscreen controller powered
across system suspend.

Model gpio75 as a fixed regulator (vreg_ts_3p3) with startup-delay-us =
<5000> and off-on-delay-us = <100000>, and wire it as vdd-supply on
touchscreen@10 with post-power-on-delay-ms = <200> so i2c-hid-of powers
the touchscreen down on suspend and brings it back cleanly on resume.

Reviewed-by: Aleksandrs Vinarskis <alex@vinarskis.com>
Tested-by: Aleksandrs Vinarskis <alex@vinarskis.com>
Signed-off-by: Liviu Nicoara <lnicoara@thinkoid.org>
---
Changes in v2:
- Drop unnecessary regulator-boot-on on vreg_ts_3p3 (Aleksandrs Vinarskis).
- Pick up Reviewed-by and Tested-by from Aleksandrs Vinarskis.

v1 tested on Dell XPS 13 9345 OLED (ELAN 04F3:4216 touchscreen on i2c8)
across short and 8-hour deep suspend/resume cycles: VREG_TS_3P3 binds
cleanly, disables in suspend, and touch input resumes with zero
i2c_hid_of errors. Combined with disabling five UEFI-enabled unconsumed
PMIC rails in qcom-rpmh-regulator, overnight lid-closed deep-suspend
drain dropped from 0.60 W (29-minute run) to 0.435 W gross / ~0.37 W
net (3,474 mWh over 7.99 h, 0.88%/h; per-patch share was not isolated
separately).
v2 (without regulator-boot-on) build-tested (W=1) on qcom/for-next and
boot/deep-suspend/resume verified on Dell XPS 13 9345 OLED (ELAN
04F3:4216, zero i2c_hid_of or regulator errors, touch input responsive
across suspend/resume).

base-commit: fe13a9e3e62e (qcom/for-next)

 .../boot/dts/qcom/x1e80100-dell-xps13-9345.dts     | 32 ++++++++++++++++++----
 1 file changed, 26 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts b/arch/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts
index 7fe2a4344496..3577ac3315e7 100644
--- a/arch/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts
+++ b/arch/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts
@@ -279,6 +279,22 @@ vreg_rtmr1_3p3: regulator-rtmr1-3p3 {
 		regulator-boot-on;
 	};
 
+	vreg_ts_3p3: regulator-ts-3p3 {
+		compatible = "regulator-fixed";
+
+		regulator-name = "VREG_TS_3P3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+
+		gpio = <&tlmm 75 GPIO_ACTIVE_HIGH>;
+		startup-delay-us = <5000>;
+		off-on-delay-us = <100000>;
+		enable-active-high;
+
+		pinctrl-0 = <&ts0_reg_en>;
+		pinctrl-names = "default";
+	};
+
 	vreg_vph_pwr: regulator-vph-pwr {
 		compatible = "regulator-fixed";
 
@@ -932,6 +948,9 @@ touchscreen@10 {
 		hid-descr-addr = <0x1>;
 		interrupts-extended = <&tlmm 51 IRQ_TYPE_LEVEL_LOW>;
 
+		vdd-supply = <&vreg_ts_3p3>;
+		post-power-on-delay-ms = <200>;
+
 		pinctrl-0 = <&ts0_default>;
 		pinctrl-names = "default";
 	};
@@ -1360,12 +1379,6 @@ reset-n-pins {
 	};
 
 	ts0_default: ts0-default-state {
-		disable-pins {
-			pins = "gpio75";
-			function = "gpio";
-			output-high;
-		};
-
 		int-n-pins {
 			pins = "gpio51";
 			function = "gpio";
@@ -1381,6 +1394,13 @@ reset-n-pins {
 		};
 	};
 
+	ts0_reg_en: ts0-reg-en-state {
+		pins = "gpio75";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	wcn_sw_en: wcn-sw-en-state {
 		pins = "gpio214";
 		function = "gpio";
-- 
2.56.1
