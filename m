Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.59.177.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617610;
	b=4T+wxQ9f+jLpY3CdDZMI8Rti55sNMJsdaK4VVbSx+f2pLOiNSBc1vMonyvloYSqP0x+6
	 znS3AXgbSPEOKmUucey4CKpQ+Xgv7Ns9+Z/6e2ZPr7Wk/O2fdEgkFh19O5JUYWz87s5VQ
	 au6nPbEVia6t0FmRYxTiyGvhFIzL5QiT7NBRMuIzNThsandhxwOiKxqoc8FYp0acjmz9e
	 /4+T5i46u35MG0J1EmickzFGWCGdOFP1PnZPh3dXA/g9QEdeUap9KrwojoPvuedvQNd5K
	 jiP8RKzEz+QsH0y9z/bM1UOV2/VeaCjmjAiGaFfCFj0QGcZFKgQ6+kT6s03KvwOQLNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617610;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=Zr5VBS71lWDadpdICbZQPyuJN8y9eWduOElC5Y6itvY=;
	b=uZN4+L2r4xe7hwsd1Nq7HJscP8CYYEUSrX16EN6peuQcwIEuepY+9y6AWkqcIJqDFNTr
	 lGugpsjdsDArJSliwUEgdeh/zKEmrMmPuiun64gacl3OCjHzHrG0qzUmQKbf/7aVWmo9s
	 e0BnWQrvBgulpKGv8NXEUS17jRqTMHUTJnheUgWbFq8KjO73NKrHtTA0ukEBVlbMOf0yS
	 lj96taPb3Arpr3kiRUzdLLtNmrMtv29QsAZNhOMD8syPr9HLusLmVR4uC6b3BsCTnK3M2
	 I4TP1Yrc2Imis8htKkezhse1wZSjwiKqLpvabrpbxiNwXWcyC1EUkRMTipvsTBIjs/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=52.59.177.22
Received: from smtpbgeu1.qq.com (smtpbgeu1.qq.com [52.59.177.22])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BADD3606A685;
	Wed, 30 Dec 2026 08:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BADD3606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip3t1798617595tdefdf690
X-QQ-Originating-IP: UPa3VeIPKeOuxfpFjK0CY0PTfFKkxDxy7/HCtReh3g0=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 30 Dec 2026 15:59:53 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 17600683589370907971
EX-QQ-RecipientCnt: 14
From: Xilin Wu <sophon@radxa.com>
Date: Wed, 30 Dec 2026 15:59:44 +0800
Subject: [PATCH 2/2] arm64: dts: qcom: sc8280xp: Describe PCIe PHY QREF
 supply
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
Message-Id: <20261230-sc8280xp-pcie-qref-v1-2-82fab6b9f286@radxa.com>
References: <20261230-sc8280xp-pcie-qref-v1-0-82fab6b9f286@radxa.com>
In-Reply-To: <20261230-sc8280xp-pcie-qref-v1-0-82fab6b9f286@radxa.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4770; i=sophon@radxa.com;
 h=from:subject:message-id; bh=o/V80VibQAHj3GqWqdmnUPYH03mch4/aFqkhzVrZ7Q4=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNkmOz+/5lvBUFHKwXBtfpvkCel5fp1Mgs+FZ2d/+7JuR
 VPDuZWBHaUsDGJcDLJiiiwK8Qxz2Stzrz0VK9WDmcPKBDKEgYtTACbi7MDIsLulw+6xy+ng+3vO
 3PafWlkZEHlTxiiA6d8viY3b36+bL8DIcG/newmPp9N91b8/tpi9qDaUO7LI77yaBHOx/7+H2/9
 nsQAA
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: NQzH8pzEc5hGhql5ECqAgASBHLisTTmP9oMmVFfgxhuttw3NMeBoENhJ
	ch0Qs88i5qPOUZ6KqZzfuMj5hl6uiOn+As9sx4IzjFnm8xmJt3vchoTTFbqeWOEDNeRp1gC
	4HnhwGmm0qYGwTLE+53avcQC5aaf/14VLDnYob5LegzBcOTNQdtdizGPyo9EjbHclOgyv/L
	zNKMTeHuUQLka6bNnE7parcFur9XpMeUF5Fo7pEbB1JQq1/BRfMNHLOdufEPiFQKjbs6aJh
	frjTVY3RouiPPBt1p00l+vTG7HB1VRnNacTe8qjue390SK2LI0WnUeM0VtNkGDXLkdL7kth
	ksKoB/3gZKDwpakYBkAB4OkE+0qMFu5JxM5iicHrsKXFNnU7sM2ZlKW4UOxDDvOPmmCxBic
	mEcheH+YJCgEm6GZKhqkAeTLwJ2bO96UgiutHaQMVce/q5E519HVBD9Wg+XpRAWBMfF4y09
	8EnNrCPZmeN7YB4hW8CPBb/JlhN7VFCaYfVgjuRLZHuBYoaFW4sg199Gl6RU+qpJHV1Pwz9
	1j3GCHsk9vneqjaxV/1IZkx7lP4BWerHpKfc3Esd8uVDPFYn3a+dxZzlN9aTMN6oTGQX2qr
	ZB8asPpPEzLXaQSNy9fx/Lz8KHCzgDp2icNaY/mMiwXq+lyUeYjKksB9Tjqk/u2PHHWD0of
	Y/C1EaMGv8Kq+cP1fd8CZxdi2CDMIEGDNkT0hjR3WRE/BgH/3GvZBFfsEhntMWQEEYIngSB
	32PkBu3ioruhZZwea2hiwxr5ZRlJZzIQU6INBgzZD5Eql2VQHco342l1WIKTtSyqnex4axL
	YBXo7K0S3VPaeajfYi2EvL8G/H07C/rCqWkYvHDVzMZFmBfZW1Ny8R6EWlqBwlATsGeyDbv
	Z/aN4nPjE3O6wX9YTBlHDZtoDtR0kHHh3CaroCs51k2rIxQHdDSNB58KxTU8EyHAe8kJYXm
	6wSE2mLwOmw5WLPRjx9Ac4tAO0BOfYqQHzrm5JxKJQhzJJaoNz+xUc4kIIqt/h8c+fPjnRe
	qr+/TwREv1j7euKq7rrWZMMwxxax8=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0

