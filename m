Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797705628;
	b=s4y8VKjEtrIZVN0i8NNKu+B39ATynNtsdf6OH3qycdxz1Ua+XurPdEOHcEVZUhdXB0Gg
	 seX5mq7XUl+703TSisM1VZ0NB4DLwRDYlFFcqSxqPrzx0WILf2u4vMKR8ryqLbNq7jSpy
	 fCHLwptbXLILeXtuR9QGXEraBAvgAU3f80+urg6ginqQf/cGU9UNG+heDWPT+Yfj6fdIa
	 9MJbqMsGB/BaWzOEcO75aXRz6PGSJVugtszS8t9Zr/S4z+KkaMV2D7JB5TOLzwMK3Ewir
	 ndH/ywvS8Dy1LcOt8yOuYt9LCeEM9ZUwV9c+v9YOpy5Ah3vaTNBSQJUOzK7ztz5t2dQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797705628;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VRM5OgDZ0DIWId9vN6iSMxWhz8NEzRMVXQt7eUcPNZM=;
	b=SPEIlKKLMc1EpYW8KYxtU3641yG3XTlqbG3MOpeSGUhGZ6J6uXFF72d2hhBTZaXhd3WC
	 gY3DCC/DbleUSTKUCAHJGNH1clt+eyloL6IzOE++ZKGDxl53FeH1CeWmL3+qDn2DPTF2I
	 1CIaVDILwwip0FN8WMkt63Rl2Dnhz8hpsOeI3k+Jmqv+8FAcIEY98Q7UBrVK2AstKhUPz
	 syVx1yCpEBzED6zMAB/cI0gl3TKxvPMKwmsBYIlnlNCUY8nmooELCUGpJOBNO+bN6eH7V
	 b4cofXcR6aKYuA+/MfMYUT1fa/SUhE1wokVmUwulgM4YcnQIexic+XuI2JmmG9x0Utw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZKKxQ75P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13D25606A32F;
	Sat, 19 Dec 2026 18:40:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZKKxQ75P
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797705627;
	b=MNlHPQB/dClebRWR1WoBIs4cca8FeHd0XR+pwtiW3LxPGvKjeW+Msj/W2ASyf+NzTR1K
	 Mw4+SDl7n2e9cYAQk1wtCcD16mai6avKkGn7oPa5p2YjSOr4hfL2taeWDNKTGsyECiDw2
	 KDZ0SqWSaiptgNDdxbd+gULoJCEuPm4f249EvWQLtRfXWYRlA3it72xdOe4uI1BVMIDVt
	 ka6EmqklipXk9cCGE6qkby25+wFitOp8ch1GkByTu9q5ZYt8FpSX/2HXg+gzOysp9Ed00
	 A+J3qjsPGsxx2pkmqoZcVM1N8XqQ1n8f3OgL18589sODt1Cc3lIoz3yAHrj9WKGjF+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797705627;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VRM5OgDZ0DIWId9vN6iSMxWhz8NEzRMVXQt7eUcPNZM=;
	b=UOuoZTlIYlOFf943kPyUPA15Uw2WETsHRHITeTNMPg0YuBVle7eJmw0FJ90ei+IL0GvH
	 V0ciMzjvmI2XvLqzEv8BweuuYgonoYp+NNt8PdbSdXAtQN29TIg5sortQtS65nTFLHkg7
	 jpOh7/sS0rr0qUtMywT6wrtZUt/8jQau6+i/twHmHOWREYkiV+t1yLH9XPZOKBoMCBMUA
	 M1qTDbS+zP511JAWwqg0tEYs9vlTrXoofFWMHVP9EkAgTZ29Hhwv4tZSfHcTgJPZ0u6gE
	 sQtGqlfPMRuiymyEYYkosXzVbMTfW99sqE+2enZHR8Q0Sf0xJY/kFfR7i1wGJdTHmXA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2CC581F000D9;
	Sat, 19 Dec 2026 18:40:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797705627;
	bh=VRM5OgDZ0DIWId9vN6iSMxWhz8NEzRMVXQt7eUcPNZM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ZKKxQ75P3Ik+smcHVeopDKWwiPMpbMfUz5sYjxgjGuBsIduhM++Wj+Fkwo/8i7ct5
	 BN77d5Q+q0RPtbF7rFQLyLU8uvYvy9NOxLFcqaMkqAdpoXi1yVW4hpW25GH8Lew0A9
	 WjbG5NbEs2V0obeiDQhZ7u7n65pNI+QPXSgSbB1/AT6Rz0pd1DWDu40QC84YgUOGxI
	 rBiskmQPKIq3r789FnAeukW+e8Kf5RTU8lgTua7yAYMBdLRX1qLoZc3qiSlohQ5Rfu
	 wTa/avWOQFnP03JbzPMGVlOFsUEB6WapnS4vDQ3KMwbenGYSxLKBKAi7DjiupRMptS
	 WLcblM4jNW85g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B0D76559A5;
	Sat, 19 Dec 2026 18:40:26 +0000 (UTC)
