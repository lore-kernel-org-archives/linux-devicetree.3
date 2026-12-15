Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354894;
	b=0Ntl8uS+MmBsPzBYGG5XObqYuF//NjDjuCaCfyWRJr31ZVVEBcowmRNa94L2GM1S4qOw
	 gVUSjnewySu0hdJNyiXttMdxd/RKNyN9NEJAEKqYtpIQtnVZdcjUd5g5yM3vBGpWOcYtU
	 34cbqyxiKIgiJfxccUprWBakgTjZECbapu90ZfmTFBgGHeaHA8H4xsw5YBCAIHxiZWYw1
	 x2J0URYYa5oGrNl2Euu/qgdpeH8YLu78DpaeFhWX5Y6BHJCnUHR7x3eMvdI7LjZqiOG2p
	 DxPiswemq+bqckTgB6NoqNJjQeH8Imgi54WmoLsz49FLmNcbJxHc1oqKSWU5mHT1pBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354894;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3T6YGtxNC73jkp0+bWBV3GVU7FxPSVCgxwfo+Uw31Q4=;
	b=n8GsHOLVmp2MSxlI2NlZ3G68jsZ6uXClTM9WKEl7JkH36QR1nhTbQ2G5rSVBDdu9GlP7
	 BDK9YRHeupxI0F3uiz49GvPAs/gNaOKJF0KuBewwPTlVMf9IyeSTNtnuZlX3eOBJXvfjY
	 nAp5wdXAWT2FHbEJTdYSVw3DLQYg2jkYZmBiT95O/iJlK3hQ0iUrj4Gj81YeVo3F4dH99
	 2UzhcPt1cEpg3t8eyf0SKU/tmGUOQKsyJ/tjMmz/vr3LQi7RqNqI+hyZwgl87bxXGU6Tx
	 e/al3hsfGjJjTibCc885YsjcKkdNuLWmC3dALQ+86k+WBHmIPzizITx9rd94H364p2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DwOLxR4d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M8wwohuo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A255606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A255606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DwOLxR4d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M8wwohuo
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwKOZ1406945
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:14:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=3T6YGtxNC73jkp0+bWBV3G
	VU7FxPSVCgxwfo+Uw31Q4=; b=DwOLxR4dAj2ba5eAxwWsRds39A8jsy2HD8cWgb
	HTeZNbrGPtedZ6qm6DCvpe/aFXZUmmKbGxCayCAs2lJ/vvU/aD3MUJPiEBDtOLtv
	C4HhZEibdN/7ZEHLlvyoqO8QDdd+TA7oeUbl8IzgFP9c0KJKg7S4mwYSEU7NYFcA
	Ae/GcdNFVZ7r47qxelRKRM/i59qajav4au3nFvrcF9IuLam86/U97wi/om8ikJSZ
	5OQxPFYYm7BekCI3lOzggJSz/CSKCLR4lzqA28vT5+c2hTGva0K8gSMon3HIWgb3
	eMg55HFDqR+/+z9aHFdn2KGvbnqLu5EEi+UwXzGn/QO2dpOA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0b1q0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:14:53 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2c7428eb2so145593137.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:14:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354892; x=1797959692; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3T6YGtxNC73jkp0+bWBV3GVU7FxPSVCgxwfo+Uw31Q4=;
        b=M8wwohuoSTB4iidDNeGHXveI9yRsNQXJMeJ9TXVum/A0paWBCbO9LALK0Pu0db7D2g
         tjjQsDSE5/QdFCQLzLRWwyxU5C2AZbSLS3K8WQ8uESCuWgx78K0wUyfQXrWTcPTrDni8
         l0kMK6T9OGajLEMflxQbUdeZhGxtwCUsF6tbeiUfl3ikX720kyRUTMx7frgOnkWMxRay
         nUukBG5NgBmuKxe/wwccb123v6dQS9vmpp1/cJ2h4bxCYnLNiRzMdbRlqEhHPl2G0J34
         33vWoVzkdbFh1x2xA7A4GLq2fxL5nqHgjCWRGdADue34BKqSBcJA/xvcFxuj9HNL/yBg
         ZF0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354892; x=1797959692;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3T6YGtxNC73jkp0+bWBV3GVU7FxPSVCgxwfo+Uw31Q4=;
        b=ewzoUbWQETdccdU9uYIO8mOnmO7kSQxdFEO/Vc/KsXMIITysgcPAeFvLEDYYHD0C+B
         UxUIeazipNXXsz/zL930i/Er5iDBW950SVkjq2MWDHGHzd+Ea2OQNXGBFGCnLPFxKgHr
         fQ7urHmNxG9ZBWY0pFg920Sq/Gpbwd3EtHe7mWpkJBBbziqjXuPGF+kB7nJdClxB1EqU
         PJPFIlHlt9avx0bbmeFHN2cENVGGIKtY4ZoNUlMwUKgv6UCyRbxhts/accugqmOTB/zz
         dzm4Q22soSvk/v8NTmR7F4itqWOic9v97WPCpcXcSVtG4reBb13qS/hPt34rGGq5CEb7
         +CMQ==
