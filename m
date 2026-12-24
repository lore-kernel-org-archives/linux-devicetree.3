Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798099650;
	b=H35rz+6lBoaRuYDOEDQ5zc17WV11z3LQ2H/CyR438Ap/nQZ/DxUfDRwTwgGBgvswT46X
	 mKXD7o3zlZ1GlkFbHvkOZGx4YzadoZ25el68bE8h4fy2DQsxR1j7o+2no8HSnwOUK1vp8
	 Vpi8b7jLoZrqCTVrthlo2ueQPgJr4PNx9X6T8J1rrgRF+7U7WgESMHQmSY+y1ex1nPhD9
	 cucQCZQ8xtN6OLla032vqeXOrLJFomLjOOi2114gBld5VzThg2QLccGcC1yX9UvNTcnjF
	 j7NRoZGtS9Un8Lt0fPm0/uW8jg1Lgq3N0/ubmh+HgyIx890bEtZlK/MnSAFAAAXfHqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099650;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eQsW8U9RPUkygFd/WfHy1PXxVXzIEyhFSwbk9EkVHV8=;
	b=WL+4QKEzegim5Fh4y4zqQ5EzuP5Px+u/kGwNGNNqFu722+IRNO91nQ4fB4nIdQ6RBZ66
	 lTOGsqPAXnTSgvh73teoDW73DMl7b6Nh+iTqIe7sw+KGj60c3djvnbQTM5zuPuwBfl7RG
	 aalzCiu7TQQZsM9uRse1uYBBfBHCvm6l4bzKOF5cdUwAwEdfm16fOnwCuOT7sb7wRWk0f
	 6gkHnrbYn2piV60N8LKwomv1Fc/yhor9116BDRGpwzt/Zuh4t4B7IYgclml/ligrzDaim
	 4LRbCZ7h0qWrxRtIzTo3AI8Kh07+eEyTlOa8ud4u0/szxl3OJj3+YADkBOeStykgm3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RGNGbdsG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB1E606A31A;
	Thu, 24 Dec 2026 08:07:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RGNGbdsG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798099650;
	b=LgEqLd8bi5UWaGeFlCYNIBEmo0Z2lIE5cOFyfq/RfwVC7qezCmnK4rN5lo+Neo6jhoZI
	 01WdUQKP/BSwe3ORe0k+C9yS1zonhCog5pGw9RtYYkXXKLShiNQNYLm2ZuyWfA+7NoHEB
	 p+AsTS4lxVw43aIrV9JwaqmuyY/mnxQQGZV+5Gn9rq+3L0Q3NhA3Jdn2LkaF/jTB74XwA
	 Bmbp5HaFs9smqs7jhj1RaoA9KACI/b+s0cJygDrdG6XPlo6AQzHPjgNYjDgIFZ5tHw7nJ
	 MJs0ZjXbpXIKfKmjzFH+/D5MCn18lJsEgh/MFNRygB4A0AYVnD6ThgozvcOovnNiPsw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798099650;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eQsW8U9RPUkygFd/WfHy1PXxVXzIEyhFSwbk9EkVHV8=;
	b=zP8X5vbEKjV/Z8effCRHV9Oe0R3vRp9W3/FV6zAReQDh+djqH67ge3ocvd9sIhXaPGGH
	 3Yo0i8a5zpIiarW2pfoYuCmisuan9xcusF8nXObUtBFebOFW4nlcq8EO3qPI4aeEUXhD8
	 XIujqLbWqLplbiaIqZa/6RrmT+fajpoaFypVjAs5QqJ9i3b6k9fK22ruwJf8NTYPzc7Mn
	 FuNONHzE6VijTtRUh89wFW1eMZCKDgMq/MXE5mjhsuLekffs8Vn4HWY5E/4+bMbXKnRIe
	 9vRZhbvwwCGPZEsSQlGKlxokCwYOj5UG/gS9LOjYAGZUKigTeN+azXjy0wUzQ0DwpNQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8ED011F000D9;
	Thu, 24 Dec 2026 08:07:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798099650;
	bh=eQsW8U9RPUkygFd/WfHy1PXxVXzIEyhFSwbk9EkVHV8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=RGNGbdsGFgwbov28VrdOWlHkxXflxAKLFBGdBKz2y2MC/c/cZfRAI5Ve70LFRUH4j
	 hhFDHMqAFJO/1qSCYSdZIXhnbkt+9zkCYmypjjHZPWEZcjEcDo+L/+kHGb7kx8j9Qn
	 cdRIPzRjD73dVE0uPC5+3HkOc9rVE3XL0GxmX+aCfIXz7X/8X/utI1XkLocCnnGPzb
	 hMhhogKrJh29JFQCWgckJg8pOIKgwqGknJm+uOjtA0ZxXBcaL+pdmmyiVb2OEkgvWN
	 o7tktUbH/oU4Flvfrac117mxtt2ftspt84yP6pXpR3aWfXG3WwDvYlKvVDvqcpN8qC
	 BQUEX5dJoYlDg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DF5BE57413;
	Thu, 24 Dec 2026 08:07:28 +0000 (UTC)
From: Aaron Kling via B4 Relay <devnull+webgeek1234.gmail.com@kernel.org>
Date: Thu, 24 Dec 2026 02:07:23 -0600
Subject: [PATCH] arm64: dts: qcom: qcs8550-ayntec-common: Enable macro keys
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
Message-Id: <20261224-qcs8550-ayn-macro-keys-v1-1-675775c75940@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MUQqDMAwA0KuEfBuowTrXqww/si7OMFa3BkQR7
 z7YO8A70LWaOiY4sOpqbkvBBG0DmGcpTyV7YALkwH3L3NE3+xBjINkLvSXXhV66O+U4XTq5h/4
 qjA3gp+pk2z++jef5A2L2pqJoAAAA
