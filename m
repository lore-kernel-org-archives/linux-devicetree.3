Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999547;
	b=pkLxDI/U6AoUkuvk2kI3eeEc+9nPlQE4YRz6rrY7+Eemejz6GRHV2Y0MAZX2TUjkXUBU
	 0Hz1spi2PQxjUmv4iNB8Ql81jc+Y/dcfBxzJrbpQKBRWYxhsjGa3XzcMOdYnRJIzkDg+R
	 Iat7fUAyu/5NGmJ9nL7g9LjlxOweXjkunXBL1YtuZr8N/wPEtqAsIqc0HiMN96NgtwRyS
	 OamSLa85D5F/+W/wAPCCvsFuEV5U5zft3eVZgh5CTwMW0LLsZeoTvpDAlTj6Ah70XGJWr
	 am8kBet4dOGwaYxRAnuFKUIay4EZ+ye2kCuFAumv7GjEsOTUNG7mkQ61btZqjqjucjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999547;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HPxeH6PjhZ7PyA3Y3nh36Fz406+Kmu73bAzpUp9DNeI=;
	b=XqboKsSArZdAJn4kU1vKTqUsG7g4hsQP15Hhz8QHYXQgJMLey7cW/lsDHR0bkPgk7k4Y
	 mWDHrnasmNM+N0MDl9m7CBoBF3muERIELUMr+BSm1Kd8wGc12p/pVTzRCmh4rL4iHTMGn
	 IX8d5tBLL+WbEDTJQDNkrdZvf3CDw30F13loGEJEYL78kIyD9bF4h2GH6+QnhHTJvUaEp
	 zAm3tnoGANMaPO8eyiKGaSmHMZKpPBqP5p3j3KXdz9Bt6X5qrE3l7aFSZ9fQArkBJe6bM
	 jQekQwLhZ0zJFbpVdgoxfMI6fJ2ZnXhNOEVf35CMZE98N6RsdyG7PesOHGFKysEyVWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C+qqTotx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PlMzhfue;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D4B606A327
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:32:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8D4B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C+qqTotx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PlMzhfue
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p88R130782
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:32:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=HPxeH6PjhZ7PyA3Y3nh36F
	z406+Kmu73bAzpUp9DNeI=; b=C+qqTotxUEUZAjFLrjC8kb5toCrPUkEFvKAHJl
	87VUbFqIt1k5ztqyV6PaWDIDOv++6RFiwHxicWKyiJ2z42Yuwlrc5Kzw3hhPYcs8
	eKkvwknDj3WyBEAyvYfLvCtNXhZUQ8TaRpHfK7OeeVHYjfsftVprQA7mDMAbZFWf
	Ge9Xf2ObAeZpqkWmBmX2TnLtuAneLGKcN6BNShosWHaFExEncQ+KApCFon/8wbw0
	15vqc3YsLeyil6RQILXyOLHBRw7OnCBbADegFyF0jfCijfLVBF/syvKlPMZNLON/
	2KjmY4vhv3MA0OSueHttekt7YodgNHKT5uN23lRWTbYFjAGg==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8hn1w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:32:26 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f0185f6df8so816899e0c.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:32:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796999545; x=1797604345; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HPxeH6PjhZ7PyA3Y3nh36Fz406+Kmu73bAzpUp9DNeI=;
        b=PlMzhfue/PGNpmH2uidRgIxJAGDxVIX2GU6YBVF7XXVg1ECGW2SzKDhJGBs8Ll7hbG
         C3CRvQXZPAnYGsrDQXVRpyz8tU8ogRvVN+D65H4h+fPhoVQif/extWwLqtSxWEW6S/qc
         jM5qA2nycaO+Inss3hVjxNf5lIve5yLiiQVvEFc+1A92E31XRh8oXmRLKBj/S8PGV7KQ
         JJWr/SAaDdihwySCvqmrkSqXYaK/UZ5T8qFTKOVqQ+8u4R/0u3OAYPFdxw19k+Z1rzAM
         iBKqnRuRlAijAC0D5ne2Mys912r2hbXh0+NDmwu1/cGbMQG8KZ3WAP233Iei8ncwkSvm
         /tJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999545; x=1797604345;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=HPxeH6PjhZ7PyA3Y3nh36Fz406+Kmu73bAzpUp9DNeI=;
        b=cKYFmKDLztu7TeyfwUYIZI5Xg5/gD4pOrKmjPT8qOmkq/4mwJvvkuzsp9gmcJ/esiK
         T21bAnu/hPvsYvwB7lHiSw6agfm9VJwDdsMXAD+N0NpM9vsWRkF2eoTBeLNmDwDnLdRf
         SFaZzT8XdlaU2Gu48bCqSRWmGdksDsmqptP0+l0cvKs40RvGTbPXRI0LHwG2r4EOjjI5
         njRVNwZ7y7q/OiCimDli1v0+5CNPdZ9MI575PFbe0u3VncJNCOAU+TqMLLblodyIWrGW
         vdeLrqtXPhES2IIXOHaAZJ0vxH0/Hyy2D2VuzQZPCa9NN2vB9fXPOE8VcFGYCcQivLqU
         tedw==