X-Forwarded-Encrypted: i=1; AL+hErELvQKBxmK2xWkQ52VLjwuIBpAzJge0rnYqFELmiTGVVStLUQRmSK4iLU/Y+cryVZZC3JT4ySHYkLV0@vger.kernel.org
X-Gm-Message-State: AB4q+uEkrW+TOKmircAF53MJhlXJfrxnzVpd6Jq9vAzarAg71WcolOrW
	VLxaiigN9rJ8ZB3nloDR1km6LLLB6psH5uEXBESQksIt0p4dVdLdtJT7l2+HP22RmIYFxE0LCIo
	Epa7k5AId/H3G1D+aTe18rcY6ywbnmUiwa6Akal/T1rgyuHspgHzxJAIyqa3SCRba
X-Gm-Gg: AZFdTZengvT9k0YWrl8n1nCTnTScU6cVNJ3obZQY68gXnOD73XmE1qvfri8VjTqnffg
	BTRdA+jQUXqKghuNpTkz21DU2c59vkhuzLj5sOE3AdVvvVQpyTpVtxsqhtlyAZiiX3rhHsttnNd
	qZL4hx7Egr5Za9Ul900Yc2mbF9Rgz1P5sBq7nHNlIE3KOwjMkvHUrpFzv4Runw9IDiKBq521bpK
	LtQEi1Oh97IXd5988jlfEGQJOotWRAQUCjhdDizg0IIY4OIV5s/KEGf9w5qAhahAMEt6ZuXK0lF
	W/lEVsLXMw1Ft9BrC8v4jTUyN0VvI2b12vQMgk57+Gysz91Z5LS0UP2oIEiO4P0qPZnflcYPm9U
	gE0zMrSJYd9GY+unHJskRgDa6YuJrY3Iep6EzzCQNgDmda9UIaqfjYEEmPxzyieaZlh0HG8UkFq
	uI0Hb2MVW11BMwd4+F87ab4FGcUSAUQHIUUr/NRaeg5ovmA2G3QLzhsq2xu2boBhrJ/awxfUyP
X-Received: by 2002:a05:6102:809f:b0:7db:94a5:9bce with SMTP id ada2fe7eead31-7dbd0391d49mr64832137.17.1797354892273;
        Tue, 15 Dec 2026 09:14:52 -0800 (PST)
X-Received: by 2002:a05:6102:809f:b0:7db:94a5:9bce with SMTP id ada2fe7eead31-7dbd0391d49mr64812137.17.1797354891731;
        Tue, 15 Dec 2026 09:14:51 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.14.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:14:50 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v2 00/14] ARM: qcom: enable USB3 (DWC3) controller on
 MSM8974 platform
Date: Tue, 15 Dec 2026 19:14:38 +0200
Message-Id: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAH51IWsC/3WOwQ6CMBBEf4X0bEm3UGk9+R+GA+AqNUKlS4mG8
 O8WNPHkZZI3mZ3ZmRF6i8QOycw8Tpas6yPIXcKatuqvyO05MpNC7oUGwTvqtClyHqjOuFYGMqO
 0gdqwePLweLHPre5UfphCfcNmXDu+CY9DiDvjL9ZaGp1/bU9MsLp/9ibggkOVFwiglZL50RGlQ
 6jujeu6NAorl2V5A0AJPIjWAAAA
X-Change-ID: 20260810-msm8974-usb3-8591395891b9
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2986;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xtphT9ZJ7OOWBW3JH05ayxewYQj1psZMQMcBBuruk5o=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7ZiaQNToSx35MLQ4PIrbuVPPS6vVY9jOFnt98pTsO5N0
 vrdQo86GY1ZGBi5GGTFFFl8ClqmxmxKDvuwY2o9zCBWJpApDFycAjAR/xb2/z5Js5Ub9R9dbd7P
 oig0Yd5j8YZjNaUPNd8XsCV/us0a8uDFHwcheb3T30Wi1LeeWXBexkRlFnOtCEejvXBZUJG2pfT
 8h3qh86Lf+H/LCjJ4ZBi/PuuVpuwFY+lXKyo9q53239Fa9kp+2wWhFOsv9R/nX2Pi/JeTJ/3TXW
 tHlXadYQxLe8o2XakVU3ZETos5qFbfMjfWo+Ma3y/1JykeotdKF87ILZRt1z5wyfPvpYuSmmtnt
 J9oYPXbs13t/azWtH5L1ktaIT5KQIcef/TjuCq/9PuF2qZHr/919g+83CRbLXhRpJKJfXKNuGff
 iROnuye03ru7kPkwY9UtlV2vZ883Z/576mp6WmIlszAA
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX4eZfOzMoTswf
 /Uj588ezRHw871egSh2eEAB4HC8RykfAuoLg7FvieJC1PJlP9msHKv5MXgbg7Bxi9PItmjVNQew
 gpsmjQqfBlzNOidEk7hUaqfkVW/rdtFVzZzw7EtAhAa+9j/AJ4K5+ZgVjqYN57yKpp8tGb3qVEi
 LuV8rovDklwr0pCyVjq/kriWzCq1k4tnyjknnIdE7aKS4hOezcpyfwpMhw76BCioEQFjGsuvzIm
 IGUTlHTufWf4kE4w+E+bM3rQLSLK4tf5k0Qm3nZRkQD2nDQ5qqhe7Hnv9pceURbM60pB+n9grzH
 3fT6kVNrVGqOAGK83paC3f2uqPv3rXYeIQMkEfPlo+ltWLybM+M3BsPHppDKUpQFfklcDv0W9+V
 j9Rpiwgpa23F5haODw+eBXGbeuMYNOIv5gQb5RicXIJIZQOXGHTMJ20lIUwHZtXl9a5LZxcrV6K
 GMtV800NGk/Xh3MoMRQ==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b21758d cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=BZTAo4Ok7zK7zmiXgmoA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX1E7L1eezTKOy
 gMig0coqynXl0vx6ekhh+uk2ZETI1bZCMIMSo3q4gDrCVQT/GA7noTQwVAnueeq8rMIEImcchrI
 SJU6YMY969N6oZeWOIoVPCT7XA9Rz98=
