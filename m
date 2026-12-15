Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343156;
	b=BHo2eapdzdVHntzaoKqdm0nd+LVfufVLquhdjnxccXdFPdnsRjT9XeTcwqzWubwn1JhB
	 B5Yg4BR7oJIgB4ZikGa+S54EJY3c55HBNp0vc9hYTy6hOwk0sRmWHLRcaLaOdyudpB/za
	 IONbv8lH7gnAFkuGkxccSJNV+Pgyg9VmpxCT7biEONo2ncgay8TBWJpRj9ZpPgnj/W/2o
	 hitqL0FJzia1UooQddenM5Rw1GhyXsDwmHl39WSviovqB62FntaDDh9Jm2wynwNgk6Htd
	 1iCAfjFVbKCHw1ixMu3rFVEYyhz0I61Zu7AmfBKWMaAZv1P9O+7WAzGPNVjE4p5vc1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343156;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
	b=NmVSvi8l2NKEX6JhlONBs/1kIIKW1AzVE7h8eMmpambh5MNEdPaXeYbUdKKgs9L/efL1
	 ldTXrAv1IwiPX8qSeV3BUkOG2PmkgUKCy5c+QPzISc7I/Zoskuz3yISba8Y+2bZ1T2XTF
	 LNcYYm+jx2fEN8k13kWHgKY/MfhSeRX/S2mIo1oRLprEliPUOxdGie4EdOmdzQOV+y/Ge
	 ywwcd0kym9V4dy76zJDcIT91h/hHS94QFiH1NSHbshHTPw8wR7SK3KFRYiu2C2n69E3iw
	 NjaCWFWgnHHDSul33kx6xWT61Pp7qfOGUI2zBM5uq/hIgJjlxeAlUjEomcb9HTL/yNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SxBwqism;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aILeJ+8m;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C86C606A689
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C86C606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SxBwqism;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aILeJ+8m
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1ZAo1263481
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:59:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=; b=SxBwqismWfLtHjdS
	HrFieHnO0ZucZwuABvA5LWJwbyEt6eYhxBMKodfgcXicgTXwVdeIwsGj+RAXL1ZC
	wI6AkY7n/lWbW1KMmmdEB6P+oIx6QAFpj/PlX/zrippsM216suFZq0WlJizB7kZ7
	MHOP1b6XIiWRxv+XxflmuPUVb0D5Yq215evjBdc3o4Izczw0MQ4fUvttmnqDRZoT
	oD6Z1dRTgj1EFaVpRzmKP4yzEfVgyObwIjvDgrJCr0QwT6iMRp7IDHnCT1E3N3dR
	O9LBda9U+KqN3LG5i172qkxWUE43nG+aac9l/Yj1hkaBZ5Ee2wpvu7hMOLECVQ1B
	7IunqQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf34kw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:59:14 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd60e4e8bc3so669620a12.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343154; x=1797947954; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=aILeJ+8mb8PibYyaZdUrOnd2CmT1I+2GQWMQw07ugYYzR0v7zFFbLss+nleYuAFMcE
         f4N7daZiElybMO5JRi3t5ZNeMHh8c55yBOYOh9LH/ePMfykwkdFvDh17asC3oFqhXLzs
         qHBpkmZbJB+SDra7tsbtkTzl8LZQOojWnwcla25Gon6mmPfjlnp58UGypXMe8jLzgJfk
         D7rRRQgT2cguJLk2rg86XNaPjXpq+i1Yc//P5ZDSWqoskngMfDB1OtagHzMvP+zhBOWT
         IXrFMaPmjkZrP71wsc1URbtdGeDVI0y8UOLWOtJYMKYVNs5JNbvSUfe16lj1MsoxQHgB
         YKuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343154; x=1797947954;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=xCnhWPLaJJ8VTtngUzPJ7PuD4dTsAZghGn6LR4CoXvsxg1gPIp2KEpWLDAwV/pFrKa
         WAscgIHGxmfZLw46Oh+12jTxh5BneNea7LEwqBBfquEA2/93O4Up/fOx2gjpyF7Metfz
         8bw6LPf3IIuhK7euPf+2d3qqBiypXIuqfZ0XwcsDQ+URGfRndX4R7iKt2MolCzu1QgsH
         dIx7hy7fyEQaZrfB4RLBP+0Q/MKUhNhpyLWMMED4XWI88PCGnUADDbzoZYCCKFdatxc/
         qkPRC+Nf+l1ZtJQ/pneu6pbHXKH84lc6Az45wZTQVVAquaeNQmURImxQHwArlKAE4tCw
         qP9Q==
X-Forwarded-Encrypted: i=1; AL+hErELXDKhF8dXY2OdPnv9NI9bF5oQb9LWdXP3tLqS36JxG8XuPdJlsK1I+IAS4xUBQZ2mTgPizUtsRtU6@vger.kernel.org
X-Gm-Message-State: AB4q+uFiuEsfjFYyphh+JnbjCogdeDY8OFMoqJzLJ3DAsp0rnN+vvqu/
	W1TK4FnZsvYDbO90N6eHNPZ2mg+erv60W7VVWR4gS0TRqPGQeW9uuJheQHMUsf8GJbexuaS6UwW
	c4FgF8eGpUbo4sTfBAEOb1ozp9Pm7zfcPJTuHKxAY43aaW9/VrjLbbJR/Q/xnn56k
