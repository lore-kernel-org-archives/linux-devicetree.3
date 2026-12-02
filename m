Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205644;
	b=deAZqWgayFWxnRuOFY7NK+89Z35UUEDZw7uXX7kaxBxRlwlzPn5xYUYR2gRKo+Gkwbk8
	 AQLujGJGWc89SPwVlGavF2kYTkGqUKbB8SgJMBYfLX6dv9tt51RQ+IJsGmzTOoJdTQas7
	 A+9vl3MJ0WGw6tg2ypwEZbFbWtxVdPVIo8Cd8aDwlRTPccIlpZMyA8J0IP5AA6CqiVaAY
	 s9e4uDRIuGPWDoqQb8bWoNPT23keR9GidQD54rVQ3IFX1boFRAFcrn/wbFC8ae5JEDnt2
	 y4hrPi1Ix4AOAOeonZ6iE55ydWEhosxaMLCGSuNzQ/zge7jMj8UvY/PI5YVqOzBvRXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205644;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aMNNOj7vYNNbObtqSi/FTYVc9wyuf0G5/eleJYHMYUE=;
	b=RjJu7jOP3niuVxeJRFDhmh2r+iyc3mOuVJ/e3VvXFLNcYGJ7KytpAt3JTam3UhLsFc5z
	 81hSBrZGiBuIMG1kkQIMrwrCg0RdsOqXPhBP7Hw2kvm9nN5xCrjS9fWHcE/qjzu82Bz35
	 VbsZnl5+pn44aILBCvQg+nhFQbj5+ioCo2gba5Yl+4p8sY2Adq45sH+V9MsBAZLUjK6DA
	 sRcOHLjt+QPWacq7p+06rnpe4LzqgSrjuu/iB9EQsIJDn6RUrnwGw01oNGI4bhB4Bi48a
	 lqK/43Cdm5VMTH9g6L5g04x2t6GQ0QXrCKzrJqfNZYYSOf98TkiiSCvP1rWvggCA9yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mHeHR7js;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fRTVx7Fn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E78E9606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:00:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E78E9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mHeHR7js;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fRTVx7Fn
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pJBF672454
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 10:00:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aMNNOj7vYNNbObtqSi/FTYVc9wyuf0G5/eleJYHMYUE=; b=mHeHR7js54H38UR6
	VjaraH5WOlIraeiths3MO5EgnUNyc5Pp7g7n35dwRDRBTnBbUC9Zct9u9DBMBm+h
	isi4MIWp182650kAi27ylJUQ+b9Q8lrR76dCdDOnsw6XGL9vsLN+dX3HBdlMwYLf
	GaQNl9pVnvTQmKniYw9brVOJcdeM9RP2agDb5LbTijF+x5V2bqb6DmyGav/8IOt4
	u4pUb/sIQgvpiYrM3wiAC3evoW5Sx3hlWrSSVSeK/2a2BgX5fOeqox0uHac9hTOR
	fOGgBTQ/dtZP/xPIYPkqLbEhnDbLDkQwpUWrzs2fQT2OBX0YQ800tWicvaHO+Kdp
	C8vdUw==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm2y6j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 10:00:42 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92126ecb4b8so51281356d6.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:00:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205642; x=1796810442; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aMNNOj7vYNNbObtqSi/FTYVc9wyuf0G5/eleJYHMYUE=;
        b=fRTVx7FnzXJhBiNJMQcmvKSzRCeqQCVy5cFCi5YM1O8QYdBPUNQOLudz0x4MaotG5l
         guiD8lHs6I3DWyYIhWiClvqo1ihDudipcimm49RKFMtkNTJvm4DGEsCHPjtCZlixIYGk
         4XFq72/5VQYs7cqOnO/K5TUfqsLRwzq1e/cXS9r5JctR2Xudl5yefND34E/nJf5uP8sR
         +jXl0KnUI7G0mwMHEFiVcVf3l+ukTNoi0HIr5YnLMd+TH8DfSbr8/joK0oFt2VD9FiGP
         41s9kEosvheBEH40A3/R6k5/4klIVTGLojyncPuHV2XkSgWojXp/LVTRbjbZ0dQ9tKpZ
         W2Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205642; x=1796810442;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aMNNOj7vYNNbObtqSi/FTYVc9wyuf0G5/eleJYHMYUE=;
        b=UaEEBX2m8B+wk36aJlWYLQIlmgNREsfGLMTpaDsyRfiYx2D6UlJCO5S7YiFMYk7GEv
         PxlqSAXSHPlLXexrEbrgY3gs9TthWvgVnEXBdDoS2mFZHu/lRnjhWdOEJlPE4/X1Z9fm
         R2plluPXo1oiS6XqvQ5zzA+tWBJFUmztIrVvu9lPwoTpLzG8G0NYx2fMljsw4QhNzrhP
         AGAgNmX1QcdgN0QpmX0j4zzRxmug1EyOb+RKuO9quG5WV1Kk0b7aKFTyf3S6XaWL7L6j
         NzsIR9emFkdJ7E+v80pDiFCY8v6GEuZ61unDW0dXeNoaWMVu15ov40MBt9B3JaHqQz+y
         gWLQ==
