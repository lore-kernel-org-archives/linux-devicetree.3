Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.243.244.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986798;
	b=T7hiZViS4ADUuLAIy3ikRmvCOeiur6Ehw7zN6jhPW+XIf6KL1jcp0d54t6ifwnm4Rml0
	 b4UoXZDsCQOWz23KG6TN6YrcpbWTcStrYX2MgYcOliiSM2XNFe9tctb8+dogGVdubqxxX
	 Pxqq5vouVm92mHrwjVNX4vblfQXxd7hoPIij6occV2lNAlky46EEvuPaJm1loQ6RwCyWZ
	 PeWoRww8VA6V62U17DO/WGm1DzZplaKHhbYu8zP7jQWGLyfbOCP26xOLBFnGTmHngryJJ
	 TgzLM/v71hVx3HHcNiuMYZ2ZPveJOmGrmv5cN4e3rNZMdx3PDqW1EQuSxh3gq4uw4ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986798;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=+VxNXMo9bmkKyA7yO/kOYUqSfQgVFCkbqPsDf1gGnx4=;
	b=aLBQC9piU1dQYgSyDciM6iYMXLzx8t8YTV1ghLwlhKchbqiFEdvJXNEh83g/krKy4YOw
	 M33h55AQZzbK2eqPHX77+q9U1wb2RDWRXZiTLh5e+G+qvSbQS+SkxfkHtdYz4jK9hT49u
	 tmpgpfibH1hA+bFUx95Fay/QFIxJxVXYkyorxOMn55yzxyKUMLrgH35sPYe4dqnC5G+SK
	 1y9n02zQ/UWLuydiWlY0jHdOTLg3ujlOLaz0ZlYPwErJP8BvhkKFvVIi5LxcbOD7t4lp0
	 9QQBuwY1xpxliIIhyvURNU6CmS/15FWTD3J22IDTUeKexHUbULMvRgiZU2r3QwrSJHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.243.244.52
