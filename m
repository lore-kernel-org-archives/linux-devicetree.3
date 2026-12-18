Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797564015;
	b=YEHaaPjMpEc82KA5NJIhTEeLden+yLiumqP4AJY4EpCqdNTrBisw/2+E6R6LpJS/Itej
	 n131miAXC3C71h927dKF2XWqDQqRc2p5bm4NBgMS2QO0pt5UQwdCe3x0pqIbyDGWS+Xi/
	 ZBoaL/oe5/gJNKzPzHpStwwqDfLEgEOYbpVR+Lr9KSh8RNucceHumtAfA1e2Xy+WRYeNC
	 nG5KAzktF+0YamnbgT0lV51nbfJUaYI0+fXymThTziJ+t9nrSGS6F12ZhHPc9sdwl2R1U
	 i1HG7CZQbZZP51ST4MmTK7vioE2CYTCco4D4vGCKEWQOHSaQbJV3XD1zS5G1pOuZi0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564015;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=djog+uYf6lXq5Fru3Uo7++r0DkgPjZb4XQGpzHlQrh4=;
	b=pZXi0igUbeyxuQaKjb9J6FVPwjCIe0QltEpXtGjhk9VDa6ItEyF/ObApTFtjJXWPkdWE
	 JhZ1OAttNjsHSfqnUwdXRlf6zMcBu1GDi2PrBzjvQogBoeHwW9HWqjX0KtUNhOijB9rWz
	 Zfr7QGE5vdhC+ip17qigFSG1Jn8/25uNw8f+Dv0uGhupX6EyjOEYtC+8JxJ05f5MncFKi
	 d0PtlwZNPQ2CIuZO7oo+QrycAK4SI9nYWYnmNP4SkJfQvmk/rGraUEU0BOVEwalvyIJoa
	 yd8h56MRwYTKHm1Q1cn9Dhs5GOBJy/0s5GPPs19oLcqknV1pmLvr0INbsXYkaeXvdWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hSUR8/Gb";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BD0F606A31D;
	Fri, 18 Dec 2026 03:20:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hSUR8/Gb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797564015;
	b=cqo0dH32+I/PN+kPMsUgp2qrpbu5Jpr/AHOq4AAuj/3yTLNWZCGNZIuRFDIw69R5ew/R
	 5yK/bL8ar1WzQtkHNg/+b5WttbX8AUG4DmxmD/cUghtOvMrrt1KO1Up2lNN2wnzeQ5ynG
	 1Fw04LOKLpSsoH9uxyxfW4b/SYtN5LxPvBbBadCbzcKoM7fJzEc86/MQ4LmsutNkS8s5H
	 zLtq763uN3Wh3dnxn0TZI+Z5isK8IJ5u/sN75e9le4EnwB/yjNlL2z96WVBCSWBjIPqcR
	 X88gaGxTR3PYcPeos0fjMajB/VjS1Uf+tqRRwyHLj2f+suIxUQfbb5kFomQE/zlEWIQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797564015;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=djog+uYf6lXq5Fru3Uo7++r0DkgPjZb4XQGpzHlQrh4=;
	b=u0//Jup70RPLGnHzF8TgD6JlQkpDSNjMP+gXNdFOnblhYjQmLaKCtwNrWDd5MqiQzzy8
	 JAVjlVW9dczPNWQerfPe1IU6rqIh8KcEjYXOo7hiDsbhcDmUDtyZO1ZQm2PTJdyaWxWgr
	 DtDDiQ0GrbWcxOdCFX2WXy0Rgs6w2dM1hIi5P9erDeD7kf55kJkP07t7sckE2aMuVJV6A
	 6yCNg4+LFQKww60+6x5SLGb18P1kIOw5fSyt0iQORbkZ67CjOVADZyiqqoTn1zW0YQip+
	 f4f4mAjr3wvG9Sr3QUCHCJzyY6xehZBBKHfOf397GauyBUSWGZQsXNU44Ac3Qlcq0Cw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BEDEF1F000D9;
	Fri, 18 Dec 2026 03:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797564015;
	bh=djog+uYf6lXq5Fru3Uo7++r0DkgPjZb4XQGpzHlQrh4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=hSUR8/GbsjF7h3PY4/piFD/QGGp1Szt1URWsgiiowhSB61vTSvdKZYEe1cjXrYi+L
	 1EnnGqsv8EQ/uCZnlU4jOJjlQ0SaiW72FDxU5P2aaOtapVoUSbg63pMoTuhbxQ1O6j
	 j3EuygoFk8eiYHqhgWk9WmvvCBXTMnuS14dkvcelhNKunK9qWVWtkwwn+a5/ppDP2R
	 sA9/xBYLkDNkk1kn6Vv9djmnl94MjhYn0mrXNQOfNdcoVuadDSNL56tI2evdFGq9IM
	 szckkhtAZQ33oXo0WEgckCxMRMiEWHJaBb9607OjCzk3SvxJkuWwep79Bx/za17C99
	 bvbI08kwx/kKg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 20BDC45A3F;
	Fri, 18 Dec 2026 03:20:14 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay <devnull+azkali.limited.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 10:20:12 +0700
