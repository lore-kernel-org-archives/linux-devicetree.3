Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052325;
	b=RdBhjJ/kGDIo25RXqq3VzMJ8bElPsEOLfon7N68EuN38GLTcmEVROVxftqioS/Ln6EAx
	 wncMVPbTzU5ei3Kcg/azlmfbJe7cj/t+A/rfn7//m05wATmVGdi/ziNGRJMNqZAU6guO1
	 Tc6aTuM947VX3rw0zn7g4DpiKOskOkBW97jT/ZwaPecGrhvHyJcBabT8nR7O8nlAu2yPK
	 qcjos480MWr63TG5hTLXJGEN0agYzshEnQ6gOrsPFWFEexHwXlJia30OnpAd/3Q0UuRKy
	 6LHwYWilPFRDyRZ8PEissnD65oM7aI3FBkbwKR/Nf1yQFjDDPEmy9Dv9rUuK8HRk8eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052325;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RvL2JhbquNCPBbsQP+RedvOu9RQZe4K3QeECWQSS7fo=;
	b=BFf1eESEb9vLjM00EFYIAMgJ1es8+c/sEpVQHxvXAHuYPhsU5gJm035RbX1lArEC+iay
	 hIIwEmwYtMQqsTB2yOEk64HusXol/dcUwKsa0rMEGrsA0bXu1tRNppAXIJgJUw4B6hQL/
	 yXPS295IhiNka0Ufk2y+L9rha2Id9RZGI7o+ergop1Mvl9qB7q/3Q0eQglUKODrsj0Z9x
	 cINPY1Rw5UmhoyJ1Km72zK3cHCl3RdhLOTbPzNzjhGD2fz9WVoB1jEDClZm3BXxG7QGwM
	 2CyG6+btv30adNgjcH6TrllWvu07FXnFpyGi1w92PfW3Fi8PbuuSse1QkRRogLdoZsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ZnfNs2/h";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MHq1ruRl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16ED7606A327
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 15:25:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16ED7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZnfNs2/h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MHq1ruRl
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8HSr849078
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 15:25:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RvL2JhbquNCPBbsQP+RedvOu9RQZe4K3QeECWQSS7fo=; b=ZnfNs2/hbZQnq4i3
	OcjGmSKfMBogGfAi29idl2pt8Wr4wN4DAjHPuDZ+9OxFbXXfy2zrczBeAnc+zgy6
	6+SJ2ACbg/UNZkmY5QCIXji868XU5pgTKnMZHgnOO/3M8Bbl5TmNi7+sWBoNS3oh
	UGtpCk+hvWYYPDo03/6hqupqU8083I0MA1D0rTrChB8tz3MBou9cmdvukPvXDBGs
	E5mHA8AsYoht+PmJT3bbdlMfcfKS4jP2YG81O98MGQKh9HbKVHpqr5RGkc6M/7Sp
	0B0HAsulIAFFqSl+NgeNeBCZK+hHPXmaYTaFOduOY5W+3OXJq02fk/balabZLDWy
	INgqMg==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1ttyw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 15:25:23 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-862ad1e3959so6147747a34.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 07:25:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796052323; x=1796657123; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RvL2JhbquNCPBbsQP+RedvOu9RQZe4K3QeECWQSS7fo=;
        b=MHq1ruRlzj6R6cK/Gqf3JTfwCP32uRwVrG0s7WYbFlJyiztN/tzLUZGAgo7XN8vJZz
         sSDRPFnXxrVcXjhvdr/jQwdEauq6T+xHmZ/iuwMeuUZut/ai/YjyCusr7gf1xj1uURtg
         0Nl8jV0F4l2Bq+jBiXbloTM6h6c4lkgSdIB7XEg5AoZy9KQMl6vw91W5xJ+XV0ngHso1
         wffPih+2pfA73xHRKgUbwh49i8ZZ3F8Zr4eu+ViC9tZ4VL4KM+vu7AgHoKrJQ385e2BI
         0EKaWc2bXaGqGE5nHXMC0hzBXYZSvGrM6BCk7ua4/fyRVpAew/LEtVuhj+/EAqeYRjh4
         yADA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052323; x=1796657123;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RvL2JhbquNCPBbsQP+RedvOu9RQZe4K3QeECWQSS7fo=;
        b=ugiZwvx1+zZxPY3GAQJ6qMGwjN2t51Tn6626+ManDMtxJjaGqOGldR7DfcNCi9/CpY
         m7LBIO8P4f6Aq9n4kRvTi8kfiumRQW3cM45IWRXAw95uOQDL4GFSoHZV2BTEjmQ6mgyn
         pGPceXPVcsu+QVVxi51mOh+RTUB80bTVbSCFlnroenGatJGM5Wb1CH6kucsuk2V9ipAp
         MNp0kwc3ppJ/dnoIwULo8l5IhAJw2JqBhezVTMQIhbv6uA3z5wpPs3YUqSHcgSdZ5eEH
         9GPidhGPJ08/2dGoZfvJwXT6OzmNxsSs4HJLDLUDCLR4nLdRJo/WUvTDx2yuwU7UbhGg
         en0g==