X-Forwarded-Encrypted: i=1; AL+hErFlYz2exhE1vu+cS5zl5NQb9ksu4eZ/5zbGa1mldAIIw1NlhJYYwkrL8ycvf6bJKE89fHe8c0imt/IY@vger.kernel.org
X-Gm-Message-State: AB4q+uG8y9cXEoHNWiT9Nuluw31q1lZbO/ncG7EEf/gunJJbGSnOzpq2
	bt6mc6fSp+ngXcL9V+rkpHUw2bTKwLS6WO8pO3EE26FV7jp2YVx/IrD1SbbtCBhqfw8CWwaSDTE
	fYKGfaf73HpuKHYEaQ2VkIfgfVodtwVyx0XLlU4M4arKfptm3cDho/j+lXi+dPSB9kA6skeWI
X-Gm-Gg: AZFdTZdhbx3Kx28Sa5RRVbzLhscka6xYmbRw2tHgeWMOu4Tbp2fORoM457vYJMuMLD4
	icY8jd7EtDRf5q4DJDmV9xJQLNXQ614/nNLJXx5IRqcURpRYVU+a/f9FegTPPWJ8ot8nzmMG/WM
	DCuSza+IQe10sNx3UjGSq/iD3/zVNRom4R6Dp3FlibXEBWHyNlVmv9J+T8CHjBIMnhstcDDvYW5
	zb4qCbZknHtO5T3oFsD2o3pUkC2FioSvFWnO4R8V6UaVa/+VnKkSSddrx/Bo6DulNy5UHVHqA7o
	WoG3rh9W5fgqlmrPAlCs5oj0cLvfLOTFatOwJ6Vlwz7e+z4KXB0jWEPHyoz58SPgzFtNrAJm1yW
	pbpQbQlHsvLbNEIeG8pHgUZH5NWalnaprpNjHUiop7tX8B3LvUjoTuM+QHwoHwYYd3oFpFCgt0k
	VvWpoFS4Igcuun
X-Received: by 2002:a05:6122:328a:b0:5f0:38eb:6557 with SMTP id 71dfb90a1353d-5f06764cc98mr2630411e0c.22.1796999545161;
        Fri, 11 Dec 2026 06:32:25 -0800 (PST)
X-Received: by 2002:a05:6122:328a:b0:5f0:38eb:6557 with SMTP id 71dfb90a1353d-5f06764cc98mr2630381e0c.22.1796999544738;
        Fri, 11 Dec 2026 06:32:24 -0800 (PST)
Received: from brgl-qcom.local ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b336bsm6021252f8f.13.2026.12.11.06.32.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:32:23 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:32:22 +0100
Subject: [PATCH] dt-bindings: dma: qcom,gpi: document the GPI DMA on Seca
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
Message-Id: <20261211-seca-gpi-dma-v1-1-6c5c5bdb48eb@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAHUJHGsC/x3MQQqAIBBA0avIrBtoJCK6SrQwHW0WmShEIN49a
 fkW/1conIULrKpC5keK3LGDBgX2NDEwiusGPeqZNBEWtgZDEnSXwcVNlsge2jNDT1JmL++/2/b
 WPvi4zdpeAAAA
