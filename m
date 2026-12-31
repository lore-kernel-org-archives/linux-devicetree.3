Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693001;
	b=W2OycufOUrQmsDy0EwIIXASRQvREpSgTYD5QTuKapYA1MLCRf+0iDB2X9ymIdgerVaQ3
	 VHPqekmDrOK8GF/Z4fR6TRiYvAtjcWxWTBNsg7cTEg8LbWGYshis/HgCfAv0R3Nb8I7/C
	 r8Fzcjkbo/YmPxws+VD/LuG/f00Ohs1fA/Zzr6KlkpJbl4zOabj1fmYts0kEiYzgMiJES
	 M38CzEdbk2rY0RLvjDVtzitCad+puGkom47OjQ7cZ5OjwSz6hZMWTer28YdtcgFERkV5D
	 DOi5SYckpWLemk6RtMPlktyiJhXHASKYzuJtFObHUHNtkdUqk11gJsj7NFaHCAUZwZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693001;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wiQu0oFYhoKG63QjNA3XxcBj85CdWToKy6rOhPjhqnE=;
	b=RLVbkggIW4Zg77Zwqz5qjQ/wFbN0wP9YlksBCgb1ikI8PFmh6A9t8RpbAXPdBH56lQe+
	 CQ57Rr1xQkLzc/cItpSQQOmqGaXt82WSBFeOXc38L7o7W82i16MbnR0vCYtUB280NXNOK
	 kpH71h8IiiG5latei+8baI6x8hB8bgipl6V9sLpscgE96tc26RxpxjrcA7NsXM0N62BJv
	 LqGFQgiBbs0kjp+Ul4/hsHYzejBEGDRzHMJRtdnoSoRMpWYTXnw4EqWXohxZOw0GYQbeP
	 /YC0S4xvR0C8zPwO5Rk/R4NGrUJQWpqLhS5RIgDteXHxVXx8dxfoDGxcuf3aAG0nraA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P1cdykfZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ihMHw2Mv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 733E8606A683
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 04:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 733E8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P1cdykfZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ihMHw2Mv
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV26Bbm2873797
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 04:56:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=wiQu0oFYhoKG63QjNA3Xxc
	Bj85CdWToKy6rOhPjhqnE=; b=P1cdykfZJ2qXYI/E/F9kbkjJzZVMrSHWCYP8cq
	A+zjhr2wn/bzhNEqPijMuryNq+J4nEoOsYEuxySS1sqVqUEcJW8h5PDXLBD3Ta9+
	PjA4UN4xCssGmf4Of08vqADVNFVxy74u3hnksU4Wy5/dF4BYVVfcO8Zfdb3qwOMT
	KuzcqBRQj0+cI+S2GWj876P7npPCZxmPuSX8FM3PYSslcFI3cp6wIqAGaQ62SuyY
	cVdwDN3rFzZfH9gnGoZVamTHmqJacVAvIHg/dJOZyRECEhErD92IcFeDELO+Am9C
	n8d473l/Z/Vyco9hacu9x3a+lbKEHVv9RjEDBsyGSwb0zaKQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwdu40aw4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 04:56:39 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bb93a6b92eso9377825a91.0
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 20:56:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798692999; x=1799297799; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wiQu0oFYhoKG63QjNA3XxcBj85CdWToKy6rOhPjhqnE=;
        b=ihMHw2Mv/YGe//OQVfKSjGJbLAsYcoQGpKYLrTOoUQ79O1hqtgadVr/HENhFBF2Db6
         CP33iasj/kMiiQS2DTBTTdbGB2A6+Jx+hNBIvadwk1AA52Yb7RMN9fmffl/hz7R/POk3
         xGbSS4AQc0bPaXTSCratt+v1CgnMFuFj8GZ/Zq4UBdrE8dfacICe5ush95QwkuNz9nA0
         CjEEj6qevmdB7RJJVSuP0qJ0Irfn1Ewd+hkcdXWfiHTTxe2OynrH9NxRLftx2S5MPdMP
         hRThwyH64hC9eUEOhXoNnUTT4baP8ck6XHMltiV1jyoHjCJ/aAanW2oB2fFiN2+a6xo9
         J3XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798692999; x=1799297799;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wiQu0oFYhoKG63QjNA3XxcBj85CdWToKy6rOhPjhqnE=;
        b=qKiS/jQgUD7KtIwxqP1A/MFJtXrs63AdI7pC4BFWCJiaJE38+p2r6WF7RBnRLYpkTL
         NhqzPTrEQlCk172IMmvJ0zimBKazmy7gGuZm/xcmDeH526T0PK9giSIf1DJ66T0h9HLr
         gtuHFeJPEXrcBR4K6gtsBkZts+EUSOyoIDIO2hhIBEvBAkCTo1GLJhpNZJD488tM6uY8
         B5rpEaJNPtByL2tolRFt86LfltXdO0HCWyZyPl87uvldJ7ELFUeX/jcR91PezskTuNQk
         Su8PizbhY9tqkIBR9O2Q2ZInrqNSqjcj1Hw6CjcifvLOEbe6V7djHIN6UNmzsoUbfXqh
         WX+Q==
