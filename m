Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798182555;
	b=H1Hdo2xDp5K4EO8P9fcwRQUl57ASOhwnGh5t8I3lLsMcYj33ILCjjM9A59md5npxprsN
	 NnGNiOzTTnVBIbPLC4h+m7rjcSHJu19Uo1HkpoUFI89mcRtazj5Z5K/sFetH/YsmMNJMf
	 9K7BlmRUSYKa8URGpUpSTbAbopDJJfqwgE4Uy16nOwiaJuwI1zJst982m0RMrfimzKgTV
	 NaBVJxTfPaCGVCXZcuhYS/Hd+9sV1SaeArI2GvkzEXaw+3HfR6x9IFCp3Ff0lmqMQeb0c
	 XaELypVt/7pm7iBsibESAse2KRfeZ+qMiO9UxFd64Pvz/BxOL1/EtGdmfpOGpw+jxbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798182555;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9mC5Qxj9dkBL9HzDWhGR1z1txkdK9mhCp3qGFOm/JKA=;
	b=P6M3Jh9puvUesmhQoNaXO6Zq9HQu+JPPWduO/6UeQm95ixkcqsoLU0DzcFOgCj6pZIZM
	 agK2p6DGDgfEXKt00as3X8Yl8ocuEgGFSUFzuJGR0tRY5g9rvRIny/w+pWit2MpfLzBFg
	 JtsYNUNnpEP+JYq0rlWKBpc7GTln0/ZJVm3uRCjEbs0+443muQpxlSoMTSdqVAIWcvDLu
	 mPxrnQPBK/I6tBRIVgSIWI10dblBAdfWegkezKZBkg86yKJqYTC/C5vdISjpY/sYwsxVr
	 gvVL2eKG3NCQTBm9COGE0USuHj3G7k/6tpUWj4IHmv5JJgsgesLkyhvsZ5E5LH6yZKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="gBf0U/df";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bs6395u7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13199606A31F
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 07:09:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13199606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gBf0U/df;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bs6395u7
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP6Ivfl3733010
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 07:09:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=9mC5Qxj9dkBL9HzDWhGR1z1txkdK9mhCp3q
	GFOm/JKA=; b=gBf0U/dfdfM/mcDyIhcAry/QE0aNUXDsZD0ycepzC1wcHLVSWVC
	cO02m6PLR6XqI6dtUSw25u8T9km49rYrY0Xqwewj4XdInHoUeTKZP9rfRE9jmdQN
	JOm/qvXpe0rjZPEDeAEFcPL+D7P6TI+LuRALghOQomyYIjT/G1P64jXBmP6o7Wbz
	+k0lMS2LPRF5wAuxuIsyQN8i/+ObJv9h+w2PsG6xVHC87UwnYDBvqwgGOUFoX+3T
	1KC8opUc3WClXqtikdPbSx/BOPxcNqDrkcxYaOf35oRLAXviUiQBvCF+0stLqhJI
	Tw1+zTSgWdOdeUxl7qpaJdX93R0f/1D2TPw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk3v838q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 07:09:13 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38d06971444so2939858eec.0
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 23:09:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798182553; x=1798787353; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9mC5Qxj9dkBL9HzDWhGR1z1txkdK9mhCp3qGFOm/JKA=;
        b=bs6395u7+HrmRRE/iib6basyT4H3y7zkokdjl5DIrdB3iv2Kt3t2rowCIsE9kBh7V5
         bm7ADTV8HGBkvTMopc3bfFveJ2YUVL3ns4z6EewKnxNxjwVnJt4njYmAd1B4ivKuGOfw
         7p+HUfRpNXUxzValRk9vPr+Tjrqa3Q0Y8tDAMRYO1p0M8qH+bhTn1Rdf03y+U1Kn+gy/
         ++Uoab8hrUV1/KYzSHmMk9e/wNNrItFH+M5xmZ7J9Hacl3i4b1OdawQA/LNsoATMt2K4
         UoiZktE73BosKm49HUhbTeGO9W2vzvkUN9IMRvXlkHWV2zhzxmDjEqpspmYfABH9j4mo
         i1Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798182553; x=1798787353;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9mC5Qxj9dkBL9HzDWhGR1z1txkdK9mhCp3qGFOm/JKA=;
        b=suw1ZJeC60JjUH3cPfZiT5f5tNa66k7hQB5inXLZL5mRt9OTfDwFkxmGmjbYKRHrQ8
         eU7IlDAvJil9DunUAsQF+GuGVi5SiE9XpG9UqPJ91TNLoaqRZsOlw0WJOd106ise74Ne
         m/quR4a5rGpz+aPfZx7bpvpGPJtZOjTKPR5/6FbaBnBMQ8fygLbW4FwddivkQpWUum0E
         2NhOOJakgU0iRzijTTaBXN2BSCAt1EQRG5rdgNQuby82vOaubnZAOAnm8N0UEAfRU402
         g7sH2w6EzTaH21YXX590/0LMuxdcMS72pWVHFz23Vwy91/RTY+TjYcMoFBF9wEVXnzSg
         QNTA==