The SC8280XP PCIe PHY reference clocks pass through the QREF/refgen
blocks, which on these boards are powered by VREG_L9D. This supply is
voted for every PCIe instance by the Windows firmware, but is not
described in the devicetree, so it is only enabled as a side effect of
the USB0 PHYs, which share the same rail.

When USB0 is shut down before the PCIe controllers on reboot, VREG_L9D
is switched off and a PCIe link that is idle in ASPM L1.2 can no longer
exit it, resulting in completion timeouts and fatal SErrors.

Describe VREG_L9D as the vdda-qref supply of the PCIe PHYs.

Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 arch/arm64/boot/dts/qcom/sc8280xp-crd.dts                  | 3 +++
 arch/arm64/boot/dts/qcom/sc8280xp-huawei-gaokun3.dts       | 2 ++
 arch/arm64/boot/dts/qcom/sc8280xp-lenovo-thinkpad-x13s.dts | 3 +++
 arch/arm64/boot/dts/qcom/sc8280xp-microsoft-arcata.dts     | 3 +++
 arch/arm64/boot/dts/qcom/sc8280xp-microsoft-blackrock.dts  | 2 ++
 5 files changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8280xp-crd.dts b/arch/arm64/boot/dts/qcom/sc8280xp-crd.dts
index f0e19e3a2dfc..82d357ee5b3c 100644
--- a/arch/arm64/boot/dts/qcom/sc8280xp-crd.dts
+++ b/arch/arm64/boot/dts/qcom/sc8280xp-crd.dts
@@ -644,6 +644,7 @@ &pcie2a {
 &pcie2a_phy {
 	vdda-phy-supply = <&vreg_l6d>;
 	vdda-pll-supply = <&vreg_l4d>;
+	vdda-qref-supply = <&vreg_l9d>;
 
 	status = "okay";
 };
@@ -665,6 +666,7 @@ &pcie3a {
 &pcie3a_phy {
 	vdda-phy-supply = <&vreg_l6d>;
 	vdda-pll-supply = <&vreg_l4d>;
+	vdda-qref-supply = <&vreg_l9d>;
 
 	status = "okay";
 };
@@ -688,6 +690,7 @@ &pcie4 {
 &pcie4_phy {
 	vdda-phy-supply = <&vreg_l6d>;
 	vdda-pll-supply = <&vreg_l4d>;
+	vdda-qref-supply = <&vreg_l9d>;
 
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/sc8280xp-huawei-gaokun3.dts b/arch/arm64/boot/dts/qcom/sc8280xp-huawei-gaokun3.dts
index 37d2cb3ddf0f..43b2572d0016 100644
--- a/arch/arm64/boot/dts/qcom/sc8280xp-huawei-gaokun3.dts
+++ b/arch/arm64/boot/dts/qcom/sc8280xp-huawei-gaokun3.dts
@@ -753,6 +753,7 @@ &pcie2a {
 &pcie2a_phy {
 	vdda-phy-supply = <&vreg_l6d>;
 	vdda-pll-supply = <&vreg_l4d>;
+	vdda-qref-supply = <&vreg_l9d>;
 
 	status = "okay";
 };
@@ -796,6 +797,7 @@ wifi@0 {
 &pcie4_phy {
 	vdda-phy-supply = <&vreg_l6d>;
 	vdda-pll-supply = <&vreg_l4d>;
+	vdda-qref-supply = <&vreg_l9d>;
 
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/sc8280xp-lenovo-thinkpad-x13s.dts b/arch/arm64/boot/dts/qcom/sc8280xp-lenovo-thinkpad-x13s.dts
index 036b7338b56c..79015dc89694 100644
--- a/arch/arm64/boot/dts/qcom/sc8280xp-lenovo-thinkpad-x13s.dts
+++ b/arch/arm64/boot/dts/qcom/sc8280xp-lenovo-thinkpad-x13s.dts
@@ -957,6 +957,7 @@ &pcie2a {
 &pcie2a_phy {
 	vdda-phy-supply = <&vreg_l6d>;
 	vdda-pll-supply = <&vreg_l4d>;
+	vdda-qref-supply = <&vreg_l9d>;
 
 	status = "okay";
 };
@@ -978,6 +979,7 @@ &pcie3a {
 &pcie3a_phy {
 	vdda-phy-supply = <&vreg_l6d>;
 	vdda-pll-supply = <&vreg_l4d>;
+	vdda-qref-supply = <&vreg_l9d>;
 
 	status = "okay";
 };
@@ -1023,6 +1025,7 @@ wifi@0 {
 &pcie4_phy {
 	vdda-phy-supply = <&vreg_l6d>;
 	vdda-pll-supply = <&vreg_l4d>;
+	vdda-qref-supply = <&vreg_l9d>;
 
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/sc8280xp-microsoft-arcata.dts b/arch/arm64/boot/dts/qcom/sc8280xp-microsoft-arcata.dts
index 546e00e05edf..b6bdbe20b1d6 100644
--- a/arch/arm64/boot/dts/qcom/sc8280xp-microsoft-arcata.dts
+++ b/arch/arm64/boot/dts/qcom/sc8280xp-microsoft-arcata.dts
@@ -656,6 +656,7 @@ &pcie2a {
 &pcie2a_phy {
 	vdda-phy-supply = <&vreg_l6d>;
 	vdda-pll-supply = <&vreg_l4d>;
+	vdda-qref-supply = <&vreg_l9d>;
 
 	status = "okay";
 };
@@ -677,6 +678,7 @@ &pcie3a {
 &pcie3a_phy {
 	vdda-phy-supply = <&vreg_l6d>;
 	vdda-pll-supply = <&vreg_l4d>;
+	vdda-qref-supply = <&vreg_l9d>;
 
 	status = "okay";
 };
@@ -722,6 +724,7 @@ wifi@0 {
 &pcie4_phy {
 	vdda-phy-supply = <&vreg_l6d>;
 	vdda-pll-supply = <&vreg_l4d>;
+	vdda-qref-supply = <&vreg_l9d>;
 
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/sc8280xp-microsoft-blackrock.dts b/arch/arm64/boot/dts/qcom/sc8280xp-microsoft-blackrock.dts
index 8d2e62294f1b..5337ed83f621 100644
--- a/arch/arm64/boot/dts/qcom/sc8280xp-microsoft-blackrock.dts
+++ b/arch/arm64/boot/dts/qcom/sc8280xp-microsoft-blackrock.dts
@@ -638,6 +638,7 @@ &pcie2a {
 &pcie2a_phy {
 	vdda-phy-supply = <&vreg_l4d>;
 	vdda-pll-supply = <&vreg_l6d>;
+	vdda-qref-supply = <&vreg_l9d>;
 
 	status = "okay";
 };
@@ -683,6 +684,7 @@ wifi@0 {
 &pcie4_phy {
 	vdda-phy-supply = <&vreg_l4d>;
 	vdda-pll-supply = <&vreg_l6d>;
+	vdda-qref-supply = <&vreg_l9d>;
 
 	status = "okay";
 };

-- 
2.56.1

