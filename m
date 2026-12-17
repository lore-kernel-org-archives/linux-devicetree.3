Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536741;
	b=Jpn0HOb8CqMxUPg4sHRC8sBBUyxnJYnCBi9MAYkZ0R91Wa3qLa0Ovlxl6Mj+nSPh4TtJ
	 JapsCrdFaYRoFW54tiwqdVHzEHmE2HEVvjHW12veceeloCGOqEtFbFzOIdSnZDGtrjCBD
	 yBdaF1lvk4pz+f0Ah4m3ku6My9gO28Q/4F0prZsQAKerRoBAoqQeRg92LJaV6fzL18J+a
	 iQHpaqIOjZnkCFoTnfVKFSALzo04IwGS6TEpMumIXKcF0hufG6hBIwnhzXCaeA0hbn/zT
	 8DOA4UojeFt0YlCyuVpEM8T+HlqvIe0s9ndydd8WhCfp4eRL7iVACO4GmVVfQsr7LsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536741;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dGu1Pu2GB9hiN0dATRVVf82cIyKbVTHKkxea5pdfBiQ=;
	b=EPXDU5r/oGsa2PZfQvhKw3djYbsgwvtpz5m9gXzTYqh2e0ge3XAiuBfcRmHRBkV2GiGy
	 lzEEExInpehEwr93PknNMRU9SRL9ABiNU9sRZsbEaSToESFxl0WPpva4DUvuxaZlZVeiC
	 9RT6+EkvZ8/GvPlGnll/5MYgYW8jK4CmbUC9LfoBrWaivArmPQburdpin3uPREQx0VTbe
	 IiWRc8wcjdyVR8Aw8hp9elIJzBqFo6WS107tYu69TyES4IQ4FaY+3He0i6iMK96hptAhd
	 OyUmWyoi4qMhx2jgac4VPkhxxnSeC/jVybHCPhA36MfLpglF+yHgVFftUX168YzNd/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EOsjavgL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bVoEpZ6D;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A592F606A32C
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:45:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A592F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EOsjavgL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bVoEpZ6D
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJalr33058668
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:45:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=dGu1Pu2GB9hiN0dATRVVf8
	2cIyKbVTHKkxea5pdfBiQ=; b=EOsjavgLJOhdY96ZHUjgz8AhNu7y0mrOHo/mCl
	sGuJ+atBtUGOrvLEvuRJ/MrMtSgnf4U0jc3ofpR1IupfrCvhPfB0Q2dh1L4ocvKO
	T1thBm4va5Te+ZrB69/zpw+tY4fZ1aXuy/59kwPAh6kI8xrZqtjNEyRZ9BeMxM/K
	CnroYiJtTkH/npkiHlbVSerWLn6eipWX8jrczqnR40leepxsrsO/6J9KbJyM/1sz
	K1kJu/ve2JKj8iVBxTfTviUozn1RDP4pOz6KBz+VOtmI1UQDoH7lgcr6zH2HYws4
	M4xRgM84h4icf/eKlpU4X+zqqwnoPj0UMP3zc8tBah0FhLPQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxue4q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:45:39 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b075c37beso258856385a.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:45:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797536739; x=1798141539; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dGu1Pu2GB9hiN0dATRVVf82cIyKbVTHKkxea5pdfBiQ=;
        b=bVoEpZ6D4gJpZ3iBCc1x6ZzW/ZJS/76+hRvPdOymaRaGh0Xl8xbY9AmhNyjhW/9QOJ
         LF208+aQJ1tbsqY/B0I4Dc0l/F4Ji9oVRtjrGvG9urV04YsAtObrnmkjc1GD6QuwjBKU
         md1ehh38dR16UOjW7ep2lnyja/+ncggviLP+w4YOOwfEFGlMEQmgfe8ZyLz5uZmM5GFk
         PzEGJ12WBmdC/nZLTjVNC9FZqdyDx0Gy3A+sEUvF+BNIDB6Im8FMSxKG++Ehe4G0vm8C
         iexID1X9IMGzcJHKnuav9UR0x6l9HSFiulFNYHYgVhs7HVED99L+TvgMQvleVqnmegH6
         +fcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536739; x=1798141539;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dGu1Pu2GB9hiN0dATRVVf82cIyKbVTHKkxea5pdfBiQ=;
        b=ykdqma4AyTplyRV0o0l2VhVPCQKIOzpvv87bGiJLAflolCWgNM+ORg8ZyTiD/DgDh8
         I58zCkusTT5EhKigF65f5bnQl6tvEQhMMW1ulPiuYy4zP3q+zMQIUuJ9rJKE/NYKZaOx
         4Wo1PSdvdKmAoEe2ptVBx73nj6guQTkw5XIfnAKrVcMkPRUwuuRJAPLxWeDSLOQ8mVdB
         8qZb5+33Q/dtyTSnbWD1s6BVHb7QXT72ZGmTmGDT1EnXh9mJx7GEtM+cKODKHkIs9lab
         p0IUMnL4jEPY3ZxqH19Bx+cnty+rKamsvtJa3nWLfYaLU1jDdPQhabhIz1Cbay538C3N
         Yv+w==
