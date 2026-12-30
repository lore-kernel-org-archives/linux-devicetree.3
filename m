Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617607;
	b=bu2wqwt4OM/ybdLGSK1r5q1dkACOi/7TrzXzy3ZVjjENxH/Qvs5KgcGpE4DmL0teXZXX
	 QyPXc6LIQS4havKEB+8PyXHNa7u/CdrliA5qU9Xa44pvhqHYYgor5r6JwqVh6A32Cayer
	 DcV2QLaZEVxgHG5w02FwhfeSmwvdD+qqn3icI/en+DtMjmLh7k7VYRarC6QXwcqSP68nP
	 xPfhUeW1K6U3ANxQbLrBXgwKtveIYqFk8P5wHfcWuUOIDt+ty4V/tugv36pntgxsNudP2
	 45EYEZPcdVIqehwDSKxr/egwh/5u36TazWZK//W1ViYsHuWyycnpFJaeXZ5hshBuRSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617607;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=7in/NlTdyUmWaL5tiSdC4wqe8fnLFMPYiIsW/1aOWVc=;
	b=bmprWaUZrCTZwOzsAvcmxIS8RNPVfSLgEZtT1ocDPBtcRf81JBXSOVzqetsJFvic4PKA
	 sT55RFoKSkzClKChfJe+gviyFCABVlrtkCBmynoAQYuQqiPHX/YrnqNnlwJ7+BhRIHmFw
	 1g1WVUSpCHW3Sb9h6rSnNbk1KfJwblaW7cJROB5tQyumTvRpsevB5mjbr0GLYztz11KUl
	 D7mcerf+4NwAXeKLTLKJfZmIi3D0ga/dgbCZO5cYFnB9d5MZKVuLdsVHfKqW239VKJIRX
	 +/3m2pb31/+LkwJFD072HiLVW4a5gaH24uuTwjl0bBxe3fXzaswu5u5o855+zkVfPIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.254.200.92
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E5BD606A684;
	Wed, 30 Dec 2026 08:00:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E5BD606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip3t1798617592t2540ba72
X-QQ-Originating-IP: gIt9oYaNdNsEuvNtU0bu0GO3HSj+P7cCX3HOz1KjfDs=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 30 Dec 2026 15:59:50 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 12503848784496605998
EX-QQ-RecipientCnt: 14
From: Xilin Wu <sophon@radxa.com>
Date: Wed, 30 Dec 2026 15:59:43 +0800
Subject: [PATCH 1/2] phy: qcom: qmp-pcie: Add QREF supply for SC8280XP PHYs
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
Message-Id: <20261230-sc8280xp-pcie-qref-v1-1-82fab6b9f286@radxa.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3058; i=sophon@radxa.com;
 h=from:subject:message-id; bh=J2UfRmzUs7GqsyXXQThYpCm+UAZ/QART3wvOqTju2T8=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNkmOz/b74mOcQ47v1zti77Q4kUySuKSe7g+LZ7uXl23k
 P9zdc+0jlIWBjEuBlkxRRaFeIa57JW5156KlerBzGFlAhnCwMUpABPZ9J7hf9hTOw/7f5e2/jCt
 8g4XdHfqeSM6e/qVSuaGK338y/wsjRj+R1udus78Z5LYlLhZd1SurvxQ1Zb0M/tD+oRa5WMlG9r
 r+AA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: Nw9C1WBu09hP/aTNc/IMA0WR2Yc77sApS0FtnTQLEbmC9QHWumbCEcqQ
	GwyllMubyblooUT1Ug6VWBO6XXlOrHBzJcj4yxATScRCzqcgxLSDwKDxKOi6G+SWqRJ8sb3
	ulHucRJ+4SE89SrHON8RnrZDc/u0yue0NI7A1ld5Yai6If3aKs7ERLaZO067ZI0kzcEX6TP
	kJVd42zvvjerT5wBahDRQVZVv+edjQJWPoSSGUSxRI2MjLbjFLo5RWZRaBKv3juhWgtNhaa
	ZgU1pLje+EZfQKGHYc9C2+Fv36nGhbNbmQjuhg7ijGw7ZtHY4sUX+sy0fEasCOn+zGyF68M
	h33n9GzUi1asLeO9oKAOuQ8zH/EYZI+0Ro3/wjNBAnz8+JCVldqdgkuvB+aticdStvYw69x
	JBhFseEmDJsEVoF0+KU5Ch2LqVRdiH5eOf/8WcgacIDHkytG3eZxCqoEFZH0S53LGnP/tZU
	3w8ouM+IMRpf5ty9F0IVTeXyhtCP85MzquOI8SZPJ6iiB64RQO/vZhXITj1hcoFkYQ2Rkxk
	abiDBUTAb+ZWloj6jXhN5dnduG9gP7Gh8OHd0mTOzrS3REepTPegEoreadrG70+HjDzQwHf
	9h4Cqta0bjmxJ+ZpqQwtf0Re3SKci1zBsrRDizSx86L8lf7CRQOgx18oayKj7QMhS/WMrq5
	Ous1s1P0/pqlEUhlpPiHKeuqlaaS73+bAAzQfWJyLBLkGqNweph+zVOqSf9CD1ponbp/ih6
	oYAaKP0dW+9xKNdI+Nuug841/r4v1oHUiLLSgaf/0KSK78Oebf+QXHwuzWiKNdfThsIUz1/
	2J1bV15sVCizJnRtVn1M4RvJOvBHdqIjv2SU+/GZV9b4yAIQWjGPRaLC2lVUvyNEO96UNt/
	gNEWwT4/UL2GzKZC2rhQEM+qU8gLa0+usYI9xLOzGS7GyF9M8k18KhS/WO8zoaTRO6TETyT
	9d8PkZKBEGEYaYS3e6BDbRUVkgWXA9VOb8RoCAha/ckGXsOzEZa2UjK5PvaheTOc31TNZQj
	QcNYBxnw==
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0

