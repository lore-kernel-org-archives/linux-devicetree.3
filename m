Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215163;
	b=v3lyBKerils9BiQqckNjk+piJciuRyB2jZlBo1ZRFhVLyXQdoQrGFwCXQJnL1bvv7oIo
	 iAlGc4reAVBeTTK4Pg0/ZOZmHw35rsFP8Qpn619PfkXR6NRa4alVklA8R4Ui76LPCSgkg
	 6sRord1xQkGPmdr+Ay7eWJhbsKXVqReOvOAkA29+IDC/s+1uwfBTWxIAYlRFyo5sKHtJF
	 6vVU5EaAevzr9cE8ZB7g5Iwtm/Jt5GDz+o3ZXAMmyNFi8V0ikxyBAMtbkPjW8ddOvjDJJ
	 dPUfE5mrPiKZPCIhgmHYtFvWr7TsFK+hqrHcgJqRIAxVG6lLSWMSfn4x+tSOHtjwYdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215163;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XEDbn9Y0DXIeyGBaBQismSi0xDRUBF4z7pr3bRLpj2U=;
	b=wHZlKgTa+fZsLbEghzqqdsMQoHtsVKmQpLIZZ8lq+6LJlG5tQGd443o4Q03LFhmXiiHb
	 xT1jVn8/CWHYA26+bOoFKYABxPwvgGXMpqjqvqfk7M4sJtgsitNlll6bXyip5w3c8xoDJ
	 yFzYgrgQdthLYxS0Ps2dq009z35ciV6zFtaym8J6mE1TT8VOYE18Skp6h10WrZAIMRe27
	 ydeXK76amsf8N2PDyRPo9UX/7N6r20OLVSVdxEEfG9ROJbIo0uiiXw9oGj+MSY9yfnnB7
	 YMAz+1JDe4igU6qhFk0hlX2rtxBqjIuOWQeQ308UfoN0ypa7iMpRFV1sUYmKkFFLwlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TJmhYgps;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bm4Te7cT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9786606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 12:39:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9786606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TJmhYgps;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bm4Te7cT
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2AB8Z83653881
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 12:39:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=XEDbn9Y0DXIeyGBaBQismSi0xDRUBF4z7pr
	3bRLpj2U=; b=TJmhYgpsePzmtOgCjmeW91lt0AQcyjy4w4j+ZZI3ULkjYQrqqDs
	YWJoBPwdj40RkOQZ8Y5I5j0L0yTny7Sn2leX/8RmUZ68VHXmXXT1tBo6Fai0IIfS
	rBgO705Tz03WCKNj9uPbSBK+nATn6EmFWmAuszuV6TfOerRHlyB3VdSH457Vqg7+
	zhrc3Jw8TEmi+R1H2YFYULJrjuaesHKchTAiUKvy5nazNrN4mYWOKUB8C3L9KOWz
	ccS2BU8Cus92XhP14368KpxNvnrZzW8xjXaF0NY9tS+IQSr8gVxK041OHPxLtMA4
	MVeEu46dhaixefmLfDbNIWfgboG0pd0A77w==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahbx0hrm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 12:39:22 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b852fdd55aso5620359b3a.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 04:39:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796215161; x=1796819961; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XEDbn9Y0DXIeyGBaBQismSi0xDRUBF4z7pr3bRLpj2U=;
        b=bm4Te7cTcvCvPj3GPznVugO/MzPEzpbeqF63fjjVtwFWE1GGzsqHC/ktUCff3opRf3
         +U/fQy78LgK5qCfIEh7siuML+yUB6EdylgrFBMy3bskMIC/h4XcVm+CF3VQ4HU57d+ZG
         ii1+k1nux1VfyNdThYV/2Vvmc57jKBJ98yNtctGRYIF2+KCfdfFzg1blCluImAUb+vz/
         sBTBhZlrJbmUrAfeNMYY3wyuUCpEWqenMEgtdBqWOofqygwZeGgHg78lSyZvzYzYWgL8
         EG+Lq7kSoAspWazUFyyJkV+wgIcTjExTvv6oRyHWFMJqj/W6O5zcvBr17cWl06DyMUaR
         381Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796215161; x=1796819961;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XEDbn9Y0DXIeyGBaBQismSi0xDRUBF4z7pr3bRLpj2U=;
        b=o8twrbFr7vwOgvZSyJq7zZP2wouB9aecjMjHjm9/ZamHdHy84w/BMVz5GthVVmpZTM
         PN+REsjzz5hKlWPDJ5QzRQ2O0vVuDaOtOtumreKWz69OnW7KAgAR18dcllOVPvOUBoWq
         RFf06+rMjYi1xBoWAMWNOkeYx0M5i37VVrU4yjH75bPNN3eGOZ5Yynx6eMmyzDpX3RqW
         ao34zT6VUM2SkCUDzjG6kqLPMJEC6O1cgL9Ur+/QLDcFOBiuLqWehdA7KUvrouRS5KPQ
         2F69owQTyeakFEtHrO6MmwIi5h2CUeg3DhqeRkgbqhlja+ax17UI7jE1wMJN4v1vwuUm
         y/nQ==
X-Forwarded-Encrypted: i=1; AL+hErF5gT4zMFFeFlrfedWC5YNJFNadGEd1YysCOS938OF+QpqSksFpJzcFP7a4aRihbUjPopmXLccGsBTZ@vger.kernel.org
X-Gm-Message-State: APuU4Z8GSEarPH21A2w9DpEsrA3XC/H9h2IGc7l+z/srZ8kweyCykoxQ
	myEsqi8p0lQ/QAGAknq//WiBJJArQif4fXrJJVnEAhIBcbZI6RWe5yU2DE6s47D/faLr0p4Dszi
	negEC/7yR3vFpnDUE+jzaqrroXvX1M1cp2rAFSRP3oxENEbMserzVDPB7NA+7Q4PH
