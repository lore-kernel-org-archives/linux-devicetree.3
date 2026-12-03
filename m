Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314920;
	b=SpfmUhhEYk62NCAd7Ej0g/iKKvUhZgw8mWVNzzaCPVk8nJrhKEpaQx2tVi737YfbWfTP
	 wqLjLuyxRwuHS5KrS+ZqTfeiS4cU6TqVGwIZCGoJ1Vaj1ysTsd1Mw9PtaUK1F0dYL8s/D
	 ebZ/+x5359NTpMYncaFkpOhO8r58O+XzfCxDntQ4gT/e1pnUuv5P48KCr/gjNMVIjaezs
	 kcYMvw4dMhBta9iUni+tk73et2MT/TdhlYLX4KqXSR5DNQhikUNLiwDCBApjjsq+Cncv1
	 M0f5Wn7TU2V4ZNhEHd6i+XFbWGtsRQeU09KITpI+RfVx0FZdGVxTtmWSoFPGWBsk4Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314920;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vhUhg6PL9HSEFJknnCQS2chwzhmuVxiVm6FmwKPSb40=;
	b=xWohlfS83TSn5vVdfv2N4pbwRVp5CSdIAnVKSgLU7hqclood70Ts1cPYkdimDIZZOMP5
	 sdK5/3XMO/QsIetz7hv4nOkKFHiTkfo8V8NesvvzRhhp4dbBBpYGws/igsGATNZ/odv+O
	 Es020KYybtUgPx1Oz/YxV9ljbQoTS+rvvjR2i1kdKpK3z6ppHCYJdD+gQw2+UthTFlgU3
	 A7dJSJ2/q+1NF7YTc+Zhx3sAAXjfKPk7lX2UVWI2xNY/orMXZ99SlT9eix/ZRDBsCl7RK
	 aXvthaFOLFz6JC694u00SsYlahsyYLQ1edQzD7VPoNUlM/jYKqscCr9laeRAm529hiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y7eoHWcA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dcnTcZ30;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E0E9606A685
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 16:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E0E9606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y7eoHWcA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dcnTcZ30
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmTB11101249
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 16:21:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=vhUhg6PL9HSEFJknnCQS2c
	hwzhmuVxiVm6FmwKPSb40=; b=Y7eoHWcATU1k9HK/dxQgqZo4ci558V6AkOHRjC
	cEGSYlwV//BEYt3A9TjRIT4xGTo3xVAOwXc6j00z+gd6Bb7o4c1vtPDEDgG+mQIM
	Y7diZwv4d/9VcO+e8AIQHP2YzVGerpM+KrcP1juhcginIOtWVE0VCXzT98QO2JW/
	ndM9v7j4ogNOF/YtRRWtb+6YoXlyVCXjikC2X6D9VXSK1KSGIG/gjJgOelGk7W4Z
	/Y9tzJVDlFcdX3qrZgNXdbDuszmu4fExiHcmwiX0/bv8N4TZY2bg6jJg1dY7wKHF
	CnswCFul93Fv4eivcB29EXya+coLT9y6vi1z4aHYpcuKIYjg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqjnkd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 16:21:57 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8a064f294cbso11542209b3a.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 08:21:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796314916; x=1796919716; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vhUhg6PL9HSEFJknnCQS2chwzhmuVxiVm6FmwKPSb40=;
        b=dcnTcZ30E/td92CTnuYDLZj4qvIZUxk2Yd0zosfLEKjxb/Th0M2iSEBmGHQhV4ga9Z
         VrN3uvLoMFwM6OoDfKHgnsBn6jg7zBfHg3i05KyTnJTHBhL1teLEAVEbxnk0BOGtgDg3
         Lvqr1sUwng6Pqqzo4FHGPI/9AVM0o/UIitBgQ0wfH8RnHYkDRSU3OUHHsOLOo6l7ZTWr
         U52v5M2m7hgHAZmMaovPgJsq70RyXbVqNWbam9lcRrYQ1qWU2a4NgEveZy0K1jKmJSq6
         txeM4eQ1qEiWSb9ZpUnWtBcN1bIvao57MQOjKCMHGPc/t/rnRoMXTqoLfrhupeUlUTvA
         pc8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796314916; x=1796919716;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vhUhg6PL9HSEFJknnCQS2chwzhmuVxiVm6FmwKPSb40=;
        b=D2BWdcJxU2iSukwxkcsIC+iYa3KfTMtA2HXHhTiYXKiMqoJv65dLCQQQbKZoX+IO5P
         hxWJeh025nt3V+bw1mjUDfYzuotdvEpbHGH55sFPY75u0TCYatukC7hEcPSpWCLg8OsN
         SBKT5JeCYjWCB87Nnc4L95EF5L4IvTsBpR1PKYn8lqVg/2q2baG01hMi3o/g2q7kgIcC
         ZnCJ1cw7c+Li1W1UH/MuolcxbVmdnOABhMBK711FfqTcRpQZ2ADbvq37Yw0hJU2VsAXQ
         nMZzflvaxujSbagYtKYVL26x3yjQ+M5n+3C1Tbu71aLN+VkheUDV69Ft7UNv5ZMvwpKO
         ZIPw==
