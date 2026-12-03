Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285876;
	b=oecoDdQM7y8MEUZtS8mewEY1YwhRT/ghz7koSYtu9LYJQZPjxQcu82kB2XSpxSxT8QRg
	 +KWP11DwI2gFWC8AEY2XmVNLXkF3oTbyFXn+6ZiuGLvvasN/1uLRtjSZ5Uq7dWUtHLb/6
	 NWZk2A1xDne6x+u2oRBblFScJ3xh0uksZGkWp46z7VTm7cTHfgnr6wNK6EtPK8AFrF4AA
	 OvAHxlfASnSbgG+grkwp/NnQ5Tf51foaF9+C5Q5izLeAR5+CqEGMT3vlKg5s7JYtOuPa/
	 sX7E5Y9DP5eUX3VkaRj3+z224mqId8oXPURmUMsCFLQKopfce1f7FGPzQJ6jQ11b2dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285876;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fm1un2ZQ9RJnxs863/AFoDUaXUy9F9SFyPj6lORQQPE=;
	b=iQps8xNS3wFFQTwxdZsji/x/CpbBtQ7n5pmgiAZSctoA9dtmImwZT3kxJgt8kLEUrhRL
	 n6iwgvg58V/dvqfzazOzfYvqOKMkbL4GXySzz7CZuJkSCb1oz7Z6zNt9FRkJSP0Z4uuSi
	 dsonTQeCQ5f6ITDO56MBX5v6hk9Fp9jCrIRcBBcb0C4fowNHwesiMvKEGivbXwA11k7cR
	 gGTVH04IDGtSvkUlPe01Ezhgnfd5O7qz4YfK8qcN/LQgrGhCeC/sX4dJidqf871zztxjs
	 V8oelQDnkvB3Tzw6ECJoVwAAQ1oM781rjvagrweMB23ay2ktVoXVIc+nVH9Lh7x9sYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CFuPKwbw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="WEGDC/u7";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 972D2606A332
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 08:17:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 972D2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CFuPKwbw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WEGDC/u7
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36mwgg2592076
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 08:17:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=fm1un2ZQ9RJnxs863/AFoD
	UaXUy9F9SFyPj6lORQQPE=; b=CFuPKwbwuhZYFyp61zQlnqb7Pzh7z4SLySM3PY
	YkdFlh5XRXzt+ayF6tOJyTqhrKdV5jeROqDPKWhl8mJDeJveeWNAANYWZaMrJLyG
	FMqp7cHdIaQyaeiYWiUctb+QW4HQczp+9dvc1ThSOUnpdsWOFqz6x0SWSAFkNua5
	pr3ZHrKbCGEDS5A/q0G+ucMaQRV/qzh4vdaamActqEo5N625alAuAS+HBCYEuFo4
	kTqxsz1HMQJPRdEF/HbA7xoRLtJRZSLpx/6LQ3rS1u20HK1NrDeVWK8IsEiJ/1HG
	fW5CegDRWfG11rqcHkuQPGTjdP0vEDVUO684Ot1FluGVqNwQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g40bm4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 08:17:48 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3ae19907a31so770214a91.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 00:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796285868; x=1796890668; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fm1un2ZQ9RJnxs863/AFoDUaXUy9F9SFyPj6lORQQPE=;
        b=WEGDC/u7CPyQFxuL+pt+lDKtWIrz9Ozds3Vt5UtM5dhmu7D44adcxuXLpt9N9auxSm
         6drQOko0SrGaORzuV+vwaExDNZZskmy2u2ZKX5DD5xuo4oPl/VZOqrFVfhV9z0xbav2S
         JS5Hwon7kMVxGGuh5D9xAitGrroDrtqj+CwlbH19ZBoKZ+evXGwvQr0NSQaPBNnzvdJO
         rhVqGWfT0vmPqoXhgAjt/rqzPqkraVIBDDoQfiy7CB6RGmnD4kZcmh8JdICLG2+b1HG5
         2DX/VbsP8LWbmny484emSFPBkYHVJRTMSzdESQfZTDkbiJQ0QngIb2mgKlDgrfIdyBFm
         JNOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796285868; x=1796890668;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fm1un2ZQ9RJnxs863/AFoDUaXUy9F9SFyPj6lORQQPE=;
        b=pAnl+8mkyK9pAOcyTAnRwX70pxZd/FGmWn8EFwKpp7RwtG2o1n+acWPaziAtPV/zEk
         oR70MTUFS26b8dQ45js8Mw4oFB5JoY3V2iOa93nn73eFiJxpz3fxQ37BQrvtaaov7WfD
         t4riFoPf6xJrQtjalavHLcywyALeVJDeDpm8Ib3Ih68XutfDv5cXD8ZU0LlSxY+JgYgT
         97tkZRmZ5YPhyiQfYtkLBbdrDV39QWCSBfMGZEmgfy0gLBoiaiZku7DjtF95X0u7qiU1
         b99iN0b5C1T2bRmvgWkBVu/Gd52/uAbytrte1hJsZ1l1HvYigv/dsg6+1lWUeHHrusLq
         35PA==
