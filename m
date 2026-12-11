Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997470;
	b=me/bQOlCNwGakVYmLudc6wTH67EqABYAKzwcjgv3g5qvIrfEAtQNM7XUJimS0m02vaSf
	 qv5sTCdr5AA2F+lk+/2kTZcgCjwD/I1SnquH+uc24dijz0CGuSd4Zd+k8zASW52XpsJ36
	 zFtRUMMkvpkorwXT3dcJmixolN7vo+/2aHy7mq9h3b8w+7YPBO1MdjC2yWYPQ8/+swkrS
	 c0+1lLZ3ULiTrYk4xWJIwYbfHpQ7T2QI3FADcZYJ6d2Rw76GPs/TmFKw8iG06l7+EoLA4
	 ofMCgzormt8vIcBUlTAKhS8dikNdlTPoK1QXKZ3Mel7blZ1EtgLN2634pB3lU0+0YwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997470;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RMEN8asQKbx/Ar7zd/DwkqaXVO6+i/RJ4kE9Hk50+I8=;
	b=WmhCMtL2WSO4TRxEFJ8kAt+6BKgMTaIXQ90Lt56+P1C6SQpVeDK4/dfilrFMmFpK/HBo
	 phm7ytp5uHyLNj0+4pZyN+wLOgFeVtWz7RR31DKNYzpRX7f+A2SlXwHbVgHa3rmAMoKiY
	 bPrA4i4gyGlPa0BGYK347B1BX4BZuXitPZJz9db9FSd+Tbssn436TDUO0WIUHqt9yST+j
	 kEvWNUIjCgsFExRpro2gfHNE2Y3SbUqTa1jAWTrUuweiPQTjYAaVT8udqwOqCC7pfeNTK
	 1rJRztR/VTFPRJNUUz8h8/pd1eb6eF2/pIH5bxS8xY3bWWZzOUUum8aliW/VB8BAqvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ZKXzU/o3";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="WEDZH/re";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 116A7606A32E
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 116A7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZKXzU/o3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WEDZH/re
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pnq7904601
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:57:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RMEN8asQKbx/Ar7zd/DwkqaXVO6+i/RJ4kE9Hk50+I8=; b=ZKXzU/o3otaGPlTL
	qtYboCve7T7CHHoWGQXJtUKW2pE17IzmUVqTU2NTagSkb+uQkO356NXhfYUi4R56
	Ez3dUWKwpKciRPZkt8ySRig4x1hhbYkS7rAFztjSD4t0PNlZRqi9GgcDX15hrjji
	x0dkM+yK167zLCwiNzIYI0XoYQ0V0l0vbp481GYdiQGquKWjjisjquwMYFLMVh7j
	UMibD6REmmHxeZS4zDyTr46UlApSDqJNAlgHtdFGafzyhlakEf7c2Ls1jJVQ/dTD
	qlotTDqc5suGCLsNoGmLyDdLDbzPOvatKw7k3Mo3UI3eOtvQOCzlwArAEEEmWpfC
	Ww2oFg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpancb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:57:48 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e3cce972adso982050b3a.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:57:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796997468; x=1797602268; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RMEN8asQKbx/Ar7zd/DwkqaXVO6+i/RJ4kE9Hk50+I8=;
        b=WEDZH/reWgB3GL28m8tvHWbZPvtUdVqnPTtrfuOr7h0DaDn94hCdy5k2HjF6vEic7z
         52CubJ4zO7RecP4j0FjNSMrVaRXNcpJQcM+sGcy/erOnle9AJhBv4fEx31mLPAexKYM7
         BGe82utRmpImYx2QIpKnnGRPhMejC1yH84MHHqfkKlDBwjlxMAz+p7lewyLEDQe+gpvO
         10HYTMoU8+jQtW+z1UaAiG3Ikgz0TAUuw8L1crfkm0HTkussmIekEPdltVN0A//Bbz9f
         YZ5ehVDuJwIOcva+Ron+FEtTFg/z/OhArinH5ImjNltXa1NnnnBRIYSWh6dgUjQPWlkz
         x5ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997468; x=1797602268;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RMEN8asQKbx/Ar7zd/DwkqaXVO6+i/RJ4kE9Hk50+I8=;
        b=ADU3vQhSSko5M4j92mOig4w2PVmrco8/9CJiToRutnU/j4P4mmun2pRL8e5OGgJ9Y1
         LS1feVF1nK+L/vhuuGLuntuO32Pthu9QkytV6eVAJSRJAMbwY5h/W6z5Poa7vFKs562M
         pbfjlRqwwQFImCiozUYuMHmFs06I1h0MgJcbz3dcgb3tZeKEYfwtH8GKurQ+KrsU1+Yi
         zYllxYjy3osea69LAn+nkMPHDk7EhZQLH7yD4bki5YyELmWO5pWs1WRJo9Wy3I2/ObHs
         ArUPpiI1kcC5KHmc67vTHkr6JS6duLaV6yXekV4swSaXgp1OqBavm7vvpsjY+n2DT0PB
         u0zw==
X-Forwarded-Encrypted: i=1; AL+hErHOYQOo0hSGcar3QltZpf76oYJ2jqLdjLkvlqWwl3t6KKPkonWlBILRwQLXev30Bq8Cn9qdrk9cWbro@vger.kernel.org
X-Gm-Message-State: AB4q+uHGbZLULf1bk2mX2Z9eVnbzbxeN0kB+Z9aLx0FQohwEvJybAsSH
	R4qZiq951yIe9k1nVUegcyQHmzzQdN2ybDamHd1qKFd+h8YuSo1YSUcFbix0+UkmzRzvI04ZObF
	0F23iGqMm6FUGnSwS0tLwaYHsSXNgi33xo0vwqboBnRc0dt03fMzjCZTd/d2i8k19
