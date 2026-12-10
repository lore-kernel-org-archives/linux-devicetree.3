Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918775;
	b=Vy/J3Pm0lKVUxl4BTO0INWkkgJt1LHFvJ7C7kvMry+OmeFwcH8YTURDVsbcquw3ppvyq
	 z2KclKP2QY1/tF6wwfsuZrxn2ZStOHslglDeY3rPsidqyGIh3xu4WZRH1C93lj1XfQbmi
	 Jy4UOeUGOt07g3sYDxA8RCyqnS9r8fENQH/eUR9wI+Q/5nziPiq57Zo7SPA+HnFP3Qfea
	 b5g6pwj0F/KeEzEWkZAVOAbxhhIu8Tw1h7dkNG4N1dL2drqtiCzgx+MYoJ7g7GndenubS
	 m1JD3NcLGsRUbBYcZ7XCU8OfI5joQkoSqsPUz7wnUR1I4MC301qrOFmOx5YLGsjnURA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918775;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=NlRCWEjIPsvtjtAvNcZeRxaLPiVJ/imkhlVbTSZHK6Y=;
	b=s6NrNf/eXYHrQrmEf/ja/HCj4GsVV5HBTFi6m1OS6S3KE90okHGXJ1dvY7Hdxn+ffKaJ
	 qkA2VtDY99zhQmHLYmmqppiV+mpHrH+ni+255R0OlztQQpZZrAfEwuvVXPijaCPAndSgp
	 YLOzFJ4mKtIx159nirQWGHUaDt0ww+Ec1XA1nYVKzrxteGUqStuXr5ks6+nnlX03GwXfy
	 J+nENLV28niQtDvP2zd9jpxjrfgVda/50DRRKKWfEgSrEcF4sv+etaLlo9FUMHL8wZeMR
	 RYbx1lxDYGDZoOQruoFAmAAQVe9jABL4PobR+BuI77MzPPxbfQOEFVkOvJHImovQImQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 973F6606A329;
	Thu, 10 Dec 2026 16:06:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 973F6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip2t1796918739t00f75923
X-QQ-Originating-IP: aT0hFfEQR23Dm2gqc165raAsNg2OfmyylGmSD5ybk5E=
Received: from [192.168.30.244] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 00:05:38 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 15836488017462685787
EX-QQ-RecipientCnt: 14
From: Xilin Wu <sophon@radxa.com>
Date: Fri, 11 Dec 2026 00:05:15 +0800
Subject: [PATCH v2 09/10] arm64: dts: qcom: kodiak: Mark secondary USB
 controller as wakeup source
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
Message-Id: <20261211-dragon-q6a-feat-fixes-v2-9-213d08b9c7df@radxa.com>
References: <20261211-dragon-q6a-feat-fixes-v2-0-213d08b9c7df@radxa.com>
In-Reply-To: <20261211-dragon-q6a-feat-fixes-v2-0-213d08b9c7df@radxa.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>, 
 Stephen Chen <stephen@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=784; i=sophon@radxa.com;
 h=from:subject:message-id; bh=GfZ9ThSJlXXAPwzoawCMY4yQkaEgOSqhZJjp0z0lNag=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNlSZ3epsVzY8Knvnsbd+2/uNR9dObewqOCd9KPGaaZvc
 zd9OHp6XUcpC4MYF4OsmCKLQjzDXPbK3GtPxUr1YOawMoEMYeDiFICL1DP8sz/+yCL9uPnpibxH
 Xe97CR95kBxfHhiyb8thgbaJx22PeDP8dwx9vm6VB8esADPNpxcjJ1YfPW776vB56wen16lw1mk
 7sAAA
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: NMGzQWUSIfvTpuMr4+rg+0PnIpUnJiwMoO4uXbOKBW27cFNrUvH2EwOd
	3r7OzouPVGQbn4IG5skVrcNytgPSYo65fY+otQpi5Klh8nHzXegStURPSa4NSiTfO8SsLFj
	ksL9ZFpCe7S1h2c8q1YtTzu1s/AV+IKxikfkf84GWxY42coUCGMx5+6zOgLCHv1CC/69u85
	45zUNG9Tc4LiFrGhVuw4B6y7CB76TZv08+Zdr8rgIvqsmB5Kunlw0XOSNTZ9qKfU4wkeEFn
	xeGJj3qdLYEehWm+cMOzlSP5bd3cuezBEWxUqWTLar/EI32mygKzwecetb0uvuh1l0VxQz+
	77CxgyEl2u2Wks+9QBkEAyUnIRvITmUYrChsxd6Q1f3TAWaY5Jc0BltA1bdwi3moc4oTCKv
	OK8G7FeJ6DGbgXhovVFX2snBMSKRGCYCANpTfcDkEjSnk1plO1Pxtm8atIeYY1yAcqXnLe2
	Tmf0lMG7M7Xaf0YgzNaiSJiuyc4Chirh9KK0IW5vrFWB+67GL/ybmV4kCVg65IalAg4f/Ti
	7HHRZ7gZgecwM26YBGbAqycdQoBOcmBg3F5OuvK4f6g3emKBtpLEKsvSyx0nl807w8e2TA6
	uuxoSVtgZNAyP/TIU2j7Zx7gHCk7UOYXJhbZ0Gd6PvJyDIMkrCq/8e3MyKc6TraKH2frIFM
	EcHpBw1SKj52qqFQyX2WdzdgkU92QrE9+WhNdVfREI03xMydc5CgCh+o2/IoZDSrxI8+NLc
	Eg596kwifEdeuru5uRYbiHTJoaZo6rFNgeUP64NTljeTyRdT4smVg8EdPsKi671tMIRF0hm
	gr6CFEbNPpLQPMc62IWWOCjf/h34YcXMf8ABqAR3OmIxyC7D9FOuBqBWa7hEsL9SAcHS3t4
	dXDSc8TxcASEoY5rc0E+hm2HQhIu3m372a/0tSPjipn4d7pnjj07u7M2pqEn080gSnDfULZ
	DewrdYtP86LGEnUb5dIGkzw8wBvDCQHhM4VzWCHA6tIw+77WRguuf92gZzTqRIwyApLkJqp
	ALdXe6Pt0nsqWN+Qhvx3zUYGaQi5jd2MjpuxywqlmCZkxlE85NgXt2ktSE9/VeC5hfRXUSg
	w==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-RECHKSPAM: 0

From: Stephen Chen <stephen@radxa.com>

Mark the secondary USB controller (usb_2) as a wakeup source so that it
can be used to wake the system from suspend.

Signed-off-by: Stephen Chen <stephen@radxa.com>
Signed-off-by: Xilin Wu <sophon@radxa.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 5ebaf63312f5..42f28a8c9089 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -4450,6 +4450,7 @@ usb_2: usb@8c00000 {
 			maximum-speed = "high-speed";
 			usb-role-switch;
 			dma-coherent;
+			wakeup-source;
 
 			port {
 				usb2_role_switch: endpoint {

-- 
2.56.1