X-Forwarded-Encrypted: i=1; AL+hErFR5v/aqLfVnbpPwB3vSPygZPHoj89n2VwnME+mJ5wKeK74JSq/JS+YWETOvc7btyVLJRAer1R7Wexx@vger.kernel.org
X-Gm-Message-State: AB4q+uFPQ4NSiAgh1rShtLDtV848BfZErMNAYGqkoO/Br3X0tZwwj57e
	xgkXHOM8otrlxATe15iuLtiFas8pyp9oZrN8cyp/PtEHVfaHzNa7lQmcyypydJjjcY+wWD9ZdtM
	Z/cHgrrOmb8GrMpamhpqOuTzeqonFKVo9nNFYnY8rMB/ygr3wNxK3vjjgMsCFL2pv
X-Gm-Gg: AZFdTZfFqlp02IMQzFfxEgQ2nuc6UjqsoubF47SK9BLAXgE+VzFflRBGsaXjGISMEks
	1tHlVMHapsAGYdLJxVnZC6KlrOtFXUSNrDKUW1HIdoSdN5jwtw6hk4taCB9NzbPpqdABdAAbA0g
	S/XOnYZ7m55DYTxh9bYVH5tQFLQ6pYd/J1HC1q/XJ9XWXI4mzH83H9stKkpYa4hB4FBnoOB1/e4
	Ugadthu/F9tZpkvKsiBJCD47fMU5uJvCoXIOJ9SnIP5y94ZgwWsuKhRIa4aAeFYRaiFOfjLPPch
	efQf8dagYla0dP+nmpIgS+vQYPWoYRTs6J54TBhxo2EAPksFovRv/7Ps/99sLHLwe0+21jHXpW2
	CmEdROVHgeJ54eQPc5IxS1/vhaaleKKrxk1hejrs30Hqk1dnNmXrHJHJxJVNUL/VEmo3xK7h4yl
	HcYx8kY0eL6HE0mpcqjwCCN2i/8GT2kwr6KglrjufslfL84fGYjX8dA6LrV1mIuu6cHoWmjvRp
X-Received: by 2002:a05:620a:a18b:10b0:949:c60b:7b5a with SMTP id af79cd13be357-94f12e8f7f0mr387804785a.52.1797536738372;
        Thu, 17 Dec 2026 11:45:38 -0800 (PST)
X-Received: by 2002:a05:620a:a18b:10b0:949:c60b:7b5a with SMTP id af79cd13be357-94f12e8f7f0mr387798585a.52.1797536737727;
        Thu, 17 Dec 2026 11:45:37 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56720cfebsm190620e87.11.2026.12.17.11.45.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:45:36 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v2 0/5] Fix the SLPI fastrpc sessions on SDM845 and SM8150
Date: Thu, 17 Dec 2026 21:45:28 +0200
Message-Id: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIANg7JGsC/22NwQ6CMBBEf4Xs2ZK2QiWe/A/DoYVF1gDFLhAN4
 d8tePUyyUtm3qzAGAgZrskKARdi8kMEfUqgau3wQEF1ZNBSG6WVFFz3RZYL7kYSymZGN7m7NKg
 hLsaADb0P2738Mc/uidW0K/ZGSzz58DnuFrX3/psXJaRwRhrprDPnwt48c/qabVf5vk9jQLlt2
 xeWNYJDvwAAAA==