X-Gm-Gg: AZFdTZeuWdyz2dnT6pRv0OqwAltNp1c/uIy2SUVMiTW+m+5dZvKc7t4ETxd6LvxlpQe
	qhtSctlusRap/s0sNUYR6rJlWjIGN1pyLrQEZeZs3KsqjQXlBKbkfYUpTSJdpgK4C5dcXj7psyj
	V96NLtXpE0ADPO1rpqDC83ZwDSjoD/fgsK2V3mAF8qyFKeA/lstHajaObAuPPoiZUlTAsOtohCT
	S1FMFGPjLx/tbh/t3PlMw/dMzNljeGu+R7aZTFDCXNo52tv4h9UsuVOKV2FlamcX7D7YjBl4DPZ
	cj+hnasi8JBFD4AycPI+f+C2Y+aiI31eYcO9122xX3vjsVyVR/6Qll+wokqMWuWVUU75U9NsTFn
	ZieRQz2eJrfQ8fBNjxXKGtJKSxKz1esx3EzNvapr8uIVE88+tADVqcRXzsyuWrOwpBOI3VYXX2J
	oBnsc=
X-Received: by 2002:a05:6a00:3002:b0:8e0:d2ac:6ecd with SMTP id d2e1a72fcca58-8e7c7abb9e7mr3350968b3a.15.1796997467712;
        Fri, 11 Dec 2026 05:57:47 -0800 (PST)
X-Received: by 2002:a05:6a00:3002:b0:8e0:d2ac:6ecd with SMTP id d2e1a72fcca58-8e7c7abb9e7mr3350943b3a.15.1796997467192;
        Fri, 11 Dec 2026 05:57:47 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f24576b2sm1913643b3a.37.2026.12.11.05.57.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:46 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 19:27:35 +0530
Subject: [PATCH v4 1/5] dt-bindings: phy: qcom,sa8775p-dwmac-sgmii-phy: add
 Nord compatible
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
Message-Id: <20261211-nord_ethernet_serdes-v4-1-b33a962f5daf@oss.qualcomm.com>
References: <20261211-nord_ethernet_serdes-v4-0-b33a962f5daf@oss.qualcomm.com>
In-Reply-To: <20261211-nord_ethernet_serdes-v4-0-b33a962f5daf@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796997458; l=1322;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=jofsL4BwJJyig2dExkL+ti9gB3WV6v1+AVTHScqDJ6w=;
 b=Dvmy4NXAMwC7ZQNv9bn9VINO/qWTyEVc0T+FbMAWakpZnA3iPdkE++TtZW0kD4/pDKHQ/HKzj
 oCxZIS0xN2UBne6IO7jzbIxZMXVevFTnMMXS1zc63V4lAOmZ9rviN+q
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX9EYar8T3v/Ih
 Zea4RZYTJaECNIL68qjnAtNkAA0yZsXgV2ZzUG2rHKU2ejtriyAVxYS1s1UyGGk6GeaEysoL6l1
 07gHhN6rNj5xXzUZ1dLKNq3FcpLp8dU=
X-Proofpoint-GUID: nEY6_6OdxcILGdS7f2bAOAGPjxkCVJsC
X-Proofpoint-ORIG-GUID: nEY6_6OdxcILGdS7f2bAOAGPjxkCVJsC
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1c015c cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=rKA-vH6nIFnrNyLHaiQA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfXwL3NkX8kQmUv
 X9tUQjP7L9I9lkaKh9aKi252WBDeQl5OLwsw8/XwzsnuV6eI31eFkCxgox8etF10re0suARtGXX
 jGPos3heCx1EdXusmPylr3WOXegUYRPGDGMo6IPSC8TlLHdfbkzulCnqSSn2rL8ZXDWKiifBILj
 y/w/g9uRD59eWEC6up4wiaiCoISzFYVZu2WTkRgWOmz4OyzakkLCO9t0Wz1x2DzZ4ITnLOewCTp
 geHsak1SoVaL6V97gSw2vbzT9u6LbANsFSB2AWrYEVNNz2+PwzR4SuNDF9ut4aFw3Klo5XLmkwC
 VOOe+pFmFF1HrVs+SsbGpw5xXET3l7Zvka7rdgcMiqKpsgkY90voPxlu7vZQGg0AF6/W84Fgtsr
 EyT/HUafNEfPSfD33Wh1oLXqJ2A5q5edxMFNZGJymd0KxpvbZYl9scfVZq4Qb9bqgMK3xCar95s
 vG3f6NvYFJB3NOjYKXw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110055

Add the Qualcomm Nord Ethernet SerDes PHY. Its QMP v7 register offsets
differ from the QMP v5 offsets used by SA8775P, so it cannot use the
SA8775P fallback compatible.

Group the standalone compatibles into an alphabetically sorted enum.

Acked-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 .../devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml         | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml
index e573abcb937d..f1dc86b2118d 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml
@@ -20,7 +20,9 @@ properties:
           - enum:
               - qcom,qcs8300-dwmac-sgmii-phy
           - const: qcom,sa8775p-dwmac-sgmii-phy
-      - const: qcom,sa8775p-dwmac-sgmii-phy
+      - enum:
+          - qcom,nord-dwmac-sgmii-phy
+          - qcom,sa8775p-dwmac-sgmii-phy
 
   reg:
     items:

-- 
2.34.1

