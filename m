Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360319;
	b=yJyMK940etjyemRnFXCVnPxUUpa+d/zBgUp2zAyUfiU+DkPDcBo7+lvnBtcqWGkA7OtI
	 nbe9mPA2RmImQo2XluqZEagsn2XFkG77iBJShYOugMPs5i62g+L37VUhCfJmCSFQQ6Iwx
	 aE8nIjsM7WgpL5iV0w9g201dsMJcf5GKEZ42yFLz7FthbGUTtAJ/LUWxZZsyrCmp4rIor
	 eaqjmklpXG3MHGfIFHvet/2jriODeKIyW9Ses1BqXlqjQ8N2BL9YOSDe1XhwQVt5cFV/C
	 6/agaME8VrX4XXOJcetg5hhq7uV+tF9cEOdAY2n4jIlI41TJGOsR5ZIaH56QGDY2+/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360319;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2mpU+zci3yZxViF8iQlnyPckXPdeRV2DLzTTJXNGKA8=;
	b=tUqkZ8NToldmOqaSyeHr0veztH/CNcKf0nWhDbBNqVZKspjeU+CBIX7z08orZcr6dTbi
	 39grKO4/3SwlrpZ47dWLKjvLyEq8RaAlojZfpDShDnuZiNQP0Fk1fjU4V+RwnJ8/AFjDh
	 8gqwobw2It2zm4exMpjVLyDn2uLXwmaEYBBJHd0VCGf3YAwJmIV2PkCYosPM2R2492lsg
	 mSsYaq3G0G4g2d6YtATnfBn+u0Hra6vooqhJJg+eK1QoJqkyZ/I8T2XAvlDWSp7v/B9IK
	 0foeY/z0x/vJkVmE0pNSVDX80Nm1O2oqBG+NuZ9g/uYCAZTd8XmMb9RT3NtxayzkGUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=duPFiTZW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fblPw9FH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ED3F606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:45:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ED3F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=duPFiTZW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fblPw9FH
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwqQG1777927
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:45:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2mpU+zci3yZxViF8iQlnyPckXPdeRV2DLzTTJXNGKA8=; b=duPFiTZW/8Lcrffh
	XD+XEdUlDSh/dHVZTeXftDiwMRGQ40gefJFd3QaRCU6ldmQHpUUnkBhVSYYbWZVh
	BoLpj638Jp/mC7CKaczHQs/D/XkvXG2ChWvfWQcFPxrrhnOJyZT6oKJvZOiypY3U
	iUHz0mxIiHmA1E+biY/jQf+gooxkt8lraKhYatxDu+UFqzJsed+XhSMlTDYMa6gl
	ebMhzcE6DSOnbapGtEA7NJ9Oc3PV9lpyNU/dGrgrnmeVR/Cj1BHGXQvU0k4kd0BN
	WmyxTSYcJEIXtBUiBofwHmEsmgLkiODsatmj5wQpCF6nvF8cW6Fl8cQlG4mkuyK+
	RJLjeQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mkfeb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:45:18 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55fc89a25dcso26982941cf.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:45:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360318; x=1797965118; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2mpU+zci3yZxViF8iQlnyPckXPdeRV2DLzTTJXNGKA8=;
        b=fblPw9FHBba3Xox1IDvs0IXOIMHJlATg3oqKaNoPdAto/XJ9zwKkj5rQIN9S6l+FLm
         0IgtIyuA68iW0hF1pfRpemCLqSQwtaMuX+PPWjUC96LBM0Vv4HrKqPXE/pZ7nUP4Psuf
         /sb/BSMwGsdDJmO1SxexzmDQZPfJmyJ2beK4rHyy1mz0roXiHb/Mj+ZPlSM3UH5Ja1zn
         CJT8NMpI5sb5hA2+OthCc4ng5NYnNnp3BHGIG/6AY+fLRtvhAx0lTT4EGXdmCXNmsT2K
         D4ysaGA1bcg50o2th+8FExPCe3jr9yFBeLh7Bw0DGRcpl5KdlpuQ5x8s/ZdOtkoiqnDJ
         UMag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360318; x=1797965118;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2mpU+zci3yZxViF8iQlnyPckXPdeRV2DLzTTJXNGKA8=;
        b=0e4TPPoxs43NbDazMG47knkBxvkk+F4rm9oPu5+iROSNgUp2fuypCZKia4cD0y0llv
         TAp+IMkOEq/E2z9/LOpLvUCOPIaosLI4G+7+12sjOTYUyp4HP23Dt1Shf6pdClsItvbE
         MXYhKNlxf4D0BaH05iH69vMOzxB2oZJqqlDVqOn1P8/IJP8gkqtHjiug444Yc6nEDdJy
         0fXBEJSHyEyR7ufW6ZOoOzrOHrcVPT+alp9Y1IgZEoUuIrXKJ6p3zjqG82MhPOkgge7x
         6o2CbRUqBdK4zX3CCMotrC8a0RN2Zth1xiC8YqBL8fnjao79HNksMVllBhvRnnkjn3ez
         1d8A==
