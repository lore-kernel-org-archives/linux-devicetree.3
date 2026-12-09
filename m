Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826141;
	b=lJB6X6F4e+1VUWizNjnj0XZUStcLEo1iBVRskP/oNn4qJujnJmBwuHprENVjHhlulaBG
	 weXIL+htlpIqcjmoU5WgzvGOVCN7kqurQw2vItp4r7xzb6TLZDREeNCFiCVyNWTp43mad
	 3KK6ZCxlzgpIQSzbwyC+fwZerlhUaBxUzkn4cd3kA75QG7LVbEMXG8nlAgO9vKU9opvT0
	 ug8jxI0f8j/Wk2gGqqMjfQI/GdILiGTijbhj2fKfstRucNzyGzR+C+cSvY439UEJ7fTqe
	 saeoG36RhFlFI+7bDeMkohrP+jAhQEbzzh5Rp5WGas7mdyaA4bAqCXwfb6nNLNYIpXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826141;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NsQHQ0Ntkq2NdOmpzAqPVNoGJ1LKmF2K1057dgwlzoI=;
	b=wJTTxnDZZaNwFg31ceJNN66fVIGr3KLwDG894zxdf1Ubu2uTJxigxxpobSrFyOzykjli
	 aUnswqXOT4Xka5V6R+Lu1NGIDhHCDKH7a7tWKqXYTOzdFQLgt9JOMeRREM71j/hxpxXQ9
	 Q0Sw5YH9UdwFGmybDrwq1z5VznDsvtHb2cOwolBCi9H/+dwDVpH4Hzoe6BTnksbByCzFD
	 jrtHyOCezbuRhk604VM0+xJb2n9rRskNSgzBFYfCd7Gg5NZ++BoVLbA6bQqXWrUfzlLP3
	 Sl0mC9jc4pG8eo7e8raHWJ+StqSFtjRlw4ol9WnbQAeLURVoJaVu1W1hs2nJ/rCda3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MM35xoZX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CN4g17Wn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B54F1606A689
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B54F1606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MM35xoZX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CN4g17Wn
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASUeP3665891
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 14:22:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=NsQHQ0Ntkq2
	NdOmpzAqPVNoGJ1LKmF2K1057dgwlzoI=; b=MM35xoZXh+mP+aGlbBz+JuwpDwo
	iQgwlhGHAcbFwTz+tHyjkk6PW1wL2llmKORbpAEb1GFSgsgyI3ZOE3S1RVZKn9Pu
	j9Ti6biJAI/9PJH8RMifWVbGvca0Whyt//Xeq8S18PpfCrGNA97r34mP8RMe3NzM
	kwYNuT3Oy6swT138o2kgF3N1hfXt8u8Rj7Xr7lYeyLuAhErmlIOgc4PiMvMuVbqk
	vRSF8YWD1H6bev3c3GFydlE6s/dVLo50PISC3YScPZ7ssMLdMDE0dRGPkTeuYJW1
	ztT0yZGzBJ2YoXzu6WQImF6qNomWIuaKQZ184Y/3tPHJV8HYwGEGOFrrvNg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9ab0nt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 14:22:19 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f040c6e0ceso8602315ad.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:22:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826138; x=1797430938; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NsQHQ0Ntkq2NdOmpzAqPVNoGJ1LKmF2K1057dgwlzoI=;
        b=CN4g17WnOCbGIEz6w/W5e9n/e5IQW4xfyDMA+vEgaj0Ne1Nx2XTny/AvIzOF/V3EMv
         rWLQqC9Qtzw0ufH0uCmFvBqZAgFAtAMH+G757rz0fc7V4/dzEEzwqzr3pNdZfvdjAkyt
         jZqYtymCCe3iyr6BCAlKrc4fcnS+Fty07UK0ly5icJ6ZQV+L9oJkWRoIZDEBrboD492F
         oHwtFaEanRWWqCQPL8PFuGF7Z3XvS6LD72pWbJa2UAbw15g6whpgKtkrClkcDb8JL3Ad
         lIFLVH36CyTlHI/FTmtX8tSnTR9Ft5ZzqDVHBdWOLTIE2keQkS4J0OzUx4Lndt95Df8E
         C/1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826138; x=1797430938;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NsQHQ0Ntkq2NdOmpzAqPVNoGJ1LKmF2K1057dgwlzoI=;
        b=mXG79wjp8HInnRkVHeY72q1jYuHNHEfymZxB3nVpZxDgImWgUQ3B2PE+cexitOUhN5
         OvVcUzYeInmnknriAiMkPStCh2tu3/+87BvA9tsxW1kMwh+vztVlbc9sVPEDnDkEyq4C
         YnhA/NmmkOWyTknsRxZWi4gGLvpmutl1dX7KH4EgWMaIklYFoxqlOG5ZOU1pCvcbOjB6
         +VnZOlRIFYVSLPsL9NoKOLirrt0dVGe2ssCyxh/nSZ3+eJzAn9ORcvicyTWkvteCKGHv
         fnqHAyStliodMytjnAeT/w++Pj9Js6P13H+Yswji1V9ykVRIdMMK+//y2OXV5aq74TQV
         JXPA==