X-Forwarded-Encrypted: i=1; AL+hErG1sDDro2fb+kD/B7s0XfB8voj3VhS9gvpSGp/O2Roc9CkPdriqquSDFCUSzwbDlgzlPlj6DQVSGFAJ@vger.kernel.org
X-Gm-Message-State: AB4q+uEQkXp1ZWKF5QfedI+GvFh2X7PQn40lMRp+oPo99v+c5ESgwZpq
	PjM+7gutoq0oud423nnpix7yvuyK1HsN2IoD8PWVffYZoO2WJ2INWXt2yQWwds12+40ZY7fVOsg
	KMGgxqBAxJUc9dBo3PK2U7iRZ/nW+k3Fyjkz1LwS4/dJ1CmYe88XWrHm+aVmrnn5L
X-Gm-Gg: AZFdTZeR7EBJ1DrY2omDIQDKOwdv3bbTNb+z0AvIeTdzCj5gQ+Cv6qilc8u6xakSTi2
	xeQRtiid68BfCslpSa5eNosaYRyJtjqkz2DTutkV3HNe/vShEOSBlhdx8sg8HSLdUUSpBbs7C7Y
	+SRyCjZjn+RRdDW6rGxl9raSFIdCw4WtNhTLzsEQ2Jncpix+d6fNYGsjMDfpTgm3wES+zbcSwCR
	MwMf/VBm1/deu/DEB0BFGmPRZJa3JW9fYlnnKunTajygDjAVkP5vEI05xKefw7yRSm7zlgu8/FI
	o7XT067OURqQtTtXdtijF5AicdNVq2cLE3Fu71tLuXWEKtHgexxBbHgK1xFqvsprINO1Q3Ws6QO
	tjQINnH7YDjVrLHmNTjA7pem5udLnDcIaQLssv1CrlKp4ACF23z+YNvFi4bHsJ0+qecmpFJRtRM
	dxIAcXgHmy
X-Received: by 2002:a17:90b:4aca:b0:3bc:d1a1:480a with SMTP id 98e67ed59e1d1-3bcd1a148e4mr4831397a91.29.1798692998428;
        Wed, 30 Dec 2026 20:56:38 -0800 (PST)
X-Received: by 2002:a17:90b:4aca:b0:3bc:d1a1:480a with SMTP id 98e67ed59e1d1-3bcd1a148e4mr4831369a91.29.1798692997935;
        Wed, 30 Dec 2026 20:56:37 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc28525b77sm15942909a91.2.2026.12.30.20.56.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:56:37 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Subject: [PATCH 00/10] drm/msm: Support for secondary GPU (A735) in Nord
Date: Thu, 31 Dec 2026 10:26:22 +0530
Message-Id: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAHbgNWsC/2WNzQqDMBCEX0X23BUT60+llL5H8ZCatQ3URLMqg
 vjuTfXYy8A3MN+swOQNMVTRCp5mw8bZAOIUQfNW9kVodGCQicyFTAVa5zW++gklKpEVZSaaQrc
 XCIPeU2uWXfaoD/Y0TME5HiU8FRM2ruvMWEWWlhEPr9z3HTGr/bGKrn+HAucUEywzLUVZSH3O8
 7tjjodJfX7KOMQN6m37AsD5pzPUAAAA
X-Change-ID: 20261231-nord-gpu-2-a157851c7df9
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
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Shivam Rawat <shivrawa@qti.qualcomm.com>,
        Haritha S K <haritha.k@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798692990; l=2847;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=0tQw7NFpX3xZmCThBXvDfYw7edVgEFBnvlfDHxpeWEk=;
 b=XCnF3WXANbSjmjGDlWt0rqh7LjP2jGhMsCKTnU/+w0j6eoj+q0cCsgmv3lfbKEQr8EGzQncCN
 WO9XRtSCaH8DUoLzwdYW3PYLCH0H0sSxNfvCeS30Wx0TWRoD2cti/o5
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX/C4SvfppNir/
 vNng6OE5VRjKNbHN4W6nAm0c4EinmHHNmk1lkefT0NsH72Y0/dXIDevYfRC1W8Bvr7dFyPDxG9A
 Amitu9Lkdvx5JCZZvEHJgk98x9xiTlY=