X-Forwarded-Encrypted: i=1; AL+hErE1fodRWK1ZsZBxICSPxCs+ZKphsKPrkOIUB1ceEeubKnynqTxTc6SE0++D5LTOUwVKeiC72ACgDGpk@vger.kernel.org
X-Gm-Message-State: AB4q+uEJCBJ0/Ie8paH/wdTBb0xxtgc+hkMROUZWYSPV19eG1S/SLLAQ
	+35Dr6v3k4OPmUus5Bp78TQFGbnMEBUD3fbArPe+vmenohebwZSaYPp1N0vg4+BKM9AEeOnOLOd
	TDKs8tMJATx3U1RtDQ06CcEFwhROp6Pe5SyPQVBXSvdpwj1uz/w8a3foJ4VH2tlUI
X-Gm-Gg: AZFdTZfImCOeV8UTv73zDD46jNyQUOtwtbx9ftkACPoZ0R6fMG37uk5ecXbvV8fsmr8
	kOifm6A2ycEe+nBzqBhyPFiteUV4lcSuRTdef1ywsS1uYykLQzGsT4gBDIyHBtxL5rmBlRCq+Ov
	Da9FOQq00gqis6Trfx4W880BWuPtWbBUE1DkVdNKSFNP+7PILzZD+U0B3osgh/XPEG3wZdi9G26
	H6aQOL4ldeO0gkcl/HIb/U69jlQNMMtsfTiXjRM54CV2j8GWn86PkgjeVFQhoCSTrS3ZFvEwHDf
	+GgipJFznt/30Oz7GbcF+DMJ6G2UyWWmV0nckDMbTOjo5OraY60rqPT5UYJMf+3HYxvAiynOxR1
	0Lip/sAQubAD3+cmU2kNnclhYcFrBCF3GOkbssWn6+ERqA3QoPzlBB4esuu2jUwr/ee3ZgD/2bn
	5VmkJpi/FuOXtJdMwX/zn/vqzeIT00XphIvV3ph29WQOej7e1t46AGqvn3NUI+I7/jCqMUn/5+
X-Received: by 2002:ac8:5d93:0:b0:535:a5f7:d594 with SMTP id d75a77b69052e-5603008d3d7mr55435191cf.35.1797360317679;
        Tue, 15 Dec 2026 10:45:17 -0800 (PST)
X-Received: by 2002:ac8:5d93:0:b0:535:a5f7:d594 with SMTP id d75a77b69052e-5603008d3d7mr55434561cf.35.1797360317051;
        Tue, 15 Dec 2026 10:45:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043d4e3sm654761e87.75.2026.12.15.10.45.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:45:15 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:45:05 +0200
