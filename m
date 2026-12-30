Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649595;
	b=vVae6zrIpXQ9+ZEaLPBWequp5/JO7mwFMqO2GwgU9dhxyWf+didXjySnFoUg7Dqa1e6e
	 bRPoL5QB0dMu+HjV9iKRgupZzwi/4NykJLu4tyAjl33AnMd8ZregD8rmT7u3MtUbau9lk
	 PxPeiNuJOtCXk39T0NwldEHEfEimSc+Ko+LS2xFUzinNgqWmmje4qAUbSuQfWEuNQP7u9
	 Vm1ZGd/TeZNs3CGcz4FbZhSQ8pEmWWXYyz+Dl9AI3dxh+ju/eNZ9myonRXPOCiYzsKPd6
	 xcNTl7WT4W26PSUIx56f+1X9Z+BvnAoQzHTl8Fa749S1M/mBW1+qMkTpD2MwAPLGnhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649595;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CB5qglNqUO4FNq1q+YwNcV0YgOilOAagdGZpIQDwyMg=;
	b=ydyrEJAzEz8Oczlz7Tz61Yb8756u2QJFUkE4ICzGcWYsnxrPZS3cI3i12qG8yLHFTBNR
	 QaHkh8TUjW6HUM1e3g0nSeKMgZDE8Wd+uz5PDzNnnzNMKsexi+DTCN05jbNmB/DZuyXFz
	 2Uf+dy3i6K/AAD12MQi0yaiRLWunA/KYZyECkzczOlE3Wd8dmI1LHKOVs2bDOZNIAZM1o
	 sAcfiCFtz+QbsSpyCkyk7jbn6wzmpTCIRkqdP22kBgSwKWuabvuhFAIgBVOt7XjvmkCYc
	 7GxTfyGB0FMNxd2wOnKjvzTF2QaGBmHM9vpBgcy2b+2mWqGRsRYeKMHcJLJliRJw/Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f+RCsVZ6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bgHZUbhh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ECA5606A68B
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 16:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ECA5606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f+RCsVZ6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bgHZUbhh
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGqOVL474113
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 16:53:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=CB5qglNqUO4
	FNq1q+YwNcV0YgOilOAagdGZpIQDwyMg=; b=f+RCsVZ6WcsBOx/EfrpudMO43JI
	R0WsC2gEaN+3Fl7OMzxpcAo8lmXV5e2WTi9HA9+FZ9j+aXhTtjTr6/JKKeMMfPn3
	nstlxu9Vz/s4MoH5WVmWbYTorWSVFMEJaAzU5mnBfHhA1sJPZoSBnvU9UfHxXDHw
	yV6ITFlAznxrKlTFmMHp6sBRCKWqIlsjDLlNpPqrZlXmSRZ38MNHV7PeyEO9rcHd
	nzkCSPRNZ376B1xztOcc/gt9dRqgUoZ0AfNAOUGDIz1ammvQmqISijUxQg96BorX
	x5RpZzExp4TZ2a7zFbtfBhTs50kJPaWET8PGa9LVG1LH8YBQ+s1R9K/9Vww==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjevud6r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 16:53:14 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f84ff0f5aeso13216935ad.3
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798649594; x=1799254394; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CB5qglNqUO4FNq1q+YwNcV0YgOilOAagdGZpIQDwyMg=;
        b=bgHZUbhh7zizGUDWFK5jMm7olSuEINtodSuSnTFaNSUn4X72RS2cr7wuTwk+iZy/Ql
         /yrVXlxKEy9NcHX+Potukl0upH4sGJP9IM5C93/5lJRVtkjwB431ZF/UaCqVhOdkcDvv
         8Q4qvRuVaE5GbtCCAPW+jpxemk/t2A519mVqVHamX7lfhgZGhb7wI1n+w7R5Kr+75WUK
         4r2RZK8yA/4sUkehZAc4Sn9QeVQ9lpbyzJmRBnMcRXDS2omk/PLHQp4BpnZtNSqVS6r9
         YLoYn/ukWLN/1q+bJVxP+lqlrx+/Qmm/nxmOMSVIe0dwhSlSdH0ZPsJfRQtxWgjXCZ1L
         40tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649594; x=1799254394;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CB5qglNqUO4FNq1q+YwNcV0YgOilOAagdGZpIQDwyMg=;
        b=LX6+fYQKxtlRkdv+m1lqGLvOGtCulHAsB5iRcbONaa2YMcxKgY+zcrCP0stMQ64NeL
         zgng97KjuRVfzqXjJUtK3A1i2dFnv/tyhURkv/sFQUtOOi0U+nc6o3hVwiZzIonJZ/js
         F22zhD1/VyOJFu2Jo2bXJiAuc6p3At5yCwf4PYCs0jz2p1cvQVOLR4x9BMBCvb7wAP/l
         Klbr6I/N3eRjMMvsogElLwxrjlA78hhECUnsCrWZ4E+J1uI0NayJq2L0XbusRkLgmktd
         qhXB6tTMhfPLwCzb2PtgAFqq9A9CQ9+zcZTirpeAc4Rxz0CkcxDdrcp58VWN57OkAMZy
         Lb+A==
X-Gm-Message-State: AB4q+uHwFURN31jr/R8qUnNxEP0vdK4FMqcCCuZ1fYpI0Tqs0GOVWtiv
	9QaXyjE//CK3nYAK472IHKIOwDc33Tk41O/TeMH1qAAffwcEPLOd472l7n7ZMGImA3PDkq2WzuK
	Q6k2S5YiUt5jNFnXfNXJgii9UICfE9li5RG9mO8phX64N+q4/wUIHbnVrSRgT9GD+L/Ihpnqjeu
	w=
