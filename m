Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796705949;
	b=H6RVi2jX7vKhn5fR82wWtNMUfWFi+l9hy67XJdfb586sGIPQWOPqLVpbqTFIRZedHAm7
	 u4gCI/JN7OEEugL3b3cJh9703ts+jam/V1gmxcb77vl1BmAfnkFen1gaD6jBSZLkQLsO5
	 q0ewNn74ZU+ZEp46GdutUMmnngkAjjAroOjZUwukH4A5sX6fk3hSW5v35XXZoqvxGM2Nu
	 U1MXBEBTl5gl1MPDGRMYM+pE1XWBHn6WPAzHIN5EA6hVqhIGIbIYcTxUx59ZkMlY6Q6kL
	 tYiEr7JccZK+DtK2LuTX3/E2MjpfI57aky5Ugzv+6LMz5qa/srsP5+xK/xpMA7ivOzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705949;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZI9/JdIzSoMN5JvwEBZvx3tkf0+bo+bkFSxcz0Iq0Rs=;
	b=GWYk/HMbbEVpIFYPC/lUI96OCL27yOxzmXfmI2M1ZmMYtCLOsOM3t+5QcAAa37/A+lZZ
	 lJPyZGYpK6G9JQ879rgCA28kUmWXd/gyBoUGBUC+Ug/U8ccm0v2EgpDuA1an78HPQjO8k
	 lTwb708476922Kl4NFKk50EvCtPjdTqSwXeckL5x40maUxC/CmDAgYLF2eMNTJM/CAG+y
	 /VF1G1Ixz1KEOenmVCfib09mThZ27mfFa4X4gHN499LG1onZQrX+VTwAAM/NOZ1xHu83Y
	 YH3rkCZFrGE/2YIEK+Inb2Qrs9AWVRM3iadnW6+upFRvaeNMjzyZVowVp7una9KGmBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EhSHd0WD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE6C0606A338;
	Tue,  8 Dec 2026 04:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EhSHd0WD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796705949;
	b=t6sVSvK5ujun6o4dm+zUXy97KRP9HRcEPms/i5LubgIQPy6lclLgBxMLm6O4Knsvu4Ve
	 PVGrT62ZVQdYLO4twNkL4wsm3H/en5KHSnHMOpGoIKCMbQcdSAH73vNED5MN3MoKvqN+o
	 0Oc0/ESHNuz3G5uWVGLTmwAus9RTSP+qehYHtxkKRSKvcomXgQkCQRpjeS2reJyIQBIOW
	 DdCtepK2RgL0GCiV7fIEkhb91ibO6NYr4C2WRF6YGCVqY3o1gIKKHw5VqY1qCMe0nbTGN
	 sZR6OfbiKuZ6hqK89sSHN66QVABh/lXmXsdvA0ckbL6/GvqAns/V4Se1/n0E2vYOvZg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796705949;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZI9/JdIzSoMN5JvwEBZvx3tkf0+bo+bkFSxcz0Iq0Rs=;
	b=hbTIi77J2JODL/pS7bf0sR7JmkOF7XJ1HY1fuOF1zEpozvAgNx1ocI8ZqcRpeIAYCEJF
	 sSzvA70dVzfIPNVCghOXNnh9GbRR2Q0hxlkX5MKHDxyCT/LMIi3yBFuqMzAOttPS6JgSR
	 TntHEEG1us635cA52ndgNFZUGNXUEsT9ND0126ito5j6P7MYesyXCtVBdiIpeSSaBq82O
	 T7dC8Mr8D/zDGhd4vGXNCi/EXNxKoRysUu7aMBUZmP3HH17Gy8jHM78rp6ac5QZKzQgmL
	 z6z1dKZqxsIuQ8p1R33vGkDDJt6Kjw0XV0qaceq/ZdrIC2mxsdai1YnuDMI7Xc4hi4g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E03131F00A07;
	Tue,  8 Dec 2026 04:59:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796705949;
	bh=ZI9/JdIzSoMN5JvwEBZvx3tkf0+bo+bkFSxcz0Iq0Rs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EhSHd0WD1Ui5/u37TXvXQfQmgXCG+Z3CYj1eRoeKaqDklo2RJYVAWNbdyV9M/TOa+
	 Sm2iV63eifs3/Q7swouDp98S8UDHcF2lbC3QqhEIuq+9iJn+3DQr5UdbrCfs/mtWzZ
	 d9mKVjgy8nkDDG1Cim9OPHpTEHhg2eCL76nnTqQPyqNg0y/v+n4HjuwkET3Onq3ve0
	 cuqU3Q/ep5BR8+9040jsrpQGMBaXEAkVdN4F3rzdEPrR5semtxk0joWoAcVBSnaH68
	 tfu7H4skScWxm4g8sThF4T5ULoXzLYxtDvilDnZ+Y1p/7xArEcZIB0MZPkF4XWRKtJ
	 pWmQ0wiYFqtfw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 70D7751148;
	Tue,  8 Dec 2026 04:59:08 +0000 (UTC)