Received: from smtpbguseast3.qq.com (smtpbguseast3.qq.com [54.243.244.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB2EB606A33B;
	Fri, 11 Dec 2026 10:59:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB2EB606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip2t1796986767tee8b8878
X-QQ-Originating-IP: NclBrX++wRq3W68n5EY7BptH8Q8XIMf+t4q4ztatyaQ=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 18:59:21 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 17231756861679645234
EX-QQ-RecipientCnt: 15
From: Xilin Wu <sophon@radxa.com>
Subject: [PATCH 0/3] Add USB3/DP combo PHY support for Milos
Date: Fri, 11 Dec 2026 18:59:16 +0800
Message-Id: <20261211-milos-combo-phy-v1-0-a3676a0fb109@radxa.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBA0auQWTMJ04ChXsWwsHUKQ4SSjhoM4
 e5UWb7F/xsoJ2GFa7FB4o+oxDmDygL8cJ97Rnlkg6nMhQwRTvKMij5OLuIyfLG2lQtNsJZaB7l
 aEgdZ/8dbd1rfbmT/+m1g3w/y2FhdcwAAAA==
X-Change-ID: 20261211-milos-combo-phy-490bf5f9918b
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1393; i=sophon@radxa.com;
 h=from:subject:message-id; bh=O35vxfkRMbG0hgEyGguQ3LQnv+F/dwj9bx1LFyOVXJs=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNnS1zvb21uupK/cKyGwumn3Ls09uo5sTxbNE3onJ8PtZ
 jHp1lmFjlIWBjEuBlkxRRaFeIa57JW5156KlerBzGFlAhnCwMUpABP5NIHhn/mDWsHwZOUpB+pu
 KLBcjRHtlU0/tvnzlGjVIAH5ad/2NjL8D4ncdn7h1la+KyEiq75cOXY0s+KfZmjgvLLTd+tsFh3
 bwg4A
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: Nf6zhP74XG+b8lOg4VImnZNcHbAasWLd+poxPOqxIhwskCTXbOQGMpWv
	ubD5s3KqM6NXrtkRDBPWJVKgpWKHSCbkUjKD7gZg4sJImxCWzfRjC+6QQSqB3tA/qQ3kw2U
	kmFkhwIF+q9yvQa842FfB9wz8fSZpLaG61U3KHVnxn1tXBx5lrehrLQrQ/UA1xDAvuCvlOC
	TfpcoUvjnb1HzlidlqOGft1T6UiOLE4OGVS8fO/EZtTYFnq9dceAdjhvT+yMVICYDLuNjx/
	eD3mluxtg9uErV6okyciBf9oT/8km1LL8PA4+GOclCvf2lPcEqOTSnB5VAxZUWtgWkWZ9sQ
	c8N1MGOJJyz+6nR2tQN8BBpMh8GzDOAvSRfRH1DNEitKDehAxKx+bk+0ObCtgr42gsn9pRF
	xTWh3PS+sWBH5M2p7h0iV4OKkgLnxGhPJkgtVEJMD/A/w4NY8PlHGkJNgtKSlmmW9M9IXVa
	tQ9SIYdQpPDcMJZEgGcomG+95ZdWmy/py3OHAruhWZr3CAzKsG3aXqzXYYseEvEolGHt25Y
	HJCVRpE40TUsoXHiZdpiqFJkAe476n8bP/g9SpG9eK/lbeByN2q5xq1XRB2oq5vztyVlQ5o
	UJ+9hzQXv+BzQXNFqRBkB2xg1GJwIWiJTrTuFUuEtVRSkC0k4inRMqm4cTuLzAnK0vEZXcL
	Unxq7VC52QmUYtOZQsqPgQ8WVZT3KyZ4cDib9HNZECC0gZl0KTd5npcXc640xIsk6TTd6cd
	LG7Mq6iAY3giYtzSDHnypkRxHAW8bTHyfblCEbM2EzTy+9tydFrTAHYUpOgRgIsJ5cLbqMc
	JjJDDTzRg2Ni5MA12/gJBvjwdihsL3y7mVb/GUMHuTjgl8lAwm5ATx+dlESNwGu3bXhq1fa
	o/LbIqnDl5KVgvKXjqJmSgPZqxowsnJIgcqb5ygqNV0pEItniuiOD0OxFEaa+V2r13Q9xub
	xeg/DHuFPwLjuFttnnZQAIplV3TrZYCkflmsTByRSZ97+f5t+eEZKp/i1HEcK+0liaw6sh/
	K78O3dcRcbJsk3RxTAENAwxFkEt5uzoQvK329eDCuHSeIXGpVG
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-RECHKSPAM: 0

Qualcomm Milos has a QMP USB3/DP combo PHY at 0x088e8000. So far the
SoC devicetree only describes the USB2 PHY, leaving the USB controller
limited to high speed.

Add the compatible to the bindings, a driver configuration made of
existing V6 tables, and the devicetree node. The PHY is wired to the
GCC USB3 PIPE clock input and to the USB controller graph, and is left
disabled for boards to enable together with their supplies and port
routing.

The Fairphone 6 and Nothing Phone (3a) do not support USB 3, so keep
them on the USB2 PHY only.

Tested on the Radxa Dragon Q5E (QCS6690) with a USB 3 Ethernet adapter
on its USB-A port.

---
Xilin Wu (3):
      dt-bindings: phy: qcom,sc8280xp-qmp-usb43dp: Add Milos
      phy: qcom: qmp-combo: Add Milos support
      arm64: dts: qcom: milos: Add the USB3/DP combo PHY

 .../phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml         |  2 +
 arch/arm64/boot/dts/qcom/milos-fairphone-fp6.dts   |  2 +
 .../boot/dts/qcom/milos-nothing-asteroids.dts      |  2 +
 arch/arm64/boot/dts/qcom/milos.dtsi                | 68 +++++++++++++++++++++-
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c          | 49 ++++++++++++++++
 5 files changed, 120 insertions(+), 3 deletions(-)
---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261211-milos-combo-phy-490bf5f9918b

Best regards,
--  
Xilin Wu <sophon@radxa.com>

