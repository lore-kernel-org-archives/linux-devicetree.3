Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.16.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797918155;
	b=b7fSv3480kIZD8ggvOICmLOFNNjmhNSzYQsMhv6muqQ18S4fnFuJchsSet0unn+ykJ+3
	 rbsbEBjrF/V9FJXmEHLHiw3BwMJzLxskG/Dltetmm58zUawTxV6ea4lSJOsXOMCqjFlF3
	 RLF1wYuz3txbs7su1ZTXWaXFzauK9ACnJxGtJ7X/lxycdy5DxZaIurJ1TvDL7W1WdnXnF
	 Wgj/PlpT8tb+MeWUOHdCkrtvvVIlx/ElzAeVyIuHhSwg45LonCYUVAjZDVLyIP6uTzlNM
	 fEdrEjJZ5cU/0rNglivbcCh99um7DPALoa8zdc3O0spCXpad01Hq3XzS1LTx+cR1VWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797918155;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=ryUtoAoj10WmLDZ0rgXUwPzyj6+RqTZyyoaHDeWM+qg=;
	b=v2TMBukr61B0PWFGWQso562DkXt7fEahRfQ0ImqO6zGr121RWX3vSRpzqfTOWd110dDC
	 kmXvos2rTCtY4YCw0OKdqp1aVNnmmVI+bcFokTqdPAZ5yk4hFTaTHqzJ0IcM47miAY+tP
	 jrOIDyGX5Ba0RhUBst55q+G79qJ8Lq7QiMvVVxcr+3tSi7042YqIHJe01KhQSCW+T/fyY
	 QFkixt5e1G/ujYlhFS+fy1B2n09lptULz45nNoaQFE5bnSgDTfgXput1bsJIgudabSnZ7
	 A/LT3PC3x4qDMVsJydU+DWZc0NeYK3hy/Io7Uh5rcI6v9s3K+dGJVUzHC/Z7NDxXydw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.206.16.166
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09775606A336;
	Tue, 22 Dec 2026 05:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09775606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip3t1797918123tb848c9b9
X-QQ-Originating-IP: AobC/7jhMmHt5nKsw2XH1ps4s8wrubyc9pGjuMVlMeA=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 22 Dec 2026 13:42:02 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 4379656784128421767
EX-QQ-RecipientCnt: 16
From: Xilin Wu <sophon@radxa.com>
Date: Tue, 22 Dec 2026 13:41:47 +0800
Subject: [PATCH v2 1/3] dt-bindings: phy: qcom,sc8280xp-qmp-usb43dp: Add
 Milos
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
Message-Id: <20261222-milos-combo-phy-v2-1-b9c41cd57e46@radxa.com>
References: <20261222-milos-combo-phy-v2-0-b9c41cd57e46@radxa.com>
In-Reply-To: <20261222-milos-combo-phy-v2-0-b9c41cd57e46@radxa.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 dragon@radxa.com, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1386; i=sophon@radxa.com;
 h=from:subject:message-id; bh=tOPi9k1BvZhC4JQCqgi0EpdrI/Una3BRPmJ4otDvxAs=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNlavMvqSnQclRPFxGtWLqhmrdK82FjXwfkv0q75QtnNn
 C0fC9o6SlkYxLgYZMUUWRTiGeayV+ZeeypWqgczh5UJZAgDF6cATGTaY4Y/fGwyywK+2u3Od/L8
 +frOhKeFUz5YzT+3/03ghat/fRZpX2f4Kyd31vzrnqwPIX+ZG+7OX54cnv1wW+/3r6VqVXsM5x0
 4xwwA
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: MCpIt8sC5WWoZaeP66xEf7Z1Mz6iuHaDYkxRPoKvy+FWNzhZDVO5mUY5
	cQNiU7dnf1Z+jCZi2d0CGakuNsHS866WCb80y4tItEy6PXldjipducziRc5MoP6wmfNjOJI
	y6V0aCeYBsXYFvvPNngYgOosVjpSaeDXkKKMXqO+3sE4n69DXFLdV0c9sUuRIDXx1S5TXvR
	/CRV8HQ3lPYq79diCq8O9AElvabiHS+Fl34SE1kW1zcB4fDv68AYaL5hpipN3cjm4fiHjNO
	nukvzCeNM/XX0wK87UIQxzHZeD0MlmfQiDPpKC4hyfrLrVx3+trowX4TFhKvsmmehLo7Q0y
	tcSDxPlXT1RYqOa5OQPsrqLN6PSyDB5Yy4lQ+Tly1/wO50eTccL5V2vmPVXuWuYSg91fRwH
	bfp/kvhVD0v5ljoPBpf3UPiaLL2SgyhxVa/vu6RFqzjPsEtl2KkWVoKGN6QVGfScG0XFTdz
	Bl0kZP6t+LN9f20bGFNN6pZepkRbtCQ2QGU7CRHgZAi3Bbyf+RiIfU+6Y0o7BgugYPRSuAZ
	Jop9HRTbGW2WrJYbKsNx7WVc/iXTpKmRF/gJ8clfJriKjz4zk0PspeHpsivP2nwCrCjAxVu
	o+tK0j2mmdJ5J0ztI0nL3vUAz8Fh6aBbw3yKAnPHAQn/u0Kyx7Hi3kBJnaMIBxMnko10tpU
	ZEKigPGb57bsy4uInyvzIx8GZTsmODI2ma04nX63miesr4U8aGcX+PWAwjipqlbUfRf8OKH
	JCjabS1eEboTgN0sFqWlOVpr6yZj9xbmgru+tPAtrCung5cphuSa17pn3+L6r/eHxOw5lRk
	zQsxz5ylTvQzj6UeClLgI83nGPOxu1/PdmyEzbLWPsdJCMUjM9aUTzf081Yj0HuvDCfTRc9
	m1tT+jhA/EyfYtGbClFFSlHp1LTU6pBXlCSkTx6mA/j4StIp+Ngj4YD7sOP5lh6xK2matCG
	6y+cb4lSLBxEi54adWApziJEXQadr+15Q7m6qsgP6qXBZcGOe+LiJyTFDngIItbU+osc=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0

Add the compatible for the QMP USB3/DP combo PHY found on Qualcomm Milos.
Require its power domain, which is controlled by the GCC USB3 PHY GDSC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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

