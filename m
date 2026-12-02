Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205611;
	b=FuhwNuu7pPPFbrpsT5LMKZWmmmAfnZTp9kn0ZMOdNrj3sN9IHpE8M1zSxPRujgZZYPPc
	 16msoqESywjgjCd416LgWA+3RFXhiyTY7iopEuM+FgPN3ktzEC13moj3wF7IDCa2/Jhvc
	 MJZru+IekndVWPvX0B+v+UenGfEDyR7cQBRG/8bGfrgtUd4YsP+C+Ta5lRQYu2He8EQuA
	 goSNXTauSnNKggUxwPG+CsxoZoFXr+UwfSrshjFWtTixW+nFWsimGZ+Wfv84iFLRuw1/h
	 k2n+XlNQoI8cAUT27RCetp+kYcpfHvK6c7y2Y6Vk++2ZglDVi8yU0i3GeZ5nLCMA3uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205611;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kLsJkTQKs6WjpEV2Loo8YxyRNoAILI/60o07uVeHZ28=;
	b=fB7iM7Q3ahkiPDFkYqNu2jURpsXvIp6WjzQD/9jGwNYcDFitXuroZdO8CiZlTRHwwb1G
	 +0EPbIycJ2Eb7qhd5R9TnajT9e1kJzzTyqUY3JHIG3ZLIU7M8lYenmc2XhPzjLNp9ALuX
	 b1F3M1/dvT3qBt8hfhdooYB6qlGlOLY28VIvEk+heUZhOrCHOQnYni7EpDZW9EXcZMjsF
	 shB+0K809R2E+XFdaaIbWsTq0icN5tUmRkgiL+CqOkHMl0K6IDp0W9Tn3EQblSXfU+coV
	 BegyhQcM7txYgJqTI2aZSLUWWh3gqcqJLIy2FzoTkvDfro1hyv2AXWz6H1Zg5AKzblw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i5BQUtC3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MtzcTMNN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2BDD606A32D
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2BDD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i5BQUtC3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MtzcTMNN
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p3bW854732
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 10:00:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kLsJkTQKs6WjpEV2Loo8YxyRNoAILI/60o07uVeHZ28=; b=i5BQUtC3bqlHPcMR
	nj9HwO1Y55AyXhZcotXdAgGDwyOpYkvkSksxZIn/eS0M+cXQE+k74n3iq0feAiOM
	hFa50VVBh4LQPzetqzLi2KVVvxk5ZR7bRdsxGpMSlEGVQMjXej1UnQsqtTnsMTEq
	odYHY6T/AvvOtSgR23NfclwufIzGrbaAmI2vSGr5CbxcnoHixQC/s8xPSgaRcF3S
	NyiyPG/Ke6HS+zgVm2ydmwdwJQISSsXL1XUzDL4VNt5wnpbfFYzAXhZ7gy5Og+uh
	RoxMztT/LkJYU0fiRV5l5RHGzq6W69oGBDqgkFF46VJGLYlLexYpxC7AMQ74tPHt
	+b7Uvg==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4kyb1qr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 10:00:10 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-920f97bcad4so44905556d6.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:00:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205609; x=1796810409; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kLsJkTQKs6WjpEV2Loo8YxyRNoAILI/60o07uVeHZ28=;
        b=MtzcTMNNrTgvZcAQ73rG4C331CGKKJ6Vic+gDAoGPY+d+HCZw9Az3bHGAfgoBWqOF0
         05q/Toz0YIlCgc6EYuca7ff9/WUh/f9mGI9lUfuZfWPc++wkAIufuXNmMcXEhe6C8JvN
         hyLdJFUf4aWLLSAV2rdcT9/eZbhRUuPEPC7IiK4X8YDeDWGZluhXahhtD4n+2aeULpll
         DIceEvm2vyEXCye9e7RbILG9xh5u///S+ky2f5vUwd9lhin8w0mvBH2LNEOGN+DqGpjG
         mHxX9JLqWVvrai29LCVlvetLVHntwvHF/J9A/eAK1YRkfPmfyno6kNtyZgexlFTnUI8Z
         1njQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205609; x=1796810409;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kLsJkTQKs6WjpEV2Loo8YxyRNoAILI/60o07uVeHZ28=;
        b=GjXGyQJySj2sg+5+8hKL0tUAVCvu6UAwfVyvp82W76iV/wRKAWp76lWuSOMiX7NMpm
         YiNr4ZpCY07nkcSXJYyUA+UW6fgW4IYhJ5QAGSh712h7Fi9/9efo7xLCoeI6uaKmtwMm
         3uAsPrj6zHhXlJ4PHk/hzWRw5k0e6fgx1uvwwRICC7gd+++gh+QQkjBkoeU9i+FaXO8d
         uFp6mN7m7y7iAMt52xPhqtDd4LPIfv5x8Ss87MQqg5QpCd/0mc7pL4VS87hAraB30zcp
         OnnAkZpS7UrAYMhexD3q4ehk8eHKn73uh58uXIDBf+jmBAewp5gS6fYJUsMYS9CW8enk
         CQHQ==