X-Forwarded-Encrypted: i=1; AL+hErFG+7behnp9ifuJJ9Qr4gFecqLP2GY5af2bVvjKvYnl+G51iFq2OGwdUis4Zi/TgsGa1Kw0AYI3PAZR@vger.kernel.org
X-Gm-Message-State: AB4q+uFfCCUl4lRnDWLMIouzXx3i5rm2Xg0wsU3ETiltsIodp4ymakrY
	giSeGd6EiAU+HMVr3gMMxLkytSyG3qUSPPI9qk0PdQg5Djmygz9jC2YI5Z1JUoPyof2j1ORHuOG
	kXf3F+OnZyu4LSH8hD5XdzcZJH82PFIOsJ18sm0WjhuYfxQTYdDG56piGlwGl4v/q
X-Gm-Gg: AZFdTZf6AqgGylorRuyiIKlSxvYxq0nN7qTyoofLkxcIrS/ge9IEX29C38DVulaKphx
	8Bkne2uYZeThUb1ZZplQKTUaONgtqPnzDXSuDZv0Y5/QbnrEIZhecpRfpxnFqUkOGstL+id7ifz
	vQ7Mv229a5p4FdC6tMPFnlU7uzHfJkfNVUt8GJm7HzN8NTmZQOx0ItvB7YTzqEsqWB7DuO8lEcu
	uM0oxnWEiO/GeKeB0iJsVzzoPQ0/21LeV2VxlkuRZZ97PaGZc1l2FDejRU5JmgHgfXGhSeooN0v
	xB8mID4SMPdnKw28pGsfEEq4i+PAvpqCyGXq45cof5K/EAWlj4IfBhypZ21G2dNNQloBqQcO0vw
	Z+Pw6ekDAF7C0fbdGkPV6lvzCvCIBk8Fu7g7pwAZbC5NL390OH1Ciu2iQsUZOUQEjDiFLn4Lw1S
	smbygQ7A==
X-Received: by 2002:a17:903:8c7:b0:2f0:20cc:32fd with SMTP id d9443c01a7336-2f42c53b58bmr30154995ad.51.1796826138576;
        Wed, 09 Dec 2026 06:22:18 -0800 (PST)
X-Received: by 2002:a17:903:8c7:b0:2f0:20cc:32fd with SMTP id d9443c01a7336-2f42c53b58bmr30154515ad.51.1796826138013;
        Wed, 09 Dec 2026 06:22:18 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm17421915ad.26.2026.12.09.06.22.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:22:17 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com
Subject: [PATCH v6 4/7] usb: dwc3: qcom: Restore VBUS override after system resume
Date: Wed,  9 Dec 2026 19:51:49 +0530
Message-Id: <20261209142152.3389756-5-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
References: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b19641b cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=IFn2jvwIVmFqnHeiHmEA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: 3pdiCxFisa4lf5EcwokBw8UufRHOvQ41
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX2p3sT0V65uiu
 P3/gEQcZpqs8tOFO1dJhONjqWpP4LEgEBY54wOY7UjNZ5G4lsKELMDLe9lsWUt/VNog158ivSNz
 yfYKlgxX+fLQKxf0S788Mag8jw9nTAm88A0+91cHF8s8Nqxg0r7dIlwyfj00M2QTnMCSU2ynbvY
 nB4JLah+pkmBBhUqZpVlBUCijxwnGbZcGPxNeQ/DjPxoPJB4rcaQorRwQ5V9y1/Ax8R5P//lr/T
 z80aCors3vqHzgfDE9Hpcwg6LS+lm8hIkm8YrQcf8VkaVoqfCyxYWVAtGgPoi/vf4xf71XsSpH4
 8STrZp74PEAdpJ1jfPXEHSXnFMxIDU5ITSD4uFOTivPTbp0pjgluAb1kpVM2iuUCnE3d6ag/EOC
 Lj/WIY0smepu76/j/L3IB5M9A1gMfea035aKnNs11f/eYMEQSR7M9g1wo/UbKXPJW435NrRfrZx
 o8yGjBs0ZmzRv79un3w==
X-Proofpoint-GUID: 3pdiCxFisa4lf5EcwokBw8UufRHOvQ41
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfXxXwuEJMr41Hs
 /OdaIHYwaFgxmAhGLfIuxLqV5BD/CDqr94feBsWlJ1FzcDkwCAO/ojwit+G64pW2ORNkNVtaIaY
 c+8tubX7C6aJPbXY4U51hjS6UUUUBR8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090054

The controller reset on system resume returns the Qscratch registers to
their power-on defaults, which clears the VBUS valid override that was
set up for device mode. Without it the PHY does not see VBUS and the
gadget fails to enumerate after resume.

Re-enable the override after resume when the controller is not in host
mode.

Co-developed-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>
Reviewed-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index bc2549923ec5..f718460936ab 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -487,6 +487,14 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
 				  PWR_EVNT_LPM_IN_L2_MASK | PWR_EVNT_LPM_OUT_L2_MASK);
 	}
 
+	/*
+	 * The reset above returned Qscratch to its power-on defaults, so
+	 * restore the VBUS valid override set up for device mode.
+	 */
+	if (qcom->power_lost_in_suspend && !PMSG_IS_AUTO(msg) &&
+	    !dwc3_qcom_is_host(qcom))
+		dwc3_qcom_vbus_override_enable(qcom, true);
+
 	qcom->is_suspended = false;
 
 	return 0;
-- 
2.34.1