X-Forwarded-Encrypted: i=1; AL+hErGfLL9XJ3JEXCI+5oNakAsWrNVfnWwiAZJJOwy8Y7m7VZ1XN8N8w0TP8x+FPOFWdoHA0m5Fcym/ubns@vger.kernel.org
X-Gm-Message-State: APuU4Z/3eKrJ7khl/Efsy3rdPmDAQxe1I4AaaTVQTjWT5PsYSfALJ8xS
	ccxbX+ErZL9x6aMv2jtO93sRFfoLMi/ay7KQzgYqKL2UdE+/MayWq7WwjZeN1cRvJyjDMYbiiJu
	Q3R0+12aeb4vfbjxlgRWZyRZ6/9ZcydYAxKMXKBefzgR08hKkhJl7mGybFiD2Tl1/
X-Gm-Gg: AZFdTZeGERpw6P5esDpwC7212NHDAuEcbJmViuRyfdKSDBBhUxhfOrUUHMQ/rYlsGLy
	RGkGbS+uzo7e0+IuMone5MlYi0OYmmQdJTcEY2eBZEKWfRcxVh3pwPBNfyXLkrYliRjSV17670M
	/j4yEWJBRUrO+zq/br7r3H3svVP5HQnA8pRU/Hhph0H/M6Ei6TOhn2wn1HXxB/VGO0kImRbaC1P
	aq09lGCHLrOM9ifNKM74KmBwg6y+4mTxsInPFl9QDA/nImd6FNzt2FTTrRbVVlAYcpVdEdUDuE3
	fXJHnMu4sq7fIZTBvX8PPMBsLEDnsIT5CFzTnSRxs9aTbzN+Frck9nkitSOZwi/6g2ekxC1hoHI
	/5xc1/2tXv+OMYrGNdX3Mq/xslFbYaE2JIOo6YN38xf5cr/AJpm9/3vd4rXgjYwJMr8yf6W/UOU
	P2JwgS4Vi+l+d3SBLWURjRUEWHp8TzQYDctDCaamQgCw==
X-Received: by 2002:a05:6214:3189:b0:91c:6e6a:f1ad with SMTP id 6a1803df08f44-92134763915mr743186636d6.0.1796205642326;
        Wed, 02 Dec 2026 02:00:42 -0800 (PST)
X-Received: by 2002:a05:6214:3189:b0:91c:6e6a:f1ad with SMTP id 6a1803df08f44-92134763915mr743185876d6.0.1796205641814;
        Wed, 02 Dec 2026 02:00:41 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.00.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:40 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:37 +0800
Subject: [PATCH v8 05/23] dt-bindings: i2c: qcom-cci: Document Eliza
 compatible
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-5-a07210023c55@oss.qualcomm.com>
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
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=1142;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=9ZRxqhSXodt/kYFnZ7WCBluoxn8Krq0lCrdQ8xANof0=;
 b=fUSanZAYmlaQEKYhhQZpGeA3F6mnDhCXJv0IVMOiTJarZPsWPQCqhk1Mqr5CLAtEFs1TxCnm6
 prKWm/lKNZMCd+xf8n2zzDj0Z899Fyn87reAiIyOdaEhHiiDkRHthL6
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXyoQJsLepXvLv
 qKjIjuG/PDXb9KAW3/usrpbkXwgQL1pXUFlLc/F5k+8c7fpAb3N55GHyq0EfwdJEDeg6KXXzBCc
 KH5b7kyajPJ5AZG0gq66elt9XNu+y38=
X-Proofpoint-ORIG-GUID: bz5CNYjOqKfA9ME8a1-QxBwRycmWKj_Y
X-Proofpoint-GUID: bz5CNYjOqKfA9ME8a1-QxBwRycmWKj_Y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX4JqwwD/CBczU
 vUq6nM/bKXolpELuvKQM9lXj+UvtGPW0hiq3uvmDsEURfMRzQU6vU4Q75a3WBFWHuBLteUnBIHx
 3ZHoCDluqaSURx1RYCeyty5araay2CaDyI8yXbYkdFkrUAuKbsyicun4mL05HCJ9XZqy1RsEVxS
 uxEzgbRJCfo1AkJpIiVY8Ij88AYvZFGlQ8rLQO++GUq2luCSGwptv/9Pv2AO/bnYBbAG3ioi8ma
 9P42sqI7Qne4PGXLDTyB7LGr5I+JLxvn6gbnDa7cIldF91IChjUYjT4R/QMwh6US5zDRIQa6Jx4
 wKJfE854cNGIiePlUcrLu60Zl+FMSoB5Ab2QJ8tOVvbw3KoKcth/q5boZBypEGrnvt+XusnrjDl
 TAp6TJOJPVGVvqNVbwXssnQE9UkakbIxxK26RQgjor9CfdhFOAeKinvEwUIRD4JFmve+dR5oZT+
 WwN6eIie9D9XuE2E5ew==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b0fec4a cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=phzA4CzYhpZqrDFsW3YA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

Add Eliza compatible consistent with CAMSS CCI interfaces, falling back
to "qcom,msm8996-cci".

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml b/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
index 1e8def25ec0ec1ef6b34859709d10a2a36fe36f5..f16298d94177f906790c18831bfbcc5557a5accf 100644
--- a/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
+++ b/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
@@ -26,6 +26,7 @@ properties:
 
       - items:
           - enum:
+              - qcom,eliza-cci
               - qcom,glymur-cci
               - qcom,kaanapali-cci
               - qcom,milos-cci
@@ -136,6 +137,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,eliza-cci
               - qcom,glymur-cci
               - qcom,kaanapali-cci
               - qcom,qcm2290-cci

-- 
2.34.1