X-Change-ID: 20261211-seca-gpi-dma-8d4c11cb2fee
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1059;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=wdsfyU+XeT8YqPCg4Xy/twlSta9DePGnxfTcKVnZpAo=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrHAl3eEJ9vnKrIdhWBk5kjXPjua5ntukCdzlIP
 x5hXvSrPXeJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxwJdwAKCRAFnS7L/zaE
 w1RPEACMi2TyuT0bEB2N7qmVrRxaN2R+BWKeFJkhi8UpEX14tAA00feEdFt0zcNEVuVZ87Gyj8H
 R76ssJsEePvo9/QBp0Epj1UuIaNSI7O16JM4KJTAK+gmsRxXKs89PW8TwpqiBTYlqufvRn5qRjB
 Lq6iay7uanGHalof5IBXwtSmubN696ni5UO+tRF5eSxapv60UpnLUljooGiLNY7DwEcLnmN4iTQ
 RUWURLrJJ0xB+vm44Qu0qS6J/3GDlSKgSZ9cS1q6X1R2v8gEMgOPpdIKt9ZdrisIgaaFWB/EONv
 mpjUWcZG7sU3Dk7Bi90Zssi9pb7877GGK2beVEhwR4A1ZzSBNC118C8+JnQOSxLtJ9YqWzK8oBw
 9YdhHk4VNS158zx2hzNMTtXzbo2J2Mejc+QY6ZZ68ef0fFy6Ht5sqOUclOWwEygxEsCedv/jBRj
 OYxVbnjHmXPM29r38ZNI8utyzwmvs3cdCrRFIyplQ2bO1tvNUPM+ihYGkcIkRfOd+U9HDKIltF8
 jb7caHgXdBNY6ngx5SipRtEax9jFY+et1Ol2baDFicTaM1arYlwNgMUDgnOF+va2wxNzdOarEt7
 glU8ryWZqQKR5SNbCv0gMOE+funUg9NNgTCQ+xVahFWuzdiSpgrXiKnldgc1sQeQTrx4ndrnRKB
 HCwSAgmhlDyY/7g==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfX4Hx/Cw9b+Rxx
 H8encHB5Uq30w4fUXJ05Lp05GBuF/oIoi7b9QAAS2I069Nl2N7Om/ETmy3FhqqTOZ/+lJTVdI3k
 l78FUcKB2q+diNZD63kFCcSahvGXb2P/nbhIOKAQpPlL7iQQ/Exvc7NnsjvgkjgrWT6QGp94MOo
 IaEG53fnDgaZZOUA6/ITJdD28NDS3eAgUsABuNtVgcoVF0/6ZBaQrJmCJp3BUtIAld0v2G3yPZF
 B+au3SixX8Emkx5D2tZx4PUARtax3Yx04I8fwSqTiNgs2iZeP2sLFDoCtpzNgDCveId8awsTsvY
 diEDPrzSPTnngL1QlmMF3QLX9q5+UQYsf41uHs6hXm7j/VHO22Y4fuEyL1Y3CEXBkqAmrxTn6H1
 dPORpcJkryuFst0JaEiGPO6YPH6AfbrgCMZLOJdzLcNQkqRvtHPGu3/QkT6GD9agJaaSX1lySxl
 wstLrUyOoI5WxZ0HnIg==
X-Proofpoint-ORIG-GUID: VER5N2sfAlnl3icETtcAjgHfi0VNm7XU
X-Proofpoint-GUID: VER5N2sfAlnl3icETtcAjgHfi0VNm7XU
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c097a cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=d2zsD2dxBEWYF_Dv-GwA:9 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfX9Ab0B4EzPZcK
 PAW346BGERlczaA5ZPGQ2LEK5tGOnao09hD9X+v8F9ihr+mJSYyciG2ze26HFxnp4XIgOoRTPNo
 8/JuQnouc9KIUtG9Q4E2il21wB9VL+4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110057

Document the GPI DMA engine on the Qualcomm Seca platform.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/dma/qcom,gpi.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/dma/qcom,gpi.yaml b/Documentation/devicetree/bindings/dma/qcom,gpi.yaml
index dc7bdf7c42017538e9ad0bfca224903b53025380..271e4399a7f3ff69a464e5b0a226aca60f239810 100644
--- a/Documentation/devicetree/bindings/dma/qcom,gpi.yaml
+++ b/Documentation/devicetree/bindings/dma/qcom,gpi.yaml
@@ -39,6 +39,7 @@ properties:
               - qcom,sc7280-gpi-dma
               - qcom,sc8280xp-gpi-dma
               - qcom,sdx75-gpi-dma
+              - qcom,seca-gpi-dma
               - qcom,shikra-gpi-dma
               - qcom,sm6115-gpi-dma
               - qcom,sm6375-gpi-dma

---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261211-seca-gpi-dma-8d4c11cb2fee

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

