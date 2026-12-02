Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219243;
	b=4q5LITtO0IfkVX6nwqSWc+ePB8lYZ9D8r/AsxyDulmW0NJijxZmJ+WBrYWVOLmugnSgU
	 UQ84eJq4Ewz8A52ietB2bJhZtbhFPd5GOnUoKS6jcq+wLpDFIIX+asvLM7/00ZVcVrbGQ
	 qazf5NMF3xdicIkqZLfTKDbD/zIFGhooaVecdDEJNpMQX9V+it0zGfNmGuavRDejQlMH6
	 Ez/jD3nJS/ecwkCYEgfBTi1kEzBHvX59ng8UfjcUvsouWA4auxbkhl8tv8L229wvE6a/h
	 ZlML3EN6YBQO5df6pvb4MtAyHDglb/ktIHt0eIAonHzZB80AaJeFibEhTKFoQmDRlmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219243;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xC8Q7Q3vk7lFwT4K19YwPIbsC5BOrj2BcbsYflf++cM=;
	b=V1HpJmSsqxvMmheTB/VOP+6n9ZHbC47ySQnYyKWk/1N28n57tgR7JrhxuzFfPo5VuDmI
	 /84HVnptVCmx5FsxsMAfP5fWid+K0PyeOVplTeKp/cGT/QumSBkY0q4lwVWhdp/dTGWzt
	 VTWM+ud+2x7e3F+H1IlWYtMJ7g8yQZ+ZwGs7F54n6AZwfk/+8xstJUXhm+KEOQlJiKNUy
	 6I/GTpWocgmyoerPM+i1ZVzyOcJh6w4tuMITOvSErrbVbduI6eEfUaNEiL2QJwQzIQyIn
	 BHV2gMOKY0wJ/fP47ZhJow867bv5YnsfiN9BGTsxgxV25MGRwXjm2uTrLIivHhqb0Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U8m2w9Co;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LQ4gBJ4d;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FE15606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 13:47:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FE15606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U8m2w9Co;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LQ4gBJ4d
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2An3kx460221
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 13:47:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=xC8Q7Q3vk7l
	FwT4K19YwPIbsC5BOrj2BcbsYflf++cM=; b=U8m2w9CooyQgDPdORmQcKa/Bj8k
	mvPS1wN/sYdlHUmzTcMY67ZOcne0ajIFdoWeIcHA4pl4CAuYNPplrX7V4wi1JNHi
	ZveEdEd0uqFN1wm04on+Cm6E9V0zBQVu0mqctgSEQz/EjNJ8LOlqaEGPipbO1Cgh
	cvevmF7zrR4GZ++Fh+ETQgdrKhvYwTj5E5bFcc0v6BAXexjiGaKo0rHuO2Nz9brx
	t7jwLxg2YPxuqcuNSMwVc78Wdr6qEEHn2+UFyquFgWiS8wWN3cb3RlhVEUw78lA4
	mWarEv/vW1MAmBAeWS45xgBZIwcref4QyWxYYPKDnQHDhm+4DMiQQ2nBzKw==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahwjrmrr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 13:47:22 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5ecb636b587so2222216e0c.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 05:47:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796219241; x=1796824041; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xC8Q7Q3vk7lFwT4K19YwPIbsC5BOrj2BcbsYflf++cM=;
        b=LQ4gBJ4dRLNWgOykhYidPQHZkZyuyHMarwcWffHgO5AmHg5n9npt9XYtnPKorwlweJ
         L7XyM7tRYZT3LZjNHCHtrIz6At4WRrP3vlwg62HipBrTpcT4EvmsPcKqUMm1KMmiuKtX
         +AdslxgauB2kqH1fum7xgGe/c0CeBNBC+vJxebz6aNBh5HUHkSSWTW35a2Q8bNuh11rm
         jwZu2xJF8kzjhF+uAHbfegMQJ0cKs9Je+7YiRg3Knbhu/JiltQy7pfz4xfOAzIav6qaS
         t6x2MRJ8nejj0+0W6NU3YvCgcuICK7Z6lXzxJFm3GY95209K1ORD2eB3tjtzv7QAb+ry
         bHng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219241; x=1796824041;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xC8Q7Q3vk7lFwT4K19YwPIbsC5BOrj2BcbsYflf++cM=;
        b=nmRz5fgMSta56D7km2HPegk7I99Ke1Y09+iCQmSclMkuvpIzJXKN1yBpr88z3VNl8t
         cb1zCi6/+8ner1830Yjkb18ZTgWOy01OlbJBuuhLcciS2BEzM0GOR7phM/53oqKNuwQl
         jpPPX8K0bRIQfq2ry5waaveQl5vN0OC55RIepUQcOFPMjnkBcLGo8/sHaMkMkqVs1E0C
         4Q02Kvru5itPRxHK1j6oIQIQ8PK8c7zRWyC7bUi7hdYxi3wV93d749LmYng//BVEMJNB
         Gjs0+RCElK2RUIeZDOd1laHQqIo+lB4erpyq3fo07m6TradMwivRQ8OR7Mu+GYTiHeKs
         svDg==