X-Forwarded-Encrypted: i=1; AL+hErFYONSsroWSqbdKv394PodgS/DQZQ0TX8ioK32oUazYLsQcvjjxBcB/9v9KGhLFsGYdHyhmAWFjrVP6@vger.kernel.org
X-Gm-Message-State: APuU4Z8v/hG+YCU61Kaum1I3Yp6auWrjokEYcgXJMXXMdVcqQ3hB9bka
	oNxttwzx/oq3GTQsePjufOj57ClBYTAJ6oQ3x9u66IneHZOsZmJIkCc41Cx42TP8sMSxSgMfqvr
	kAAk5USxoeLTLQpa7bU0xOc7RSMXywGpjF3mla5XpRUd8CbKaugvPYS29TeZT+NcE
X-Gm-Gg: AZFdTZdvmGoqYLTpvd6jjya//li4vexJYltWjoUnt61wpmOXe/dyl/+yi4VRZtEIvqq
	rNKRmf0YQj3R0hJsj+OKaieVAqQKoy1V1aeTwVuAYJ97wLL15glhsxptJ6Ms+TzTX/MeSSwx6Wq
	8QYheON8zpHi1IpUdQADEdZgmnvEF6CgeNKyKI+vnu8GexmyJOlIJC69oY3Pj8zh06HaDTAJT1d
	h7E4KbFOpDZOuzUJ2q8tmPPNLkc8Tg2xG0in7neEO0ezie6L1YQkcgCaw+iaBBNC1HTYHwBCPK6
	mUdxOMWgJu6nkhX7ejkTZmyDBX3hHN/yrLNv8GT5EhzCf2D1fedEM5hHdEAjF9aME1875aawAa8
	X4WoGEp5HUWoR/OpGGqax4IuTDfDqik3Yj4uBXTNxsHq2CiKtWZhdG8yThSP4DhQjmWVY7i/oNP
	r4hadx
X-Received: by 2002:aa7:9067:0:b0:8dc:f1e8:5c43 with SMTP id d2e1a72fcca58-8dcf1e86a94mr2357371b3a.35.1796314916315;
        Thu, 03 Dec 2026 08:21:56 -0800 (PST)
X-Received: by 2002:aa7:9067:0:b0:8dc:f1e8:5c43 with SMTP id d2e1a72fcca58-8dcf1e86a94mr2357325b3a.35.1796314915699;
        Thu, 03 Dec 2026 08:21:55 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077a058sm24180362b3a.8.2026.12.03.08.21.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:21:55 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Subject: [PATCH v5 0/2] media: qcom: camss: Fix Glymur CSIPHY topology
Date: Thu, 03 Dec 2026 21:51:48 +0530
Message-Id: <20261203-glymur_camss-v5-0-960a6030ca6b@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAByXEWsC/3XOwYrCMBAG4FeRnI10kmliPPkeyyLJNNGAtZrYo
 kjffaN72FK2l4F/YL75Xyz7FH1mu9WLJT/EHLtLCfV6xehkL0fPY1MyE5VQAJXgx/Oz7dOBbJs
 zBwpbGdAi6sDKyTX5EB8f7uv7Nyd/64t6/1ueYr536fl5OcB7u6APwCseyCkwgbQEs+9y3tx6e
 6aubTdlsLc3iIkBcmaIYjhwWtWVIY24YMipYWaGLIYG64xShEBLPXBiiHkPLEajG6cx1MYL8Y8
 xjuMPTUvb+pABAAA=
