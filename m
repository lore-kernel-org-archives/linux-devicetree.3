Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678792;
	b=2cGACrolTjeDJSlZnmL9wq2QVpqNvb8VGV/0Oz28Cu6EZx19/isf5ZGgjxLc7THr69UC
	 rGFGfxlMhDc7BcBjYuzvmOhsodSx0CfbEKU0XDaV1w49h+dw0HP2VejRij1Mjzve+P73s
	 7kDuS4ruGNeEpwxHTHNBTUNguJdSA0Mo+kJnR4NgsvmRteMMiEyql71/bSqEt/Ze4djoq
	 daBlhEk3gjGAY3cu6mBmHbFGWK3OGV70L6C2yFnRDUNcLhXA6Y3okfGDD1fi0xShS1oSR
	 nwgZ/q6+ROM0jbbyByeVx7KV6cUjxsnEqpk3nGDbbL3bsa5jWx4nv+XUNz+s9fikQGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678792;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=;
	b=KKEWvL76twCtbyCoPxfNC+jKVg+/noMop+1BU/HWfXgSq8qgB+rGWYSkteKhYFGVk/Sh
	 mCCHClPfOrrH45ZaebLXxl+WwBJqNyMUOck/Z7wYdWagHJt6HDOOSs+dzoGGT/ecc1NgM
	 tw3L1BJLm7PwGr8TIHyEg/PIZQIDkXW5gkxEDSdEHD0rc5bG5C8A2OQj0wZzQ4beZ+iMb
	 7hNsQVTgVIQEm9aXlv8X+EWczZHdEdhmZvUf7NQqUaxqg/cjUxrlmAnGiwNIiUIxqTtjX
	 6D49SUoMZ5ZwfmzdB7ciDiZxDezBx73SI/IA+eefVQxmve9my0Ez2JT8xGKGRI9k28A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MmJjtu1V;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HVB9O6Ab;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 944C7606A69D
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 944C7606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MmJjtu1V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HVB9O6Ab
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6ugYi3616055
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:13:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=; b=MmJjtu1VJElm2Mpl
	y4cjBLajprXtPQmXcfTbgZ9kVVwK85ACrNp5eTmsIB/9mTv1fvjgpO+iA/I8wl3R
	SHJsvrmtPfBecIWGKhSLgbZVTDynzBRrudGY5JRxU8kjEYicEGjXgZKqcGQiwFqg
	zs1y9tgBPuQ7k+IsC7bRImqGXuWBvmp5pRmDPcCjndbamNIn8t8ak3o8aRMJx6Bu
	0HulAmeeORxk0XuhOJh2NGtQnPOqlUF3sKyEm39/4KIQreKgOqrK1FTjE1sikAwW
	DR0nunTY/ONgLkKRoB4H3DTXOxfDsh+G/Mnheii02SOxLJxPKYvFSIUPGu0M9OyM
	f9sZIw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8gr70-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:13:10 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9525571f5ccso40866985a.3
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 03:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678790; x=1798283590; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=;
        b=HVB9O6AbcKu9ZpHhFekCmKNrqWYWuk4+nO7xhdNXGRPtqBrCNp4PX9s2Ktip2dGctI
         hBAsrU0NmwiUBH6vDYW2WIr2HJJB99diFLffmltzUBBasxyB0UApskoVGz3jc2seJo3W
         jMkIW7XG/yC0DyJ4AOL33quxUu+P+eeOFl9T+KSR9SesHt52Q1Jl5oIfj+vNxSCD/GN2
         cN7cik5P9NHqZ5laVn/Bx8yJNeEfAx99cKhghlWvYz+67WBDgHDlvKFSgZXUPh9J3ARq
         eRj9ktAHhVOVCHLqamS/wbfVXwQjX/tGLeqkkZ/GCBDxpc8tYfBgU9Wi4KLCl0wYi6bR
         hBXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678790; x=1798283590;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=;
        b=nwPAes4GzdVviT5ki081mKI8PBZPvBUBSUP8Nnka8wm2aTO4DpprFOaK4otBLD4KyN
         DTfgQW31ieNgfTSDc7yJJhytHDCeQQVgbHcKePrsOAkEGa8YzomEA1bKwIlmjlUKm+bK
         NB5LW8a4s3S1+D3Am2fhNNjEde5NJzDwaQgXleH0U+9eyRYD4p/yk+foqzL6LeIsfVW+
         F8S5bw1jQHx6iV2gR0VpnWP1Jit9drDIY0jeSXslLZi6JOpO16zn4NGLXvIt8o3RwTp6
         V8ZdsZVmeF4IqAihZJ6QQ2bwFGGtFSAGWcnlou8eSTH7Glj+71ypY74She/N9qc7H+Ih
         x3eA==
X-Forwarded-Encrypted: i=1; AL+hErHf8LT2MxHObjikEidd6Sn8p7FzOxn0Gci1qU6On1v5LNXvav3TgxxsC4YpYDMv9SFyEv//0n5hZ/Xi@vger.kernel.org
X-Gm-Message-State: AB4q+uHjEAbYcczQ9VBJmHHjxeEVzr1fWu1O+fTof6ZbGAdLOq4BCkFX
	HN2oto5RA2QdPbWahQKsD5bOru+IXmywEJa7XQagd2elMNcAVg7reWdryhSNPT7SQL4iVj+UTs1
	oHW2G8KdRe5boVok2pNyOVKSFeEP6ARJbUSwpSaQKXNkbuDA1fRz5c/vXThWwlmR8