Subject: [PATCH v2 2/4] dt-bindings: usb: ci-hdrc-usb2: allow required-opps
 on qcom controllers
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
Message-Id: <20261215-msm8974-hsic-chipidea-v2-2-0e15b4f3ce6c@oss.qualcomm.com>
References: <20261215-msm8974-hsic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-hsic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Xu Yang <xu.yang_2@nxp.com>,
        Peng Fan <peng.fan@nxp.com>, Peter Chen <peter.chen@kernel.org>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=969;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=PGz4sVq9vvM7Ac1xunh3v3IOgp/ihDElClNd84PtWhA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYq1wv+JLI/q1GDqT5+RA9nxjm1aj4tQCOK9L
 TTGQYlRA6OJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGKtQAKCRCLPIo+Aiko
 1WaYB/9LCXXOiJNzTnhl2SoNec7osU2M6HH/vWtHZxinmonVDlgK0dDvmqhifjVTaMcGoYLnt08
 NLb6MLf1eR7KtHhaG1eVD91ebStOX4CXvP47drKk4DSOKpPMvN1Gd1Wbgfa2ZteHquNKmV77LTM
 FwVYhLpM3ZizlDv4Td8ZEnXH0jyT1PZkRlCIcUA+a4pGBiOnZDY0tkYqG0rLFVTKJ2nbHK9wtrf
 QmF52MfO5gLAas7sib1TUCo27gybcRdIcGRLiAOEC7l63vohAar7v2SBcr8k6V37SIG2Knt6Oil
 vg07QaQOC5q7BE96UElCGgYD0IGSOrApId9OwakBVyU+Ffor
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: _0OMD_uuB4CcowaiLM_3jBv0Rg9AFolD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX1FMgpEfJbE3x
 5uBnHTQnkrBuy10pZrjPYejUrCATgFgcXuvd1m11KA3ff1XbuEoeAUH9uUhXRm7VS8l7ku1/X56
 y0FKK+X0r9zeonbGXIBvBGSb4cBnT2mBpJqKBRUVwPbDdAW75GGfSpJVyDKOu+MtkmGbYFXxZfe
 T3nY41tsd2L4yHPLuHqg76BuYeq3nM27g4BvUTgfaAehUY6N+mxSADv+lz7SoTt4AQ6jgPfv5ui
 +Rimh3ehIVYRLvTdi6AieKo8zro05LQEVeAmnFuqfErRiF7u7wGZaPA4pgohhdBI9mGxVLCtIRB
 Fbn99gHrRUTJ2JT7PG6GuX5Q3UwwkMyVG/buN+Mvv6v2ga55JO68sJdoSxoIrrjvIFBJNvCQVss
 lQ2K7qpkMLG2Dh08zNqsvSahLNmjL0rAjRBpqBbwWuSgqMRp23T4eNsIHqbrsCbvQsDErvmLOlA
 CkQRP6M/tvqQVjDaDjA==
X-Proofpoint-ORIG-GUID: _0OMD_uuB4CcowaiLM_3jBv0Rg9AFolD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfXx0OXvwranMm2
 L0F7ENBv4thQCKf4MstBQc+dLTUq1xJNiOrm/97RYj8BZgjEY7H02XIpzutI87w6S3VqX6pjn6L
 c46taPOsVFPnve1+APaZ6iUPIM5y7b0=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b218abe cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=Qm_6UhG0NC5SbM6R8C4A:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150074

The HSIC instances of the Qualcomm chipidea controllers require the
VDDCX corner at nominal or above while operating (the vendor kernel
votes the corner from its HSIC host driver). Allow a required-opps
entry so the corner requirement can be expressed on the power domain.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml b/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
index 54c8fd070b12..8885f68876bd 100644
--- a/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
+++ b/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
@@ -103,6 +103,8 @@ allOf:
       properties:
         clocks:
           minItems: 2
+        required-opps:
+          maxItems: 1
         clock-names:
           minItems: 2
           items:

-- 
2.47.3

