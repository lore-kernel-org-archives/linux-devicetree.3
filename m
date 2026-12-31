Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798676238;
	b=Yh7ETAFINgaG1hF+vu3ATch7eS/h6h2iNHesQP6HSfunkrAr/d9GlMKo9/xEMY8PSI4O
	 punB8Ko3VbCXU0wL9Vlh75Sugv/iFlAiUGpbAdsknHTmV1uyYB4m4sdy0dihsHnubBTit
	 AdE9453E3bqgrM6UEfAnlmh+hsLy7eF5BFDjELsozSPmUgtvBvL0/cZS0cEzewS3Ag+96
	 242QNCqEi4Cz2gHD/4EqVrRINHpJE90UyD2/JYi5jler6B8g3PvZCzmPBl6rbmHSA12Pq
	 Lj1/6HDNR7fCrRF+1tWymX5kesHA2svec9HGa1f5zZ8wargX9U2uGH0gbc+BhcxgOGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798676238;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+LPMmEgVO3s99FW6PrycgC0pRUW/ytWrcnFi4AwURsY=;
	b=mlJjbBcPvoeM9Hmlj8d7+OViTd1oPbSPSJJFPkpamUyMVi1Xj9sj0EAdDeI9tP2F/hrS
	 hYjoegH1RwEmZNrnCFjAXx83ndmw5Sp/1OX/v8xKSGWCIaYExlAtMhbLknz/sp5MSDHJq
	 C9e3UpXzBGC5vHSWpnbpg4sjTOvV89xkYyEFLd4EePLNxC/wqMsQjH4mGfA0NPEuXzEi/
	 JyiwIp9ZB3yD99Mr0j/DuKBO5vW78vYOfP16gDH67hAYd9OZE+MokG+b+ZHZxm+vMeCMq
	 5+mHWo41JFB8eRt7WKyFqk7xigrB7dzJW13tbFZi5XAxCtQdv7IUkDOXH+gkDhcJlfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SbBdploC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I0p9gUJK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68321606A31F
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 00:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68321606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SbBdploC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I0p9gUJK
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUIui2c3688305
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 00:17:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=+LPMmEgVO3s99FW6PrycgC
	0pRUW/ytWrcnFi4AwURsY=; b=SbBdploCLFULcOm9sr1e96gDuDVfK8LNW4RHRy
	QJSNl2UVm1mEElXjaBifNSKP65qs4yZjs8RQXw8e8Ru/aZ3pbD6/+2lBAHEYdzB5
	4mNcLCgud8fYYKpA4hXs+jmO4YnGaarQAkTG7fenPvSBpGxbWNC1C4nLgVsvjqiw
	2Xw91Jx8KC+FJKY2v8a9WX7V3ZYA5q67RI9IrikahwpTFUu5xZ4mIlnnUxKScxfM
	insPdWiZRf4IPP9B8l8qYjKPX0lXX5hfxHjuDGRahfYQt7YQJDKDJ42kU5evhY+V
	nSg8Gp4Iz7UB6h6iQE60y5TCWK5froPowI8f/UmhXNOfPTeA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvwv5jddj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 00:17:16 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd66551e02cso8853936a12.2
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 16:17:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798676235; x=1799281035; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+LPMmEgVO3s99FW6PrycgC0pRUW/ytWrcnFi4AwURsY=;
        b=I0p9gUJKfw5JRQILDYuhzgHtgdJDS0H2zhk+WlC3rhk5cwYQR/ndXZER0mISI9eykj
         Dy1mWvWcS/cplYC6Pk0WpXOtVVaJgBK8KI+5vg4L1idNTTZmcO5wkwjvehtZFEoRDe56
         UkyI5gIKHycZjaO5Ud/3ZSZjf7ZDeKWHavUNpCVs/ZY8JdsHuJ8UJRQTjmkJ2YpbUCe6
         PM3QRvsnb6xz+SY9h1c7YDzNZPaJ7q8TCQBlVatta2AF4VjtlayEHe47GvikEstZh+/b
         HYKHpX3dSLHz97by2Ro2/VBcgKXsfFlqQwz+MO7ThP+rQw3cWal5fwhI4Nkvcom252qB
         HtJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798676235; x=1799281035;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+LPMmEgVO3s99FW6PrycgC0pRUW/ytWrcnFi4AwURsY=;
        b=o1iNPepqlwp/HKc6HrYwPneEM+5CtHfSqcPvr5XskRpLpt283+kH72N80I05jpsWdV
         +nhUKW9rBiXJCjKIho4JxZoX1RRki2KOSqP+BOQpOo9BDpz+DbUXX4pc+HylIEYV7ll7
         Na5TBpc66KaVXVCPVvr/O82eW7YciYTCBy0LLOzmiPW+pz6eryHugmtvbZDE5l99MT5q
         cfsx6QxeJT2yF08ZQRwm3FA53/iCCw/iPNqmgPzh3huW1PgyhOwnfMXZG84qthT4B5cQ
         uQT4SUqEKw1o7BVIJQg4f26novtJUdTUH3JbICDEtw4392k6LvExA0GGYxHs4TgjXil3
         LUhg==