X-Gm-Gg: AZFdTZeGdT816jGOszd9x6xzNb5pJnPj0VGnFbKqW7g/D505BXbqzJincu527dIOUwk
	d1JqRQFLeKBxRWAeXom3e9jMw7I9isgKPwEPbnO8ZBsMZhgcptJIsRRGwhlqhnGg7AEsO/7vlbv
	QTEOVylhmiQhKa0WAddARUL23nlrn7ZeyE4EO0BncX3Tsbq/wFItP/jnj8zvzmr4ykiwnlTiAYm
	rppReFMJ1d907y4DbiMuL8zGMihkOttLkYm8xDtCSnte2UyhVaED1+Iqi9LpMoW8xomeFXzpKTd
	FUJQI5Vq3tmItHX2uUVM53Zt8FvrG8e0/Gmb8hRg6X2unBhUloTzRciUjTKyqcmUS7H2f+a+WXG
	nPNlZYnHaxQ7j9wpGt3w/RI9VwUI0lrLWO9ZF2RJ0OqzPEDjpMcX2ZuCvq1+yMQaX6E4wo6M3Pe
	RujP5YuU+wJQPToNo33ULdNbRgel3aNdn/BtD7gW/adpZfueMIxgNDJH7up7SvL1jz6t2YW7og
X-Received: by 2002:a05:620a:f04:b0:93e:c12c:f148 with SMTP id af79cd13be357-9520c421f0fmr149571585a.82.1797678789728;
        Sat, 19 Dec 2026 03:13:09 -0800 (PST)
X-Received: by 2002:a05:620a:f04:b0:93e:c12c:f148 with SMTP id af79cd13be357-9520c421f0fmr149568985a.82.1797678789295;
        Sat, 19 Dec 2026 03:13:09 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27d11bsm4625791fa.20.2026.12.19.03.13.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:13:06 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:12:58 +0200
Subject: [PATCH v4 2/6] dt-bindings: mfd: qcom,spmi-pmic: add LCDB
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
Message-Id: <20261219-sm8150-display-card-v4-2-693ea967f968@oss.qualcomm.com>
References: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
In-Reply-To: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=941;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=bClCjUANdgTExybxvSVk38LxhiHJvTBw2gZJfaKrJQI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJma6Sn/jK83ihYuovif4xL6I44n57VUMij5yq
 DX279FTpUCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZmugAKCRCLPIo+Aiko
 1WYHB/48yxvQ2dxp83HvTZgDZvoq1MBUZ2YirMnirskmxOK5rxsUHcqk9LjNLZKTwgXHL7RgkBK
 +OPXunhBGq3xg2nVWxXR82mQCSa6wXLTT3/34WsnH9XfQZ1OlO2TYkawP6+8ACy4bLWE6jgmUw7
 b00+ggnxHVzt34jBXGPT8fY98whiuEbVT8ilIavnOMgaGdXMdAXzyCJmOaF+7xTuNMF90EKtMHg
 AnwTQQKTWIdLFEnjXJNlpBl6Khn45ivSveG5pOjOg9kTWM0AcTHa7vLcw3h3axJgetXooXYrkqZ
 EqtZRd7gpg/QedyG75q9YemV2GCWohmnwXBVGfOHsrw58ulZ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: nw1kRYa_0J-N99zWu6Ss9j75mmUc1SyF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX9s8TGBG74Xme
 XqRBKGdbnLrpmqqhZKclwqMcmtM0FmBTfFfCmn/k1y96mnFEU3MhCPGr3g3RnbCsdKlaAmntnWU
 lvdu236HyYL4ceJyICih1ooaZK1cE6Q=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b2666c6 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=h4akJDAI8n_uXVjRi4cA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: nw1kRYa_0J-N99zWu6Ss9j75mmUc1SyF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX9F4av175fWcm
 aviWnK1SrQyT6hYT7Te9v5xnMhxsYr3dZf9rrturOzaX6V/ZiM8+jY2RM8WU3EDPWj3KuUEFTmo
 1w/uSecqsNLyTvRXhng8/fDsB8eaVoYQ4x0CDWUPEytnottUCxtdeAXGU49aqmhuJ0uVkbjk+Ka
 k2YEKs6+KfYVRsKdhnogMunUMcrP7atDYPdlypnDhfljf0zItaIYnuYwNxkwbf+7NFpGyVj8qeU
 YQTuYr+Icyatc3s900aeZn6SYi+o3dI1OduI6oakffzUPvpkZBuwwpR7b06vNSzuV6RSCuxpuZa
 KyCPFMNDVfOQdJDE1sE7W3+6mO2GCKTvytCfj2YNeTFV+FkNSZVtoatTvJebSQ0iCIiNOqgKXoP
 i4m+2cF+tioQgf8C1ekh9djoYum8pFirpPyXcnI0YmSi3+pikUyqvHDILTjVXi6Mo3p9GGhzAXN
 zm2rQu/aYSRHk2+tLZw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

Allow the LCDB regulator block as a child of the SPMI PMIC node.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
index 7a889d888383..8f9beb283012 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
@@ -193,6 +193,10 @@ patternProperties:
     type: object
     $ref: /schemas/power/reset/qcom,pon.yaml#
 
+  "^regulator@[0-9a-f]+$":
+    type: object
+    $ref: /schemas/regulator/qcom,pm8150l-lcdb.yaml#
+
   "^rtc@[0-9a-f]+$":
     type: object
     $ref: /schemas/rtc/qcom-pm8xxx-rtc.yaml#

-- 
2.47.3

