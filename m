Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259091;
	b=oMWUCz18ECFJUMC6250fo0miHI6JlsWDMg0fRHrslkvMivPJgOVV6nT/wpxizeAxwwVk
	 oElzQtw/M/XULC8TiVKOfqOkRkG9VKxQ543TiT9L/oRTj91i5Uc9vcdSRyJcxhuf5+eAk
	 wqnHgPzxZ5ZIabC+Q0wd/XYrftXELuUEoSLJ7A+sd/vsQ1NtVM5yuTMM+ocOiDKXuXoFA
	 SIzaos2/PD+p959XCY+eJi2weFcQN+m6yoHMSoMdrul7BsCZ0mawaQ0pYhXOnsYccTDHo
	 evXRW4bhp6gjmP6MU76cZd7/0OoVRDRsdtcpJ/ZS0EKNMyJDLyj8TXyNkN48G+iR2eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259091;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=p3Kdd3+MBDU8pOQywLhKgKxsVYu+k4r+YvSUiRAwxKA=;
	b=UJRv/qSKmXg/oYckgssikzONC7NbchTpXqXW4KF8ogcSpC8MG3A/+46liwBp+l30ALSL
	 MwC5LPJ9n5PBF3UD0k/MUm6vgHxaN9XE1fRTkZvAF90CL8ilxqGX+POw1P3MySihpuuv/
	 rz/Tg0lgY5r3HORcdCt6rst/F08XtrercitRdQOh1hpMMX9nRrAnmh5MvLcmsJLtKDjVi
	 68yTs4ueWeSn79dEdz5H0myCmMK5VOF/XYN9z/L6joRK3HZhloIg3RU6AruETnUJTm+zx
	 i+vYH40sJAy37TvJDvu69OS9ApCd8roZR/sxaGh1tc97eKQsgaH47i2n7tJls3pYRyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PhB5TaBs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZfD2UPLC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B950606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:38:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B950606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PhB5TaBs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZfD2UPLC
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk4Vi1132433
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:38:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p3Kdd3+MBDU8pOQywLhKgKxsVYu+k4r+YvSUiRAwxKA=; b=PhB5TaBskbVlg5tL
	LBEWuEbvv7LMEa6f9S2rWysl4yu7QkBWUb2tS8EFVBHNCqYNeZAbgfyLkrJ8YOcG
	ytSQKqiA7KWOdJL73r1adHmKGj/Ds0upTOoIjAWQ4W1aQbAseYLhqFTnw+BCRhWK
	EGpWyzlYlhlycwKuT+QLMewU5qgKAylfVeLRBgw3P3ToOi9MKIh+nwdYU2p0nzrd
	tOA5JhKuQmVifUvJ7D8v+3wl2kRXA0Fqu0ag0YCLz+v+8z/IuLOMv1od5BmxhL2n
	XiWpJe5CdGUHnKl10RN68GTd03wOYiA7KqxkHd9FBmNErUp+lkl/YuKXe4UMfUn+
	5lNR0w==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpha26-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:38:10 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdd97f89731so40070a12.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:38:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797259089; x=1797863889; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p3Kdd3+MBDU8pOQywLhKgKxsVYu+k4r+YvSUiRAwxKA=;
        b=ZfD2UPLCmgD7TgLaSCJw2KbgB2LXXJbYu6DAGvzNPVD+WJKI2tuKNz9F5OipUZ0ESM
         0IEPQT0/Yxy1LSkAW2BuuEfBwTycCDCl0exjKTr1yEcbFwfpDrbI9XwAP3J64up2REPr
         nViIRMezEbc3lpu5m9XxSTlnhTbpcOqtGI5DnlkIIRPWT0mxMcYtConUqu+Wj3BKUUjk
         FPy+k0+8IkHKfcT/7u7EAXhPxmUdTtchkK7kxvuwm+jsPZxtBFnMNW3bl9NoxV7u9/I9
         04Y7HctXPpQC4q38uuOoiymcOccu7kC4dY6OD8FNq0AYumOICQzSQsMe5ThW93BR90S4
         /YAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259089; x=1797863889;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p3Kdd3+MBDU8pOQywLhKgKxsVYu+k4r+YvSUiRAwxKA=;
        b=N7GnkFlvla9P+EU9Aq/Qks6e4nc6zX35YkOGWkhMbtJPkjnGHcOY6yiyBK/bLlaKRm
         pkHaCveB4cHSobXJmDKP0repyZ330BEuvZ3r4WuZXDvQtTw5KBfmKc09GDrGoDo5KCUH
         Pp/UzkpN3v4RET995+kFyRw9hiWmQ7tNPx94kVNkao/FzNvgdGBiG6L0HJpexT/KeCQM
         FGXxG+toy/SCYqHklob3G6Iad1jrPesd2GSlQZKdFhbQzABz16tlvV4K59IGrW71JmH5
         piiDZXkEYghy3scKrB8IgbkjmTE/CA6Mi3ZM/frtP1OhjKuTEaAm1j7WYUUfBsoksArb
         +Ujg==
X-Forwarded-Encrypted: i=1; AL+hErEPAgkXrnx0N0SyIMavpUEyGcKT49dcaXe3+NwJ4Ub9ctNpq12bl9TpTxkDNoYC54nhhqUJHy3mBFfi@vger.kernel.org
X-Gm-Message-State: AB4q+uFKX9ExMGXoqlSaHRdZuXXLEuD5s9KWRouvthmNxdq8KLD0N+/G
	SQv1idMIbjnkMdUkSz0fLrd5gRCFu1AdcA5SAoK+ybEczf8dkFZItLhyfCSW3jOL9xlI53iMAXi
	3MTfYiO7IIVuMiq6TIow+rcVI/cZL8LQ+SxY3M69d3CLuPty0+ffmMbw0vtyPhdIr/pfef2Bo
