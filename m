Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158934;
	b=PYEoif0nh2LYq8jICgldd0HTu/HMyTHQpSV0Q9y7FibXU2TAuIKaLcwN79s83UsomV/S
	 KqN6vHPiMM9Tktrsfbvq9/9VHL71+2hDX7I6Iq+R5ZswmHt01DZv9FrtxL9w6676oLuD4
	 /YmcIDKTM2tgBohKLl2bemiAvbPEwYdk6YlWYg8xOaXdVxnUv7hPgEgnaoydCnb7rdOjW
	 uiP+0SvaKtIR6qIbeTKn6TskggcNED6hgRT6/zyJ5JPtaR8PQKR3xlv0MgsuPTEwNgalu
	 iy0I2kkgW3y9iSdTggqNrxQgZYqBBcL9jty7DxAjabKQXr1DX+FQWUdDmtm5kS7coYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158934;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Gq+LmpbEkXd7EjB7JO6lReFqHZyN/gZitEV4Zm//CY0=;
	b=JkGuadiZD15UpBupus+BXM24MUV+n6OuCaXYkQD35Id+ubfUW36Gbbz7wzpJbZrqKHdA
	 AzLxyEQ2wyZzjf3ZKv1P39faMzVjdxx1WqpjW1yTarDeduZKpLesKWbWT7C1Cb0VjG7Lk
	 slgZLsP9patTWzsSFQxJxaaZRokVFiua8xbMXeRcXVtRaiLKrl+tXfUkD9I3+mdQCfxv6
	 RDUXTkmBdA+HYjF73d93Pw+GYyPCwSC1ZKARHt9jglFezueeLho6ENy6Y13wRnwjtJ0Az
	 5nrG66NWb3XsLQxOx2WWZxG8JxnWfCoHsh0VTw3Da/oqrM38kmg6Dgp20wr7HKmeKaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GqGF9E3y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aFYznTEG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB222606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 21:02:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB222606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GqGF9E3y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aFYznTEG
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1JfYP3079661
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 21:02:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=Gq+LmpbEkXd7EjB7JO6lReFqHZyN/gZitEV
	4Zm//CY0=; b=GqGF9E3y4YR4q1IlxpjRlfdk+VRZFUnIC9kZMjQ7fWF7r28HELS
	V4zVoeJGPdUAFqiGEXF/vf/ee98gMGFCLg1Y0VhU2fuNJz0eNo8MOO2/ny0MJXK8
	vqfbqDsygR3FNmvS1qIOGO97dN40VgspngIM1nXt2i9aO6pPIa4Dz6sis06S6J79
	QC0pszXkQevhRMsbHtRF4QYNkc3vCb0BjYTCMl2uztUZMd1MSjXH/uKzCRVNTF6A
	MpK6qsDupBCoPhiCNPotFAZBKkAZeSFFMp9EfCrqcQlm3dGruC97g2Cy/rYsipAZ
	21q92KRtXZL5ntBGmEGfRUGuiU08NSeN7PA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m8884p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 21:02:11 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so17866677eec.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 13:02:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796158930; x=1796763730; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gq+LmpbEkXd7EjB7JO6lReFqHZyN/gZitEV4Zm//CY0=;
        b=aFYznTEGQG3F8bku+Z113qkR5fxdOgbwegLpekuaXiwwt7bVu0TzAmWlrIH57jrAeW
         mG9NbPgjg1mmpavX7iluE5ScQLQ5EcVPZxJ02I6iJnIlqweFNugsU2z7EfMd56Y4UaF+
         ZwAm1amk+Fih+CM6ikji1vzolwdbVHu0farzNHfBVCiyQabR4k5ywtIAsezzlnCo8fSM
         /dfQYPU8mhiFBXFBrIqdwCVQ/7Yc/5/ZU4rlHa0DgN6fowdiYZi4wTb35cCKV6Thc0QW
         ItUKNIjq6ATIornoJ+SZcOGYeszn4vs2UBfVXhPkApl+MYFY1lHuqsBIkJaDemM4E6LT
         VVGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796158930; x=1796763730;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gq+LmpbEkXd7EjB7JO6lReFqHZyN/gZitEV4Zm//CY0=;
        b=25QQcQP/YCk7fCi3RIc86wSDsdApogKk+2s6phS39WIEUBXnjyMzcJh3aGVR4M9pGq
         LkWWywIcUZqfgPDQ888Cxez7RjYpuy3y6L0z7/ryY6VZHYvr7zinly3+w1Yz6svfIWiE
         ZiRzHg2Di0BK6YIzz8XohBjuvdkiRGJgHc/Tt4In9yoWFhTUaYbBOzEhdG78r3aegguE
         48132qVmm5i09o9+WgIvkpJanDplfCuOagTTNVAxi57m0YYLNGjCIJdoh3nwrBgz/SFI
         0EPLLd+Gzw58EOslrk/0ANAWa/2nwLgDxYaoi+ZZNHsuSWH8/fCEmLmwBbJ2I7p4Xv1i
         t4kw==