X-Change-ID: 20261210-sdm845-slpi-1a462f5b7fe2
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2908;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=4wRWbNOnOLkHbPsn/C0wQmuh1LmTGs6T+4UHG5VUBzU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJDvatu7JdpW+89wHI4CMml8fWzd5vM3MLpNOI
 2f130AAkVaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQ72gAKCRCLPIo+Aiko
 1aDdB/9JkC2tFCwHoL3LXMR352+auphZqJFDtYAF+TFgJxHtEijj3qNb+h2dW4HaCj0vhP+97GN
 tjiKgvKhG+cC3NL8K5E99yMbodZFHReauzEkI9WSeAabZ0MvdOYPKzumre5DkTd/VOSUi3V0Rbt
 lgR28FEIYW9/wwjYTcvTlJXmhzoehuIBTjcWdhwB3zmROunduQHsZiRe0uo3XENqMF/j+f3OYKH
 lgKL2mWSJKELhFM+nql6VEdiUzeLLEafF01ti1OfSm5J0Lc/OGC77KILqpdGCucK44dY7iaE46w
 l550AFeq5Br22JrAEmN0jJb81m9BtRQb32mbLx0/KciRB2fl
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b243be3 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=VTuYLJWuAafs2SjSZdsA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: 73yXepF4bAIXIr0zeV8_ltIDHw5Kcui6
X-Proofpoint-GUID: 73yXepF4bAIXIr0zeV8_ltIDHw5Kcui6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfXwS7GNrsLU9Gy
 s4vWXcPBjd21yNe1a+I9LSh2sYs0+FX7DKYo3XeOCYtmibIDfuOGou+0Dapl329qB34wOQZe7a4
 mvvp8pC2aBkJaH5jLc0fb/lPLjfXCRPmwTB3uJ6PbZqcGhMz4q5qhjmzpPjspTcda7AnOLy/67n
 BdvHQJEqSRbD6dkmVbH8aPuOQyfCgjz6ZMZ784zxwyJ/zOvzzH7S5MhMR9Z6J2eimYmftPPre9R
 oRKFDNfhCw0wPuck9dqsulUXlt+Bj00X9XZaJ2s99sDpB94sXumzRnDCaaMIrBrnuHk3IbAuERH
 2sBEL0xZL4i05vKvbX40pwMwPsHSl6z8mZIiF1OxPwgeJS9dqv5EU8SMtotDCPE+wMGZeUXgZJF
 pcYuVvfAZuh6wzBDcomgAMHj5n53KVC51xLmGWoaGJY90caMQzdx2tolttWAjh4e2GnDa8EmC+l
 +GRbREpE/taROEI8qBA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfXynUX+qp+hr5g
 5o0946bSfkrmKPtrDbpK+PjDhhKynj5m+R8E+s4ytCUAildxJitO/f+ho/w9c0CEqPqXPzvgHvW
 niyyEwCAzW8rzfvZsAiloxIxXW58q/I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170078

On SDM845 the SLPI fastrpc node describes a single session with ID 0
and no iommus, so the SLPI reaches memory on its default stream 0x7a0.
That stream belongs to the hypervisor and only maps memory assigned to
SSC_Q6. Any buffer outside the fastrpc reserved pool is a fatal SMMU
fault, and the SoC resets as soon as the sensors stack passes it an
ordinary buffer (e.g. on RB3).

The SLPI does have per-session streams 0x7a1-0x7a3, selected by the
session ID in address bits 32-33, like on later SoCs. Unlike the other
DSPs it does not strip those bits, so the SMMU sees them as part of the
IOVA. SM8150 has the same problem. Its compute banks are already in
the upstream DT, so every translated SLPI session faults there. Patch 1
makes the SMMU driver offset the mappings of those streams, patch 2
describes the SDM845 compute banks.

SC8180X is derived from SM8150 and uses the same SLPI streams. Patches
3-5 add the SC8180X SLPI in order to be able to validate whether SC8180X
follows the SM8150 issue or not. It doesn't: on Primus the SLPI works
without the offset and faults with it, so SC8180X is left out of
patch 1.

The DT patch depends on the SMMU patch: with the new DT and an
unpatched SMMU driver, every translated SLPI session faults. Please
don't merge patch 2 before patch 1 has landed.

---
Changes in v2:
- Rebased on next-20261217.
- Replaced the fastrpc IOVA window quirk with an IOVA offset in the
  SMMU driver, which also fixes SM8150 (Sashiko).
- Dropped the fastrpc reserved pool and VMIDs from the SDM845 SLPI
  node (Sashiko).
- Dropped Konrad's R-b from the SDM845 DT patch, it changed.
- Added the SC8180X SLPI to check it for the SM8150 issue.
- Link to v1: https://patch.msgid.link/20261210-sdm845-slpi-v1-0-b6060bab638a@oss.qualcomm.com

---
Dmitry Baryshkov (5):
      iommu/arm-smmu-qcom: Offset the SLPI IOVAs on SDM845 and SM8150
      arm64: dts: qcom: sdm845: Describe the SLPI fastrpc compute banks
      dt-bindings: remoteproc: qcom,sm8150-pas: Add SM8150 fallback for SC8180X SLPI
      arm64: dts: qcom: sc8180x: Add the SLPI
      arm64: dts: qcom: sc8180x-primus: Enable the SLPI

 .../bindings/remoteproc/qcom,sm8150-pas.yaml       |  5 +-
 arch/arm64/boot/dts/qcom/sc8180x-primus.dts        | 12 ++++
 arch/arm64/boot/dts/qcom/sc8180x.dtsi              | 64 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sdm845.dtsi               | 28 +++++-----
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c         | 28 +++++++++-
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h         |  2 +
 drivers/iommu/arm/arm-smmu/arm-smmu.c              | 21 ++++---
 drivers/iommu/arm/arm-smmu/arm-smmu.h              |  1 +
 8 files changed, 139 insertions(+), 22 deletions(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261210-sdm845-slpi-1a462f5b7fe2

Best regards,
--  
With best wishes
Dmitry

