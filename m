Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259085;
	b=wbJx5hqNLdgHiSinQplCJO+zIEKzlsxWB37J2VhFgo/5gLKPXYLtU/m9BcMDGC05ff8F
	 2GeoUwVpTWfGFhJiJoIBoYN43/yhc8Y2mh4ootYgWZUPU/nrztDXinPP5h8VNQD3ekPYX
	 2MhKN5ZNNO9o0BMA6EuWsFZ9TY2b4Ma2H14lE19WLqx2XcbN1a5z+qQmXlG+/YHsvgdmT
	 xjEYa43phP5IH3oc4V61fgwwnydjwDCqwH0mI87Irzn9t3wsiFDpWp4NMi9QYcwQSc+Wf
	 mhqKAZAMQh7ojrmCbR3bOyU7UGZNLf0aO/dGXg6tQ9BSH1tE7gLOtTEQNpz+bqWHMfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259085;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rQ03+LcCx/CT+oZ1TkoMoA6auppu6KhisjC/ZOZt0i4=;
	b=4SGAS74asT3ZCp7lkCBkzABtz+S9Qw7YLL1ageX9YfVjC90XXoxjjMNLiM0Eninh5NlN
	 e7qVJinZJ2tdPDlfRpGrHoFWq3krhPcQd2Wffa5LY8EDiyBlpgOaQx/FWjFEjRumZj6wt
	 InTmcWKR4/9xZ74smyUOSNNJceHXG26A0sZ8pC9099kxMzuByEWA9leWZda/CiXiPXSqz
	 lwup81iWxiDI/dfH9uBUxWWTkMH0gHpuFwfExCB7nx+sVuPUf1ZJaCY/1evG4/wupwfea
	 vLpMaDJwvJOUFFkbWxW01S8zUl8OPGJw3w+T6XNUGAOByGe4SRMyRNaRlKJM1Emk/+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ASg9Zhcv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z8pI7O1c;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA145606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:38:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA145606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ASg9Zhcv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z8pI7O1c
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjx0U1132270
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:38:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=rQ03+LcCx/CT+oZ1TkoMoA
	6auppu6KhisjC/ZOZt0i4=; b=ASg9Zhcv8QqsMdPdml5QOCvtxIf9O8Na8knDS0
	8Pga9Wmo3JoS4hrmXlyaGGAjoqUCwEri7Q/NiZfhJ4bYOOsfrJMlQGoft4+BwI8+
	EfyCu22zBMiZXlkgSZP3Ntt/CiBYPeyxe2TDgyYt9oBG/n+MhPrUBpvVw5KuyAj6
	nAdHs9ZkxwEEDFDyLvsqO2G0DB2UdzBTk41ggs3NVQ2n/QNcx01E1FdoadrDVV3J
	wGn0S335dIjgji7y9FoQSu32IXsQuSMkHn79Z8FLC3Ri+LXQKwXoCIEqORv/jm8U
	6KnnGSvfPDXqEoUgrNRWToMyIB0NJ7gkOVrHNSSAuRmoA56g==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpha1p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:38:03 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e119cacab1so2047040b3a.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:38:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797259083; x=1797863883; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rQ03+LcCx/CT+oZ1TkoMoA6auppu6KhisjC/ZOZt0i4=;
        b=Z8pI7O1c1qsUV1zYNUc+TIO3QoLb+5UCnrh4zRsWaglOCR0UyiCIlgj/O+i3Xlb7JM
         N1K0CF3HYeNJ8LPNW8BiMeZy4/QLFn34kxUvXd6ya0D9bEzBdczZUYqtU5tGUHwmgUU+
         Q+I9i1ejcEFdxXFr/JiKzUZjxsCQQi1kwY895ROK9LVAOcitPzY+lnKKb89d7xSXAMW0
         200cwXbsrqNeMXPCetd3jZwosTDbylQHtIX/aJw9ecUXbxscE+2DVGEUANnqVUpOQ5Np
         ArEyzCQRUzP+t3thBxReX2SkEQng7tq8TX0ceOd62gAqRENh9o64EsiqLjWBqJBlsIi3
         IBqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259083; x=1797863883;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rQ03+LcCx/CT+oZ1TkoMoA6auppu6KhisjC/ZOZt0i4=;
        b=JnIQN8FwUZ6DE7f+zkDm9ORU3F3zh94XAUmlEMZgBQ6p/Rw5dnFhY4lq+hquVrkUUk
         u2eXZaBsHn7kcNsBy4NKxRVuNITgFl08h636YfBhbee8pPaZCKekMVT9gVvVa43wDHNe
         VS1KCAAwkAb8UXrLw70GFkfs0aGzAPGbghorpEtxIkIJRxRIonGoNt+j4FI8N5D5Yvuv
         pAaq3FVoZ3RdSYd0xMM9Xj1ns4uwzwcrVIfQcCFp9QW7aacvUhMYcco3BsIPvAIB+2+0
         apkCR2jXc/34dLYl+SahqLIRbgnMJN0oFaXl4oznU8xwrIfXeFBDToc9NJZjaROhMhth
         P3kg==