X-Change-ID: 20261102-glymur_camss-1cf83f4a447f
To: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-media@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Jesse Casco <jesse.casco@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796314910; l=2306;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=6jpRQypWpKUlnSoKT620WKUGQ58B5RE9Axi1kmMxpW8=;
 b=GlrvGAG4Ug5ZPkJXpaY9+cH0nna6gwalnHpFn/OkIyIdwetO66UEk214/SWtdBBgreNmLOXr6
 sg2Xkkk/uNqCZJbiqF7zzrLV6nnRnK2WYyO1JJegWDm0X96QyMzImvK
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NSBTYWx0ZWRfX8OgFUWgIv8VX
 NlBgg+a86SlwuF0z9fKMClqsrXMLyI3YddgA5VowoZBjnfFJ1s4XzHVGewi1v4qcv9lj1FLgkeD
 QcrQKU23Pnm6ShxvmzrbOxY+KGLwl2IyZE4BU0pKx+l0jKRQQKLc8Bip1Lt/fw2Ez5sKQ/tZni3
 QsRfEbkrqUjOBWkQI5KMVAlanKQjBcH8XK9MzrisDO9abDZEPRhQGNYGNx2gw2eANFNRep+wWIv
 b6+K+P7cmMXNp/+PHjv1PNftM1vU4V+WvAYhwT5HqnY7K9zG4phIFhFE+wLkTEY1Zg6gCCq8yhZ
 ahi1Ji9V5rPPfRA9M8fUD8CXfMLR5G3I15r2vcAQ2+i46DMDEGxlKT1ZeZdYMWU9x3Tb+Q5svw1
 BLQu1yTavheHwnetHcP33V7+1jsrRH2mLqbWUiNTb8oLZdhlw1rmJthEDsD73zMBazo2KdLFRP7
 JJKv6PyWqiR0Jqne6tQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NSBTYWx0ZWRfX+TIfHW13s41X
 KRrEu+4pUHD9Xs7caY0ObkUozqdc3k/lc9gv0OhxxbJyXhyVJsnih/0Y8g7v9EGvTAKPryQ2gIu
 6RkVkz7GYW/bxGPRkb7EzlBqtT1RwNY=
X-Proofpoint-GUID: qbTud3tr2VfNn8vZ1DiY_4U-gjDJ1VtX
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b119725 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pK6S4gnYQHT-astzFysA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: qbTud3tr2VfNn8vZ1DiY_4U-gjDJ1VtX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030065

Glymur reuses the X1E80100 CAMSS block resources, but has only three
CSI2 PHYs instead of four.

Update the binding to describe three logical CAMSS input ports, and add
Glymur-specific CSIPHY resources for the PHYs present on Glymur while
continuing to reuse the common X1E80100 CAMSS resources.

This fixes the Glymur CAMSS binding added for v7.4-rc before the old
port@3 ABI appears in a final release.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
Changes in v5:
- Rebased on next-20261202 and resolved driver file conflict.
- Collected Reviewed-by tags from Krzysztof, Vladimir and Loic.
- Collected Tested-by tag from Jesse.
- Reuse Glymur CSIPHY resources to CAMSS_CSIPHY_RES_PHY_API(); no functional change.
- Link to v4: https://lore.kernel.org/r/20261123-glymur_camss-v4-0-d7db74f59e22@oss.qualcomm.com

Changes in v4:
- Rebase on next-20261120
- Add Fixes tags and clarify that this targets the current v7.4-rc cycle - Krzysztof, Bryan
- Rework commit logs to describe the ABI fix and Glymur CSIPHY resources 
- Link to v3: https://lore.kernel.org/r/20261119-glymur_camss-v3-0-71ab966c41c9@oss.qualcomm.com

Changes in v3:
- Clarify the binding ABI change and why the old port@3 ABI worked - Krzysztof
- Explain in commit dropping port@3 does not affect in-tree users because
  Glymur DTS support is still under review - Loic
- Link to v2: https://lore.kernel.org/r/20261113-glymur_camss-v2-0-b1b76509c744@oss.qualcomm.com

Changes in v2:
- Rebase on next-20261112
- Use logical CAMSS ports 0-2 in the Glymur binding example - Krzysztof
- Add Glymur-specific CSIPHY resources for the three available PHYs.
- Link to v1: https://lore.kernel.org/r/20261102-glymur_camss-v1-0-fcb619fc7319@oss.qualcomm.com

---
Nihal Kumar Gupta (2):
      dt-bindings: media: qcom,glymur-camss: Use linear CSI ports
      media: qcom: camss: Add Glymur-specific resources

 .../bindings/media/qcom,glymur-camss.yaml          |  6 +++---
 drivers/media/platform/qcom/camss/camss.c          | 25 +++++++++++++++++++++-
 2 files changed, 27 insertions(+), 4 deletions(-)
---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261102-glymur_camss-1cf83f4a447f

Best regards,
-- 
Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