X-Gm-Gg: AZFdTZeZRHmkyrD0D/CaQFHKa2WtLV5RU9f7gDhFHibMRPg7VuHP748QSYt7Zg3PkuX
	lhrlxO9Js/vsd6+Ta/hRBxgoc4xIxkXOqHk2wMgXdSkQ/+MYoo7PofadvASAs+2WC/5bNoaXkPU
	AaEIpduirHC4efR/AEaZzO+u6NAUHXd8LQA6K/HCBOSPgS7ScnX7Ok8KtMoTKvSYG30AZkyCXFF
	CEYyFF8E8ssN2CXiKidrrEy5iAmqCWGhG3uOqMefXQ9JHhaJEO5XBDo4RCdoNaFs32qjPEOcaL8
	kVw5Ojy4DNqXGVFaqYKY9brO+hoZNvSj2zkkP8cOITM5Y/tasQUs/4fWR1qArvjAhIrTDytqAaT
	F2dcAjI0kMW9VOd79ObtOkiu/frK0+N54D+GII0QJ/GdY67IFt5o+ELJpVjFRWc4c/LXpsYYldv
	84J+Pnd/SKrRaEnSV6w1Pj8axUxLbx843/xxFsVx02BSSWyk4zYApv8M/x
X-Received: by 2002:a05:6a00:17aa:b0:899:f331:9bd0 with SMTP id d2e1a72fcca58-8c87ca51d98mr41616171b3a.43.1796215161526;
        Wed, 02 Dec 2026 04:39:21 -0800 (PST)
X-Received: by 2002:a05:6a00:17aa:b0:899:f331:9bd0 with SMTP id d2e1a72fcca58-8c87ca51d98mr41616129b3a.43.1796215160972;
        Wed, 02 Dec 2026 04:39:20 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cbe173453dsm18486828b3a.25.2026.12.02.04.39.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:39:20 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org
Subject: [PATCH v2] dt-bindings: arm-smmu: Add compatible for Qualcomm Seca SoC
Date: Wed,  2 Dec 2026 18:09:16 +0530
Message-ID: <b6bc35c74ced4f495954cbdfc7cf1116fbfec2fb.1796215156.git.yadu.mg@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=K5+3jCWI c=1 sm=1 tr=0 ts=6b10117a cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lHObh2IfMKzVuqTG74EA:9 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: 5qdgrBZMnh7DQwDlk2dX3W4gDie6KkO9
X-Proofpoint-ORIG-GUID: 5qdgrBZMnh7DQwDlk2dX3W4gDie6KkO9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MCBTYWx0ZWRfX3fZsgpv35rni
 sQvW8EugVFXoSfgz1fnEO0qlGFZFb0mHYGAXzmBEgiMSs36uuSLwruYCJntUl2sCNT3tA8tgS7u
 9bra5++8xrYxqdFIWzlQV5aj5ZLytJ8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MCBTYWx0ZWRfX+Zbf2YrD3Znn
 7AOx5w4KZs39sJbum2Ifq9WRTgd49fAQcsDJ8ZALlq+IY3yitGI2leDklC24t1/R2tAPHe4bLwQ
 xgYRt1omhsG0pEIUwx824Mb9pPZPPjxWT7DMuy/97uHCCLhwUxfZjhzeyuPnZUiq1er5KWanjZa
 YMyz2mlSVYVSycKlOV/nbDN9I8rjQbKDVAlNiJ21JKYsxj/gfBGTMCa5teESOObp9vQ4TuvvXy3
 GFsPzdWyLFGbCMTe/CngOtVj1PMvDKpLpFGkZK5/UIUq8r8WUf6U4yi4i7110ZZyhVvff3PYsWj
 /xSFMbJhfNjS4zrHg1ph5AoYOjgVtr+uz9ERUuWsYi253REzj9D7GCarUa34PKwoFa8v8vIiM9C
 cMWxI1SxpW3YlWnawcgUl/6xtuAz/eN+cRAWfsCViuePU9B2MW6jS3lzNyy+eQkrY/dK2zX7Ezc
 aAgYCXmK0S0qqXDaCBQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 phishscore=0 spamscore=0 impostorscore=0
 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020050

Add qcom,seca-smmu-500 compatible string for the SMMU instances
in Qualcomm Seca SoC.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC.

The Seca SoC device tree using this compatible will be posted
separately, once the bindings are in place.

Changes in v2:
- Also list the compatible in the allOf block that disallows clocks and
  clock-names, as done for Nord (Sashiko)
- Use the arm-smmu subject prefix

v1: https://lore.kernel.org/r/27f6e560a71f770078ef26137207905870c6ce58.1795517644.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.
---
 Documentation/devicetree/bindings/iommu/arm,smmu.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
index 6748351c7812..43d478237270 100644
--- a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
+++ b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
@@ -59,6 +59,7 @@ properties:
               - qcom,sdx55-smmu-500
               - qcom,sdx65-smmu-500
               - qcom,sdx75-smmu-500
+              - qcom,seca-smmu-500
               - qcom,shikra-smmu-500
               - qcom,sm6115-smmu-500
               - qcom,sm6125-smmu-500
@@ -638,6 +639,7 @@ allOf:
                 - qcom,qcs615-smmu-500
                 - qcom,qcs8300-smmu-500
                 - qcom,sa8775p-smmu-500
+                - qcom,seca-smmu-500
                 - qcom,shikra-smmu-500
                 - qcom,sm6115-smmu-500
                 - qcom,sm6125-smmu-500

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