X-Forwarded-Encrypted: i=1; AL+hErGv9hDTy0S9tfMrgVd4qYjJzlebZlpx5cdILrW+zbvQYCOLALsIBQmpsFRtZx9v3oY3M2BtUFP6OwDm@vger.kernel.org
X-Gm-Message-State: APuU4Z/VfJeqTGVkjOZIwYSHGZhnAz6HMYkhWCfWflB90uHj6DpqRj5E
	LD5GNJ2o8CrIetUHeudsruc/sYAkDOrvHo+jWoaipAW3pXPL0xM5yBPL4/A8ETU0xHyGsoo5E9f
	QD5Kj4tXuirB1SNC+7QR0y3HHbN3Kr6eGfnL088jPNzif059mxnVPuF3+L/dVvnPD
X-Gm-Gg: AZFdTZfhPvSmtUCPopn963fE5eKDp+reuysL5A6l/dER9juBAt61KLm/kBruvVHUsgk
	ka2l5NmF7Ca00Cl74Qp0k7n4iavYbFZxQPE6NQqBo7EmY4aD2NgKN9ObNsnfD26HhgRDLqyHJBs
	OprIAF+olvR7Fwt0PlQPur+R+2CHj7gH0xpaYrJmRT4SPGUvTai92v4vvJg7HnLaOfhF2tB9D2z
	dqpMgQsFBnCTJDdvAHWngiwu/kKAXlLjmyjDa5Afe9x8PZ6q00rEyzaYBIzsDDXc26z1pTGi4U3
	KO7T9gWsEmJ0aCKBFXPgka8Mw/10/H3hQxYQyvJCYFCDSybFglMv23ropsGbNmkm+vCqR00V7iw
	FUlDUBQVB+zdKPe85EooLskgQQXk4R2wS9IIxgo9KXr0YXYpnGrSqLkf8c7paWW5QwNc9+E5OxX
	gnp3+0BoUxBq2t5qjxs7RG2MH47krzzsx/LDNYpCk3qf8oeqVjMAn60vO2crNXqG4=
X-Received: by 2002:a05:6820:16a9:b0:704:b7df:f29c with SMTP id 006d021491bc7-71b39208e6amr25747679eaf.10.1796052323269;
        Mon, 30 Nov 2026 07:25:23 -0800 (PST)
X-Received: by 2002:a05:6820:16a9:b0:704:b7df:f29c with SMTP id 006d021491bc7-71b39208e6amr25747618eaf.10.1796052322330;
        Mon, 30 Nov 2026 07:25:22 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b2050f1sm63615966f8f.38.2026.11.30.07.25.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:25:21 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:25:12 +0100