X-Gm-Gg: AZFdTZelz6g7SkKdlaWESjUdaJ+NuC+R4O/h/iKaTwheG2bN6JHOHkqvmZXmy+AThWz
	rBCK4qYKf+cZmC8dHhFUDPh+v7Trb0NJeWjFf9TtLhqmj/jgy3WWILRfuK/dTlcfTd72Z5TPKBh
	nP0FQQcz36nrt3ZA5V+DKL4t/nZRvBC4NqMR9PTxrb5CvyATGBUnU1/4BRrNh+dQTaI9UoqcHTE
	1pVi670nhMRd7+/t0Vf/Pa9JtNiOX095aOLrkes3jQlavwzK0ZUcMLfwouPYObbgsF/8F8FYwd0
	xzo2ZlIzPH9E/VfcPNv2d3cdKZV9TeNcAaxN/4teVDRbTmXZzVL8A3MqZshrL5QbsZelW5xYl93
	l/J7D9oIQVHpc0LOerfcyfJ2El6TEJEnz11GSNPJdJEky91R3NsncA0iNUnBkFkLmCHHpY2xqq0
	ihjncdRhqF0Lyj
X-Received: by 2002:a17:90b:5247:b0:3b3:cae0:2b68 with SMTP id 98e67ed59e1d1-3b8ea02f518mr7315896a91.48.1797343154024;
        Tue, 15 Dec 2026 05:59:14 -0800 (PST)
X-Received: by 2002:a17:90b:5247:b0:3b3:cae0:2b68 with SMTP id 98e67ed59e1d1-3b8ea02f518mr7315853a91.48.1797343153505;
        Tue, 15 Dec 2026 05:59:13 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbe5esm4318857a91.16.2026.12.15.05.59.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:59:13 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:28:42 +0530
Subject: [PATCH v7 1/7] dt-bindings: mfd: pm8008: Add qcom,pm8010-i2c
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
Message-Id: <20261215-pm8010_i2c_support-v7-1-928aeadb71e7@oss.qualcomm.com>
References: <20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com>
In-Reply-To: <20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797343143; l=1210;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=q9JvT+JIqK3fZWs4DQuGy8M9AU/9c4DPtcBX1hOvl1o=;
 b=vDfXEymqDEzUVlFKpeWpYTSDLJVjMaO5sXv6cNOP7qCTT5/4uiU1fWDbZlzzqNxDpf2pccQOl
 vNiCTPlXF1kAC8vCBKomQEVNK3qG6YqCeMEOUwlrxcg/sq3jIh9pjpK
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b2147b2 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=a7mYcPY1mUh1UVlms3QA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: Y8xofPe10ruQ_IL3-_TYP3viaHHvO_ar
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX8vdB2W2TqPb3
 MNYZLzzaP7JKPSlE3L5is8LCPN730d5ZYRBs2FclQFN8QP1FIHi67GJLwrQWVMOXd4oZgLYOWcd
 brT3kzsntZQnV0qCsxqURYEDXua4Ypg4JpJJ10/T2ztaK74Dpu5AgtQW288+12DMBFb7FRYLdoj
 yIHmjw/KdUHBOKSjnPbXJ1FkEF+1BQwnew4qLec/ZiS7skj5NSELP5YA2seI2UElCXxqewGZRel
 x+8UiYpvwvjqxFJSEDsMWrb6ojiPrntvyGAxROVobVJJnXl68IiHK4U5jU4JiJ/WilgWaC3lUz1
 Zjcj1MeefsPIH8Wl1FFqnxkzJih6Gw6ew+bWMeih1yenA5EywMD6O0SyNfTt6oQtzex0movFbU0
 z5BuqpN9/1ydsXRFC/nuQPD7LHPHvgeima6iS0X8O6qM1Lw6wiflESuDbBeaZH9l0qpGrWlncil
 Kbbz6fTJbSP0VdNdZLQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX6OTVa9oPUZIm
 0dy1NfoNc3u+PoMptUsXn21+F0shbokQ57hYLaDN/bIWGCY9Xmx75pLa3JSp8+AjoX95QCZkIYP
 BtVfZutzhd5zQ2emw+p4AKGczwz4C3A=
X-Proofpoint-ORIG-GUID: Y8xofPe10ruQ_IL3-_TYP3viaHHvO_ar
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150055

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

The PM8010 can communicate over both SPMI and I2C, based on whether
GPIO1 is pulled high or low respectively. Since the qcom,pm8010
compatible is already taken in the SPMI PMIC bindings and that set of
properties is heavily tailored towards SPMI, introduce a secondary
compatible to handle the I2C case.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Guru Das Srinagesh <linux@gurudas.dev>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 0c6e1870db1d..2701aa755f31 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -16,7 +16,9 @@ description: |
 
 properties:
   compatible:
-    const: qcom,pm8008
+    enum:
+      - qcom,pm8008
+      - qcom,pm8010-i2c
 
   reg:
     maxItems: 1

-- 
2.43.0