On SC8280XP the reference clock of the PCIe PHYs is distributed through
the QREF/refgen blocks, which are powered by a 0.9V supply that is
separate from the vdda-phy and vdda-pll supplies. The Windows firmware
votes for this supply (VREG_L9D on the reference designs) for every
PCIe instance, but Linux currently only describes vdda-phy and
vdda-pll.

On the reference designs the same supply also powers the USB0 PHYs, so
it typically happens to be enabled as long as USB0 is active. When the
USB0 controller is torn down, e.g. by the dwc3-qcom shutdown handler
on reboot or by unbinding the driver, the supply is switched off while
a PCIe link may still be idle in ASPM L1.2. The next attempt to exit
L1.2 then fails, the pending request ends in a completion timeout and
the CPU takes a fatal asynchronous SError:

  SError Interrupt on CPU1, code 0x00000000be000011 -- SError
  ...
  Kernel panic - not syncing: Asynchronous SError Interrupt

It also prevents the link from entering L2 in the shutdown path:

  qcom-pcie 1c00000.pcie: Timeout waiting for L2 entry! LTSSM: 0x14

Use the regulator list with the vdda-qref supply, which is already
allowed by the binding, for the SC8280XP PHYs, so that the supply can
be described in DT and is kept enabled while a PHY is in use.

Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-pcie.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c b/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
index 85c04c506743..d9fbc4d893f1 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
@@ -4877,8 +4877,8 @@ static const struct qmp_phy_cfg sc8280xp_qmp_gen3x1_pciephy_cfg = {
 
 	.reset_list		= sdm845_pciephy_reset_l,
 	.num_resets		= ARRAY_SIZE(sdm845_pciephy_reset_l),
-	.vreg_list		= qmp_phy_vreg_l,
-	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_l),
+	.vreg_list		= sm8550_qmp_phy_vreg_l,
+	.num_vregs		= ARRAY_SIZE(sm8550_qmp_phy_vreg_l),
 	.regs			= pciephy_v5_regs_layout,
 
 	.pwrdn_ctrl		= SW_PWRDN | REFCLK_DRV_DSBL,
@@ -4910,8 +4910,8 @@ static const struct qmp_phy_cfg sc8280xp_qmp_gen3x2_pciephy_cfg = {
 
 	.reset_list		= sdm845_pciephy_reset_l,
 	.num_resets		= ARRAY_SIZE(sdm845_pciephy_reset_l),
-	.vreg_list		= qmp_phy_vreg_l,
-	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_l),
+	.vreg_list		= sm8550_qmp_phy_vreg_l,
+	.num_vregs		= ARRAY_SIZE(sm8550_qmp_phy_vreg_l),
 	.regs			= pciephy_v5_regs_layout,
 
 	.pwrdn_ctrl		= SW_PWRDN | REFCLK_DRV_DSBL,
@@ -4946,8 +4946,8 @@ static const struct qmp_phy_cfg sc8280xp_qmp_gen3x4_pciephy_cfg = {
 
 	.reset_list		= sdm845_pciephy_reset_l,
 	.num_resets		= ARRAY_SIZE(sdm845_pciephy_reset_l),
-	.vreg_list		= qmp_phy_vreg_l,
-	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_l),
+	.vreg_list		= sm8550_qmp_phy_vreg_l,
+	.num_vregs		= ARRAY_SIZE(sm8550_qmp_phy_vreg_l),
 	.regs			= pciephy_v5_regs_layout,
 
 	.pwrdn_ctrl		= SW_PWRDN | REFCLK_DRV_DSBL,

-- 
2.56.1

