Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828211;
	b=5h5mces/n9xwbe57/N1qsEK9ZvznuRLTqOrtGmBEFuL+oy9ll7xB01PUqNVsZ+67/+4F
	 5e/IfEYc1D64LA0EN9Xv5q2jJ8mEqnXISlmYcLCvy6jJedtxEOuCx1mttIrAZrsyN7h+B
	 gL/pS58ZLcvOqjAl8XosRzrUm/XX5ypE387cp9Scn9SAADTT0IZl0xQ8E5GZisdosfFXN
	 oTa9smkQqW/2TsX/MP1alRqbpmojHEar3iEYnN1uCRGAKMZCdKR/a3FgSDLniqUoBMIgp
	 GHwBrMVVNGBG3lt7KsEnCpRg/XFb9lHjIXK6RqSlgDMW7C55OsBlkVZ7namL1ohFuSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828211;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=tfestnAw74jzD3udpMS0TBv6JZ4y6YQi+N2684OASqc=;
	b=1mIDSbc1aTYAafLKULo7ETwvk/ZTzlvDQCPnWtzCYf2EekOwhhvR8HehBlBXXhORBGyZ
	 lQpig4cGSLCHXx4NOZkHHOSLwIdskPJ4yZq7Nn32aZyyU2gxtZfzYdJIQxIvezu98/SOK
	 sRmpyUB1qcgOt3HjLgJ+i3lZH9qECNkG7PYlzF5IIsDBlSFZ3jvNuXmi7AmWXdXdH/r3V
	 Sjt/NUbadMSMBJnRZXB62ukhgcDMxDPh7KfwW8rfUVyasgFs+DQ6+IF6pkzpqvYWtJjrj
	 xju5Kkyz95sIWmD1TjM3g+XeudJnqjav6w1O/y/LX994mssYfblwoaF54vWUpXlQVJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GDVBc5cE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85168606A32F;
	Wed,  9 Dec 2026 14:56:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GDVBc5cE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25FC01F0092B;
	Wed,  9 Dec 2026 14:56:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828211;
	bh=tfestnAw74jzD3udpMS0TBv6JZ4y6YQi+N2684OASqc=;
	h=From:Date:Subject:To:Cc;
	b=GDVBc5cEffoAYCrWiOVmZ09p5jlz6lE4RS46XGnbQFZPjPbmnIYNQSG3I4DAMs++5
	 40js33zb9/GNP0dihmY2wKM1sTREwzycfB6ejIsfxG0uxmL2c2l7ZepBlUDgr5OJKw
	 UGmxFEe70aRzyNTIu2cHnqO3YEFQ68s3iGOZ10XaBpEFVo8IErGeFeOhf3WCyGfQee
	 7J3xzVnuoj/Kg14qaPVRIgIpnmTET/Ls5MoRdRSVuMTsPFj4Zw6iPvcsGM12/g4wdG
	 9qeqiqT7dg6mWDL3rzSITAmlLaFdXZP4XRf5VLooIlxBrSM3tnjpOre8jbiXNWZzi2
	 1jVOWV4R7jQIA==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Wed, 09 Dec 2026 15:56:43 +0100
Subject: [PATCH v2] arm64: dts: qcom: glymur-asus-zenbook-a16: Describe the
 IR LED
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
Message-Id: <20261209-topic-asus_irled-v2-1-da9142cfa542@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NQQqDMBBFryKzbiSZhaVd9R5FShLHOkWNZlRax
 Ls32n0Z+PDg/zcrCEUmgWu2QqSFhUOfAE8Z+Mb2T1JcJQbUWBjUFzWFgb2yMsuDY0uVwrpwZI3
 VxhWQZkOkmt+H8l7+WGb3Ij/tnr3RsEwhfo6fi9l7f/SLUenwjLUmg87iLYjk42xbH7ouTwHlt
 m1fIBk+u8kAAAA=
X-Change-ID: 20261209-topic-asus_irled-2f6bea1a01b6
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Jesse Casco <jesse.casco@gmail.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796828207; l=2152;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=EPmvdbg0+LNlCojeMvWGR5/BitXn2nSZ0iOuK8QJK9Y=;
 b=ZBy4NhBwhj7JoNwD7DkIfjhuhjjN3BcZ7kQ5Sykt5JGMF2QmxwmozfILfokc4F4mFOfJCYITC
 ROr9L+CUxJIAaINoHuoi0EEn9jH7yDeLSHpVVVvPtyL+F729Td/v8A9
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Jesse Casco <jesse.casco@gmail.com>

The Zenbook A16 features an IR LED, intended for use with the nearby
HM1092 IR sensor. Describe it to let Linux drive it.

[Konrad: rewrite the commit message, drop unrelated hunks, rebase,
 lower the torch current out of abundance of caution]

Signed-off-by: Jesse Casco <jesse.casco@gmail.com>
Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
Changes in v2:
- Drop the incorrect mention of linking it to the camera (Loic P,
  offline)
- Link to v1: https://patch.msgid.link/20261209-topic-asus_irled-v1-1-1272f0e12ba2@oss.qualcomm.com

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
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