X-Forwarded-Encrypted: i=1; AL+hErFGaMYGpvR9mTN+8te/ibk/px1LxbONG5AJyl8RTKUuM4QnfhFxi0Sa4W8tOoLK7dSLnvM1CYm9OjrT@vger.kernel.org
X-Gm-Message-State: AB4q+uHgpLd/xvjBsQhero9pRZsCFWJ1b0CqzGNtF4csC3OnciWKmR4T
	2hdfMMZIa6a7QPaINRXiQ2oNRuyU6kLembooTl2GW2jjYdqHRFE7MKqnGlWyquuWjiVB1VYE72o
	AEeMTi3/KyUMYCgnQz+27ekDAFkK0BYj9yaA+LOEGfuy07rN1xNy7k3fDL1s2OmJM
X-Gm-Gg: AZFdTZdpfeN6tmODbhWR2CoITazR46mrse5uywrN9foiyLnAWlmvQAVHZju+NSoAIfS
	3T1/1p5xCDlmdX1bC7+ExDPsHVm4IKb0jaMSrMFnu+kxDGv4sYfznDqaRso7QQfmy2uxq84+gZh
	VLHHMvdaIOYBhUsaz3hFj3sCvmQN19Hi2CrPnViRfB0lkssK+aEwHuk4bIvkpHButylTH3RAIty
	6XlXowI72pqv032+Ip1sA0SmhgwUl+mauI+iytentqPgHFNTQnT29maI5CKKNw+CUaGwDjE6XLR
	/q74go6lRvzk6HL/oP8miD0uFziWyVtWlJQ758ywjmmGVYZeuERR3lOvwxOJalo5m/I/GYvPyMF
	1HCF/WWGaA1kDxbmziew7S33wR5SXjfNb0+Cyp7i7OFCM7g4aCuAVTzC2WnYYQhwlp+8c4BHo6v
	Qvxr2tPNqgMfox+ntWcHhJ2fpVH8lRmj1Arhm3QIajvaM=
X-Received: by 2002:a05:7300:3b0c:b0:38d:24ee:5965 with SMTP id 5a478bee46e88-38d24ee70a8mr4291943eec.19.1798182552794;
        Thu, 24 Dec 2026 23:09:12 -0800 (PST)
X-Received: by 2002:a05:7300:3b0c:b0:38d:24ee:5965 with SMTP id 5a478bee46e88-38d24ee70a8mr4291919eec.19.1798182552230;
        Thu, 24 Dec 2026 23:09:12 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm6031971eec.13.2026.12.24.23.09.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:09:11 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v4 0/3] arm64: dts: qcom: nord: Add display support
