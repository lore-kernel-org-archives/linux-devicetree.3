Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798699510;
	b=IVadkR3v5/fEjoWTFW3v4qvZ1n243/Gr2rsI6OlC4LTUZwphqTqRYO6WDNzHuJWORaI2
	 c8xwKs1K+dzIJk4R2+nQNFLOH21jeuRWTcCpv1/aSavLDi6CZbTDX65fQOiTmcFzji2No
	 QR+xKhjYQehM9uEvhZrHXIFDKX5o3UDksl8uv/OdpBA8nPurjOcE5kjSE0Oas4RrPTXuN
	 T1ixgynC/YnBxRhYbKkKRSvXPgUhRJsGCFbzaH/YPUOr9WvkIBp4i8onyNuu3YqVfLh6/
	 +iVlvoBe+jFculFu4s6e/5KMbsI5SXNujzZZYS1dl6SNrTifyI4FpVi/uPPWOxakUjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699510;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=I2crSVfpJCXgeGXU+wWGCUu9SIAupZx3go4w8KxQHXw=;
	b=xxZw6GNRwEDma7OYZGBklAk9qZKqsnH43ei8rGi8eCsQzXGOkZLouxVf2EymG0wdwLBs
	 40hA4QXCJuUP8eREiIzdBek7HMTW069jc0tWmpLm8BQiCFp1411CZ3DfOyGQ6pWhiuDUa
	 RID29CLaMEkc2EA+bLA3xspRPYVwjck1tcGvfyR1eZPka6g2mRSGTrkan4pQKDjIcOo8a
	 +RR38p3a+1DypG7hkioo93jeYvm7yClJ6EF85eDpTmQzOurrk3Kh2XrFk1/U2RkLs7MbZ
	 vU7A1YGhs73lxiAm10Qd4qMn8kX6I3F0u9fQNoHopCaMn27CKEQivp68fDGukMcol3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.254.200.128
Received: from smtpbgsg2.qq.com (smtpbgsg2.qq.com [54.254.200.128])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2C07606A686
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 06:45:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2C07606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip4t1798699499ta5b6aa4b
X-QQ-Originating-IP: QPcoFTb+LKlJYOcKcygSRLz0XY1xienz8WU3uzhxhfI=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 31 Dec 2026 14:44:56 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 13786721105705643570
EX-QQ-RecipientCnt: 25
From: Xilin Wu <sophon@radxa.com>
Date: Thu, 31 Dec 2026 14:44:30 +0800
Subject: [PATCH v2 1/5] dt-bindings: arm: qcom: add Radxa DragonStation 6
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
Message-Id: <20261231-b4-ps786-dts-v2-1-c78590cc480e@radxa.com>
References: <20261231-b4-ps786-dts-v2-0-c78590cc480e@radxa.com>
In-Reply-To: <20261231-b4-ps786-dts-v2-0-c78590cc480e@radxa.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=880; i=sophon@radxa.com;
 h=from:subject:message-id; bh=yDNnWEtzrheRQMXLuDGZTSCKfCjQVi6d01iZ0iRXg6g=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNmmPx/33J/v9WhqtYu557rtutnfDz5Ikmxrd6iae3n5X
 BGmiVasHaUsDGJcDLJiiiwK8Qxz2Stzrz0VK9WDmcPKBDKEgYtTACaSv4mRYY/c8eQdNkb7OnZZ
 Me/counq87bgl3VE9eNC35nzdrw/6MzIsE356MeTD/eu2zyjg+HcXb49zgW7/FinMQTu3JC9yG/
 rTW4A
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: MxdW4jxL6NvX8/DNmaGfFFbWjjcIEKFL95k+f5VeTIY+J0HIv7wroctb
	WFqBYtXtgPVclHqc33D0p6hkJ9ujyqlTmYyix7g4ja5M70FkoaQ9CqJ7/15/c0wEE9Y16t8
	uU46xiP4BjDj575PjweYBUfUhWW+NjUg6D9bPf0c24yLQCNZF8viaG7XbDTLz++J/P4j1Lk
	YEMlVcBOn5JHdv2prH3H5e28Pkkn6cI2GY+Ck6WF8Rzb2CsDjJg4ldVDtEUhvaMAKWgru8x
	PaeUluEcw+hVS0phcVRzYkBi5P5c5Wwq0qYMYKJkaSxRAOBVLJklz2iXs9f2EOq+U0HO01P
	ogOpWiy1dINjhhHgMSJsj2sQtkrGVJO14YrjQ4EhNgsIS3698hanQFtZmmkRmIVrszJ8wmU
	nIQIQLEvSbbllSAg6xraFcRbvqbWRydqrl2wWeurd9JfOKl8GmxDUVY5IPk6ihHF0NtpU/I
	0KHn7ke4nZiDZN94zG2+4KgigggwCy8JX186SrgQmBwWS7PJsC1tiMD2R/RKd74CNt+5kYi
	8Sy4s4Okt1AeXRotRBoxyj3wZkG0iqNbTLCC4+Z6m9wZPfrJDOOG02yV+hzaApEfPAfoKyR
	gQR/IF4i0mshXzwdbAwyBgkdpac6O+hFbDOkTYDFmW7XAPWQZhKeT9DhHMiYQk2348At+zM
	gepz0bfTiSdWs6I1hy6FOQ87TMn/fcxNfFbiE1gNYmNmBW/SdpjjBKb5DnWM51IV5iTk6Ma
	oULJuTQGOewF7PJNP1yJPbm49HPPRmSRF3Y8mbExUIpJmfGwaHopte6n4q3E3eoXzwD5N4+
	OwsF/wJ3sEE704s2atRN6IHaB6htKPTjEGWRn+M/ascs/j/TfDB3IpLvfmojkaFZjJ81zEJ
	kB7sxQhsMD6T6IS+WZEgZ55t8x2NuNBVa54xxLZw+gdBkU2r2z2jFED9vW8TBnWaHrbM82a
	wdNgEHIxWePn8KO5FNjLdl/0KAZ0Ti7c69zln8z3qyTQ0FbkpXnpC1/8MpYziGrnkYAfMaf
	T77YuN5js51xLymlhU
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-RECHKSPAM: 0

DragonStation 6 combines the rCore-Q8280 system-on-module with a carrier.
Add the board and module compatibles for this SC8280XP system.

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