X-Change-ID: 20261224-qcs8550-ayn-macro-keys-c5f74ab069a2
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Aaron Kling <webgeek1234@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798099648; l=3287;
 i=webgeek1234@gmail.com; s=20250217; h=from:subject:message-id;
 bh=ivJjk2vKyU4UGxt9crN4Li4/j04Ieqzbhs8KGq+heB4=;
 b=tNtG4O2RJzo0t8LSxcU7mfesxmaIwhO+TxrR50xtnQF4H/E1Oc8PUhwdBTRa7pujAEMaCoWZl
 YBFm/l/b40mA70ygu4GjP7pxPZeMTdgj70UVJH9qxCwFK/EqoYTwZDm
X-Developer-Key: i=webgeek1234@gmail.com; a=ed25519;
 pk=TQwd6q26txw7bkK7B8qtI/kcAohZc7bHHGSD7domdrU=
X-Endpoint-Received: by B4 Relay for webgeek1234@gmail.com/20250217 with
 auth_id=342
X-Original-From: Aaron Kling <webgeek1234@gmail.com>
Reply-To: webgeek1234@gmail.com
Content-Transfer-Encoding: 7bit

From: Aaron Kling <webgeek1234@gmail.com>

There are two macro keys, M1 and M2, on all known variants except the
Odin 2 Mini and Thor. On the official os, these are intended to be
remapped in userspace to gamepad buttons. As these are gpio-keys at the
hardware level, assign them to normally unused function keys, similar
to what the Thor AYN key does.

Signed-off-by: Aaron Kling <webgeek1234@gmail.com>
---
 .../arm64/boot/dts/qcom/qcs8550-ayntec-common.dtsi | 32 +++++++++++++++++++++-
 .../boot/dts/qcom/qcs8550-ayntec-odin2mini.dts     |  8 ++++++
 arch/arm64/boot/dts/qcom/qcs8550-ayntec-thor.dts   |  4 +++
 3 files changed, 43 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/qcs8550-ayntec-common.dtsi b/arch/arm64/boot/dts/qcom/qcs8550-ayntec-common.dtsi
index e84a7154c688c..b1978f84d9ead 100644
--- a/arch/arm64/boot/dts/qcom/qcs8550-ayntec-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/qcs8550-ayntec-common.dtsi
@@ -40,9 +40,25 @@ qcom_tzlog: chosen {
 	gpio_keys: gpio-keys {
 		compatible = "gpio-keys";
 
-		pinctrl-0 = <&volume_up_n>;
+		pinctrl-0 = <&volume_up_n>, <&key_m1_n>, <&key_m2_n>;
 		pinctrl-names = "default";
 
+		key-m1 {
+			label = "M1 Key";
+			debounce-interval = <15>;
+			gpios = <&tlmm 57 GPIO_ACTIVE_LOW>;
+			linux,code = <KEY_F22>;
+			linux,can-disable;
+		};
+
+		key-m2 {
+			label = "M2 Key";
+			debounce-interval = <15>;
+			gpios = <&tlmm 58 GPIO_ACTIVE_LOW>;
+			linux,code = <KEY_F23>;
+			linux,can-disable;
+		};
+
 		key-volume-up {
 			label = "Volume Up";
 			debounce-interval = <15>;
@@ -1596,6 +1612,20 @@ ts_p_int_sleep: ts-p-int-sleep-state {
 		drive-strength = <2>;
 	};
 
+	key_m1_n: key-m1-n-state {
+		pins = "gpio57";
+		function = "gpio";
+		bias-pull-up;
+		output-disable;
+	};
+
+	key_m2_n: key-m2-n-state {
+		pins = "gpio58";
+		function = "gpio";
+		bias-pull-up;
+		output-disable;
+	};
+
 	wlan_en: wlan-en-state {
 		pins = "gpio80";
 		function = "gpio";
diff --git a/arch/arm64/boot/dts/qcom/qcs8550-ayntec-odin2mini.dts b/arch/arm64/boot/dts/qcom/qcs8550-ayntec-odin2mini.dts
index cc894bdd0c902..a9a94e372b2dd 100644
--- a/arch/arm64/boot/dts/qcom/qcs8550-ayntec-odin2mini.dts
+++ b/arch/arm64/boot/dts/qcom/qcs8550-ayntec-odin2mini.dts
@@ -25,6 +25,14 @@ vdd_disp_2v8: vdd-disp-2v8-regulator {
 	};
 };
 
+/* No macro keys on this device */
+&gpio_keys {
+	pinctrl-0 = <&volume_up_n>;
+
+	/delete-node/ key-m1;
+	/delete-node/ key-m2;
+};
+
 /* There is an hdmi bridge on i2c_hub_0@48, but it is not currently supported */
 
 &remoteproc_adsp {
diff --git a/arch/arm64/boot/dts/qcom/qcs8550-ayntec-thor.dts b/arch/arm64/boot/dts/qcom/qcs8550-ayntec-thor.dts
index 7683911914be3..07aa7d5e46219 100644
--- a/arch/arm64/boot/dts/qcom/qcs8550-ayntec-thor.dts
+++ b/arch/arm64/boot/dts/qcom/qcs8550-ayntec-thor.dts
@@ -102,6 +102,10 @@ &display_panel {
 &gpio_keys {
 	pinctrl-0 = <&volume_up_n &key_ayn_n>;
 
+	/* No macro keys on this device */
+	/delete-node/ key-m1;
+	/delete-node/ key-m2;
+
 	key-ayn {
 		label = "AYN Key";
 		debounce-interval = <15>;

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261224-qcs8550-ayn-macro-keys-c5f74ab069a2

Best regards,
-- 
Aaron Kling <webgeek1234@gmail.com>