X-Forwarded-Encrypted: i=1; AL+hErHeysCpeYZRJWWM6HD6YVGKvdF/ChFuz2wG952m4s2yxgVvK7vx72OTpmezlQY6S2Z1hVP3knM+UCWE@vger.kernel.org
X-Gm-Message-State: APuU4Z/azmCFfudAz2Rs4bkw4hne9GzZnbeu1V56b8WyBydsr9TfvimU
	ZtJJp9EzAFCP/C/WmTDqhF9ITa4K79YiBS1Z+nSs2VF4k4JB9KAffF9evrUbFdF8+1goes260DM
	2ZI1dIdsTE6dcbPHz+rvcMHar2GJDIK7GIlVV8WPYpdP8rWL2KobuQgePxKAdIj+c
X-Gm-Gg: AZFdTZcnQ21/B/JLm6UO3KffUNSQv4/iMkJ3qecbGTys4crI1uVZBT6Y7LiaBwWGsVF
	BwKnBa4J9xAYLGAop3P9rBrZnsTpyZ0HjCaXgA/SEkvZpaKdP/y9kXf2vfzHQyWzdRgRcghm6xn
	s+uPS3oR1gWesucZgI0JA+l//tpBA3sQRNyLthEFA+3aYEIYacM6Pm4FwFNSO464gvxuldmy9hw
	wEKAPLpv41UYLBTZszezX3RyDjf98cOrvMB+220x/qgPavlZ0NIDjZTqe0uN4qnH3JQJw7fBDP1
	QP2VoanWtNtcmgetS0+co721yo4CFGLZDIlbVgPbhf2aaGUpBDTgS+P1l6E+d7e0+Mm99zZkly0
	ALWPXyhY0zcnS7dFBzve7y3Jbh3qaLB7lry8U4TL2mThfonlpOKo5gahB97Con4qB3/+iyBAgY4
	WgesRS6vP9taHseyQXk87bSHwKF5nB
X-Received: by 2002:a05:7301:2419:b0:367:185e:867a with SMTP id 5a478bee46e88-38571027a5dmr40752909eec.38.1796158930139;
        Tue, 01 Dec 2026 13:02:10 -0800 (PST)
X-Received: by 2002:a05:7301:2419:b0:367:185e:867a with SMTP id 5a478bee46e88-38571027a5dmr40752872eec.38.1796158929252;
        Tue, 01 Dec 2026 13:02:09 -0800 (PST)
Received: from hu-aarunnan-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm140911461eec.11.2026.12.01.13.02.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:02:08 -0800 (PST)
From: Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        gjorgji.rosikopulos@oss.qualcomm.com,
        hariram.purushothaman@oss.qualcomm.com, akapatra@quicinc.com,
        jigarkumar.zala@oss.qualcomm.com, linux-phy@lists.infradead.org,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Subject: [PATCH v4 0/5] phy: qcom-mipi-csi2: Add D-PHY support for sa8775p, qcs8300 and sc7280
Date: Tue,  1 Dec 2026 13:02:02 -0800
Message-Id: <20261201210207.1049452-1-anusha.nandi@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4MyBTYWx0ZWRfXx3tAzP3sUUwx
 Wjo/t6KOJcokvAj6EBi36cGR8pwEo1/11eibBukZSNBAXLw4Bovk87iVfbz3YN1sLPR9jj2DaNu
 R2iM9Eg896uRklSlHgSSZeKSn90OEC8=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0f35d3 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=1CCf0RsV3WIdBB_ArQoA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: Eu2tTfCwGdLPU-5B0czUKvwfa_3npSIS
X-Proofpoint-GUID: Eu2tTfCwGdLPU-5B0czUKvwfa_3npSIS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4MyBTYWx0ZWRfXxiye5CTWzV6C
 RJtzgcyui8Kcp3AmnKwtihowbZ4cBFvZY021lcHnz1mWcVhisRek+YlC8vXS0ENtS1T1+KoMJIO
 a2ELJXS9SD3fXYlZaB4xy+9nFNqpqUEsZfe70Ya27L5CwiP8eWKmP5oMVgAF70YfU8brb5jAiBF
 pVgDq98lg0o64JthxcenvoP0ykbpM+H/YaA8uoyxuF2Zod4CsOw0f3xdQ7XTedeA80eFAwTlDo+
 cRm68GiJlGSd+QFuE8Lc8QPkWsyic2xLejJCNiwN5udoFVUPAqlMUzaJ/IRaRJNJ1oCe+bA6YQC
 S0ag8oHCbzYQ0jjnGnvNFWdNta1w+AJFGsdLsGVkrvIiggwUBAqirmsVlz6LypQ7L/e7I5mU/u8
 e+lUvPTXb+t26G3QrNzPvCluTc6YaYffmgRqMH2qZ3uJBahGnJe5hz8yyM9oHGBBmMlx9A7cMpH
 va+qsfglovpmhIgB57g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010083

