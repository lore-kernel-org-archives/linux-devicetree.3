Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986798;
	b=giwByEbYo97TKyIgdWrmhU3SFOm31hLp46VJzyyHTUT+ZlA6LuOUkFCvJ3r3TbCsaIIu
	 cAtKsqifgH9uNHkFCeVl0s72QP1UcRikEcv22XKGN/4VT534hpdzBKBLdZC7ATGLOdHO4
	 ZcWzzOJ14njO2xFi4B3wqpEYOQxJSn8SA++UvAC24TDSZHRvCxTNMe3ykIB+xGKw5IVij
	 UmD6ptlxoGRmzysRmjXfCrfhmNE1Md6cDlp77AkmnfGSiSUtElVmSB5wWOMQhgWsar9eQ
	 Hd8bPis0dVBjBDn/KfXjhBHPw7JipusyUmzSdGv0ufJL7xvAxinT0NlIAcFW3CL3eUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986798;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=LRKPWXfZFLYYQCXWJuxHbIwYBvkWzPeGp7SPjX7/qe4=;
	b=ut7/GHeeYLphJnqj9VDYoE2qHzrTJOZLCjB3ZX9DKWaAL+rqlSiLB4SShCSohnm8fROy
	 SYHVV6y32/oJ15A1q6dL5AciRjTvnexjakvl/pyKHwI/nE1pjSBRw3ZDrEVY1RjZDMzz3
	 2dwvgd7xyc55xXFNN2BGCZ3w9uOuzRIWUpB45qxsd8E/qXBIgGoaMMU+dJvVZ1WFLvxP4
	 kNsaWZbp5meVeRB+9OWdySfGEuCqHlFmTJCmClu93o093bW6ZOddX04JlTbaxYrvFIDtt
	 BZOctx9MuRFOYZxXeXsSDrE1BRbPQGhQaiBSWJ3eC6kVIIrVMymLvFqLvZyPa1q+z8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.254.200.92
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C37DF606A327;
	Fri, 11 Dec 2026 10:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C37DF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip2t1796986770t14b99680
X-QQ-Originating-IP: JvAaOHYuQCZL8cMTJLQ8EplVXag7hkLVsOhq7pVrPUc=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 18:59:28 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 16826743720806514941
EX-QQ-RecipientCnt: 15
From: Xilin Wu <sophon@radxa.com>
Date: Fri, 11 Dec 2026 18:59:17 +0800
Subject: [PATCH 1/3] dt-bindings: phy: qcom,sc8280xp-qmp-usb43dp: Add Milos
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
Message-Id: <20261211-milos-combo-phy-v1-1-a3676a0fb109@radxa.com>
References: <20261211-milos-combo-phy-v1-0-a3676a0fb109@radxa.com>
In-Reply-To: <20261211-milos-combo-phy-v1-0-a3676a0fb109@radxa.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1313; i=sophon@radxa.com;
 h=from:subject:message-id; bh=nOQsQ9yKsJRkK1IAE8f3isbOJDXwyTlZiUZtLx/VFfc=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNnS13t9CpeeckrTY5abN41Te/O/mYn/XY8ysRjmfGO2f
 fXS5Y1jRykLgxgXg6yYIotCPMNc9srca0/FSvVg5rAygQxh4OIUgIkkvGP4K1q43uDL7uTjF+3F
 VzbYaDWztd6O6qusyJd/r/EgLOXWD4b/sdf3OCmcZL2ynf/B1/uPVEs+qPPyrrI4KC1pPrfxjuJ
 zVgA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: Mr5D3cXX4TfKf9rdYxzgLo/vesyikSFJ0/kBKNnLvhqwwk4/jGQyhGE7
	GjRhYrXLSZHBtpOmbQ9dzSeRurK6asVCReM5RYC2AuqWikhpbzA5YOgXfTTgHTxolLCHL77
	N7ploNEZKM2xpU1huWoKlr/UQe3jnC9Guvpg1bbvOVHBHBlP64CszoUpBDhaR021CTURciY
	7SBXKBhiOJMGVmDeGOSp8MlLYrbD7paounHRoP4vx2ywNPrSF0xiX3KTUhdq9CX6HsAeLPl
	3hFWez0fhOeU4pXbm50Kc7y875OTghnPK5U9hdkLOPRec3xl9B/DsiCJzpR4fbbGKQjzaQG
	9ehN8UBQpQsk+EbbExIpsK0O8aXwoqPHaBBuZU73pfXN/qYqTRIIBaiOJvOLbEX+Q1OoAjp
	Pf8ZwFLr8DOSVtokkS0ZghNmcmSXOgMRk3aWCSW3pNerwGC5JvAiF4vLwVzifkD2uJOd8uH
	pP0v1VcLblfYuFyLveQQED5gtdxyM1j7XY31LQ5uDZbB5PNeXpdE9mG2zAfcp6XWVbFBL4g
	zFT0Ulk15CvRfWOSsdtpxJFK5aaeNJlcBcWGBtdIy6LALBmI1unOLiJCqcokHBKpWyVNG2W
	BNik/Pj9iQQ8qj2yZaz2atfLB+NgaYbXZXYNM7iW2sElLo6bIxZclra4sGRo2Ke1T+tRvV/
	ozrxeNSRAbC96fPRXXo1NUjyE8trDKG+Bl0Urtf5pA0Igh//Xn48MpjcPPYCqJI/tmaKzFY
	wmLjNZ3hql57bWfz1OUqUPfu5gT/6dOPPb2zXahWELj5xgTcGRDUsuSzY8sM+jYj/WwCCSf
	GM1Cao3bR6z0Po/mYTGjya36mR8nUbVuqXtJCVLojGR1y2/VidVKxeJPnJ2ib9Epi8XyqqV
	foAW8ZWTPIza0A4KaTgdLYWVNSlM0oKTobULgrtI1YSGsvXqf31g3TqVHLS6UfwnWPIGIJi
	C6rQOMuewIL4BAlxq842z6bHfQPhGaztwIzh+T3WLicY9jtjqgf2wUMgiS4GJ63GczBdJ36
	sor7TTC063JnN5LBhTnvNBO/SfcObLZQ0T3KN6t519vCw6urze
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
X-QQ-RECHKSPAM: 0

Add the compatible for the QMP USB3/DP combo PHY found on Qualcomm Milos.
Require its power domain, which is controlled by the GCC USB3 PHY GDSC.

Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 .../devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml          | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml
index 13e64fe510b8..92d21e87d229 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml
@@ -31,6 +31,7 @@ properties:
       - enum:
           - qcom,glymur-qmp-usb3-dp-phy
           - qcom,hawi-qmp-usb3-dp-phy
+          - qcom,milos-qmp-usb3-dp-phy
           - qcom,nord-qmp-usb3-dp-phy
           - qcom,sar2130p-qmp-usb3-dp-phy
           - qcom,sc7180-qmp-usb3-dp-phy
@@ -250,6 +251,7 @@ allOf:
             enum:
               - qcom,glymur-qmp-usb3-dp-phy
               - qcom,hawi-qmp-usb3-dp-phy
+              - qcom,milos-qmp-usb3-dp-phy
               - qcom,nord-qmp-usb3-dp-phy
               - qcom,sar2130p-qmp-usb3-dp-phy
               - qcom,sc8280xp-qmp-usb43dp-phy

-- 
2.56.1