X-Forwarded-Encrypted: i=1; AL+hErH1n+IH2U+Bqs5ZWr+sRPU18rLiEQyRcmuPQpu/ifXQ8WF/a++sDTtSjKfzK03I253H3xOcTEivSUz2@vger.kernel.org
X-Gm-Message-State: AB4q+uE7BZPVoCTluZR391s9rjpECryg5XsgBPS7pP3GvWcCTu0g+iDj
	yTmZn0IKDFhyc0T8v1En6BHoNCOf0QQBrQZFtUski8v5ScTSAsswPwWARK/0rxsHZW9HJyocUPI
	FW7v0AZ+2PPwHavFAy61aLmgluC36VtrKrWEH++lkNK+HBilrYqHuJoyFqG9pv3/F
X-Gm-Gg: AZFdTZfJeyC6cHKoCWk2MS2h6bzGtt38W5W+6I8Hc89cMrJdDujcxuyKdrW1lDC4JJl
	xTcQuLQnc//xck8EuVQCLN7cQvwjMQRUN9pK7tubm2xDEpJ0tyDK0dQPDWekZkEaMy16WR0F5yM
	d2iUfnRUkzCOa41cSBnj0eK94mbnlWgQYgvXqR8az10FrzvKKNm8IiZyf7tu/QLLNlqoaBFlrAH
	J3v3hrRPtsS80eAFGogEQUIbvMUNBNwSySsZPQ9KrurFDplqN4j0YmmqTiltotMxUzQHJlndQZ7
	rgzOV1TaHHRLrmsCISFmtYb9pymcuv1CiZ9S89QvqJpcr+vk8OdVmv3okmvO6UhUIJeT5n88cyk
	6Rz6xZFC8RcGBtb3K2l3L3l0hv0vViwvj9IzyX/A4SZcraVJwOLZL9Rkbf1MCfoSX84y3Bbiovd
	U+bxlz5YwM
X-Received: by 2002:a05:6a21:3b8d:b0:42f:d44d:dd34 with SMTP id adf61e73a8af0-430dcc3faa8mr24620250637.18.1798676235192;
        Wed, 30 Dec 2026 16:17:15 -0800 (PST)
X-Received: by 2002:a05:6a21:3b8d:b0:42f:d44d:dd34 with SMTP id adf61e73a8af0-430dcc3faa8mr24620229637.18.1798676234741;
        Wed, 30 Dec 2026 16:17:14 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4bff3d33esm975318a12.25.2026.12.30.16.17.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:17:14 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Subject: [PATCH v3 0/3] drm/msm: Support for GPU in Nord
Date: Thu, 31 Dec 2026 05:46:58 +0530
Message-Id: <20261231-nord-gpu1-v3-0-85d21872d466@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAPqeNWsC/23OwQ7CIAwG4FdZOMsCLIPhyfcwHhhUJVFQ2MjMs
 neXMRM9eGnyN+3XzihCsBDRvppRgGSj9S6HZlchfVXuAtianBEjjFNCOux8MPjyGCkWIKiSVAF
 vG5TnHwHOdirW8bTlAM8xk8PWRL2KgLW/3+2wrxxMAy4sYxKtC1cbBx9e5ZdEy8bnrPw5mygmW
 BGuuG5Fb0AcfIz1c1S3Va5zKVhiX4DS378Ty0BnuJGSdL3Q7R9gWZY3Bm6qFhsBAAA=
