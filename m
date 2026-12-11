Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962354;
	b=EXHddUQjILRIA1A5VuFxacTmIj0dQCkkeJH6UqSXXI/dmIeSQ1KzauNe2lQEOHIznXfM
	 62phTYaXC6NmxKb3J7FOmF7pNV9O0oKFBlWdXLWs67hDfNwTrRpEcVnrPrPktOtrcyn/C
	 wrnodojHyr4tI5Vck+Q9bdJCLcLsDzKYyzLegX46siVX3lQR4psraCrZ9fKiu49Cfkuoy
	 iHZxIUvs0MEnQKR5XkIS+x5XYNvWNrdXf3pxRyg3vmZQ7+XDKRBN2Yc6l1B/9cvPXr7wH
	 EXi+BDWVUFrIAOoy8aLL61vqRQrkcbO4z6HFYvpfSSVDtjTDXuCA5M0tuv8mkGhVQqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962354;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tkfEhJATf828qNkADDRtTB5VXw+YOlmIItlspKMdNO8=;
	b=R+wH8ssf1xcaoMeiDeFEKDLXnI3mjYUWfzRARtSs6m3s7xrIYWGv9tLHJm9Jh+mI0hKR
	 rpixQ6WNxbvWjd6sg8/RRIkVkVxqzLXl8/xmj21BaWzGSP7zV/6H4egCkPypae/AgSNJc
	 yYDEy4mgssLzG0corRZXgO/3hUAauVMP57AMqmrtQmIdGsByzP2benTPdQqNRoO2eI8Xw
	 gsZyVkoZnI6VNI3jqKAIzpqEp2cOEYfhvPNHBTSpvgPEi+ha3fmLsZKLBdU5TKmDe/uU9
	 jDU+ULT2MwqJWQ41I/0+vSQ98DeLkrxdcAWW3p7WG3in760qJlNigre+UebQ1zhrUVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eWwUMejO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d9FuvJwp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 227F0606A325
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 04:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 227F0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eWwUMejO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d9FuvJwp
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB2wiHL2164125
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 04:12:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=tkfEhJATf828qNkADDRtTB
	5VXw+YOlmIItlspKMdNO8=; b=eWwUMejOvGW4B4VD8syYW+rM4Wdw7CtTrlDftX
	WSb03ncFXGSxnMT7k5l59K3gsHYG1pDnPXlfoHN/Ayl8ZX3/DzdPHZ3ZJzC+ahin
	LUSy3CCLYnuUAhN2kZCKhB+DKACP71NTa4lEhUReOM5FRAcxr8I2ytT5MozW/bIv
	qwvfY2aGqpxSUn+1UCg2DLYuDtyvFja3IT3EpdqWZhzP1BYAzmdpdLWdbBFd8sHX
	g1d/CiZlacv1sbTCMmYUFR51Wt5D1ktyIB3p6nqIQaqEuMTRdhhIbHVIxUJQ8ues
	/9dQLYbXAxKKWTMaIgLuWCF3FcF06FYEuE6FAdp8snAIF5Zw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw18y0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 04:12:32 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38355b03cb8so424660eec.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 20:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796962352; x=1797567152; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tkfEhJATf828qNkADDRtTB5VXw+YOlmIItlspKMdNO8=;
        b=d9FuvJwpCvt4j/DYbLerSNrjYDA8iQTScAYr2w/CImbMai1HiLAX3YByrZzj7c4081
         Y/Q/PzpbpQRx4H+n1zg1oVkUQALjSTe0LcuTbEA9dTwAziOGQfxYIimU4ALOScmBxomH
         DKuaJ54kIbwLkTR7AWdMP+GThEfNdvZquO0X3bYFg9K1IoOTbpamFAWdPvbHRCCduQqd
         mdDAqnLFkipjNDnSUQlA4irZlh7Ojgnnm02G03seBT7aRGQR3V2QOze/A12ynt1bk4fL
         GzTMg5QVnF9jzbbNfmuvN59pSI+zLLt+s9j2BChyHk2hOniTvDutj6oGKRUYbfDVEo6p
         c8Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796962352; x=1797567152;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tkfEhJATf828qNkADDRtTB5VXw+YOlmIItlspKMdNO8=;
        b=JuKWI4Lvu9Rsbh9hbcOtIB45O/D5vG2rdCd/eUVvYTdT7FxxKazfbCZMtTviLo5CAv
         pO4dts5u4fV1FlNVcnBCDbcmmOSuywjggSWgohXj3kyJeKwPjNT6nJ7p+Iru8vzRQo6O
         eFpJ5pvLyghYI6RzmOWyU2uU7jsjDEKLtkxZze5sSCePL27NXn7NprQsdQNQL6GItjA9
         WkCCPP+M+FecVqf+s/jin3LPpuAOjD6xqyGFudduR6hmEdz6D6YQo384BBsZsUyXmOZ5
         jHwJhUtS/qkI0+oid8F6Ydy60W3V5UQ/JfpDdtTXqgZLSdqVuXu+E7TlwgAZDfNWBiC5
         Ggcg==
