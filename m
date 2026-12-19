Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680949;
	b=Bq0Do8vr6UMnaM7WjhXjGG0bcF2ioVEbk8UamOt2HvmTSLeEw2x9tAZjStBtLnTy32VA
	 9VJjWNginqi/fnb/pUrcPgI6XqQPTC3XipWf3UhiBR/pffgp5Hi0QRjJmeGa/7eHZijdt
	 xPt9576yzJB7ecTi3br4wtglIsBr9mbU/oATFAhivRRbDYlbGPt50CDk90eGSCJLhtg6w
	 97lcTP0VerSxyPuQS4qD26k+HbIAToisiaeThU4MjEa5paHBDx326NY4piNKV7sJ1ofyK
	 ePLrLypeZeYZ/67J8dJsuA09GMLNHLQh3C06FMAjXBdrcRRZnrpD2k80H3X/+OlwxGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680949;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jrP+XI3Ld98QjmaHWg2yYBKwHmo6S+/sYSXX5XZBeYk=;
	b=WMPu+516FWPASTvJKed9kW0kUcKqGyKhWUt9HR8U+vZ/nKxWCcRucZRszyazX3CoUL+m
	 qwjmOHH2XCFBOfY85VY7JM214cyP95FN9nyGLsqIk1UPHiBhOiAx/VAu93FElH/yXijHq
	 oyzr1NKrPLRltq/1ifaYVVAE5Slc6FjNlJMu/muvsROABQEuNvBXu0vgZO5iUvFNiZ/p7
	 TvnJ1imm+6cM3tvEksKPHxd9uzts2i3oIApvVGw89wwE7bHgoQA0ooHtjuBeQeBrnSrtv
	 mw1nginb7wkKftiiZcdjq4AuQ40NmeZqawaoE6uTDs/3IRt5WwJTc3Xnk1xu6otv6Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jYb42SWG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T7Jb1JMA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25558606A333
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25558606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jYb42SWG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T7Jb1JMA
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u1sq2716157
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=jrP+XI3Ld98QjmaHWg2yYB
	KwHmo6S+/sYSXX5XZBeYk=; b=jYb42SWGecLyoWZmnGRj1gXNTd/UkVKy1CAWRs
	Xe4A2cQ4TxFaDL4gFUtqlJkb3qVAFUr4/bI5e3W9IPTeIB+wCR8Q7oQhW4erFyDc
	E57Ux8p5A9hykwRSuLY10erpG/hI234Sd4/jeeZR/GWCE4imSeDfoSOUOZTjmT9h
	lMEr+kD/c7Emh04F5oouDfIjby8y2R2COiEHX/okA9aQATipe91tlR2PUyT2QOe2
	0PtXmHMzQtPdisP/AmizE5ufkBCtgLjn7JZUrZpOoBAkqP8xtYH5FB/SOYvEAV23
	PX6gsHBozC3lkRmiBv90h2cZ/+Hu8hlOTvrtwx4LvF9e0yTA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpf8qmq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:08 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d3232fso516394385a.1
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 03:49:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680947; x=1798285747; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jrP+XI3Ld98QjmaHWg2yYBKwHmo6S+/sYSXX5XZBeYk=;
        b=T7Jb1JMAcMHmEoLT7oHYusZBA83myp4sGE6epVTvKqAk6mKPseEyvZ4ryquVMqZF36
         /j3viogMMoo+8jWgye74dcVOeSnO0YKr1+Q5okZX8ssUgX+ybdcnF856QQhHXLO7oPFI
         qg5xBEagxM5Wgx6XlP6Y/MH1PDnIKaRfAFoCYK+CM6jiidau/I0SAhz1k7MhuB4aJhv7
         S1NgIJ/RoRdpwe+Q/+ixWJXKCpFtRwPXEx8WgGIF/Rddatu1wVKjIfujHDD8tSv/HWfM
         BzO1cE+KYtOQ7KGKFjcNZfNzfcJW6qu5Nfz7qvw7vF2AWPCKUtzIQS9wSLO+UIQxvE/k
         dIcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680947; x=1798285747;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jrP+XI3Ld98QjmaHWg2yYBKwHmo6S+/sYSXX5XZBeYk=;
        b=gYTgFHYEz/c3R+8NsMLlb7VFbms7aoKFJlG7+/tRx7aDvjynrSfSJlb99kbHjjlB+a
         54HY0FKQv1MPyHgV6bgGYW5geoFiD54qUdeGk6rmpv1q3ZkDCdQKfmRBdDgLfm03bwnF
         9U3fy5a01zMPwcHQ05WeR56BMzbxEBOBhTroJJ4sQezbBK6abl87im+e4UWoeifzSYl6
         Hh9ijMA4Gt0Jr4ZonNOcxZIqrBZMcqybWXwnFWa3DuUjgJBbXO75NR1whNsmd2ldHIVN
         IPulvRvMMVpv7dX2zHdK+oQINN01uiaOevYDjoY4SkThPDNGAxk97/srIpomBbxlGZv1
         kD8A==