X-Proofpoint-GUID: YJXByf2AjcB_lUhPAbXimikIbEdq-N95
X-Authority-Analysis: v=2.4 cv=dPYzC+Zb c=1 sm=1 tr=0 ts=6b35e087 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=NwvUsi6rDWV3Nzbu66wA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfXwUNkGhbdDHXd
 yClSOj2/efhSYsAkWUYW1ml7gUvbD054g2D6bOT7Rd1w88n/MW7trGTA+pYglJUJtSmmZZDwT6V
 zCLkLmeaiOkJxOcNEElGwcraZ4eTmOO5zSxmPFJvmq0LeBwt6hpyTBYr3ne2oa8od4mDSb7pKhM
 BFlx4/zc1bTpBNKAUzvRq+/DDUPAyRy/U7NQoJzwE6/Xw/tyRfO8xYA4Mmc0uqIuLaSUtJIjP3O
 DG6mIlNZdC7xWVfWwlX8wGwFAM1ry8Q5s21evSiyn5WugMc52w6mXCfQm0Eh/pSk/cKxmndWY/0
 yqtfse8k5fvwNvagrO/3v/wsrvQfqjLQPNlEiCRkgOl4d4etgEmjL2eV7kNn8sH/IuPgcnxr6Ro
 sKTCmznDW6uazvoEkskjrAViW0CmJUqxISzl3rCPlgtgz+coThf8V7YUIjjB6yOqE9/9gvH24Qz
 bR/CmR2CVZ0uk8sTv/Q==
X-Proofpoint-ORIG-GUID: YJXByf2AjcB_lUhPAbXimikIbEdq-N95
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310019

This series adds support for the 2nd GPU present in the Nord Chipset.
Adreno 735 is very similar to the GPU present in Purwa (X1-45). Some of
the external resources like GX rail, PAS ID etc are different compared to
the primary GPU (A753). So, introduce a new ADRENO_QUIRK to detect and use
the alternate resources for this GPU.

Initial patches in this series are a few fixes to move static variables to
per-device GPU states. The remaining patches adds driver and devicetree
support for the A735 GPU.

Mesa & linux firmware support will be upstreamed soon.

The driver and dt-binding doc patches are for Rob Clark and the
remaining DT patches are for Bjorn to pick up.

Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
Haritha S K (1):
      arm64: dts: qcom: nord: Add Adreno a735 GPU cooling

Shivam Rawat (9):
      drm/msm/adreno: Track zap shader state per GPU
      drm/msm/adreno: Add a quirk to identify the secondary GPU
      drm/msm/adreno: Use a different zap shader PAS ID for the secondary GPU
      drm/msm/adreno: Use a separate Gx rail for the secondary GPU
      drm/msm/adreno: Add support for Adreno a735 GPU
      dt-bindings: display/msm: Document Adreno a735 GPU and GMU
      arm64: dts: qcom: nord: Add Adreno a735 GPU and GMU nodes
      arm64: dts: qcom: nord-rrd: Enable Adreno a735 GPU
      arm64: dts: qcom: nord-ride-embedded: Enable GPUs

 .../devicetree/bindings/display/msm/gmu.yaml       |   5 +-
 .../devicetree/bindings/display/msm/gpu.yaml       |   1 +
 arch/arm64/boot/dts/qcom/nord-embedded.dtsi        | 103 +++++++++++++++++++++
 arch/arm64/boot/dts/qcom/nord-ride-embedded.dts    |  24 +++++
 arch/arm64/boot/dts/qcom/nord-rrd.dts              |  12 +++
 arch/arm64/boot/dts/qcom/nord.dtsi                 |  87 +++++++++++++++--
 drivers/gpu/drm/msm/adreno/a5xx_gpu.c              |   4 +-
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c              |  21 +++--
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c              |  11 +--
 drivers/gpu/drm/msm/adreno/a6xx_gpu.h              |   1 +
 drivers/gpu/drm/msm/adreno/a7xx_catalog.c          |  95 +++++++++++++++++++
 drivers/gpu/drm/msm/adreno/a8xx_gpu.c              |   2 -
 drivers/gpu/drm/msm/adreno/adreno_gpu.c            |  22 +++--
 drivers/gpu/drm/msm/adreno/adreno_gpu.h            |  15 ++-
 14 files changed, 367 insertions(+), 36 deletions(-)
---
base-commit: 546307c6c6473bcfb27624f046b71dad4f017313
change-id: 20261231-nord-gpu-2-a157851c7df9
prerequisite-message-id: <20261231-nord-gpu1-v3-0-85d21872d466@oss.qualcomm.com>
prerequisite-patch-id: 19eae4ebba9eb7c93da0e670d079d6bfe2f7abe5
prerequisite-patch-id: c5132007b9278401875f21851fb16c96c6b079f1
prerequisite-patch-id: 01f6f94a2887d2217b5e27b84638f8ee375070ee

Best regards,
-- 
Akhil P Oommen <akhilpo@oss.qualcomm.com>