From: Demeter Barna via B4 Relay <devnull+me.fromdisposition.org@kernel.org>
Date: Sat, 19 Dec 2026 18:40:19 +0000
Subject: [PATCH] arm64: dts: qcom: sm8350: Add OPP table for the UFS host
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
Message-Id: <20261219-sm8350-ufs-opp-v1-1-e8de36cd6d95@fromdisposition.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQrCMBBA4auEWTuQHw3Vq4iLNE50BJuQMaVQe
 vdGXX6L91YQqkwCF7VCpZmF89RhDgriM0wPQr53g9XWG2vOKO/BnTS2JJhLQX90KVoafKQAPSq
 VEi+/4fX2t7TxRfHzvcC27Ts4PddyAAAA
X-Change-ID: 20261219-sm8350-ufs-opp-643fc2e86cea
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Demeter Barna <me@fromdisposition.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797705626; l=2823;
 i=me@fromdisposition.org; s=20261012; h=from:subject:message-id;
 bh=B4pPkhcp6p7ZtbRZ0H0FbxFNVeOwR/N3GomW9M3qzAo=;
 b=dAnpXt98mocOenTTca48RCebGyg4uGguTRbIYRBCrSKWuN+ylpGEYkqmdkWbAWpAyLF0S6FCb
 UA21aHtKotiDH8agJ7AI4dx5iW+VfY82Mh+aCcGQGySqfd6PPnyTaUn
X-Developer-Key: i=me@fromdisposition.org; a=ed25519;
 pk=S0QFlGq1BQEaAtPPdAH8YKEOXMeRuSkTgctXuvtU+1Y=
X-Endpoint-Received: by B4 Relay for me@fromdisposition.org/20261012 with
 auth_id=1163
X-Original-From: Demeter Barna <me@fromdisposition.org>
Reply-To: me@fromdisposition.org
Content-Transfer-Encoding: 7bit

From: Demeter Barna <me@fromdisposition.org>

The UFS host scales its core and UniPro clocks between 75 and 300 MHz,
but requests no CX performance level, so at 300 MHz it relies on
another device holding CX at nominal. Replace freq-table-hz with an OPP
table that ties each rate to the CX level it needs, as sm8550 does with
the same clock rates.

The levels follow Qualcomm's downstream clock driver for this SoC
(gcc-lahaina): 75 MHz at low SVS, 150 MHz at SVS, 300 MHz at nominal.

Signed-off-by: Demeter Barna <me@fromdisposition.org>
---
Tested on the Razer Edge 5G (board DTS under review): before, the UFS
host had no performance-state request in pm_genpd_summary at any rate;
with this change it requests nom at 300 MHz and low_svs at 75 MHz, and
nothing while its clocks are gated. No UFS errors. Other SM8350 boards
were not tested.
---
 arch/arm64/boot/dts/qcom/sm8350.dtsi | 50 +++++++++++++++++++++++++++++-------
 1 file changed, 41 insertions(+), 9 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8350.dtsi b/arch/arm64/boot/dts/qcom/sm8350.dtsi
index a4ef0cd7f..0ad586b45 100644
--- a/arch/arm64/boot/dts/qcom/sm8350.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8350.dtsi
@@ -2126,18 +2126,50 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 					<&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
 					 &config_noc SLAVE_UFS_MEM_CFG QCOM_ICC_TAG_ALWAYS>;
 			interconnect-names = "ufs-ddr", "cpu-ufs";
-			freq-table-hz =
-				<75000000 300000000>,
-				<0 0>,
-				<0 0>,
-				<75000000 300000000>,
-				<0 0>,
-				<0 0>,
-				<0 0>,
-				<0 0>;
+			operating-points-v2 = <&ufs_opp_table>;
 			qcom,ice = <&ice>;
 
 			status = "disabled";
+
+			ufs_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-75000000 {
+					opp-hz = /bits/ 64 <75000000>,
+						 /bits/ 64 <0>,
+						 /bits/ 64 <0>,
+						 /bits/ 64 <75000000>,
+						 /bits/ 64 <0>,
+						 /bits/ 64 <0>,
+						 /bits/ 64 <0>,
+						 /bits/ 64 <0>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+				};
+
+				opp-150000000 {
+					opp-hz = /bits/ 64 <150000000>,
+						 /bits/ 64 <0>,
+						 /bits/ 64 <0>,
+						 /bits/ 64 <150000000>,
+						 /bits/ 64 <0>,
+						 /bits/ 64 <0>,
+						 /bits/ 64 <0>,
+						 /bits/ 64 <0>;
+					required-opps = <&rpmhpd_opp_svs>;
+				};
+
+				opp-300000000 {
+					opp-hz = /bits/ 64 <300000000>,
+						 /bits/ 64 <0>,
+						 /bits/ 64 <0>,
+						 /bits/ 64 <300000000>,
+						 /bits/ 64 <0>,
+						 /bits/ 64 <0>,
+						 /bits/ 64 <0>,
+						 /bits/ 64 <0>;
+					required-opps = <&rpmhpd_opp_nom>;
+				};
+			};
 		};
 
 		ufs_mem_phy: phy@1d87000 {

---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261219-sm8350-ufs-opp-643fc2e86cea

Best regards,
--  
Demeter Barna <me@fromdisposition.org>