X-Gm-Gg: AZFdTZe9o8nh4zJ5Ygp+8B6k/uSlqf4loxjmRyWgFTh5BANhMcEtLVvasvI7/CFsd6U
	90aMz6zaftZxTAXR9ov6k4izJTbf2maIIRBGTWCa1vU1iA3i6Wk/3Z3xHdFkdN4EK8iCGeRw5+Q
	K8xTDCnRzftVcXODEPBQZlHPhPRv65++G5GEWJ8oqgnGxslwzJKCaSC1SPZPDmnqo5BLAv7gH0o
	/ExkEdcJCTpYr8W3yHa5xMHXiNj474m8MXt1X6SMEBo9Q4lhaAgrqviIRtDhVWzQw8VL4CZ6B/n
	n9TDgboE1pOAbSYE52i9QKpIGXH9mdmB3XKlnYs39RYyaU9ZEWsWYDweB7GTP2MzDdnt/gFSl0G
	dqF9+b1kMo7l36bUmFqfGc50wDsG65g3iWLPZjUpH03JtlRc4SnvNJUFtqe5lN3s4EKzTX0U57w
	Jlr4x9UOHMIyzNU2SyjxKPaocsw+MogtRB6lslOsrQk+SK+iHk9UHI/aQ2fufevOAB1c5t/thcD
	io=
X-Received: by 2002:a17:90b:2d81:b0:3bb:af15:1bcd with SMTP id 98e67ed59e1d1-3bbbb7bffaamr20526209a91.34.1798649593518;
        Wed, 30 Dec 2026 08:53:13 -0800 (PST)
X-Received: by 2002:a17:90b:2d81:b0:3bb:af15:1bcd with SMTP id 98e67ed59e1d1-3bbbb7bffaamr20526177a91.34.1798649593019;
        Wed, 30 Dec 2026 08:53:13 -0800 (PST)
Received: from hu-rsargar-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm24854615b3a.10.2026.12.30.08.53.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:53:12 -0800 (PST)
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
To: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        linux-arm-msm@vger.kernel.org
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev,
        linux-kernel@vger.kernel.org
Subject: [PATCH 5/8] arm64: dts: qcom: lemans: Add APSS shared interrupt unit
Date: Wed, 30 Dec 2026 22:22:36 +0530
Message-Id: <20261230165239.3626774-6-ram.sargar@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX1i9rGx0lchDL
 4CdkH2zD6nuRCoOvfBcBbz7fWNlCWNpWMS1P9kzkw//7NtDtPQFdwMcXZbPC+WvvPH0sT1SxlEb
 sTSvx7sX/es6YOruDAofyUQNzxpS4IQ=
X-Proofpoint-ORIG-GUID: 7nFusKxBHNiLG1gUDhMktVuu_Gbs_psL
X-Proofpoint-GUID: 7nFusKxBHNiLG1gUDhMktVuu_Gbs_psL
X-Authority-Analysis: v=2.4 cv=d/9gWhjE c=1 sm=1 tr=0 ts=6b3536fa cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=ErG64RBXvffCc7K7nskA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfXzqW7gSUHK4s1
 7HH52eYARALr4TapaAw+mK6vd1LS0e9ocm6nspOiBvMTWGO80uyPeHnvQOqmctsKhRuRlMOpJ47
 Ps6yalHdpuAD3Oync0BQQpvYHSbX7pNCEwEMVjuMGmdxbXSc4iNNNke53oFh26GpOHvJTZybtFd
 lQdyAA3KGHNGmOtGqzkPwoUazyWVNvdOavVSUZ+8mH2joXePL4ucIeg76/wdpYhK1RRDwiY2cri
 b5HiVRsNQJm4XsejUC7LlOOqzhxiMXr3Eev//iaAlsTa3Uge+Vqe/VLEAKt4ZEDFyj8jRo9bGGl
 zCAOibas7oiM1uy5vso8cJvyJUN4TxW+DMNPh9H/yck0hu6d06EppoA2VrPwL2lk14wTW8onKny
 jF+5cCTEEJLQ/Xdfam1ehOyvgyTVpLuFInfeK1741yw4WwsIXHqs8Oo69t9kil9lcf6IO43MX9d
 BVLnWzgVO0ljBqeQYKw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300065

The lemans SoC includes an APSS Shared Memory Interrupt
Notification Unit providing doorbell notification registers
for communication with other subsystems.

Add the corresponding Device Tree node to describe the
hardware block and its register resources.

Signed-off-by: Ram Sargar <ram.sargar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans.dtsi | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 7d915023814f..acfa383b6d1e 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -4096,6 +4096,11 @@ intc: interrupt-controller@17a00000 {
 			redistributor-stride = <0x0 0x20000>;
 		};
 
+		apsshm_shared_intu: syscon@17c00000 {
+			compatible = "qcom,sa8775p-apsshm-shared-intu", "syscon";
+			reg = <0x0 0x17c00000 0x0 0x38>;
+		};
+
 		watchdog@17c10000 {
 			compatible = "qcom,apss-wdt-sa8775p", "qcom,kpss-wdt";
 			reg = <0x0 0x17c10000 0x0 0x1000>;
-- 
2.34.1