X-Forwarded-Encrypted: i=1; AL+hErEhBQF7gEMzj0hHhkTi34G9iaOzYzaVtWEM/WRVmHQqmUNpaab5Hb/ub6WqTWpbBCdhx06z+MoFk9Bp@vger.kernel.org
X-Gm-Message-State: APuU4Z8hOJdhVsMuA1lXPkXMMPo82lCEls4Cmk6s6+J6JD15oc33VZgD
	OsB/qDlvsIoZcPWO0lauRPDFiEviCQMGmlXCueh+Vx1GAouWxixe1G6Xrljt1jArqiKLRdkg+sw
	GaPx94/jP77LsWiikQPQRNs/E+phPY9JLoUqfiCIhmp6JM+RTq3cvqTnbTTz4Tnvj
X-Gm-Gg: AZFdTZcvdVzRIiEEUqZDfOVEH3itLga1GH6aG8R578XZ2QmyjV8p7ucM9AYIRT9b1xo
	kPyq2eyY2vD/LaIPHafhZx/o6fgQX4dKNt3hyVa5EiLFvZLL0cDs79zdfmEK3PVtZSINtDd9TIf
	eJwmoz7bxsxQS5mg11n2kwgvYhxgoonexRZZzOuvI2tDFeZPXFpfPbEfkELVTkLSNJFlKabWWyr
	RJjel7rQ5lrheqktseFibi1MZrfEo1O81Ig7iR1mAY3CWAy/44xv+KPZvD4hWGfZjvdRDpXU8zt
	4TbYg6zmwmR6kHbZlvEFb09fmXWRSit4iMCC3W4UyB49w06et4DUOwZ+x2P9I6UPJ0VoUxphcQn
	wLCsLgD0xRoM772sHrh8Ufsyy4Et94kMO37zAvu/uklEQkqW7xIhcl7rtft9bZkZSTiDaSIa3yE
	fOuSD+R0eR5z4rwtQs0KXAOFgzPI23oJQumKMS/N4K9Q==
X-Received: by 2002:ad4:5767:0:b0:921:230a:b0cc with SMTP id 6a1803df08f44-92134b73f8emr724558996d6.44.1796205608665;
        Wed, 02 Dec 2026 02:00:08 -0800 (PST)
X-Received: by 2002:ad4:5767:0:b0:921:230a:b0cc with SMTP id 6a1803df08f44-92134b73f8emr724558036d6.44.1796205608090;
        Wed, 02 Dec 2026 02:00:08 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.00.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:07 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:33 +0800
Subject: [PATCH v8 01/23] dt-bindings: phy: qcom,x1e80100-csi2-phy: Add
 SM8750 CSI2 PHY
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-1-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=1148;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=UtqWZfvD4Lv17tWYfe1DiiYXNAEKktUYhuyrhZqO0Xc=;
 b=YHDC3i1F37vNk12xu8UatDGhOuxECl5VVoHEZGWTtF5AIDwPhvigb8g9mU79ZxGKSVUl57fJG
 Semfbbv1YDyA33Bze4h5FxlRQDpCNBjcVmL2ZzoPB4jvbVC/w/DWDTh
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0fec2a cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=oK1T7mypn_F_1zYgOEoA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX3GGYgSi6BgEs
 yS+hHkkcdtb+YPdDkG8skUnihJg+ZCe2OS2EfAzjWncMvOqEZQeHRGzVVE5h+Kxf2Z2cBPhXdIC
 83q6kRzY/AIOU+vH1RlD9Phvv2xWcFA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXxGnHgzX4VhG9
 v3W/sDy27ra03dWBFnqR0fdssY5NLHuVeIwpv9mhEIF+aPfdoQGuZUEpgkBR8yWaxcA/i9Sj0j/
 YCTLYTZCc66CptSNW2+EWOtds7QC2yuGGXQ9c0sertRJJs/kIuVQGBkGzZx3gk51IERE91iwOXy
 yFKhcH4rmkrNstGM+R9RdIyF302aWwivKvyX70FJtdR91v7Izb5HsMQT5wnoznicWwax4F4JT3E
 GrMuMDZp3i1Peaxj8FZzG/2IAEWvROpaS3LpRAf+K6XbEy8aPbO5tyB3rEyV7d4AyRSzeowRENQ
 Bd1hnIGO/hHnm4xu+OytU5paA5tuHaWkDlosLaRNb2IV1E21YEmH8I0V7cfHvrwylQ6qjzjEp5r
 B7KfFXmJV8+TixFP/eubthI9wyCCMGQRf/LciMBnxBV8HiwrTuQrvcRr8rawLACEPHjWPdsSnVi
 s/5KfUZqW9nQ19U+kIw==
X-Proofpoint-ORIG-GUID: PWf9v9e6zVB-KV87DbkHJy8psUj9wKFF
X-Proofpoint-GUID: PWf9v9e6zVB-KV87DbkHJy8psUj9wKFF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

SM8750 integrates the same CSI2 PHY IP as Kaanapali. Add
qcom,sm8750-csi2-phy falling back to qcom,kaanapali-csi2-phy.

Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Co-developed-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
index 0dc8b7859447f378282732813aa6886bdb1ea4b5..d410b8fb9a13ca26ddb99ffd22ffe08e0288140b 100644
--- a/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
@@ -20,6 +20,10 @@ properties:
       - enum:
           - qcom,kaanapali-csi2-phy
           - qcom,x1e80100-csi2-phy
+      - items:
+          - enum:
+              - qcom,sm8750-csi2-phy
+          - const: qcom,kaanapali-csi2-phy
       - items:
           - enum:
               - qcom,glymur-csi2-phy

-- 
2.34.1

