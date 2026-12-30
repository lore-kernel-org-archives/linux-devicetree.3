Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.194.254.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617607;
	b=g2SMMta62ELYVrMUSNwMRztc+37WIaVdcCtEQtgUuMTtdBBHh8l5MBSdSPyJfqTz5p8L
	 PHnculspu4GaHRYhXPv1vjvn6cIoSY/vr0aXdrxvUFDoYh2kI+lAsA8Mqs8QYDcfmUe6N
	 5MRKPsByifJ7rtKj2tShQ97uE2AYdnmwwCOiu58Pk+p1Ooyf9cQyYvirOEoMO/vrlQ0q5
	 0KIxKKd6/HWdNCY7myIetD181SsISH3Hwv1g30VxKe9mjTK07cXu6lIr4wbPxp7YQAMEn
	 fVL1q0D8BYs3i6qR4J44E7MdZtLRvzWsf5OD8v7uak1aiq3KMQHly6+iYq1sOy7YOKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617607;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=Q1jS8B9hIzMyaJijzBj2BytkMssYj6nMbNZX3Y1SX5A=;
	b=MyByJ2O4Q35MwQTwGZ4muai2zapHpnJZE5S231N7IkORXsYP0LF6BMbCCwyRxbyWJ2L5
	 Re7e4uIAhYe0yytP3CJfkZV0A3hK4VkvIYq7xM+lEUh5TJK0GuC/ySmQplIW6xvD63brl
	 bF6E6H3PLjf0Uae2sHvFnIlFwHcIClwSKHbhkcD2uS/qzFTdURc+30+/S35eHa3SM3HMG
	 HmR2TLsn09aC/hFdACZJwOxvE7uqJIQIhSgFhrwe0Uih6mfUk7DoV9Jg/Jbh1oTDRotdM
	 afIaKSz4SyakQzPLW7j6z55cZExQNqFrt2DioCU+QnsCSQWvcyd005MFnp9/8M+jZag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=18.194.254.142
Received: from smtpbgeu2.qq.com (smtpbgeu2.qq.com [18.194.254.142])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54977606A31F;
	Wed, 30 Dec 2026 08:00:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54977606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip3t1798617589t291a2a0c
X-QQ-Originating-IP: DuU3fLPx+wzKllZIhTB+eXeNEGs2Imbk5SO1y1QLdlo=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 30 Dec 2026 15:59:43 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 3707282159416491039
EX-QQ-RecipientCnt: 14
From: Xilin Wu <sophon@radxa.com>
Subject: [PATCH 0/2] phy: qcom: Keep the SC8280XP PCIe QREF supply enabled
 while in use
Date: Wed, 30 Dec 2026 15:59:42 +0800
Message-Id: <20261230-sc8280xp-pcie-qref-v1-0-82fab6b9f286@radxa.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQqDQAyE4VeRnBtYUxDxVaSHNZ228aDbTSuC+
 O6u7fEbmH8jRzY4ddVGGYu5zVNBfalIX3F6gu1eTBKkqeUa2LWVNqyJkxr4nfFggQ4SIbGRSOW
 YymjrL9rf/vbvMEI/Z4n2/QCtugwudgAAAA==