Subject: [PATCH] arm64: dts: qcom: qcs8550-ayaneo-pocket-ds: add the lower
 panel 1.8V supply
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-pocketds-panel-1p8-v1-1-41a5f6e76983@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqDMBBA4avIrDtgRvGnVykuNBl12hJDRktBv
 LuxXX6L93ZQjsIK92yHyB9RWXyCuWVg595PjOKSgXKqDJkGw2JfvDrF0Ht+owkNFmSprtrWjVR
 CCkPkUb6/6aP7W7fhyXa9TnAcJ7FlvSJ2AAAA
X-Change-ID: 20261218-pocketds-panel-1p8-32c27699df24
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Teguh Sobirin <teguh@sobir.in>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797564013; l=2181;
 i=azkali.limited@gmail.com; s=20260510; h=from:subject:message-id;
 bh=MLiij4m8StPkapzBBZankP2dnfkwaBGUPFRKgIlVKgk=;
 b=k+yuEqVuFh0k4+tPvBMg0UGhxUpB4Ks5drOsahQnU5tybev9z+gMh80Dfmr1M1Gtkcru5jQi/
 DfKJ+iYVXM8ChsQ2UTJwLlmNEqky1mQ/ajvS/b2GDZVvoRPJa1+VIpl
X-Developer-Key: i=azkali.limited@gmail.com; a=ed25519;
 pk=I0Z0IdCdQJqNGX+FQUnXhrHg950u3cM6Xzz3YT6JOyQ=
X-Endpoint-Received: by B4 Relay for azkali.limited@gmail.com/20260510 with
 auth_id=774
X-Original-From: Alexandre Hamamdjian <azkali.limited@gmail.com>
Reply-To: azkali.limited@gmail.com
Content-Transfer-Encoding: 7bit

From: Alexandre Hamamdjian <azkali.limited@gmail.com>

GPIO 41 switches the 1.8V rail of the lower panel, and the TCA6408 does
not answer on I2C when it is off. The bootloader can leave it off, so
describe it and keep it always on.

Fixes: b1d387319cdf ("arm64: dts: qcom: qcs8550: add basic devicetree for Ayaneo Pocket DS gaming console")
Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
Tested on the device, as a devicetree change on top of a 7.4 kernel.
---
 .../boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts     | 25 ++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts b/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts
index 72c81667c085..38ce39b34ef2 100644
--- a/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts
+++ b/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts
@@ -314,6 +314,22 @@ upd720201_vdd33_reg: upd720201-vdd33-regulator {
 		pinctrl-names = "default";
 	};
 
+	vreg_panel1_1p8: panel1-1p8-regulator {
+		compatible = "regulator-fixed";
+
+		regulator-name = "panel1_1p8";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+
+		gpios = <&tlmm 41 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		regulator-always-on;
+		regulator-boot-on;
+
+		pinctrl-0 = <&panel1_1p8_en>;
+		pinctrl-names = "default";
+	};
+
 	vreg_panel1_iovcc: panel1-iovcc-regulator {
 		compatible = "regulator-fixed";
 
@@ -323,6 +339,8 @@ vreg_panel1_iovcc: panel1-iovcc-regulator {
 
 		gpios = <&tca6408 0 GPIO_ACTIVE_HIGH>;
 		enable-active-high;
+
+		vin-supply = <&vreg_panel1_1p8>;
 	};
 
 	vdd_fan_5v0: vdd-fan-5v0-regulator {
@@ -1555,6 +1573,13 @@ fan_int: fan-int-state {
 		bias-pull-up;
 	};
 
+	panel1_1p8_en: panel1-1p8-en-state {
+		pins = "gpio41";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	upd720201_avdd33: upd720201-avdd33-state {
 		pins = "gpio10";
 		function = "gpio";

---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261218-pocketds-panel-1p8-32c27699df24

Best regards,
--  
Alexandre Hamamdjian <azkali.limited@gmail.com>