Date: Fri, 25 Dec 2026 15:08:58 +0800
Message-ID: <20261225070901.1302584-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAyOCBTYWx0ZWRfX3Gtgc3T41lcD
 9582Hu4+Tt0xeWcRwubNldOzX5EeRrBZDwxvw2KEvOPKs1DeuDLINni8+kn2FmEu0uElhfTXlC+
 qStDNC2U4tOzkdlZBtN3XE22xnFegwU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAyOCBTYWx0ZWRfX4Rucnjd2ibsN
 GKRy7Cf2/LZxryxiVQzrTas5cubtBxGoizQbmDcFD71XMv67qgoM5vYWx4AH7M09GROTcbwHxIW
 dkmUZnu0EjEAzNmE0G9JSRtb8G3GADXdO+qQUo5/28wNQ4QZL3jedAIucj1Us/QcDQh+EmFxJI5
 mDu/nDHrjcZPSf54b39IibfoonP8E0xaPK2nGguGxnC2JUGjCUbQYtE9OvqRvechF4b0wiQjIvY
 1Qu9UU1QDzwU0R78TC5wtVcsa/y2Eh5Q4mhc4PfpTgi2vZUPyuQOr3fBcpgd2ZTMzUrUW89u0Pq
 L0WYqFmEBu8TxTnngubfVMAfq4DVzOMyA+xdvgHp4Dnct0CBPCUtVJOUsaVbI73ylzp8141NaW7
 0Ff0tbyUX+V5tkKC3PcWofr0TzYGL8tkKtCcOaxcTjRshGp3ft5mSDh5An/gjZw8689ZUUPg4tZ
 hlM11SP9/UxjtOLGvXw==
X-Proofpoint-GUID: yLUznQGAWosCHrKtakaKCPxJ2RcZIIol
X-Authority-Analysis: v=2.4 cv=AsV7T+9P c=1 sm=1 tr=0 ts=6b2e1699 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=0NedIShEMx2EkoVab7AA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: yLUznQGAWosCHrKtakaKCPxJ2RcZIIol
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250028

This series adds the display and remaining clock controller nodes for
the Nord SoC, and enables the eDP outputs on the Ride Embedded (eDP0-3)
and RRD (eDP0/1) boards.

Dependencies:
- [PATCH v7 00/10] Add Qualcomm Nord display and eDP PHY support
  https://lore.kernel.org/all/20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com/

Changes for v4:
- Rebase on next-20261221
- Update the dependency to v7 of the Nord display and eDP PHY series
- Add "qcom,sa8775p-dp" fallback compatible to all four DP controllers,
  as required by the Nord DP controller binding
- Drop the unneeded #address-cells, #size-cells and ranges from both
  DPU nodes, which qcom,sm8650-dpu.yaml rejects as unevaluated properties
- Link to v3: https://lore.kernel.org/all/20261029034728.633495-1-shengchao.guo@oss.qualcomm.com/

Changes for v3:
- Tag the series with RFC due to dependencies
- Prefix DP PHY labels with mdssN_ (Konrad)
- Share a single MDP and a single DP OPP table across instances (Konrad)
- Drop odd blank lines in OPP table and redundant comments (Konrad)
- Link to v2: https://lore.kernel.org/all/20260920091930.2215803-1-shengchao.guo@oss.qualcomm.com/

Changes for v2:
- Rename label mdss to mdss0
- Drop clock controller DTS change from the series
- Link to v1: https://lore.kernel.org/all/20260918013740.1355096-1-shengchao.guo@oss.qualcomm.com/

Ritesh Kumar (3):
  arm64: dts: qcom: nord: Add display subsystem nodes
  arm64: dts: qcom: nord-ride-embedded: Enable eDP0-3 display output
  arm64: dts: qcom: nord-rrd: Enable eDP0/1 display output

 arch/arm64/boot/dts/qcom/nord-embedded.dtsi   | 407 +++++++++++++++++-
 .../boot/dts/qcom/nord-ride-embedded.dts      | 124 ++++++
 arch/arm64/boot/dts/qcom/nord-rrd.dts         |  62 +++
 arch/arm64/boot/dts/qcom/nord.dtsi            | 260 +++++++++++
 4 files changed, 845 insertions(+), 8 deletions(-)

-- 
2.43.0