X-Gm-Gg: AZFdTZcMpCWdM7x+W4Pcp9Gs4vKnjHbH56dS8pk3pxNbQAW/PrdEVuSARp519um0Vzi
	qUVdu1Yj+60mk2s0SSz3EtaKWKCuL/kTwRpNzn1FIAxe1YRt/LLNA2gBSGTmY2oLoyUMw0XP79H
	FuMkrY7TGQ24RUPS35hmXg6s4V9yJwDSoGFqyo7CqnYn7rdGZBomQgj0AILLXe3TS0esJyUzOaV
	xtvbf0tIZK/H7G4njLlp2ewrEoT1uSl4ZwHtIurmMSc2bPzAgWPwqnIizFksdiriv43eB52F+D2
	kliTvQk0yy8eZwVT91KdszbDRKUVrdblYWju39R0oKXggcrdEBApB/hpxuEdg36dMFxO1Qfcilw
	EjvWrggMAGNlQAMfWkjcaIR/zUDCXK4vvp3A3cJcyFJwaiQ4XwGZAtKcG/zwecdSY3IsAPcKd
X-Received: by 2002:a17:90a:dfc4:b0:3ac:860e:1af9 with SMTP id 98e67ed59e1d1-3b92b4234cfmr152496a91.41.1797259089217;
        Mon, 14 Dec 2026 06:38:09 -0800 (PST)
X-Received: by 2002:a17:90a:dfc4:b0:3ac:860e:1af9 with SMTP id 98e67ed59e1d1-3b92b4234cfmr152451a91.41.1797259088589;
        Mon, 14 Dec 2026 06:38:08 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b61f468sm199630a91.11.2026.12.14.06.38.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:38:08 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:07:21 +0530
Subject: [PATCH 1/3] drm/msm/adreno: a8xx: Extend GPU speedbin table of
 Mahua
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
Message-Id: <20261214-kalambo-gpu-v1-1-9a526e4d34fc@oss.qualcomm.com>
References: <20261214-kalambo-gpu-v1-0-9a526e4d34fc@oss.qualcomm.com>
In-Reply-To: <20261214-kalambo-gpu-v1-0-9a526e4d34fc@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259075; l=885;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=W+WHiGs450QZZKaL6gpcx/x23rbwxHEvo7nqecQ7msw=;
 b=bstN1ycQcAs3oiFlB8jO2CEihkt1L2gRRHslmyu28YW7wnYieiONxSXtf9U/vfKQNLm97PXG/
 dtCTzx91RKBAMYKSrUngB0SygL7yU9vNqa5whMTdP7pASARkeOpSNjd
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX2g/4fL6cRcdY
 msa1QYUl+UVdV0vgZL5NUD8xLafwcsXJIpbhbVLU5URnbfRsw3AyzYgPACC35krMiDJNnq9fkaK
 51E6KHW9kPWIRt5Zq7fjS0QqujDfZ1bCAQ6rFM/IcfZ02TSBJ/IMoTPPCX74bXXD4zGXlkdJydO
 NfAaMkF3/RuXIwFnG57YP1EccvohyV+E5KyQDU0ovhhfUVBHppQ4Q2eoPjPihkkmTIdSpJB2AeS
 bUtBxyk1IxUnm66M6RvRcY0UAEUv78RcNITLNbXW+RKm/KS6zw3F1jXruUDTb3e9wv2RndAaSz+
 1ABV62zv3mQGJeQMa3aV32DKt0cgA61yyQ/AKaflXpu79VcpivYD+cerWRWOSB0T8zkl1dmj6VX
 SRHMc3TEC1PvN/ygGw3cDCMs1QGmVHOsiqNrVFypx0s7SZBmIE094wT0/4Wvmg/5J+FSShaSj4h
 55QopbD0VGfVbQmz+MA==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b1fff52 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=92do0itG5Mw8xxZS-WcA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: gLIHlAPkXvVNUkEH0j0C4NQR-DDzTmAm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX/nERdRlaA+wW
 RU99uo8HgGptAKNPp7quxM/tod1kFV96cdCRW3/qSG3G53E+nLoKUz9kJnEReOiJATAJ/fSsVrq
 dqHaLxkZ9arZm8rzFNGRMiKpTzuHecQ=
X-Proofpoint-GUID: gLIHlAPkXvVNUkEH0j0C4NQR-DDzTmAm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140058

From: Jie Zhang <jie.zhang@oss.qualcomm.com>

Add missing speed bin entries (indices 4-8) to the a8xx GPU catalog
to cover the complete set of supported SKU variants of Mahua/X2-85 GPU.

Signed-off-by: Jie Zhang <jie.zhang@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a8xx_catalog.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/msm/adreno/a8xx_catalog.c b/drivers/gpu/drm/msm/adreno/a8xx_catalog.c
index a0cef9294c8d..b6c5dfc23646 100644
--- a/drivers/gpu/drm/msm/adreno/a8xx_catalog.c
+++ b/drivers/gpu/drm/msm/adreno/a8xx_catalog.c
@@ -1662,6 +1662,11 @@ static const struct adreno_info a8xx_gpus[] = {
 			{ 388, 1 },
 			{ 357, 2 },
 			{ 284, 3 },
+			{ 325, 4 },
+			{ 249, 5 },
+			{ 225, 6 },
+			{ 202, 7 },
+			{ 193, 8 },
 		),
 		.snapshot_block_list = &glymur_snapshot_block_list,
 	}, {

-- 
2.55.0

