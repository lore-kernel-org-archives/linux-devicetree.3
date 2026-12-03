Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796279851;
	b=37PDIXZkT6tMKKTAX4pUavYDdPbK2YQQ5mGyC+6v5qzDVm55da8MABS1YXfPn+ksXqQm
	 V2YYOoLNtIkN33YGYQka6X4XtuWGCEUWDFdU2ZWzUUOFC9NGNiSFSJnU4ChbSgCJb3PNk
	 hO4QvGJEn5GpTD2tiklDYzyilcHlRw+D5LehmxnBlAus+UsWm6od10iEUqk4VtGyKEgLb
	 8y96Bm+uKCbzrJipN6yv30W5/MqhbVEpXicUh/fmCBWoc4bmvzuGC66vGZxkU6OzGoiKe
	 43IfMZHun0xrZQu5IipjOtRbe0z0ixyhrtdYoZWajjcVwaE8UQAW83/5YhxDwBbipYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279851;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Q9zwdEkJfgrs9XGdBSf1RcXPC/KPjRdxxr6fOk7XPqQ=;
	b=zwX+eVpUtyI+NU4VFimm3vAR4d374mZwFNGDVHVRuPH1qwZuXVKZ8RiI3zjKvqYfmqWg
	 8a1jUfD9zWINYi7/VPUBq5N7RONQd5vgogg3aCglzkpl0Ddc5lAnqmZ4cO7P6TXjZ4irA
	 Qn8rF0BJJewY52kzMFir/uPkHWmL6WRGfGoe2HG1Svywcc1HGXg3JVw2ReyD5oCJ5Vh1i
	 NJ8uXADpc+HEM01YEUSfKI/+xwV0EvGbileIfTZDf0TfRmGbm23nCcBNNNx7vBHu3h6dz
	 JTatVy8fNBomasYIegw3NtrkzOQZ0cT9UO0HxMjdlVgmtqA2PvJvlZTVNzgf9cebb6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BvTr6bJC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QmrIMKLx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89FC8606A683
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 06:37:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89FC8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BvTr6bJC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QmrIMKLx
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B354Wd52611469
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 06:37:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Q9zwdEkJfgrs9XGdBSf1Rc
	XPC/KPjRdxxr6fOk7XPqQ=; b=BvTr6bJCDpNFForaw0V9qhHROy22abMHeH3ybr
	koxAt46fcTxJVHqDcBqULJl5cYEjxDswlE7Yeg8EmsDFRAxClYgQt1Tq6LhC+9MI
	BXoSHNDAn8PDbkbgbESZJ17HiISmRSLz+FAQHiXpTs1xA1RvslD3q5QWkhf/xs4X
	dix7UANoIuiVhFo3sK6N/VJcnLi5zTE9rxls3v6JO6ggrwnG2nBKgNaH+q+phaqN
	FGpsQ//xl4U13NRUrZkqKHZrHNIwai9N0c8vzJyvOlnuVnb4+FHb7F+fldpZPdRx
	VWiiJQQo5ju6z6ZWIs1KjSz9T70bI+ElbU/EMC8a+9sp8Jng==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y78c2g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 06:37:29 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3846d5f54c1so15244373eec.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 22:37:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796279848; x=1796884648; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Q9zwdEkJfgrs9XGdBSf1RcXPC/KPjRdxxr6fOk7XPqQ=;
        b=QmrIMKLxiiMx7qtZDYShrXLFp8STNY92mLIRi3uE65Y1NqwgWjPmhgJ6dNYAyzFQY4
         WRou09M9M2fs8dmH2VnCBfjGOPNgmYKKw2NtCNd/DDNFbpvR9Vvm51WTE2xqdz2EX0Pj
         qzobx3OqVq4iIpWLezIBZHG7qXCJZK+gwiK841G4IruuTAUXnFHGX2KTn779ImbNiipv
         zI4T78bogtHmww+szBCk85H8ZsL0BBZO+pEaPfBEuklcfgByad0IYVDusLkD5uhxpfbk
         dtuQkpcOrdBcvWQ0FCtqagtT2VTw1rXL6ww/pSEclqUfPmKVlVl1UBd3Ak8rLTMmy2hF
         EJmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796279848; x=1796884648;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Q9zwdEkJfgrs9XGdBSf1RcXPC/KPjRdxxr6fOk7XPqQ=;
        b=0LdgKcyvL69GiR2oGDxV7F9uRDCKY9b8i6g12LvtQXFClgAAXmttk9pfjIFu/u9oS1
         1bY+paZCsbnu3uMv6ejqHQ9bQCndg5oQsAq5u08ckckUQZqAgN1G/2AjfZ0jwKgJUWFJ
         qkm4fLaKPaFnVv8CUdOWvTrKy8y0SvpQ4C0RYxwUUwhfG7i1rZT5k6m+WQN09+8wK+a7
         1/S68azWii9+IPVgrf+nlJRTNjnGQG34CP+t6FyItPstFaFKo1Yq99HXLvvBd/cNtQYo
         t82N4gp1QXF1a6ii1Nz4qCiCLTQDoMTwyrnITRSRaVxH9tDdhkBlvviDwivZW4PA/vKH
         Mjjw==
X-Forwarded-Encrypted: i=1; AL+hErF76OhSTaO4FCen9qN5sdK4Orx7MR1N225/S5vL2lPDpZFJTuTFdD9uH7qR2kkCutQHYfEXsZCzRcGV@vger.kernel.org
X-Gm-Message-State: APuU4Z8CmkeaIp7pjpwQzvTQArqgIoB81UbFGxcPp1Z/h9hVkBrqM3fB
	XIXU2e+ED/+QxCRIPXkOwU+0DaTSbvNFR+uKiHmjYA8nxq4BeqvERlsI+Bnitcu2HE//yRkcdgH
	c/PNwcf5I07S9WZtZPaV2RSXHv7ccQsyB/LxrhbXcFKxIGrtmE1H3l8KNI1xwcBE8