X-Forwarded-Encrypted: i=1; AL+hErG0IVKyFKfSIV7J3APjQF4djQUv+XxTYd+/cWDMNTMJMuMu3xjAHwTN2QbsW85jzLmi4UiSfA+X3LPs@vger.kernel.org
X-Gm-Message-State: AB4q+uF1WDoKJWR2sKekcKEpxG0g9Y7T+aWT4p2YnSKPE/fqBeENh66B
	n3icm1S67hrUyQUox0orJ2PWpKoWmt5O/hWjzj635QND+QH1+8eCbs5p99+fnH9P8aM7rpgVpdR
	ZE7Ni5QsqfooXlGaI7PnPFzms9oaFQzJx/wDy6BuFuKSgZWadXNrVYYGmaZR/iE1d
X-Gm-Gg: AZFdTZfE3D/IGS9sB73sgE4r9g7ziid9bLXw94u/qhaW6RERfSTpt8HkIjzCUwPOBCs
	j7dZ3d9HMBjkuqt0B7TPUfJGOdVIyZFjIgb2DvjMVCpa1czhQnMB7sr49Qi/nbwrhQimPgAwLrq
	WiE/XGb+qrZf+Bba1olHQwRXUx+bRvK+zEGHeGV0oqnRtv0Cvc+rTl908BMxeOU9Bf2UUOk1pMC
	UzmEJ9gYTwRFHrA15bYRR00lOdqRPSqYk90ZdtHgsm3b7xYYM43Y9Xnsgpt+I54WgAafDmOJRm8
	PNr59BaYApFgjYTsnq82+fooAVJ1WFiqitBLAy0AWCWwLZX+pgf0D3AHYOy4fA9hVR7k2XUDFk+
	IaJW1wzoa2i37c0reef0YcMVvacKypOV6UQxDGO7/gmvY9nPl05/L1F39KfR+oweLd8/jSsVLqX
	MMEK03b9VOLWdnd7a7XjLyPYG4fEv4bcocRjX8xZfM6eX9iByybBmkQ5JkvM8EQJ1B0hNqkEHY
X-Received: by 2002:a05:620a:410a:b0:947:1d0a:c89c with SMTP id af79cd13be357-951de582ed3mr249401785a.56.1797680946862;
        Sat, 19 Dec 2026 03:49:06 -0800 (PST)
X-Received: by 2002:a05:620a:410a:b0:947:1d0a:c89c with SMTP id af79cd13be357-951de582ed3mr249398685a.56.1797680946420;
        Sat, 19 Dec 2026 03:49:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:05 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v2 00/18] iommu/qcom: implement support for instances on
 MSM8974
Date: Sat, 19 Dec 2026 13:48:47 +0200
Message-Id: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAB9vJmsC/4WNTQ6CMBSEr0K69pG2KX+uvIdhUcpDaqzFPko0h
 Ltb8ABuJvmSb2ZWRhgsEjtnKwu4WLL+mUCeMmZG/bwh2D4xk1yWvOYNOHJ1Uymw3rkIcaI5oHY
 glOoESi2KgbNUngIO9n0MX9sfU+zuaOZ9bTdGS7MPn+N5Ebv392QRwKGuhsL0qpFFyS+eKH9F/
 TBJzFOwdtu2LyAP9IzVAAAA
X-Change-ID: 20260809-msm8974-iommu-upstream-144b1e2a15f0
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3990;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=FnV4J+kwzoc1jfUeZxi4s7oCyC2F0NdCeeaWGo//jpc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8kPowD9jtGZqYl9vQ/1BYEgdTGN7fuk4DZ1
 HHLDZOxDs+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvJAAKCRCLPIo+Aiko
 1TJTB/4m+IPzF2FugWbDU0vfVs5kLO6FU7gbMGOZ/GmJVN9g7COkxqSe0Ct5vcZhQZqp+D12K1j
 EVu7L2hd4knI/yoVsLPp07Y5tBw8R533hJFU7grjw6Uh+teFPuDtcNQfyKSvgyCfRmMIXRWroE8
 BDK0+jyCnPF/hItiVc8LFhrxFAljU35+8+WERaGXMZK5ay7ZRXECbF0mX+PCTlnJv1T9+Wlq+FH
 F6b15D+HK1Ft8tCXQq/sg4TabECBck3hYH3FavBetnQkJP/K1W8SD5f/sg6SpN1M0eubZBIaqre
 uchZVJcrjtRPGEL/r4Ph2N59h5EBjrg+SnOIzdRg2OGLPOVB
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: qxpZT4hUHmTwZSgYveACOFABrp0HT2u_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX2hEM8sDnf+Cv
 eMXbVOcQQrk29d7owbSj9OSsq0EQUFLTnH5AuKJuxlFkVBL7/1/GwQq/NuQmcuvHFXmsmlo3qW/
 wSjQQT7GkVb8W0NpuBjwKCab0nlFdc8=
