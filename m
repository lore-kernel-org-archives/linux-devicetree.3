Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269596;
	b=N2c+NQ8B1VIqXMBvIXMQWDoCTgMy8VqYC7VyrElNPBqzyjYLLZleqs84GQcVzZUjYbKZ
	 gD2xAu3r1i5fAP+lJSyzi5cpQMBZ5J7LMUvhML+of+9r8CU26q99OxTuZYBgmh958X3YQ
	 VtFQnqIhkLDHgkY1hiV2upbJ4DIv4pHzBCFXs33WcepE8WidfZDEHdl4KsfwHnSZn/sBr
	 USLqAzslFBeoo7nKmBnKSWnE3LKk6mINfaY+ECTQnQ7wFFJ2vQALmN3E+A96YVdldtq4M
	 tnZiAx2Oec3NSM6h44s0Pq5P0E9H8mGEy/Y2GUbKBTU56rby6mhQoTiBZas/gADNnlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269596;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dkH2drNSkM2rzm+5gXj+Ez2NV5aB7D/YYwj6kkVJXXI=;
	b=aoWCut1j3HPn37lnJgFxtPMYXe8TrW7K2X1wzk+gt7E9WWcdBrjc1tX1fmpMDmKFNCnq
	 B3d5DJp0Po3al0Vwqp4pydTE8rcDlYJN2Iz1H6mbtpNM9dDnvOG4P0yNxcZ4qF9JlDwrp
	 B7HeQ/CtGqvKLWMRBOyFSNfL8+rEcK+IppmBWuYPK9EC04b58zrs9+gq8HDD2PxXsqDaf
	 eYXX/QgW3Rf0JcTFFScQaRTjXqj3/25octHdvkC4YMM9Xv6TVsUBh5azh+S7TlqvCZ/fD
	 qaL/iJOcDP2nPJx0mM7/q5xoND+JbX1UIXURa4YGvVSiqxsAW/JtiFuRO2Z/ooaBKiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="d/R+VCX4";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5817E606A68D;
	Mon, 14 Dec 2026 17:33:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d/R+VCX4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797269596;
	b=1LpWMKSoum24C5Gsq8wq+K85GPHiC/bmWF3CF4E3Z6bm+YdYbkLx/DI+/mSVt66Arp+G
	 l9k2JMz17d2bhLwnnSB6l3mit/J204kNLfB1wXBbKsVRmrMWoT9m1NW/JDLildH5e5pQJ
	 Pb3EHYkfJipjf5c+zDbSeUH/hE0qkvPnogwvjQ1f4e+7Mjr8TeUgRA9At2b9gDi4lWW/9
	 rMkHjPsZNjAvevN9VSTv3c+YXB3OAkYYl/qtq1BEr+WpIRJmLAEZUkI3Y5yhjEqp7de0E
	 Hd8wMyDTaCMuT96XNSGxCZB5XffHtZ6CxUv4bAZ510qP22As71ziGr+R4ZDF9x5x62w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797269596;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dkH2drNSkM2rzm+5gXj+Ez2NV5aB7D/YYwj6kkVJXXI=;
	b=gbHuWMNU/s3GXwFQ7O3y/cP2rMxh7CU9Qpa9rrsPd90dkYpb9+04Q5bDUc+FEa8VOE9w
	 MWR1j7R8eMv/ryp+Lli0G3Kr85c51vONMKRUgm15/3tgIjhhZXqsAYCVnQQAiJxVEZ4sX
	 2NvFJ9d6QRbq1V++6wDxTVOy/WatYfChskuIr5qFVKh5TlIdty3LavOmdVaQHxb5qixOs
	 fMHVh3DsOe2Uz+zgJRttux1VU336mmWsxHqN4a+BGIRA0K/qNaRlB3Km17m+PXq7Uym55
	 giSQa17fKrEDuRSbJW1PIamaDV1DcRfg3AuWIdO/PO5AGy9EhAdru26HU2ZobJhHxlA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A16591F00936;
	Mon, 14 Dec 2026 17:33:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269596;
	bh=dkH2drNSkM2rzm+5gXj+Ez2NV5aB7D/YYwj6kkVJXXI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=d/R+VCX4dCxZyGjNvyppi/042z9y+zm+yeZT/tmgZEuDzF9VTjlavpLLnI4FTCuSU
	 eKAwJTgAQKKtRUusscqKYhO296uxYip79qVaa6rwP4lRF//SFW98phHp1TWd12zBSz
	 gPUHoJQ4JFCUjGdye5D52xb6wHsLrS9qfXPhjvdgeE//MY39B2zFoynvreM/GswXD8
	 4a37V82uN0Q18XpASC7us6Zw0EwhDlX9IM0hoJ/PkFB7GB4GBOXXNu62DzeEVlWyNA
	 ysjs74uOd/5AGnUGwvITtmGfln6CfThH7oXZpmlsra9qjfW0DvLRYzvEdCQEM8RMwq
	 pA/WnANvcRLUQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0427153C8C;
	Mon, 14 Dec 2026 17:33:15 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Mon, 14 Dec 2026 18:33:14 +0100