X-Forwarded-Encrypted: i=1; AL+hErFbxWfTnVMsE4jrnXBLd1PH9Gcv4rl8tDOdsl09c27c3Bd+6YgQwzg3EYT4ftffL8L05yQ39G3ttr6K@vger.kernel.org
X-Gm-Message-State: AB4q+uFhqxkNuYH1mvBPlcTQMv2T5BMqdiI7HblfQbt1XhzaNwgSLhpD
	oXirgjF54OlL2BL4F+CRE8OFGN3kqaismuqRgWx5atzp0robE5HbPorqFvLGljVL6k1oCOo0EeG
	YCchF4xXKu9wUyhokUgxqfkYiYvBzz2M9173LBGa6hkyQ64yexPUXFoixYJ11kiCL
X-Gm-Gg: AZFdTZevMVWqBYCvLxDuJLOHGUueoswLjMcCCGml1+JYl++KBPuMp/3Ef+CzLa3382A
	XwyKuVehp90EM3LfZnylKDHWmhucnivPgwZwTnRvC4oz9N61EPZettqCltKgMCACLYwCeJYm/CG
	yCs92hVcE8DzgFTBoo4A4vkbXRXEn6dGCtwPjUpCuJdbdGvgUFuDf2h2sfbNelRr55lXX9k6z1w
	ESRTGqPkL2VbA3FTQXI+AfZngdnIooXJbnwjqoGpbU+4nTzyHTm5ge/65Eq0cOQ+CaenGzy/V2l
	ijXuWO2Qyi3E188muy5cF172xxlIBB+y9q+MEPJM3EC5iuliCZLVeq0EgFBhKLv/9ZGcRLCe5rI
	wH7Ske5mj9rV5e48F6W1AaI/jNGRJJUxiNTODFW4N4khnU22kw8kKZsY95JY8JO+skJDFV6Bc
X-Received: by 2002:a17:90b:4c4e:b0:3b1:7329:a121 with SMTP id 98e67ed59e1d1-3b8e9fc1419mr4983862a91.12.1797259082653;
        Mon, 14 Dec 2026 06:38:02 -0800 (PST)
X-Received: by 2002:a17:90b:4c4e:b0:3b1:7329:a121 with SMTP id 98e67ed59e1d1-3b8e9fc1419mr4983832a91.12.1797259082129;
        Mon, 14 Dec 2026 06:38:02 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b61f468sm199630a91.11.2026.12.14.06.37.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:38:01 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Subject: [PATCH 0/3] drm/msm: Support for Kalambo GPU