X-Gm-Gg: AZFdTZc00LUS1fnqRy93XImhwoQQbpGlH48Qo9RaxvuCWdfqV29JwyF30mPl8TCOiub
	qUkzwgxD1xDUdUadZkinMIpH02NTgPL5oDDKs30rjqSTySSSQYEJCDkyGf/Y237FbjZxjVtQd6i
	9NqrzvkwahlJvEJ2LqonP2FWWfcQSrZ7fnJLX2MoT3eveObrNrATxCoHJbnO5udX3gT6A8zhq58
	F8HgP/LA53T0fGdxpyNJBMvU+QJXvoyiy9PrcH6dIgnf8EamWxHbcpcaclxSBaW9+C0c7d7JWQg
	oDqZxTWjjsvLg2+OEUxEISMMh2oGOUzJJqDOnIvn892wIyM8j9rH3o6/F3MYM7h/hSJJSeQmCGB
	Oyf8mNxtkwt6jrLHjNFcYwsxIYrOxSkNFgeF4SWC3xcL8/XZEndMqyjhxVIHUJefB9qSCcD+meg
	hWf/+cBH+Sz+O6knATX9TCJE2loVyvHWzkpUzvkoWEUm14aO0xkz5hKGr8F7cD+/JnO//WS/0Fq
	AxQNRbJG06C
X-Received: by 2002:a05:7300:fd0e:b0:387:422c:fe14 with SMTP id 5a478bee46e88-387422d0704mr2066807eec.40.1796279848335;
        Wed, 02 Dec 2026 22:37:28 -0800 (PST)
X-Received: by 2002:a05:7300:fd0e:b0:387:422c:fe14 with SMTP id 5a478bee46e88-387422d0704mr2066774eec.40.1796279847872;
        Wed, 02 Dec 2026 22:37:27 -0800 (PST)
Received: from hu-kathirav-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm85547502eec.0.2026.12.02.22.37.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:37:26 -0800 (PST)
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Subject: [PATCH 0/4] arm64: dts: qcom: add reset to SDHC on IPQ SoCs
Date: Thu, 03 Dec 2026 12:07:17 +0530
Message-Id: <20261203-ipq_sdhc_reset-v1-0-eaf221188ac8@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAB0OEWsC/yXMQQqDMBBA0avIrBuYJFLEq0gRGyc6LqzOqBRC7
 t60Xb7F/wmUhEmhrRIIXaz8WgvsrYIwD+tEhsdicOju1qE3vO29jnPohZQOE7GxtUfEOnoo0SY
 U+f0bdo+/9XwuFI7vBXL+AN1NxWVyAAAA
X-Change-ID: 20261203-ipq_sdhc_reset-f081430004f3
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX9PlYuifJ9Tv+
 xGk5Y5jluctZG+ngwNTWQjAF6GQB2AUe5KsvhnSyR1r12vg3KlGbI6uHhYJCNb4QhfgpuwsUwa3
 aplxDXG5kxbU91usQmMvP/id7e9rFp//GQX/amLPrttTKKu0yy23DLW1qivANGBoqsaeQwMEOLO
 oLVQ+pT9xKM7esk5B69L6MxvZ27LIpsnB5WH54RQh3v4t61iKaZaMM46Czy1FHRt9ps7cc20oY+
 /TahNsCcslv+ATeFR0YQXebGdGnyjQTOOBo+Rqd/MW0oJpCrTJfLNQArQsLbkRG/ZBtQNmoEd++
 p6Ewbk1BNQxqSDkouwYIke7A+SkOGoa2G/AZCw7dAul/3OmPTGeLdpKvP6rfDEevX7k/G/AmiS1
 pJuERvcVGaqKUoLbG62IF+ZsP/XgcI0PXZAr+FxZ05e/N7K4KBkaObv1vJtpWqODUe+1sSyJAkI
 r7c2AlfGZHU42DvXjag==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX/eSJKC7+kEzN
 rbVGvs+dMBdcpBR5Lo8L/B9Z/X5WH48dpzjz1JSfFVY1guwRChgzY6ZCX3FDnaE+rG9Og1RflCm
 fD/TalpOQ2lst/SAfLqTvZnDNhLbpN8=
X-Proofpoint-ORIG-GUID: aJGT2s593QHcurxOyx1-mathRq6F8sIc
X-Proofpoint-GUID: aJGT2s593QHcurxOyx1-mathRq6F8sIc
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b110e29 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=O7VBDSSIh8kuOgr9S_sA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030026

Add the GCC SDCC block reset to the SDHCI controller node on IPQ5332,
IPQ5424, IPQ5210 and IPQ9650, so the controller can be reset to avoid
timeout issues caused by the configuration left behind by the
bootloader.

Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
---
Kathiravan Thirumoorthy (4):
      arm64: dts: qcom: ipq5332: add reset to SDHC
      arm64: dts: qcom: ipq5424: add reset to SDHC
      arm64: dts: qcom: ipq5210: add reset to SDHC
      arm64: dts: qcom: ipq9650: add reset to SDHC

 arch/arm64/boot/dts/qcom/ipq5210.dtsi | 1 +
 arch/arm64/boot/dts/qcom/ipq5332.dtsi | 1 +
 arch/arm64/boot/dts/qcom/ipq5424.dtsi | 1 +
 arch/arm64/boot/dts/qcom/ipq9650.dtsi | 1 +
 4 files changed, 4 insertions(+)
---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261203-ipq_sdhc_reset-f081430004f3

Best regards,
--  
Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>