Subject: [PATCH] arm64: dts: qcom: msm8937: add interconnect nodes and wire
 MDP5 bandwidth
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
Message-Id: <20261214-msm8937-interconnect-v1-1-dddef293b601@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQ6CMBBFr0Jm7ZhSaqtexbhoyyg1YSAdJCaEu
 9vq8r38/zYQyokErs0GmdYkaeIC7aGBOHh+Eqa+MGilbatbg6OM50vnMPFCOU7MFBdUJxOMdbb
 vrIJynTM90ueXvd3/LO/wKtPaqovghTBkz3GoanVHgzk6rB72/Qtn2OvDmAAAAA==
X-Change-ID: 20261214-msm8937-interconnect-054b4676d360
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797269594; l=2326;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=/R5apBnvvK5JIL/c9rB9nDb2P7FI2T+ENSrxVuoB4pM=;
 b=9+RKcDI063y5mOc8sRkUzvFo505i6WcMnJr5WL7qecK8ljkogWRy2PtHZM6MH8WESg+IfeFCt
 JO5iNMpAB5MD/3gSwpwHeyS7gSFvUs2C4AXbajt1svHDyoTqzvhKYYe
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

Add the MSM8937 BIMC, PCNOC, and SNOC (including snoc_mm) interconnect
provider nodes and wire the MDP5 display controller mdp0-mem
interconnect path so display bandwidth voting can scale BIMC/SNOC.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 arch/arm64/boot/dts/qcom/msm8937.dtsi | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8937.dtsi b/arch/arm64/boot/dts/qcom/msm8937.dtsi
index 7de6447de..7d8339d4a 100644
--- a/arch/arm64/boot/dts/qcom/msm8937.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8937.dtsi
@@ -6,6 +6,7 @@
 #include <dt-bindings/clock/qcom,dsi-phy-28nm.h>
 #include <dt-bindings/clock/qcom,gcc-msm8917.h>
 #include <dt-bindings/clock/qcom,rpmcc.h>
+#include <dt-bindings/interconnect/qcom,msm8937.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/power/qcom-rpmpd.h>
 #include <dt-bindings/thermal/thermal.h>
@@ -659,6 +660,12 @@ rng@e3000 {
 			clock-names = "core";
 		};
 
+		bimc: interconnect@400000 {
+			compatible = "qcom,msm8937-bimc";
+			reg = <0x00400000 0x62000>;
+			#interconnect-cells = <1>;
+		};
+
 		tsens: thermal-sensor@4a9000 {
 			compatible = "qcom,msm8937-tsens", "qcom,tsens-v1";
 			reg = <0x004a9000 0x1000>,
@@ -700,6 +707,23 @@ restart@4ab000 {
 			reg = <0x004ab000 0x4>;
 		};
 
+		pcnoc: interconnect@500000 {
+			compatible = "qcom,msm8937-pcnoc";
+			reg = <0x00500000 0x14000>;
+			#interconnect-cells = <1>;
+		};
+
+		snoc: interconnect@580000 {
+			compatible = "qcom,msm8937-snoc";
+			reg = <0x00580000 0x17000>;
+			#interconnect-cells = <1>;
+
+			snoc_mm: interconnect-snoc {
+				compatible = "qcom,msm8937-snoc-mm";
+				#interconnect-cells = <1>;
+			};
+		};
+
 		tlmm: pinctrl@1000000 {
 			compatible = "qcom,msm8917-pinctrl";
 			reg = <0x01000000 0x300000>;
@@ -1074,6 +1098,9 @@ mdp: display-controller@1a01000 {
 
 				iommus = <&apps_iommu 0x15>;
 
+				interconnects = <&snoc_mm MAS_MDP &bimc SLV_EBI>;
+				interconnect-names = "mdp0-mem";
+
 				ports {
 					#address-cells = <1>;
 					#size-cells = <0>;

---
base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
change-id: 20261214-msm8937-interconnect-054b4676d360

Best regards,
--  
Devon Openheim <devopenm@proton.me>


