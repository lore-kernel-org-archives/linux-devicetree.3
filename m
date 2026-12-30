Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.207.22.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626210;
	b=3TuxiGVOiL6/tqAiQ0kcfzvn2eXOHsvss8rakiYv6/pdPqGBDOVhGvFgJG/MpjBjhQkO
	 E1KTpffDVjfLxNAIhm25Y2p/ss9aQT49BMD5+MkNJgROh2yRe5U2s82X9qVt0duyj1/xa
	 LK2rk1AniCgTjoF69Rh5KTLJNvOhl1GFlFYcgIwZuQNzdB1IbI+u92EWLb69sep9YPNS/
	 M8edFxHgQihfVzBuB9ARRKsu4i2CbBSRvLz4F4o6+7aghIbCMa4t+7agq8duMlCCEQVeR
	 CE3X58od5tNm9Kt+TxdWO2Eju8PWP4GgKQDcMpz5yTpoOZJ1Cyusr0G2S5M+IruvuWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626210;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=KjFte1nMCz1qdkHlDv9FsVq4DYiD6ItL40+hx9VZqsI=;
	b=i5XtEkWmSUKpaTYNNk8cnzhZo7wrdsNtooTQsZdfCFe2wvwrGHL+yGUQ418GC+msqV/2
	 L98f6Gc8Lhh4/XN/8Txx0PPqCZ4mcZfaJiD/vWbWeyrtHUuMJbg6xNx0B261IDQaY1aMo
	 TBuXuaCFHQrfXOUNw15cFYMcQEjJb3fBQiFe9emrSajVYXeYO+ePhkQ7IO+FOOk+fmVT/
	 Sm0qROLYSMpUs6ltUCK4t8ASdRQaoQkUUc4FGBaosoCy4mddAgeMfxh3utkHTkkKn9mGm
	 kgSJU/bhqrqyC36P1t/H+Kd6X0vplMA0jFfNmrb1LZ1zkYdzYe+vULZoCBI+udmXcAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.207.22.56
Received: from smtpbgbr2.qq.com (smtpbgbr2.qq.com [54.207.22.56])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B95F606A335
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 10:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B95F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip3t1798626190td7c8c293
X-QQ-Originating-IP: SXHniuG5M39HMLWF9xiHZ0OXRPI8FY5OOmDzt8YwkC8=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 30 Dec 2026 18:23:07 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 303016137356488464
EX-QQ-RecipientCnt: 25
From: Xilin Wu <sophon@radxa.com>
Date: Wed, 30 Dec 2026 18:22:54 +0800
Subject: [PATCH 1/5] dt-bindings: arm: qcom: add Radxa DragonStation 6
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
Message-Id: <20261230-b4-ps786-dts-v1-1-75d7b44a4204@radxa.com>
References: <20261230-b4-ps786-dts-v1-0-75d7b44a4204@radxa.com>
In-Reply-To: <20261230-b4-ps786-dts-v1-0-75d7b44a4204@radxa.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Songjun Li <lisongjun@radxa.com>, Stephen Chen <stephen@radxa.com>, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=888; i=sophon@radxa.com;
 h=from:subject:message-id; bh=3v1EPBnAwgiAUcaAn/zGnAW3amfGxp7MhMEyWYeqfTk=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNkmt9sVG3L/hr1erzn/lZnDFvmDl5vncTW+eOlw6bbtr
 75TUV0HO0pZGMS4GGTFFFkU4hnmslfmXnsqVqoHM4eVCWQIAxenAEyEwYfhf0iJyEvJU2W6yUL/
 a0QOqr4ryF56tluuV5DjVHuhh5fiPUaGMw2/X0VdendF9KbAAZbtewyeNN1j3h3RVcv8Rzzourk
 bCwA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: M/XbA9SOeszP7k+NKwwM15agXpolzVA0VAVutapHyOdVLvzYz2IGj2JJ
	kJ6lt31f0nN8dJDBh+tzZXsD5uCtYY+sjIWcv4wsEt3efqeJnR2RbppGXuxdpsN1x3OaP8f
	DlUW9KbQ3l7iprUnn5ql1do2vFmSGjjtoj1vUlmMtsCEgX3oOJD5FqeA4sy6YNXeR1FUjpg
	C8hKeMxSrgK/zUWeDDNPyEo5XQFukDtg6o8iHTRIAgI6lz2x+VUwLUA1AN5zapZDuAaeKwd
	IYe/2BNrE6Ayaxpz/6c+UhNqGzh/NA5wAZRJgHehBPX288JT6Js7BhkwR+8Y1guqFHkjNRD
	eCbGKibkRUjSdUiPQYr6PmjbpTtgop1hoEZ5VaFXwGNiaX2PzvXwINGnHAut9Epp2UDl4Ii
	+KqnHzuR0H/EjE3MtnqgK3lcTAJD6NrGKTcSZCUWGjaHpxT5fwh5xc535j1VI5TTIu9ftRO
	j8jkiSCKnkSGAZHPrEqZlxI/igPyHOogA6Hj3MMqbN3isUrPSRsyZgkKi5S8fLw5ac+Ggk4
	tIYn/F9GIOef3D9rcpbFILpLk+ISOSy6BIbtQvdHwbYq3xqDiRPRq+KiCwalMIIXfTygAGP
	6aMUzwQeAlKKokh3inGEfLjHyIDbsLuPGLR6BwT3MWiPd4io+cGoX09ilJwsknaBKIi2iMl
	ZVOUKJEEpzMIPbmz7Nsvnv+vUW9VjR4I17SLAbQDg2deUE+/9ZDcFeublWD1N5lwEwLSFCr
	yTiNf4YilWh3k4mPaE7Nmvl05bmXEwqE/lStdsGiHF845FoNvD6+t3eu2sKlDjLRDzv3loV
	/N06hGNWitJEuPvAd1USl92v1zQMWKV9qtVnUaS14QWgAXB20YLtz4uW9s6TnRk0+Bo9XDG
	Dnis5WP64bqE+N5wo3OkXSOBngQ5gUbl/MZ61bLSxfRuq7xtTFNHRRUZaWziu7YjuJDlGtX
	knFGHuBBJTA+B7mNx5Gd/f0j7gRAL1S7SK9JQg3e8eH/CNRqYiWfeducd2VpOBcEo/GF3F6
	bZGcQSGZ/K4j6zuVwTvZYQh1U3lJf4TjneQ/bJPNIeKHgWSxoE2e8ierOlEjF/0XixxAxfF
	IfKJ0LXhCty
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-RECHKSPAM: 0

DragonStation 6 combines the rCore-Q8280 system-on-module with the RC786
carrier. Add the board and module compatibles for this SC8280XP system.

Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb000036..33a99ddb915e 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -980,6 +980,11 @@ properties:
               - qcom,sc8280xp-qrd
           - const: qcom,sc8280xp
 
+      - items:
+          - const: radxa,dragonstation-6
+          - const: radxa,rcore-q8280
+          - const: qcom,sc8280xp
+
       - items:
           - enum:
               - inforce,ifc6560

-- 
2.56.1

