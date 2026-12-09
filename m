Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805635;
	b=UYTU3GHoOy3X78RDpvem/E3a8icarZg8zTL9VYh5M7NjWtFmhsY5B90wAS9H5bY/2z1U
	 1oqRVbuUQFkflH3a1Kw9KjX0wigFHm98cjx5fl9IVay4+bJMB83alpeUoOS/xDleQ1Dcr
	 og7GIgt5s0E3bb3N7w0wUrTcX1tN/1ieSNbAGG2xMsnfEi+S2sSk2JuOaVYb21TCT0H3w
	 ZLPgeeumjkSazyUjjc9BE2T9B4bg2loVzwGNSHyD1MxDc8EiH/vhtsY8C/lYyus2Iz6aT
	 kf1aJu8dzKWW6RhtPLA5OZ34htFkwVM11pxbsNQdl+vkRmPm9R1vHVW5FaQJHycx5ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805635;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5+J9NyRBidYAzriZaP5HZLScLAi8Ust+GKqXHJumuJQ=;
	b=CKfOsT3akne7dXjmXNyML+Oz7S7CcFZehCXleEzgulnvVF+pCX0eyiQwVjtI2LudpO1n
	 UYV0pdKclWft4CnBLLdAXyokF7YONF9gI5EsRTtS0rmqJ/h/qgP7NQmVcAjVsD+5FfjNW
	 cqsP6a5vJvjKjiOXnJT3WUDVhHDFOJFo0UFZQqAh3SihfrvFuMSn+9UtOwKHDiTgNsIn+
	 lXs7ekt8QtsU4lSm2mBje9A4CgFSJvLXZqWRjfSJmspWmp9dG0Di/jlZCoRsxntYJ5THj
	 5Zqb3ISvldDMBJzWV6278bOiosrk1xKK4PRYQgK3xh94ODEACSXVzZ1+k2MveNO3uHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gsks0mCm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GZBur+cw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5B4C606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 08:40:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5B4C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gsks0mCm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GZBur+cw
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97a4Ot030931
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 08:40:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=5+J9NyRBidYAzriZaP5HZL
	ScLAi8Ust+GKqXHJumuJQ=; b=gsks0mCmGaYZ8UUN65wJksWutFBx2f4ZAwJMpR
	Nj1PoRGf60/PjNQpep8Sk08700L/3rE4GywJ3hMW/9Y2wy8TaE1Nw5Hspl6BMmfL
	Lt+I5TmUQAKrNIdb9CSCuIx4qYp9GRBDPHmNqzOLrLFnrrBK+QQLC3lrWIV9Ds2t
	ZV4iOOx/PJ92n8kSd3DFO4P/nIzrcJ6qDvlnDUX5+YeMkLxKG3/bE8sh6QQYW/AV
	IJBGDCN4hThf3+5DqZHdBpdY7PtYVB+vGEZrsVgPczOZpa/HSU2DOQViPB3WPVAy
	zA46wJRQwBb53Kx9a4v08yPz2bpiR4DLBf1/ksNqv85xFKJA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv2qru-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 08:40:34 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f04580de55so4270315ad.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 00:40:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796805633; x=1797410433; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5+J9NyRBidYAzriZaP5HZLScLAi8Ust+GKqXHJumuJQ=;
        b=GZBur+cwXyXWb6X3fD+W6lUWclWXNYK63uiIyEJIHD7rgPMG15KG4B9wp8jrPtpn8+
         xMxz1fa6Bj0j29TpPjGPzzU0DkYGa5mcfeKXPoaPKO/6llwao380n4Rt38CSEdXp9iWm
         ZhhK9TX9CauJ6j/dqT9pg6T5hWFOBMRr94t3e5t3EFxTFL/CsQgfRBluFcWY9M3nOi9E
         qaanAHyXcNIqIuSkpEYyFl2O/doX+6DQBQes40CnO1pFn+MR6WSwDQi5GklkCXydXmOW
         ZAm10L1YK3S+H3tOGUk1vbZWJkQ6tclcUlEH2zQC6NtnUvsPtIg+q0gKxebcgBMyKHfR
         yfVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805633; x=1797410433;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5+J9NyRBidYAzriZaP5HZLScLAi8Ust+GKqXHJumuJQ=;
        b=UEeMFEKMWXeUAh4k6KP7sxIE5kjMkGF0LRuYQixMVX+f4maWeZMU79IBizJUFyINbQ
         nhATFGw+7HVfHn2fSZIVuXq4EVBU4fbQZ4UGNErkQ1jnXPEEeIoiX7lqCPyfIY9aUecv
         Tenloa3sw7c01vUaVnba0EFRYpJ+VClqO6PzcAnr1apXK1CWcd3VbU4ez27v9eeyitxL
         05wD3L4zLfwTGegrNlX2zX8HtX/nHqc+g03LI/0XSr7i78g7HCRNWWPQLkjV+z0QbwEO
         aLedmxTm+efDq1qUh50b18hE1ys8MYpiRIiQ/90BVvbzQtSqUCAUM+FFKbRwwGgXBcg7
         ZHqA==