X-Forwarded-Encrypted: i=1; AL+hErE4Vc3iuCVLm8wvRRCeK4TglMc35R3fW62YjFGl5+PetifaUer/HfaoxVhIRZiPdWhZISmO7KwUfpoW@vger.kernel.org
X-Gm-Message-State: APuU4Z+OPxkiMzQda/Wi0/c5nCdx2lrTs+ReIuT6y1XnEFkeMrnT1ysi
	5mBdKAPC1y6dFQguRDr0xFONC7KJFm4vhUzjmaub+WWgdJBEye8oCOSJgiYOBETUJ3zZ2EwLDlQ
	E6N0R2K1nd/lfedtcb5iV5+sdtF7tJ3N0uUB3tBwLLh6rOJwjnBCKQm9my38XqOsX
X-Gm-Gg: AZFdTZe6zOCw102LSNgIZvbYzgK7RTWRFTO0pWuoRvx8Cclk/spWnpowx+SnJh67G8T
	bmJT7erbiISF2TQFAD5Xe/wgtv8o7NUCUbduKzINbUOBZ/UWtwJyWnBWAd8uZReOJaxeNP2Yp4u
	4IA6Dbf3aofc4daHis9l0ke7SUgMx1638MUXPWnd/6hX6FyEXiNXz0BzeU4KgLEHbvo1K+2r75V
	DQd+F8jSa9mM7P3yzDpp+B+Ym6I9hxCHa7PJKvxMHrrmTcuNnBn09v8AU8pnKVz1sKkxmhMIwUC
	/tGVdX6yyAUs/udZJ1Bbx2tNZXZQuze866K3ZROQINoqLVOxykRxe2DTT3RFfhXy0/p1oMgZPZx
	FFOJqmjWrCzcD3E7ENPYLex9qjrSUOxddv114lhZTz33Zki/nE9YFKT4MSw2AEYlAXPHFBXahLC
	oEapyX
X-Received: by 2002:a17:90b:4c86:b0:3b0:9bfa:72ac with SMTP id 98e67ed59e1d1-3b5cb6a5761mr872581a91.21.1796285867977;
        Thu, 03 Dec 2026 00:17:47 -0800 (PST)
X-Received: by 2002:a17:90b:4c86:b0:3b0:9bfa:72ac with SMTP id 98e67ed59e1d1-3b5cb6a5761mr872559a91.21.1796285867428;
        Thu, 03 Dec 2026 00:17:47 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm3245530a91.0.2026.12.03.00.17.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:17:47 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Subject: [PATCH v6 0/3] Add CAMSS support for Qualcomm Hawi and Maili
Date: Thu, 03 Dec 2026 13:47:40 +0530
Message-Id: <20261203-hawi-camss-v6-0-6a30cc09a064@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAKQlEWsC/22MQQ6CMBBFr0JmbUlbW1JdeQ/DorSDTCJUO4oaw
 t2trN385P3kvQUYMyHDsVog40xMaSrQ7CoIg58uKCgWBi11o5S2YvAvEsGPzCI6qZzZh0PTKSj
 CLWNP7y12bgsPxI+UP1t7tr/3b2a2QopoXDA9dipoPCXm+v7015DGsS4D7bquX0fz48KrAAAA
X-Change-ID: 20261125-hawi-camss-d801843c96b1
To: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796285862; l=3517;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=LAMb2QuYvalMzob7ZbYE/clxvQJn1UpZrVlxXI3fUeI=;
 b=jeAvmHhKzmZIvjf4LAv+zxwwi4Jz3wBZIXJ9yeAON9KQCwSYrCWsr5cwkjP/31/EidE4EX1pD
 0gm1APLizXgCm2/V0w9mGlHoczw8rcpI0vGpuets4YzN+4X9Y4cQXOm
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b1125ac cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=PSXh-a3-1L_3D_hhYzAA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzMiBTYWx0ZWRfX9hwsa1IoHuN2
 A1ZeyybfTw0nJvM8+WquNXuv1gilwtsyJzDkbt0BfW3TiN8vE3XL2lTzjTtoivgSLTackgTIuv8
 jBek7zTiEErN8YVDhdEMsUKdieUaBcibfIgvpQ6ZT1GtPUDUD2+U/YiRRAEhVoXeaECRI3kexm1
 lShVdmRldiVQ2tvsstTElNOasTsJqa7aW+83DPpEQNTmb0pQhJ9YRUk5jPMbnixVKQBbjoT/8y0
 n1sXsMZn1vr1k4pNnLn5OJEBEDGejmb/3G6ePJFD5oMp97o4DZByD/6pe5p7AbQisl0dwdPx4qG
 g+76zpo6musit/QUrZEsO591XAkAkKb45X5Rvr+AFQxF7h5GMMtVMkBD7sn1KOBo/FlVSuToiCP
 oZgbubHRi8f0s1VmFVSB5lTJ1JCG4xzlBoi1At2E7hFFEOGhQmW9Rrs1dsd+tUNj22uVH1YfZHI
 zmzRq3W74OdVBINdIrQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzMiBTYWx0ZWRfXwOteMOiVWaWO
 /qcRIN4Gi8IM3r+7b9lw2symx40toRpkUy1H6JxgG/iGLgJDULSytYpVFxKKzXkxV6DxWEdgXFC
 XvTSLGfvexvGJqUuJT3qIg6rEHbG6e4=