Date: Mon, 14 Dec 2026 20:07:20 +0530
Message-Id: <20261214-kalambo-gpu-v1-0-9a526e4d34fc@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACD/H2sC/y3MQQrDIBCF4avIrDugLizNVUoWYzJNh1ZN1YRAy
 N0rTZf/g/ftUDgLF+jUDplXKZJiC3NRMDwpTowytgarrTPWGHzRm4JPOM0Lsr7etGManfbQHnP
 mh2w/7d6fnfmzNLSeI3gqjEMKQWqnIm8V/7CG/ji+agmVl44AAAA=
X-Change-ID: 20261211-kalambo-gpu-e07906ead60b
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jie Zhang <jie.zhang@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259075; l=978;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=UeRf09QXgiGFnqR1T+kV7zV5rut2OItONEeWP8ISkMo=;
 b=CDta8yplym/lvOziqnNxh5R3oMVei8aRl8eYHAYkddFkOczplSlY28TnVAWzhwD+soH1axxCS
 vP2V00nMkBVAvEdUNsTX1RBhnczOR9Exn9vO7YGUsl4pmfvmXtMwjD1
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX3LI6P4ZZnKpc
 4A1KnPwP3ETwMhFvFXRHZ5+S9QJ7t7H/+Ll1gYi94JhuaMlqrTrFqq/qhlqskx8bLnTvnSI6nQA
 i8r7DWiT6ILHrqxkqzAIvoWF4HN40mvUPY3dAidBHBYBwUt+NaWK9ois9d8pzrchVL7LgmtUYmK
 VnKgGqTSjp3RueWPzxMKgn4Z4d4Jiv8xKMZDp8/bNlVFJQQ0RADMfGekqRYez9Qo8xkvtWX9m+E
 I2qklfkN7/g7CzsiBo42Ro75o4AQGuKhj5xhO5yJPMd108tbkHwdhUaoKyLtzIzivaFMwfVENN9
 QBvP3OBzlHfD31ByJlHjYA0ObCbCZOwp54522iU60oLkZyeMiNX+YJJpFZ0p/l16AdCgod/d31x
 QURBLEQ4YuI9uZVuGkEAZAnHm418u/QmjRb+4iQCCDnh9CQLYFrre+gx58pT+HQ6IEoIsXlGUI4
 hfc2rrgixSiZbMOLQ3A==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b1fff4b cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=QwylUFceow54kgWVFjgA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: K87M2hZ2uL2MTUtlIObuvnngztlJ3wbc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX6NflwcP4s5Qa
 3myEnOsnCHUzOowOxxD1MUXESZdXa5KQoLk5Y+d8OnMSEglK2070cCaMfj7GzUZ8epz8jwvC8Yo
 G+J6XsYbURdwsF5vIhYDdmehNiRjp1o=
X-Proofpoint-GUID: K87M2hZ2uL2MTUtlIObuvnngztlJ3wbc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140058

Kalamabo GPU is same as Mahua's except for lower 2-slice count instead
of 3. Since the num-slices is detected at runtime, the only change
required here is to just extend the Mahua/X2-85 catalog entries with the
additional speedbin configurations.

There is a fix for Mahua BW and ACD configuration, which is applicable for 
Kalambo too, included in this series.

Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
Akhil P Oommen (1):
      arm64: dts: qcom: mahua: Fix GPU OPP table

Jie Zhang (2):
      drm/msm/adreno: a8xx: Extend GPU speedbin table of Mahua
      arm64: dts: qcom: mahua: Extend GPU SKUs

 arch/arm64/boot/dts/qcom/mahua.dtsi       | 147 ++++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/adreno/a8xx_catalog.c |   5 +
 2 files changed, 152 insertions(+)
---
base-commit: 9ee9806cc2bca9def4bc3d5c2871330c2ef82f74
change-id: 20261211-kalambo-gpu-e07906ead60b

Best regards,
-- 
Akhil P Oommen <akhilpo@oss.qualcomm.com>