X-Forwarded-Encrypted: i=1; AL+hErGcU1nCLxVK5BCYJlP427c6unMvZ5W0Ef+bKDM84cagYbzEyNCe1YaPFRKZXb96ccyhAeio4bQnfmRG@vger.kernel.org
X-Gm-Message-State: APuU4Z9awT1nC8lts2M1Zn5xZz6+uORHWQ2+lYhx6BWfmacuRzFoFzWg
	Gsar2mGi177AVYMBvlV9mA0hO7IqrjJeBv+uWkLrsoex5B3RcGxgHr/fgcG+jeACAcheuEbKSAu
	KogzLelpJz6/CnU87d5fYxW4U3IhWEh/34OFIaskWXJ1gw9ph+8TY6WG+3d9SGvwW
X-Gm-Gg: AZFdTZcCTUoFwmEfhXQeeSmUsBj9ppO+tBtTOI2U8kIAJTrA6Hev7/NEY7LxK2vFWyw
	JUg+xpWBFGE2roTm85CYMv4KO3bCexQdYsjbeHMq5WQl8aX5euPoRQdevYUqGxfPqpeSsKTpdiJ
	R3ia9JjZBS6MQ6zb/jgLZPzVsFwJ7AnOcyKROgEfQq1uq6jVIgy9MWgMx+xdi3WK2a10HN6NVsJ
	5k6v2n4aeQ97qJKTwJ7Og2x4v7f6sdRuAOXUeZbvf0DDMir/pS29W/ERRYxEmmvOdMv+2M+J7av
	8EQqgiUYtD/eFrQOYPJo5r4NiK79zs7oZ0zuujUtRurwV3WVOEQ92IVFu7e3+tc6tBOAUNZAil1
	MAujgrcl+NazApm3qInffUKxzG8O7U5HJp+Cl16dGQPyO32kZEG811dJHxP6VeW+TjRgGhEZDK7
	65qbiG6GiUkm5gpcTAgJvcwlERk5myXtGBEstIgazgSEc=
X-Received: by 2002:a05:701b:424f:20b0:1b5:4b48:b9ee with SMTP id a92af1059eb24-1b614de3d9bmr1419374c88.26.1796962351773;
        Thu, 10 Dec 2026 20:12:31 -0800 (PST)
X-Received: by 2002:a05:701b:424f:20b0:1b5:4b48:b9ee with SMTP id a92af1059eb24-1b614de3d9bmr1419347c88.26.1796962351065;
        Thu, 10 Dec 2026 20:12:31 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c54848sm1273485c88.15.2026.12.10.20.12.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:12:30 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jie Gan <jie.gan@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v7 0/2] arm64: dts: qcom: nord: add CoreSight debug nodes