X-Proofpoint-GUID: Ru12juN6FL7_l9y7uFGoMD7AgMdv5978
X-Proofpoint-ORIG-GUID: Ru12juN6FL7_l9y7uFGoMD7AgMdv5978
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030032

Hawi and Maili are recently announced Qualcomm Snapdragon SoCs [1].
This series adds Camera Subsystem (CAMSS) support for the Qualcomm
Hawi and Maili SoC's.

[1] https://www.qualcomm.com/smartphones/products/8-series/snapdragon-8-elite-gen-6-mobile-platform

This is the CAMSS/media part split from the previous combined v4 series.
The I2C CCI and CSI-2 PHY patches were posted separately as v5 because
they do not depend on the Kaanapali/KNP CAMSS media patches.

This series carries the CAMSS/media patches from the previous combined v4
series: patch 3/6 (CAMSS binding), patch 5/6 (CSID clock scaling) and
patch 6/6 (Hawi CAMSS support).

Link to combined v4:
https://lore.kernel.org/r/20261106-hawi-maili-camss-v4-0-d528c7a797b4@oss.qualcomm.com

Link to split I2C/PHY v5:
https://lore.kernel.org/all/20261125-hawi-maili-camss-v5-0-1483b7f68dce@oss.qualcomm.com/

Hawi's camera hardware topology:
- 6x CSIPHY (CSI Physical Layer)
- 3x TPG (Test Pattern Generator)
- 3x CSID (CSI Decoder)
- 2x CSID Lite
- 3x VFE (Video Front End), 5 RDI per VFE
- 2x VFE Lite, 4 RDI per VFE Lite

Maili shares the same IP as Hawi. The only difference is Hawi has 6 CSIPHY
while Maili has 5.

Used following tools for the sanity check of these changes.
- make -j32 W=1
- checkpatch.pl
- make DT_CHECKER_FLAGS=-m DT_SCHEMA_FILES=media/qcom,hawi-camss.yaml dt_binding_check W=1
- make CHECK_DTBS=y W=1 dtbs

---
Changes in v6:
- Rebased on next-20261202
- Patch 1: Picked up Krzysztof's Reviewed-by tag.
- Patch 2: Reworked the CSID clock-rate cleanup path to release clock rates from
  the common regulator-disable error path.
- Patch 3:
  - Added CSID instance IDs for Hawi.
  - Used the stream PHY configuration lane count in the CSID 1190 stream
    setup path.
  - Used csid_index() for RDI buffer completion.
- Link to v5: https://lore.kernel.org/r/20261125-hawi-camss-v5-0-d48c4feb1c2e@oss.qualcomm.com

Changes in v5:
- Split out CAMSS/media patches 3/6, 5/6 and 6/6 from the previous combined v4 series.
- Drop the I2C/PHY patches; they were posted separately for I2C/PHY pickup.
- Base on Bryan's media tree where the required KNP CAMSS patches are picked.
- Link to v4: https://lore.kernel.org/r/20261106-hawi-maili-camss-v4-0-d528c7a797b4@oss.qualcomm.com

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

---
Hangxiang Ma (2):
      dt-bindings: media: Add CAMSS device for Hawi and Maili
      media: qcom: camss: Add support for Hawi

Loic Poulain (1):
      media: qcom: camss: csid: Scale the clocks with the CSI-2 link rate

 .../devicetree/bindings/media/qcom,hawi-camss.yaml | 317 ++++++++++++++++
 drivers/media/platform/qcom/camss/Makefile         |   2 +
 .../media/platform/qcom/camss/camss-csid-1190.c    | 417 +++++++++++++++++++++
 drivers/media/platform/qcom/camss/camss-csid.c     | 206 ++++++++--
 drivers/media/platform/qcom/camss/camss-csid.h     |   1 +
 drivers/media/platform/qcom/camss/camss-vfe-1190.c | 217 +++++++++++
 drivers/media/platform/qcom/camss/camss-vfe.c      |   1 +
 drivers/media/platform/qcom/camss/camss-vfe.h      |   1 +
 drivers/media/platform/qcom/camss/camss.c          | 233 ++++++++++++
 drivers/media/platform/qcom/camss/camss.h          |   1 +
 10 files changed, 1357 insertions(+), 39 deletions(-)
---
base-commit: 1c776b6c21f78619c639d724813c54613d8476b1
change-id: 20261125-hawi-camss-d801843c96b1

Best regards,
-- 
Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