From: George Moussalem via B4 Relay <devnull+george.moussalem.outlook.com@kernel.org>
Date: Tue, 08 Dec 2026 08:59:00 +0400
Subject: [PATCH v2 2/2] arm64: dts: qcom: ipq5018: swap labels for mdio0
 and mdio1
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
Message-Id: <20261208-ipq5018-mdio-swap-v2-2-04e695bff013@outlook.com>
References: <20261208-ipq5018-mdio-swap-v2-0-04e695bff013@outlook.com>
In-Reply-To: <20261208-ipq5018-mdio-swap-v2-0-04e695bff013@outlook.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 George Moussalem <george.moussalem@outlook.com>, 
 Jie Luo <jie.luo@oss.qualcomm.com>
Cc: =?utf-8?q?Dav=C3=AD=C3=B0_Steinn_Geirsson?= <david@dsg.is>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796705946; l=1417;
 i=george.moussalem@outlook.com; s=20250321; h=from:subject:message-id;
 bh=iu/RwYo8Sehw57hDUVlzNg5YS9V4XbN8dVunTjZeB4I=;
 b=V5MZY/ag5ZqvppPfGaBStRHful9wdb57CsuDq+Jy5XZlf1Otu1lFsIbKeipEqrZVrmbhT4ZO/
 z1/Y8Fk680ZDM/NwIT0oaBffcQ7giwnG28QGOdYghJUXvt9q/WeenWo
X-Developer-Key: i=george.moussalem@outlook.com; a=ed25519;
 pk=/PuRTSI9iYiHwcc6Nrde8qF4ZDhJBlUgpHdhsIjnqIk=
X-Endpoint-Received: by B4 Relay for george.moussalem@outlook.com/20250321
 with auth_id=364
X-Original-From: George Moussalem <george.moussalem@outlook.com>
Reply-To: george.moussalem@outlook.com
Content-Transfer-Encoding: 7bit

From: George Moussalem <george.moussalem@outlook.com>

Match the labels for the MDIO controllers with the clock definitions as
per the actual hardware datasheet.

Signed-off-by: George Moussalem <george.moussalem@outlook.com>
---
 arch/arm64/boot/dts/qcom/ipq5018-rdp432-c2.dts | 2 +-
 arch/arm64/boot/dts/qcom/ipq5018.dtsi          | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/ipq5018-rdp432-c2.dts b/arch/arm64/boot/dts/qcom/ipq5018-rdp432-c2.dts
index 1c1006ec50ca..e31e9bd2e346 100644
--- a/arch/arm64/boot/dts/qcom/ipq5018-rdp432-c2.dts
+++ b/arch/arm64/boot/dts/qcom/ipq5018-rdp432-c2.dts
@@ -30,7 +30,7 @@ &blsp1_uart1 {
 	status = "okay";
 };
 
-&mdio1 {
+&mdio0 {
 	clock-frequency = <6250000>;
 
 	status = "okay";
diff --git a/arch/arm64/boot/dts/qcom/ipq5018.dtsi b/arch/arm64/boot/dts/qcom/ipq5018.dtsi
index 9e97208a4350..73e84f0cf7c8 100644
--- a/arch/arm64/boot/dts/qcom/ipq5018.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5018.dtsi
@@ -213,7 +213,7 @@ pcie0_phy: phy@86000 {
 			status = "disabled";
 		};
 
-		mdio0: mdio@88000 {
+		mdio1: mdio@88000 {
 			compatible = "qcom,ipq5018-mdio";
 			reg = <0x00088000 0x64>,
 			      <0x019475c4 0x4>;
@@ -235,7 +235,7 @@ ge_phy: ethernet-phy@7 {
 			};
 		};
 
-		mdio1: mdio@90000 {
+		mdio0: mdio@90000 {
 			compatible = "qcom,ipq5018-mdio";
 			reg = <0x00090000 0x64>;
 			#address-cells = <1>;

-- 
2.53.0