X-Forwarded-Encrypted: i=1; AL+hErEUrzcf2A0qqq0m+kHknCWn+avvffsXG2ysBxsWKmGL8dVSqpkhAPgZc4LVQkVM54IVVLLE1/tG21Ep@vger.kernel.org
X-Gm-Message-State: AB4q+uHI36HvnIuXj42wG2kTV0C/QV8Ts8CwRzfJvKIA/co0dxo+bjkN
	9Ma/KYkhRjY5rk30c59FPYOpraxS4A2Nar114uwSMHOT8U7yIQNRZ+kTtKYJOMtrnmzrPfNhDjP
	9BAVZfvm7iIKJ8Z8ib+596Yvjjn/GTZiysQQ1DxyVUa5MrDMbV7StnSJjpjhCWY3B
X-Gm-Gg: AZFdTZeMk55Hg8v1fV1il7m1Fv+prQxAVfarIx2dZo1OmXFFvnAJTqWxMmbDyDhtpVn
	2aTokfSWcifQH4LYoZIrIqunx50Z5ZQzDKr+0Dtu7ptxZ1U9NhAqCWeASMNaNJuts0xBijJMDGq
	UTQTRxi1MHZGKvt1CCagODbNt8vKmAow8n8YbBU08qM1hRIoMPLJzIl+J2hRKuiYa+a4+UlZRUI
	HjqMqpT8bwN2fZADoGDtH/dD0dSdkpYZ+JVPuh6up/KfIxmd5QZ50SBkyDlyKe/hWJbexfWOc1q
	ufN1BHbr5x03c3fSlXclomV45Vc5nP6TWkNQ5PBW8YiInYiQEIZfMiFBntms1q+NLC6BbbEO/CA
	G0G4VyEQf4H8EwRc0UPxq9p7uZk/xI744nUX9rj7sddpFobesCG2TPwGMjA8EI3c2Jdc+z+smfU
	T6TD/g5Z6ld+rVwk+FB2leyQW7SyqAVdIS
X-Received: by 2002:a17:903:2f8e:b0:2ef:d79b:680f with SMTP id d9443c01a7336-2f42c55eb33mr24917495ad.15.1796805633369;
        Wed, 09 Dec 2026 00:40:33 -0800 (PST)
X-Received: by 2002:a17:903:2f8e:b0:2ef:d79b:680f with SMTP id d9443c01a7336-2f42c55eb33mr24917275ad.15.1796805632892;
        Wed, 09 Dec 2026 00:40:32 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f0edasm11477205ad.55.2026.12.09.00.40.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:40:32 -0800 (PST)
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
Subject: [PATCH v5 0/2] arm64: dts: qcom: nord: add CoreSight debug nodes
Date: Wed,  9 Dec 2026 16:40:13 +0800
Message-ID: <20261209084023.534529-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-GUID: 4G9JHoCcAE95pdRueqGVponQPUErLN1a
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfX9DWhERN9UjUH
 CVaKI3AJCArVTxkOhWZp5aJ3Ck0HwO8zTcmEBN+PUOMhbOzNie7kfXD+toOvBpcJWr7Hz+uNY5R
 o+2MpwFBRKaTpbLdsQAWbgICNogHUpAU/b7c3srMXJflu6x8OPLw6Qk9mAgnvH0ttbTNarH48hT
 hHmNIfGVy4x+0nzcixL6o4vOtkgb2sK/1lv5wuJ8C8WXK8dPUnLsWYrUHPnFe3Plbs0oEAhQIDD
 t358XOMP8B6KDndW+ZlZ8TOVJ4lCO1UlGfMv9kI2PceykbGWEox6YHcaZJIaS/bXJC7bgppwVVN
 IvkI1LzoIrBsx3wmuYXhvlooIKpI3iNLCUrGEM8L3QIfCJGSiRFMxj/UWxmaUjeYV6ncRkaN21K
 XlnzMgy+es3wjGYm6JSk6baxa/mHK7CqHYtvUpjU6zqr7tpzr4GM42U1unHKjEgJbKblvt9aWr3
 /q2CMzqTaP3FBlsR50g==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b191402 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=fbWrLbZvLUc08MCw8dcA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: 4G9JHoCcAE95pdRueqGVponQPUErLN1a
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfX26FCUkHna+/e
 RAQGIcHImYSAAZBB15ZKTExVrOaAWhV0PukO+7g/Tv2YbH3kzqpVD7ak2vgVt6mnXy1kUfsMmBk
 cTbBu5Tac4MSXQD1P5C9fruUWJYErx4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090030

This series adds the CoreSight trace topology for the Qualcomm Nord SoC.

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
 arch/arm64/boot/dts/qcom/nord.dtsi            | 3081 +++++++++++++++++
 2 files changed, 3082 insertions(+)

-- 
2.43.0