X-Proofpoint-ORIG-GUID: ouNU2j7TRB6HpVSo92b5D9E_pCCCSx_T
X-Proofpoint-GUID: ouNU2j7TRB6HpVSo92b5D9E_pCCCSx_T
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150068

MSM8974 platform uses three different USB hosts: SS DWC3 and two HS
ChipIdea (normal and HSIC). Enhance qcom-ipq806x-usb driver to support
HS and SS PHYs used for the DWC3 controller and enable USB 3.0 host on
the MSM8974 platform.

Several fixes in the series change the values programmed into the PHYs
on IPQ806x as well. They were tested on the APQ8074 DragonBoard only,
testing on IPQ806x devices would be appreciated.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v2:
- Rebased on next, dropped the applied DWC3 binding patch
- Used enum for the SS PHY compatibles (Rob's bot)
- Added separate MSM8974 HS PHY init instead of changing the IPQ806x one (Konrad)
- Dropped duplicate define and forward declaration, used GENMASK (Konrad)
- Stopped writing LOS_BIAS on IPQ806x (Konrad)
- Programmed only the PARAM_CTRL1 fields set by the vendor kernel on MSM8974
- Kept parsing the old tx-deamp_3_5db spelling, updated ipq8064-v2.0.dtsi (Sashiko)
- Added fixes for TEST_POWERDOWN, lane override masks, clock leak and XO deferral (Sashiko)
- Added CX power domain and required-opps to the DWC3 node (Konrad)
- Listed one item per line, added blank lines before status (Konrad)
- Dropped review tags from reworked patches
- Link to v1: https://patch.msgid.link/20260810-msm8974-usb3-v1-0-1a47e1185524@oss.qualcomm.com

---
Dmitry Baryshkov (14):
      dt-bindings: phy: qcom,ipq806x-usb-phy-hs: document the MSM8974 HS PHY
      dt-bindings: phy: qcom,ipq806x-usb-phy-ss: add MSM8974 SS PHY
      phy: qcom-ipq806x-usb: fix the SS PHY TEST_POWERDOWN bit
      phy: qcom-ipq806x-usb: power down the SS PHY on exit
      phy: qcom-ipq806x-usb: fix the PHY_PARAM_CTRL1 field masks
      phy: qcom-ipq806x-usb: fix the SS PHY lane override field masks
      phy: qcom-ipq806x-usb: disable the clocks if SS PHY init fails
      phy: qcom-ipq806x-usb: don't ignore errors getting the XO clock
      phy: qcom-ipq806x-usb: parse the tx-deamp-3_5db property as documented
      ARM: dts: qcom: ipq8064-v2.0: use the documented tx-deamp-3_5db name
      phy: qcom-ipq806x-usb: add MSM8974 HS PHY support
      phy: qcom-ipq806x-usb: support the MSM8974 SS PHY parameters
      ARM: dts: qcom: msm8974: add the USB3 controller and its PHYs
      ARM: dts: qcom: apq8074-dragonboard: enable the USB3 host

 .../bindings/phy/qcom,ipq806x-usb-phy-hs.yaml      |   6 +-
 .../bindings/phy/qcom,ipq806x-usb-phy-ss.yaml      |   4 +-
 .../arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts |  61 ++++++++
 arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi      |   4 +-
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi           |  65 +++++++++
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c        | 155 +++++++++++++++------
 6 files changed, 246 insertions(+), 49 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20260810-msm8974-usb3-8591395891b9

Best regards,
--  
With best wishes
Dmitry