X-Change-ID: 20261008-nord-gpu1-7e71a91ae653
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Shivam Rawat <shivrawa@qti.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Aastha Pandey <aastha.pandey@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798676227; l=1736;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=K0ONkeRcNMIvxZ5XZyaMifw+V+N7jJvFlKIbM7PdyuU=;
 b=OcyNvzD2hQrrjBh40at0UHKLj0Bo+R39g1vdIiRsDzHtWYS+HiMblGxp5PqNRhMcsF515ceIl
 99SLKuxQf49B65syZUSqiiZEcM/wN7WBvw2GOYFwZGA8BAnBhni3TlH
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-GUID: 1dxlXJ1EJH-6P0uvpsYkjxwM4mvTCAm4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAwMCBTYWx0ZWRfX1sCH7Q7g5lkT
 byhXFTg2rmKIkPyGmiVgWw+aHH1LsdOSx/frNhZt9LNK0SBF2LdkxlS4USyk1TNT+MY2vav9W2W
 aVSPI6OtOe6O/KgpAtWx0EOtFatCX2s=
X-Proofpoint-ORIG-GUID: 1dxlXJ1EJH-6P0uvpsYkjxwM4mvTCAm4
X-Authority-Analysis: v=2.4 cv=Gq/XaU1C c=1 sm=1 tr=0 ts=6b359f0c cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=HjK-Ptuau1OWnqH45uEA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAwMCBTYWx0ZWRfX9UkgeCXMI6XN
 kMH5jfAZHeeWYpzhV2GiP6nfJljeVzN54ffwJo8JhApO/sW+e4X2m2mWZ3Iw4S6Fl9yVLoF+n8M
 08ePZO8tdAun0AGweaxJJoadYJlILk9Xk8iA7dWgLM072zenflIHAmdq4qJ2908wNfKzOWUesWo
 9bePY5cNx33oYkukugy15R+eu6nTwovR27MVc4f6QKqaV7r9SiTELsKz3dbWehJ4/w+VC/CBz0R
 CiRUHh5PSJrD2YksteoNOaGEnc+M3cn0R9ksI4nvCX9tAWUD+nUXfKyT4caTXIYZhwZYS0b85o+
 dmIiRPEqjClxxDKnexoGGjGmgNyOoibDpsARBOwx80zIlWFWqJG2GuqV7IUslo6jV2G1WtT6WNx
 BSOOFwo2i6P9G12Buzro3YnhUqNpLpQHsKHGawF459mZ41aKgfhthR8h2IF0zDRTNQOdWpoTZfv
 qSwHNdd7KCMoP+vGuCg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0
 suspectscore=0 malwarescore=0 spamscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310000

Nord is the first Snapdragon chipset with 2 integrated GPUs. It has
an Adreno 753 GPU which is very similar to the existing A750 (SM8650
chipset) and an Adreno A735 which is similar to the Adreno X1-45 GPU.
This series adds support for the A753 GPU. A735 support will come later
in a separate series.

Bjorn, the remaining the devicetree patches in this series are ready get
picked up.

Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
Changes in v3:
- Rebased on top of next-20261229 tag
- Dropped the merged drm-msm and dt-binding doc patches
- Picked up trailers
- Link to v2: https://lore.kernel.org/r/20261118-nord-gpu1-v2-0-8d6d9908b7c5@oss.qualcomm.com

Changes in v2:
- Rebased on next-20261116
- Collect trailers
- Split the GPU and GMU nodes between nord.dtsi and nord-embedded.dtsi to
  match the existing Nord layout (Shawn)
- Moved the GPU cooling maps into nord.dtsi alongside the thermal zones (Shawn)
- Fixed the GMU OPP table to match the clock plan (Konrad)
- Link to v1: https://lore.kernel.org/r/20261009-nord-gpu1-v1-0-a06a6c57bde7@oss.qualcomm.com

---
Aastha Pandey (1):
      arm64: dts: qcom: nord: Add GPU cooling

Shivam Rawat (2):
      arm64: dts: qcom: nord: Add GPU and GMU nodes
      arm64: dts: qcom: nord-rrd: Enable Adreno 753 GPU

 arch/arm64/boot/dts/qcom/nord-embedded.dtsi |  79 ++++++++++
 arch/arm64/boot/dts/qcom/nord-rrd.dts       |  12 ++
 arch/arm64/boot/dts/qcom/nord.dtsi          | 220 ++++++++++++++++++++++++----
 3 files changed, 279 insertions(+), 32 deletions(-)
---
base-commit: 546307c6c6473bcfb27624f046b71dad4f017313
change-id: 20261008-nord-gpu1-7e71a91ae653

Best regards,
-- 
Akhil P Oommen <akhilpo@oss.qualcomm.com>

