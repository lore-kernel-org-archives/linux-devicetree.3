Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826538;
	b=pJVObEwiTeoed6VjGYv/nXGqJc7LYNEDwUNvEWbP9MrhkfPQLfjmMVjgqtIiiNelMfrS
	 8S1CEG00DQ+rUyaJzaF66KifmpAOSIRaJrCVXkpGMQ0C8igSNwu9pMK+xQXLTM93sY725
	 ydTR4Mv6sy8C+IgPUINp1Zaez4JjP5Vr71NiEx0O3f+1e2v5Mfy1hqfkPG9cff3a0MR5Y
	 3aCOqHAVFlTfSVqZ4FbQ82L99uBlx2ZFuVkqceiu2cPdSa6PfmXJOILe4p4c8eI7pGnyw
	 1uADCbJ9ZtWdlBVJbrsoUJ9qz45fawqrDido+s5CIRxqNeswdOFQjHugjufZNnj8/vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826538;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=XOBgyAKFrDviJlEaE4GOuZslb8ap1xp3sawLRtsd3Ao=;
	b=SZesqR+saYEskj/Rpv+AItP25X59XUefYEICNv03FtHUCxexj4D7JcjdQED8qFbsy2+7
	 KeXrvxI1IPDNtayq4s2UuLJ3U+jgvQyLV3KKP18Ja9Cveiwqotnc4S43vvinUKXqFTGTX
	 6ef2ahjwdkCk3IaHyO1BnHg4yvvVbg2VafqDTdoGrpP3fmbHF0/Mexaqqf5xcn/AUxF2v
	 keJpglbDyYsixNKlhbOQX6xP/gmICTV/b1e20j1YOcKX6hAPh0lXceJiEvrFmrJlE0hlL
	 4aifadkDyXutG4WoRBMk1CoiAdux4I/7KQEncOK8Bj5aqyQDoU4+NqIcK97iCKAiuRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eKN6NSLx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD19606A687;
	Wed,  9 Dec 2026 14:28:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eKN6NSLx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F47E1F0092B;
	Wed,  9 Dec 2026 14:28:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796826538;
	bh=XOBgyAKFrDviJlEaE4GOuZslb8ap1xp3sawLRtsd3Ao=;
	h=From:Date:Subject:To:Cc;
	b=eKN6NSLx4qKkjBSXPn0fJ09vj3gHclRv5ypjlbjv2a97wZWqtElYk5Sc87jDlQFKA
	 RtqrrgfKK7shDD73X0LW2n63yC6VTrQQvqegiiZWP2MHDjyQ1w2p8Pu8cbpDDR2BrR
	 W+MX8GRcDxqIw4SKVY94BUXabZkZlXAvJf5aGB8LNWdu1EVGclWOT2DY0cz9iiQQgh
	 8Ltfx/Il+ZPsS8rzI6ZEZAGJnwgYdZztfCaxYB3AKS3bdlKKD8uJMuIhicnizu55f8
	 XHPSY6lua07bD+bP8mnMztM8A0eXbS5BU7OLytOApy4VnyV0031uuWSe12v428PkLG
	 f+G5qXOrKyeag==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Wed, 09 Dec 2026 15:28:51 +0100
Subject: [PATCH] arm64: dts: qcom: glymur-asus-zenbook-a16: Describe the IR
 LED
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-topic-asus_irled-v1-1-1272f0e12ba2@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqAIBBA0avErBPUhVBXiQi1sSaixKkIortnt
 XyL/y9gTIQMdXFBwoOY1iVDlQX40S4DCuqzQUttlJaV2NZIXljeuaM0Yy90MA6tslI5AzmLCQO
 d37Jpf/PuJvTb+4H7fgBQkxObdAAAAA==
X-Change-ID: 20261209-topic-asus_irled-2f6bea1a01b6
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Jesse Casco <jesse.casco@gmail.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796826535; l=1640;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=tV7tJFboIhHoFncVfXmRyBE94OFuagwzqQRbHo/Wbfc=;
 b=+6MISwFCu4fwfw9cHHI3t8z1fpzePdakXruInW7DVcxm4XotxRegoBLohDF/8YmEEdmoS0jhO
 JMu1LBrdlo8Bb/IIra+kTDPtS49Muqxa9m2j6Pt/BIh7PhcG/zMZJUz
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Jesse Casco <jesse.casco@gmail.com>

The Zenbook A16 features an IR LED, intended for use with the nearby
HM1092 IR sensor. Describe it and link it to the camera.

[Konrad: rewrite the commit message, drop unrelated hunks, rebase,
 lower the torch current out of abundance of caution]

Signed-off-by: Jesse Casco <jesse.casco@gmail.com>
Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
I blinked the LED a couple times at 500 mA/200 ms and I still can see.
The flash limit matches Windows, the torch one I couldn't find
anywhere, so I kept to a value that sounded reasonably safe.
---
 .../boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts      | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
index 64740ee1e3f9..39d6706276b2 100644
--- a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
@@ -766,6 +766,19 @@ &pcie5_port0 {
 	wake-gpios = <&tlmm 154 GPIO_ACTIVE_LOW>;
 };
 
+&pmh0101_flash {
+	status = "okay";
+
+	ir_led: led-0 {
+		function = LED_FUNCTION_FLASH;
+		color = <LED_COLOR_ID_IR>;
+		led-sources = <1>, <4>;
+		led-max-microamp = <250000>;
+		flash-max-microamp = <700000>;
+		flash-max-timeout-us = <1280000>;
+	};
+};
+
 &pmh0101_gpios {
 	nvme_reg_en: nvme-reg-en-state {
 		pins = "gpio14";

---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261209-topic-asus_irled-2f6bea1a01b6

Best regards,
--  
Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

