Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796654307;
	b=1rzcJr+M822bnvt1UZr7q4dzsc4DTViHsYQv0hH7OHjSkiDJifmXZABFcu0nNyp20vXo
	 S1d0NslXEyWS4D8dODJlBpUYwhquxy1gdhSytx8WfjjOJv5zsZja913MJXVhLZ8qXleHA
	 V/gZRY/v0LPZezY4WvKmUj3J0UXtM8cwWIt22nNXMKuBomftvF2FK9h2Kk/7zG2r9246Z
	 dqPLNMWO+FPhwwRxos4fXeyK7u/O+Gv4l8csqu1r1bQSHRLQtHIsF/gKi1/jb2obWnFpz
	 dT7i1hW4ujfd215eAk8T1YGoUInpBH41vQiqR0cEfGiroekgJYpf3oxqP1WufVpMd0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654307;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nRtmY1WeN202ayG0kik0Mno3G0muv0zFm60DYxj4kh8=;
	b=CngZ+bezjBVMTK+ORRSbyUey62Zh0KvRaQXXkx10vqY1YI5KIet9gf8r15W/5L6KcqSA
	 bFHtxm82NK7PS/zAw0JOnfgw4cw6VYG4EBKXGAN/CC8q1LpWvDlnvjSwoogh0RGseGxjl
	 vCiO239zDv94UKw1nH9Lq5C+jv5Hp1hGAjzd6yuKN5TgHUDAT+NqsIk25kJReLccxuhuh
	 +Qz2tZ6fQZljvbYSoIAQHsZLMW4GV2vlYOA2gjWU/VcL0SCRFbeotF4+Or2Y8xFlNpUVR
	 mtYPWlkxFwnoEtvZyfi+gI70UkzqYIKwv6/gGGakioF9yZiHD09VA0fWsOxQeXBV+LA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXnCcGwH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9421606A31D;
	Mon,  7 Dec 2026 14:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXnCcGwH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796654307;
	b=wWWLG/0wjK3T3LvEEdk9ooyDoxppqUE8w38daoHkqU3lm5OD4zKU1tVFw3WlhbmpWERi
	 WtmvFuCndAI2Y337DXm3/1KJcy9AWdrc/nR2koLTz5AZGHFEbO2OXyLd0UGaTiTlF9oJR
	 Dpx4u2gj3N1Dunp36IWMMrEffK5J06lTLx4uwXUervPGyz/qVRMxRrLc+I9GrvlL643HB
	 w6jE/Nun6eA8Mbuo/vez8T8SJuRSgPJk2uzbFtw2CxcV2O4L4c5iiChf/IQlXWZB3NwKJ
	 ujpK4EsXQvWo0RRtluxlNUd/sgoVT1jFRD5H6lSRppYyRkF0Qw6cs2gC44nueUn8dug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796654307;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nRtmY1WeN202ayG0kik0Mno3G0muv0zFm60DYxj4kh8=;
	b=WmxbcR7kI/oSmRdRVBbxD6BZP5lxGyor48PGnRZICEt5Jw7R+nDEbYply41seSulQcro
	 ZVORLXEqW7OkJpBkbfFUfmfC86jHWiXMH6Gj/lzUzw1tTlbMkmTk/5XiHNQpDV0cQbRlh
	 jHdOEXteXaJspvqk9ayHeDffrFMIq0WusFDbpRMAs+PHa5/ZhHQnI16pTvy86BriiEV9b
	 c56+i/gsat4+/ndm3sZRL5HzNYYDodmViWpbuOSiDztRKQfXym+ksq0qh+Vf3B14Wew8E
	 ma3OpA/SGejTf73CGT7VZ3hsQuX9C7OAEyZ5OWzyoqthffWzQYcBhRLzRfjw9Sl6mJw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D5B741F00A14;
	Mon,  7 Dec 2026 14:38:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654307;
	bh=nRtmY1WeN202ayG0kik0Mno3G0muv0zFm60DYxj4kh8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GXnCcGwHV3fealTMuxY/9YVp0VUFzIcn675Ogl0GNF2NBnDwRqpzmNz0LOEezS7BO
	 VdvhGZJeta6c2KqAGFnv94+/3KyIHIv+WicXb6ucSk8lUQ3kbqliY10+kSUwnJzKRX
	 cjIOGeUMWD30+aC4x/+PJhohxgwV5cIMhGB7AMxdhr9SWM1aMwXL4bjnMJCO8bbmhD
	 IdqTpl7rz+/Si673O07eFDmZhmPAmqxisx1n5cQqfM+HpBXsxHejAAaXQUxt3uDH1c
	 f1NM4m8Pzo/3lSawQo++haDFv6HHColPw49QTt9D53YhTjoVqWxQrHoFWq0PZu/hs8
	 SFA+X2ucdRybg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 61E7D50D91;
	Mon,  7 Dec 2026 14:38:26 +0000 (UTC)