Subject: [PATCH 1/2] dt-bindings: cache: qcom,llcc: document the LLCC on
 Seca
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
Message-Id: <20261130-seca-llcc-v1-1-c44750b05f34@oss.qualcomm.com>
References: <20261130-seca-llcc-v1-0-c44750b05f34@oss.qualcomm.com>
In-Reply-To: <20261130-seca-llcc-v1-0-c44750b05f34@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Conor Dooley <conor@kernel.org>,
        Jonathan Cameron <jic23@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1154;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=9YUmLIMIS5NIqOygo25pAXrWVUQnmhGxisXvuyjqAgk=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDZVeJD2LiA8gyKahOlh43kc5i8z0pOYHOuHiD
 i3HQ1wDxSaJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2VXgAKCRAFnS7L/zaE
 w8ziD/9WXyZC1ALd+FNvpGHpsqYYnREhguXMai36tQ5r+a9F2OPzFdVJWlnyBF6UNKFAjxqR9Xr
 vmjgmEVn09lGFE3RCbQpjn34/W+ZjgSIVQBwOfLRA4q5WdmVS/sbzmRTojuC9e6ZOZbbHmH6Cwm
 RZ9duyXVGDUN9Zai4W+r69HwxcnAcwPaHYi1b0h2ymWs37qFDigXsgItPG5GiekgJg2t4X+vFtZ
 E1XIdewn/xyinavnT7vlTKC0SWFy7u9Pm9iY0ZNO6xewVaTZ3lPdFj3jHzwFG6PjnJrdtREAGK8
 xgAmx+rMKC5ZLqHW9Ihsf779JwQOOyUq3oCHB+7Yy2FjXgQ3Z6czoQ6Ey+aeACCZZPMFyLvIF+W
 evz5BJUcOauvspYrNhKnm1oIzrM0ldTDT+gWLL6h0MNp64vaLLHmmXwbMGBB0YjjKK4vbhxE6YU
 oLW099MEIJ/FI3RfFn29pjSYYAWROR6aCftHCk6L/MBiq7Kx22BztyUFVAE/4MRXYjOeQ2UkuLt
 Q7gYeARYMhJw/vE41nOVlghhdd26KFMyQH2meShMe2iJzp3LkGWNAEPerSG5QTyehJW+GxlSByc
 d9JtIxNo3YxfxtcDwM/r/SyGSQ2W7qSH5PQzFrYjS2e3daQRW0qNSCOZ6iD4t2UV3ujvBa5rqix
 UsrpudllzEBmp6w==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d9563 cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=JWBvnnrlumcG_jYlz38A:9 a=QEXdDO2ut3YA:10 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-ORIG-GUID: Cuknl_Rd05E9mECRyCAALUEvvR_WHt8o
X-Proofpoint-GUID: Cuknl_Rd05E9mECRyCAALUEvvR_WHt8o
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MSBTYWx0ZWRfX3RdT3RazkoVe
 zfCQR3cgm8sRGCDEKKubpTmb++pz3nNfgk/FmBo4Bq2DmZlW3yXQ+vVikAzJkobrrlrnATdfcTm
 pP4jQSCVRJ0Xt3hbuK35Q2VhiO5KcQhAS+N6vG0fvzpGn5BM1IWvLL5G6FwTN1gOiZGU8qX+KdV
 gXgiL11cTgZ8MKARo7hoS1H54G2qwOk730T34RT/+R4UO/PbClPZxnzYcdhfItK3QJzesGKNtAe
 jWejLBXNl2JeYDkqcMhoelDArzFAZZnDZ3yldW8/YmTHWY+kVHJog4metOCpF6Udu7ZxWXHJK3x
 e8ExE4AJq7arj4qoRrfeZ1P3ZWIMCooDyOgtAQjBBNYMaHL4YaRsmyz9lbmOBPZe9eUfVCuSsvl
 OFciOWODw8qmfWT+svp12GtokvCCbyzjfD586mkrqGxg3L8m686uv7nF2SUB2c5/jPtyoey8mke
 vFzbD2ZMsJ1KrtnXS/Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MSBTYWx0ZWRfX+1LhPjdGgoYg
 4EUUv3nlyl1nwmsfLHiHFQWsGpqpfoVwvgalYkq+g4MdgJhMoikhKCWX4tylJyWBHK//F+EkSlJ
 7ApOd6QKJiJicCMpRjW2Nq5y/4DKFxA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300061

The LLCC on Qualcomm Seca has eight banks and the broadcast OR and AND
regions, the register layout already described for X1E80100. Add the
compatible to that list.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/cache/qcom,llcc.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/cache/qcom,llcc.yaml b/Documentation/devicetree/bindings/cache/qcom,llcc.yaml
index 3efe68b08d58a112cac2a1e7a669208b2dc98a44..eca0741a02b938806580b77c9db83d1097dd0201 100644
--- a/Documentation/devicetree/bindings/cache/qcom,llcc.yaml
+++ b/Documentation/devicetree/bindings/cache/qcom,llcc.yaml
@@ -40,6 +40,7 @@ properties:
           - qcom,sc8280xp-llcc
           - qcom,sdm670-llcc
           - qcom,sdm845-llcc
+          - qcom,seca-llcc
           - qcom,shikra-llcc
           - qcom,sm6350-llcc
           - qcom,sm7150-llcc
@@ -274,6 +275,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,seca-llcc
               - qcom,x1e80100-llcc
     then:
       properties:

-- 
2.47.3