X-Proofpoint-GUID: qxpZT4hUHmTwZSgYveACOFABrp0HT2u_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX91IEkhzpb/7L
 jxELEbuVSxoCUgufm4hKFXJEAScWT2GMnzZwJSbkb9z2KMopGSv6ZZJEZHmq3gl5CHHmKQsAqOV
 dottHZkFX39IFYXNeJau6jswyFRdCLqvSMeh99vRenYc7iTYVKJvhfJabfyWG92+ksRN+gu7yr2
 DnRg1WLAUoxkZExi9p/H2jhERuJ8zOk95VuvntqCC0YiAFckR3hG9M08FGmWs5cyEzHsIh91eob
 iAfn9iXCoSdgJHijqH3+pNoeDL2Z7KEaPD8/FGtWt+/01z04WDpMvNhloD4q03bxCT8y5ZeDcwo
 exeTngexyvIfkSigWFPwtE5hnVYprs/7M5k0YX8jtUjVdBe5FgHEOVsYeK5AkBlaD9zjxSKglmf
 AmORXsFn1BvKPF5PnpXuT6i3es+c22Szn94c32Bivh5oD5QeyT9QStZ4KtXHzK184EfRrSkYbEk
 BZKAdNm+Msd3fWkZ6kg==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b266f34 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=Ka6wsvzGNP8pmWH0AtsA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

Qualcomm MSM8974 platform has five SMMU instances, used by display, GPU,
Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SMMU v1
spec, however they differ from other Qualcomm platforms in the
implementation-specific registers and also in interaction with TZ.
Venus, MDP and VFE SMMUs are secured and require programming only of
CBs, while GPU and JPEG require full programming.

This series skips IOMMUs which can't be tested right now (VFE and JPEG).
The secured MDP and Venus (although untested, it is required for display
to work) instances are added to qcom_iommu. The GPU SMMU is not managed
by TZ at all, so it is driven by arm-smmu, with a small implementation
for its quirks.

Four pre-existing issues in the driver, pointed out by Sashiko, are
fixed first.

The GPU also needs the Oxili GX GDSC, left on by the bootloader, to be
power collapsed once before its first use; mmcc does that at probe.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v2:
- Rebased on next-20261215
- Added fixes for the domain init error path, faults without a domain,
  the shared IRQ on a suspended IOMMU and unbinding the IOMMU
- Required reg for the MSM8974 instances in the binding and reworded its description
- Split the AFE quirk out of the short-descriptor patch
- Fixed hardware access with clocks off on the resume error path
- Serialised the micro-MMU halt and slept while polling for it
- Wrote CB_RESUME only for stalled transactions
- Fixed the instances commit message
- Added the Oxili GX GDSC power cycle at mmcc probe
- Moved the GPU SMMU to arm-smmu, dropped the non-secure qcom_iommu mode (Konrad)
- Switched to the iommu/qcom and iommu/arm-smmu subject prefixes
- Dropped the note about the MSM8974 MDSS fix, replaced by the MDSS reset
- Link to v1: https://patch.msgid.link/20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com

---
Dmitry Baryshkov (18):
      dt-bindings: iommu: qcom,iommu: document the MSM8974 IOMMUs
      dt-bindings: iommu: arm,smmu: document the MSM8974 GPU SMMU
      iommu/qcom: disable the programmed context banks if domain init fails
      iommu/qcom: don't report faults on context banks without a domain
      iommu/qcom: don't touch suspended context banks from the shared IRQ
      iommu/qcom: keep the driver data until the context banks are removed
      iommu/qcom: extract context bank programming into a helper
      iommu/qcom: support the short-descriptor pagetable format
      iommu/qcom: allow disabling the access flag check
      iommu/qcom: handle the SMMU global register space
      iommu/qcom: restore context bank state after power collapse
      iommu/qcom: halt the micro-MMU while programming context banks
      iommu/qcom: allow faulting transactions to terminate
      iommu/qcom: program BFP (prefetch) settings
      iommu/qcom: add the MSM8974 instances
      iommu/arm-smmu: add support for the MSM8974 GPU SMMU
      clk: qcom: mmcc-msm8974: power cycle the Oxili GX GDSC at probe
      ARM: dts: qcom: msm8974: add the IOMMUs

 .../devicetree/bindings/iommu/arm,smmu.yaml        |  35 +++
 .../devicetree/bindings/iommu/qcom,iommu.yaml      |  21 ++
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi           |  74 ++++-
 drivers/clk/qcom/mmcc-msm8974.c                    |  20 ++
 drivers/iommu/arm/Kconfig                          |   1 +
 drivers/iommu/arm/arm-smmu/Makefile                |   2 +-
 drivers/iommu/arm/arm-smmu/arm-smmu-impl.c         |   4 +
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom-v1.c      | 138 +++++++++
 drivers/iommu/arm/arm-smmu/arm-smmu.h              |   3 +
 drivers/iommu/arm/arm-smmu/qcom_iommu.c            | 332 ++++++++++++++++++---
 10 files changed, 587 insertions(+), 43 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20260809-msm8974-iommu-upstream-144b1e2a15f0

Best regards,
--  
With best wishes
Dmitry