From: Manivannan Sadhasivam via B4 Relay <devnull+manivannan.sadhasivam.oss.qualcomm.com@kernel.org>
Date: Mon, 07 Dec 2026 20:08:21 +0530
Subject: [PATCH 1/2] arm64: dts: qcom: x1e78100-lenovo-thinkpad-t14s:
 Describe the PCIe M.2 Key M connector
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
Message-Id: <20261207-pci-m2-glymur-dts-v1-1-adf125da736d@oss.qualcomm.com>
References: <20261207-pci-m2-glymur-dts-v1-0-adf125da736d@oss.qualcomm.com>
In-Reply-To: <20261207-pci-m2-glymur-dts-v1-0-adf125da736d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Hans de Goede <johannes.goede@oss.qualcomm.com>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1718;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=dbbfkzrdtMa28vBcLte2TrVS3hAlpRPgU5kvIZ9PYsQ=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrFsTfJcbT4xY7Na0n1BMaMOlQPnyUCoS7F4K5Q
 PQmEhL8qBKJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxbE3wAKCRBVnxHm/pHO
 9QYpB/0Xl4hnXQBfOj4iYjgDSP0eC/oVZqaLbj43OMmynfOzD5hEfbSZCDS2BO89cMqBLFBHCYa
 9IGfqW9E/BZyhZoNRlEcJD55rixTAh5rjBRQWCrK5fwaZGdZBUjyWjrUio7rWk3Ge0oI+42B1QG
 eOWBa0CT/g9zbOs4hMwz5GdrjfmhEtcGL7B0DoVlmrPzqS3YCCVJkoYIauzCG8/Xt1REenbej9V
 w4AMy1yBfeDbplXOK9hxAIqfNa43SoLeuSA/N+2xV6IgXJ1lstJt8peWRDOcc3H8LvEFb0BOKtR
 s/Jbvuhz6KCZqfXnoLlmwfKrFWKs0bfPPG5nblEl0XRgCdp+
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008
X-Endpoint-Received: by B4 Relay for
 manivannan.sadhasivam@oss.qualcomm.com/default with auth_id=461
X-Original-From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reply-To: manivannan.sadhasivam@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

This platform has the PCIe M.2 Mechanical Key M connector to connect the
SSDs over the PCIe interface. Hence, describe the connector node and link
it with the PCIe 6 Root Port node.

Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
---
 .../dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi    | 32 ++++++++++++++++++++--
 1 file changed, 30 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
index 9964b377f7e3..00b69124f35b 100644
--- a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
+++ b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
@@ -503,6 +503,28 @@ platform {
 		};
 	};
 
+	nvme-connector {
+		compatible = "pcie-m2-m-connector";
+		vpcie3v3-supply = <&vreg_nvme>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				reg = <0>;
+
+				m2_pcie_ep: endpoint@0 {
+					reg = <0>;
+					remote-endpoint = <&pcie6a_port0_ep>;
+				};
+			};
+		};
+	};
+
 	thermal-zones {
 		/* Sensor in the charger area. */
 		charger-thermal {
@@ -1283,8 +1305,6 @@ &pcie5_port0 {
 };
 
 &pcie6a {
-	vddpe-3v3-supply = <&vreg_nvme>;
-
 	pinctrl-0 = <&pcie6a_default>;
 	pinctrl-names = "default";
 
@@ -1299,8 +1319,16 @@ &pcie6a_phy {
 };
 
 &pcie6a_port0 {
+	compatible = "pciclass,0604";
+
 	reset-gpios = <&tlmm 152 GPIO_ACTIVE_LOW>;
 	wake-gpios = <&tlmm 154 GPIO_ACTIVE_LOW>;
+
+	port {
+		pcie6a_port0_ep: endpoint {
+			remote-endpoint = <&m2_pcie_ep>;
+		};
+	};
 };
 
 &pm8550_gpios {

-- 
2.53.0