Date: Fri, 11 Dec 2026 12:12:00 +0800
Message-ID: <20261211041204.948381-1-shengchao.guo@oss.qualcomm.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAxNiBTYWx0ZWRfX5KKBbCeUsrAo
 UwML+PCXvzeJygNJGnGI8s/ajYefb7yhyMYCmsaolxwWxxYdCEHhiY+5SCSQ7kTejq4fYr0WPtA
 ItKlNmSuDnhg+ij1vwrIcFxpVEIf91PrdnXFrqo2RYN+aM9pxCzVWq7ZgDKos1vDIp6Vh6dbgAw
 P3SJYK/9bcHSPaFKaYwU0IThOoQQ8f+6CfHc0b8q+Gi2u4rwVqkiuho3yrZwY+r5yGZfPP1/HaL
 MUiKJgbzx3EbiAArv5DMVweKUuYZ3XAFIAe7SfgzlbH6sFQUBfJuRkatbSYD3s03TklSQZaDC5k
 pK5f+urJWZ5dPEZQVJUMb8SuG5hko8WtmkQqa5ilQ1ageQ+eO2Zz5AIChdEAYUTtCPtp5hsIcS5
 qEr51V+YJi0T0btQQ4vXppcYqA9cQE+gHxXMOT6tqjTWx7G2lhPvxfXIuzSIsKRmf1IvFxtrsH3
 /BhkSEnY2orKZWU4Y7g==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1b7831 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=VrqeJxwALhqxttaQB0MA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: sOaG79356pvT80CKlYbfbO-kPwn6Y4vu
X-Proofpoint-GUID: sOaG79356pvT80CKlYbfbO-kPwn6Y4vu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAxNiBTYWx0ZWRfXwoo4WxinhXvS
 3udwBorVwzO8J5l4Staj3YY6Nq78XsB3w2LoeBYvn6xzTtkxPIte1B+81lWfAWyv2AMFBnjvEGo
 uKfLgDqIrsNOEbdkODFO/pNrBg7MvT4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110016

This series adds the CoreSight trace topology for the Qualcomm Nord SoC.

Changes for v7:
- Add label tn_ag for TNOC node
- Link to v6: https://lore.kernel.org/all/20261210035442.762233-1-shengchao.guo@oss.qualcomm.com/

Changes for v6:
- Drop stray blank lines at the end of the DDR0-3 TN in-ports nodes.
- Add nsp2_tpda, nsp2_funnel, nsp3_tpda and nsp3_funnel labels, so that
  board DTS files can disable the NSP2/3 trace path on boards where
  NSP2/3 are not available.
- Link to v5: https://lore.kernel.org/all/20261209084023.534529-1-shengchao.guo@oss.qualcomm.com/

Changes for v5:
- Rebase on next-20261207
- Drop RFC tag as dependencies are cleared
- Link to v4: https://lore.kernel.org/all/20261130141919.105669-1-shengchao.guo@oss.qualcomm.com/

Changes for v4:
- Rebase on next-20261127
- Add arm,primecell-periphid property for tnoc and use arm,primecell
  as fallback (new dependency adaptation)
- Drop cti_aoss device due to it has issue to powerup on secure device
- Link to v3: https://lore.kernel.org/all/20261111041956.3639092-1-shengchao.guo@oss.qualcomm.com/

Changes for v3:
- Rebase on next-20261110
- Drop RFC tag as dependencies are cleared
- Link to v2: https://lore.kernel.org/all/20261028075044.431228-1-shengchao.guo@oss.qualcomm.com/

Changes for v2:
- Tag the series with RFC due to dependencies
- Fixed the ddr2 TPDM labels: tpdm_ddr3_llcc_2/3 → tpdm_ddr2_llcc_2/3
- Renamed tpdm-nsp0-cdsp-llm-2 → tpdm-nsp0-cdsp-llm2 so it matches the nsp1–3 nodes
- Link to v1: https://lore.kernel.org/all/20260922100850.527109-1-shengchao.guo@oss.qualcomm.com/

Jie Gan (2):
  dt-bindings: arm: qcom,coresight-ctcu: add Nord
  arm64: dts: qcom: nord: add CoreSight debug nodes

 .../bindings/arm/qcom,coresight-ctcu.yaml     |    1 +
 arch/arm64/boot/dts/qcom/nord.dtsi            | 3077 +++++++++++++++++
 2 files changed, 3078 insertions(+)

-- 
2.43.0