X-Change-ID: 20261230-sc8280xp-pcie-qref-2ecb2ae2a62a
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1285; i=sophon@radxa.com;
 h=from:subject:message-id; bh=tukgXbWhxL2eKqMtNzOG5PtshPMY8+te3lJnYdzTn1k=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNkmOz8c5zXh1GS4fch05m4Zzi9blvKYzI6doylc+XKdW
 vW8jT+aOkpZGMS4GGTFFFkU4hnmslfmXnsqVqoHM4eVCWQIAxenAEzEPpCRYXnzl0lTryY26T6+
 d3Wn1JVAw96eHZNqO74WNV5bGaIWto/hf9lNLfep+xkN1LdEnI5w7M5aXjHv42T2y4Vb3v57ezJ
 fjwEA
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: OBlwWD/GWDEoPPYq8meeGtJa9ZuaJvmPOCAoJnPfrpRJtlDJZRXnq2mw
	Qp1cVFKEgdTnwAsrPTQndiJUImaKs0HzHcYekbdvRB6jPmUaGPVT1k5sTcXyLOf1gIjk1TE
	1S42lrh1tE8OjcumM4+knpvTyMzP8tqh8wBCWBjiRvzDK3brIhqiE9KV0U7EB1BL7akTPzd
	05kJ3Ptumwsym2W5DBngB28/+98iD+6SOcFFXJCv/xPzuFzIvFPQE2fu72kMwESBjm3cop/
	TKe9+lCjWyXtfGu2ujP9mB+1X5FWaUCXYflYc3EsaF2//87Xud5PkRK8HGvuEn64/fa5bm+
	cdQKNqAu+nil58xXGOxcu/pyJUvQ92nb24kD55aa6RvN3MrBqMe3mByuYIbxiTQjouhqtkv
	ZSSSMpMoCmXloeVM17TcWiVlSgCdbeTcSjMduyL3Fr2LJwoGAzrb9KMj+N9zdfxvSdec60i
	VFRPGZX6Wp4TUA/+suWgo7TSgJyLehyLjWbp0EzY3ir54P6G25/pMEZev44o1OUS4Jlis0O
	ljcbOdlECNQtgySDZAGIAE9wCdRs4E3XUbc+9FhLBsscCY3tDIqbjfTv1kWE4kgKjLAV/G+
	eKwIDTnQHp68B1GM68Yt/pJX9EeovCuRe9pp3pQ+ZcRqvT1+Goh8IxKfRUybl7WhcWm03S8
	2cdxbkYaz6z1czUc8VGaBFjYY4M3NUMyWlVncKPnilH0B9Dj1Vq6p6NUhbLB8EfC5mxCKgv
	dweVz6iSOkNkdS4uMvM02gY0z1LxXrNCSIjB4kOpaWXtjEblVzTXRJ8K+GTp78q90hXSZ4X
	L1wlZPsEl+X/QTt3t+Rqv8n6CQz9HAU0LfN0xWQJx0l/TjP1LqEbZsRmqmFugPLDmfkh5La
	Zs78/hdD8wbsKwQjTzcVCDQ+A61GlM8pijHvXns++d0V82CpQMTBS/xHvR+0Z+tyo5c+s92
	Dcdk2smUlr201QZlKGkd04rfBVikBNL57mdl+zqp1D4Cs3UuSE0cF6P1j3IndNsDD3rE=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0

On SC8280XP, the PCIe reference clock circuitry shares VREG_L9D with
the USB0 PHYs on the boards covered by this series. If USB0 shuts down
first during reboot, the regulator can turn off while PCIe links are
still in ASPM L1.2. A link that cannot exit L1.2 can cause a completion
timeout followed by a fatal SError.

Use the existing three-supply regulator list for the SC8280XP PCIe
PHYs and describe VREG_L9D as their vdda-qref supply. The binding
already allows this property.

---
Xilin Wu (2):
      phy: qcom: qmp-pcie: Add QREF supply for SC8280XP PHYs
      arm64: dts: qcom: sc8280xp: Describe PCIe PHY QREF supply

 arch/arm64/boot/dts/qcom/sc8280xp-crd.dts                  |  3 +++
 arch/arm64/boot/dts/qcom/sc8280xp-huawei-gaokun3.dts       |  2 ++
 arch/arm64/boot/dts/qcom/sc8280xp-lenovo-thinkpad-x13s.dts |  3 +++
 arch/arm64/boot/dts/qcom/sc8280xp-microsoft-arcata.dts     |  3 +++
 arch/arm64/boot/dts/qcom/sc8280xp-microsoft-blackrock.dts  |  2 ++
 drivers/phy/qualcomm/phy-qcom-qmp-pcie.c                   | 12 ++++++------
 6 files changed, 19 insertions(+), 6 deletions(-)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261230-sc8280xp-pcie-qref-2ecb2ae2a62a

Best regards,
--  
Xilin Wu <sophon@radxa.com>