X-Forwarded-Encrypted: i=1; AL+hErFZP+crvKP9KJk0/Xd0zJo5AwG2mNjVepkoLEtrha+NRlSn6bctgCdaIGxAjlXwnIXOeKqaEjhyjPJg@vger.kernel.org
X-Gm-Message-State: APuU4Z9WDj3PJ78+HXxuYZfocoTScr9cmYcbX1X5Q2fO/bJfVR0m82x0
	0q/TFnhvqjvUXnkye4wFlmH24NMMO30fQx3BfAIZvPHqj0fzqJMVLt4K3Cxic0XwZ2Rk+YbXkK/
	HnwxuUl3rBTTdd/E0yXJLLervHZV4I8ghVl22EupMbXDsGNCkr2Xsc80GsMlTWb49
X-Gm-Gg: AZFdTZfpk0KKRmWThn3L/QUc5AW/OO3HeXXBjgPb2QvRg1qnbyrZo48YspB2O6evqex
	pcqCkeiaiuTpSRO2bbvNdHJjI9PTIUZkWYOehnA61fETl9GFZd0njjyswrxdAQH6h8emu3K1YJs
	vK89yTObufXBM9DAbDlBnsiKEZJkneG37N0pAdXwktb3CTRjjY8UFGjOIJwXBhyC7RVaWRPQ9VL
	pwDEglLIEWoWPCd01U+yyfLn99cMX8QUxfcFXx9FSQOml6efqJICh+8pdIiN1DL7qmdl8aJxpRN
	3ndZVAD+XOlzM/WyhiiMXT70d/m2fm+74BDYXaKtcZW7dqoFcSfictkynrdHV6SbWax/ot1JlZJ
	9GDprICHDd/J5J0mgeY52RRO33rxd07ffb+MRUgkTJ1GmWST+hOb75dz+Lz6WlMSoBRhjk8Ccvl
	qMYoK2NFYLv9mY6f25AiNb63iZ1ztD/7r3LiXBnPYM/1j8qrgcerWyOyM=
X-Received: by 2002:a05:6122:c8b:b0:5ea:bda1:76a0 with SMTP id 71dfb90a1353d-5ee8aebc983mr24427636e0c.7.1796219220111;
        Wed, 02 Dec 2026 05:47:00 -0800 (PST)
X-Received: by 2002:a05:6122:c8b:b0:5ea:bda1:76a0 with SMTP id 71dfb90a1353d-5ee8aebc983mr24425856e0c.7.1796219206714;
        Wed, 02 Dec 2026 05:46:46 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9217fcf5b5csm195957216d6.16.2026.12.02.05.46.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:46:46 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
Subject: [PATCH v2 1/2] dt-bindings: firmware: qcom,scm: Document SCM on Seca SoC
Date: Wed,  2 Dec 2026 19:16:33 +0530
Message-ID: <cfe9dc6360c2af11d0115c8a2ac62e829c61f715.1796219194.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796219194.git.yadu.mg@oss.qualcomm.com>
References: <cover.1796219194.git.yadu.mg@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: -NAXgMWlIhBSfRBvOaIjILm8Eq5ItZen
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NCBTYWx0ZWRfX9JwzLONnVNej
 AAWA+XuukBWonrc3qAnECnUEpbLUJQVapsk+w1hLllnpJNM09akdtVWfz4wa1qW+fkhquomouXS
 uzBLHCvr9vFZbIGaXth6b61Z1BCWZo8=
X-Proofpoint-GUID: -NAXgMWlIhBSfRBvOaIjILm8Eq5ItZen
X-Authority-Analysis: v=2.4 cv=JLuuIMKb c=1 sm=1 tr=0 ts=6b10216a cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=ODRdVJhh_vstC5G3r_sA:9 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NCBTYWx0ZWRfX/5n/H2MYGJXm
 Wvf+/CBbJBmEmhgmQ1ynZcqd5z/Qz7rvzfoLf6cnMsDcwGMUJofvoCImUXyYYBpbEDu/9Bi4pWT
 Qba7fPp2X3DZmkvAsMWOwgHZss+jy9mFzeqV+xkGHpcUpQVpD17XP1/XnzHF1RIMlIkF9wkenRH
 DH6skAP/IV1jLW/cjK4fzJ1zYDCKdLUaj29bx6EeYv8UzwoMXtsriqKLbXQz8zqS+hehNSAJAMN
 /+XMDe8QhPH+g6w3v2pxZIMInW28izVdsonvNe+JjHH3ymo0QX7J+tnxjHTlZkbXObW29+OSggA
 Q77KY1RXwi7J2Au6+FPJ2Y5cVAbghrlU6QZ5p7+hKl63XEW8UZKW9AUuvGSlJmeoiAX74Ai7E1S
 e7uQaWT4dcPEzk694/GHCGzvgD2eLPVq8unifG7/hHXKm30Uk5vLHcM443x+yfNsdSBAceY7W14
 vs2ZALIk8xyTET0Z4Pg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020054

Add qcom,scm-seca compatible string for the secure channel manager
in Qualcomm Seca SoC.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/firmware/qcom,scm.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
index 40a267c54b00..c52ece62c9bb 100644
--- a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
+++ b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
@@ -70,6 +70,7 @@ properties:
           - qcom,scm-sdx55
           - qcom,scm-sdx65
           - qcom,scm-sdx75
+          - qcom,scm-seca
           - qcom,scm-shikra
           - qcom,scm-sm6115
           - qcom,scm-sm6125
-- 
2.43.0