This series extends the generic Qualcomm MIPI CSI2 PHY driver
(drivers/phy/qualcomm/phy-qcom-mipi-csi2-*) with three additional
CSIPHY variants: SA8775P, QCS8300 and SC7280. The driver currently
only supports x1e80100; these SoCs let CAMSS consume the CSIPHY through
the common PHY framework instead of the CSIPHY logic embedded in the
legacy in-tree CAMSS driver.

QCS8300 shares the same CSIPHY D-PHY hardware as SA8775P, so it does
not need its own of_device_id entry: the qcom,csi2-phy.yaml binding
declares "qcom,sa8775p-csi2-phy" as QCS8300's fallback compatible, and
QCS8300 CSIPHY nodes bind through patch 4's existing
"qcom,sa8775p-csi2-phy" match entry.

Patch 3 restructures phy-qcom-mipi-csi2-3ph-dphy.c before sa8775p and
sc7280 land in patches 4-5. Up to now that one file held both the only
D-PHY register-programming code the driver has, and every SoC's
register data (x1e80100's lane_regs[]/soc_cfg so far), fine for a
single SoC, but adding two more would mean two more multi-hundred-line
register tables piling into the same file as the programming logic,
with no line between "code a reviewer needs to read" and "data a
reviewer just needs to skim for correct addresses/values". Patch 3
splits that: the programming functions move into
phy-qcom-mipi-csi2-core.c, next to the rest of the PHY-framework glue,
so there's a single file for all D-PHY logic, the register tables move
into a new, pure-data phy-qcom-mipi-csi2-dphy-regs.h, #included at the
top of core.c. Patches 4 and 5 then add sa8775p's and sc7280's tables
straight into that data header instead of the old mixed file. No
functional change in patch 3 itself, register addresses, values, and
param_type tags are unchanged, only relocated.
The restructured files looks something like this -

                 camss.c
                     |
                     v
                phy-core.c
                     |
                     v
          phy-qcom-mipi-csi2-core.c
                     ^
                     | (#include)
      +--------------+--------------+
      |              |              |
    D-PHY.h         C-PHY.h     Future Modes
      |              |              |
      +--------------+--------------+
       Mode-specific register headers
       phy-qcom-mipi-csi2-dphy-regs.h
       phy-qcom-mipi-csi2-cphy-regs.h

Tested on sa8775p, qcs8300 and sc7280.

Changes in v4:
- Added patch 3, "restructure D-PHY into core.c and dphy-regs.h" (see
  above for why).
- Dropped the "Reviewed-by: Jigarkumar Zala" tags from patches 1 and
  5: that review happened internally, not on this list, and Krzysztof
  pointed out in v3 that a Reviewed-by with no public lore link isn't
  verifiable.
- Patch 2 are otherwise unchanged from v3.
- Patches 4 and 5 are now in the header file.

Link to v3: https://lore.kernel.org/all/20261105235137.2635442-1-anusha.nandi@oss.qualcomm.com/

Depends-on: https://lore.kernel.org/all/20261102213936.1251316-1-anusha.nandi@oss.qualcomm.com/

Anusha Arun Nandi (5):
  dt-bindings: phy: qcom: Add common qcom,csi2-phy
  phy: qcom-mipi-csi2: Make OPP table optional
  phy: qcom-mipi-csi2: restructure D-PHY into core.c and dphy-regs.h
  phy: qcom-mipi-csi2: Add sa8775p D-PHY support
  phy: qcom-mipi-csi2: Add sc7280 D-PHY provider
  
Jigarkumar Zala (5):
  dt-bindings: phy: qcom: Add common qcom,csi2-phy
  phy: qcom-mipi-csi2: Make OPP table optional
  phy: qcom-mipi-csi2: restructure D-PHY into core.c and dphy-regs.h
  phy: qcom-mipi-csi2: Add sa8775p D-PHY support
  phy: qcom-mipi-csi2: Add sc7280 D-PHY provider

 .../bindings/phy/qcom,csi2-phy.yaml           | 201 +++++++++
 drivers/phy/qualcomm/Makefile                 |   3 +-
 .../qualcomm/phy-qcom-mipi-csi2-3ph-dphy.c    | 385 -----------------
 .../phy/qualcomm/phy-qcom-mipi-csi2-core.c    | 306 ++++++++++++--
 .../qualcomm/phy-qcom-mipi-csi2-dphy-regs.h   | 388 ++++++++++++++++++
 drivers/phy/qualcomm/phy-qcom-mipi-csi2.h     |  24 +-
 6 files changed, 875 insertions(+), 432 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/phy/qcom,csi2-phy.yaml
 delete mode 100644 drivers/phy/qualcomm/phy-qcom-mipi-csi2-3ph-dphy.c
 create mode 100644 drivers/phy/qualcomm/phy-qcom-mipi-csi2-dphy-regs.h

Best regards,
-- 
Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>
-- 
2.34.1

