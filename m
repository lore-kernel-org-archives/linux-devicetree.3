Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954522;
	b=A5db8yK1S89TBBwvRK4FGvmu2ngFRAJiuJSfduTeoqlbaibH3EvHR4UxoUY9Y4WNJgLL
	 UFESrNrrJQxsuSWq10ptAXwt2x2dX0+A0DFEUs0dNos7272Zy5boIl1ChomSzDk0eofN+
	 WAvT3Nh4EDKTDMkJjasM3AwEZ66Sc7SJZ6YPw61vtxOeBRtOaSpTXXeIa5LtQ0AMsJ0iY
	 /dSWpAL21tuevfGt0uWpwMaF4rld2Wm/4qKp0Bd5qymrtzfmOX44JYoZ83JN74vz9a6o/
	 GaD1FBKjczBRLWeXwR2HRxErHRJf5EFArbQC4ziT12rC2pZ+XLZETMAo0FnEMH10IwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954522;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wncLweB59RuMT4+9SHyQUEcKTF0aI06p8wCDlQDaYyg=;
	b=RKENuVzAxFMohyJ4NRX5XhkbAz11rdqRTyPxJ9QqpTRGclHzmBgXAyiMYLzsgCzcKDig
	 Wm/KY+XzLh4KKTjd419AvidJ+qvFJdQKqplUqfYJ62jhrhPTI/Fbc7LYJRGQTqiUocbKH
	 fpwfO2IaQee1qA5TJ/VG9s7pJarpzfSN+s+NtXMRElMoEqBFAzXEuBV7jo65akRWOv73O
	 4CFOJSmvru8pA1S+Im+jDuBy0fLohQyAYEFYsY9HGIDnA1EhX0naN3DUHMVLFIyHv/NVr
	 y//RUt6YL5dd3hsLNNWbxCK10Cyh1iODWABoDaeFOgnBJjxtNKLbshOdC4jID2BZoYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KqMuYxOv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GOWo1ROv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7452606A33C
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7452606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KqMuYxOv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GOWo1ROv
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELSg51303998
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:48:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wncLweB59RuMT4+9SHyQUEcKTF0aI06p8wCDlQDaYyg=; b=KqMuYxOvW3gxvwYp
	4ZYWukSnTJzrBbTZT3qI+BdE40dSx/zPlCcO40yWJY33KUlXlQTNCkVQop2iAyTs
	HQmNNZiY5WGwH4ablrvUB9E+7Xf+SdvV6b50YGrJ5RYEQgsAYKEuG5WhqPBcYXvc
	NI+yE0W2BwVtOAIUSb2HFy06OXxKf0y1fBBNlzou8bWSpJW3+mcDtKpPdUIPqprN
	pAULd/BIrLWm9RpYggd7p00uJuofozYkNy7kpMZFo8MEHxJxcoI8SCkSMZhBO/zJ
	SJ9mVS2BSJ3GgrfqOCUBQtXzEXlvUL/bpyjX1Gw3ELgVy2c29NARQfgfgN51W7yt
	iz52HQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj5ta96r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:48:39 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-953c4593a2dso164507485a.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 07:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797954519; x=1798559319; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wncLweB59RuMT4+9SHyQUEcKTF0aI06p8wCDlQDaYyg=;
        b=GOWo1ROvPfB/NrJ6x7uCQiC8ysrs1/KUy081CTyNnEMSVkaj/z2Pie+SaA6UmPIxzt
         nJW+wE33ioLtOaTZEN2ZIy8GN89HSiMiFGCQf2ls2c9bocPCFOaKQfBCQ2Zdd1GrGdss
         kUWTBiCjVpq/4t2Dxp33TGvwhv1cVTAeHbr6bCa/kvBEexs4YhqcMG21iU8WbKiF+wxP
         5+9fIW4m3ORlJy5Is6afhSyv8yx+8LH3pVVqQgZXbSvCxd2JKi1pHyOIjMnToJtZwYYr
         gRseLlM1rnEheVnzZb/jjI/bZEEgU7Bp6b7KIsuFqw/sPJmO4eyBWHRpUcIecFBU6GTg
         0cpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954519; x=1798559319;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wncLweB59RuMT4+9SHyQUEcKTF0aI06p8wCDlQDaYyg=;
        b=lV0qICQ8wiaWJgEWl8fyBKNAOBS6/tsMmqU7PGMxEDqTfAB6QpUONgXCw8PcoLXNtm
         YKfiuRZgPZb8mMSHXjzyyTGB/QffoU0OKvPNJCllvo1h4h0jA+ljteLZ1VaC6/GiH75P
         6+x9mxjn6NCaT2RRVoh9RpszT1Od5/Yhd1kbVCWmHD/g8L0JYSDtgzqWyiXJb7fhf02P
         CzdW/o0KkvCZIgydpmdW655l8gi9uHSBjAJxAyBa5iUcMh5b9fpwTv0a4/VJ+xH/2rY5
         gNHPTYRXF0VzhBXyVubTkfkcPxz+N1IPqqm6ZtJXjmQ2R0t/hniopiaQiHfZP7Sq6Nf4
         F3CQ==
X-Forwarded-Encrypted: i=1; AL+hErGLPfnWtUkC8oUWdrPXRd/cfwojS0AuYVZY/twoN0f4NEzt6GOFnFIyTWDJNJSOZL6vg905URY0JR1S@vger.kernel.org
X-Gm-Message-State: AB4q+uFRi6QGJ8m7gECO9SH8AoKn6PnF09Zntiq9OXfqS+4J+wcl1aMF
	3jUxu5AuP0d8BDVSGskkeNhpEcrPgshkW3fHBxolzXrrNtH9LpB0YCZMM8D8nGZkBDGFADTHSec
	fxp4kuFwS0vM2GNWF/D3gWSPhTM1Sc5e+HQ+Bid6MnaUPzprbxAQpiMU6Rh04uOpX
X-Gm-Gg: AZFdTZdLmjbZLzK+llyyPuSNZd4L8yO9NLjdLFdDh+/jZ7yDqnVhczA0kH7atNt6d06
	gtW2l8M2xFx5s+qBhu4Ag5QmqG67YJXxPoHj8JXvDjwywmzPnBidcI5eYMF0ZeNhik1JU+cT/gi
	i5DrF2vf1hpl92WJfB7Ai+/nCIizFHZLknBO/2a4sT01aDpFTeNWP1k/tSpcvfwe56e7Bp+ivUM
	DKlUvFvOTC3iVznbc/v+pxjanuBcRTdCgzL/q0tSBJHaj3PqhbZrxO70MCB+diMxEzVLBoDfbYW
	ZYqnnZMc3F4SYSehY/PxoooygYUYnZdT1OXbM9Won4uuWkWC6YQu9ELud+O9f4g4+Plr8JwTWuC
	whXHaYJJbLwuq9x2/xSBXvSEJBKhFwJH+Yy818to2pLV1VerBV5gNd9YjC6KquSETYHi3HDW1/b
	q2/IMHVNmX8sxgrpqwPJPRc+en4Xvm7fSWO8hlh9gmN0Y5/SyfCQC6B/I5o5cUzXncBd3c0N/pK
	X56oNSp89jwUw==
X-Received: by 2002:a05:620a:a8c1:20b0:94a:b576:ee1e with SMTP id af79cd13be357-9562c6cc0bbmr287064185a.67.1797954518925;
        Tue, 22 Dec 2026 07:48:38 -0800 (PST)
X-Received: by 2002:a05:620a:a8c1:20b0:94a:b576:ee1e with SMTP id af79cd13be357-9562c6cc0bbmr287058885a.67.1797954518354;
        Tue, 22 Dec 2026 07:48:38 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm256357305e9.1.2026.12.22.07.48.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:48:37 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:48:28 +0100
Subject: [PATCH v15 8/8] arm64: defconfig: Enable Qualcomm CAMSS OPE driver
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
Message-Id: <20261222-camss-isp-ope-v15-8-ad8c9aa52cef@oss.qualcomm.com>
References: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
In-Reply-To: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bryan O'Donoghue <bod@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-hardening@vger.kernel.org,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=XewcX455 c=1 sm=1 tr=0 ts=6b2a9bd7 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=NEAV23lmAAAA:8
 a=EUspDBNiAAAA:8 a=MWvNLhr-pL88feDBzY0A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: r2_70LzECgDSedn4PMI4fGGM9NwEufQt
X-Proofpoint-ORIG-GUID: r2_70LzECgDSedn4PMI4fGGM9NwEufQt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX/usSp1VjKtCk
 2OeG3ranlR+t2n45QHMAYfHLXlQGMuI49YWM9Rn4Bgb7Zi/5hdnsZcygE6InBWedyILsd4iOV9Y
 os/hMY0Q6gHy3DK53OlkYfejQW5f16k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfXzh8qMmfk6mMV
 UQukwGfbTkED2S5i4wSC/wm1qVAZpXBb3AfBiksWQwhvfl3ScDflMntlUO0XQcmNl+ky2WdDbKF
 5zT5HNg/2iJ07D4O00KSuQ8XIEp97ds+S1PSYld6iDG02mIGWqTTJj+Iqa+dbHNchctsLuYUPCp
 C+XkLqdVaU+z1VI5lzHpmwW06CjrLTth+vKikwwqbPogM6JUkwGWjle5OhZXxThltKjNg5BNjTV
 Sx396ebokWFtCxorFxjYoEObRYC2fRNo13YSkYY0ntfAVWIOg2RP0iZwtte2QlpM/uaJZ6KGAWp
 VztPUgDElSmxrOm8IvdxnxolpYibr5GkSoEtMuBlXUHrjQSgK4TrKSSj+1EjIJ9I2Qd9YWvoMio
 0XZB+tZs2Mzj5ZtmJ6Yq2R50B2q+a/u36D4o38C5Jr5l3gfTpvFXYY9wcMZ8IAgpuoXRdn5WQ26
 RHCFA905p/dM/euqxxw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0
 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220046

From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

Add CONFIG_VIDEO_QCOM_CAMSS_OPE=m to enable the Qualcomm Offline Processing
Engine (OPE) driver, an image processing block available on Qualcomm Agatti
and Shikra based platforms such as the Arduino UNO Q.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Link: https://github.com/jwrdegoede/libcamera/tree/master
Link: https://github.com/loicpoulain/camss-isp-m2m-test
Link: https://github.com/jwrdegoede/libcamera/commits/camss_pipeline_v2.1/
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..270895231544 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -948,6 +948,7 @@ CONFIG_VIDEO_IMX8_ISI=m
 CONFIG_VIDEO_IMX8_ISI_M2M=y
 CONFIG_VIDEO_IMX8_JPEG=m
 CONFIG_VIDEO_QCOM_CAMSS=m
+CONFIG_VIDEO_QCOM_CAMSS_OPE=m
 CONFIG_VIDEO_QCOM_IRIS=m
 CONFIG_VIDEO_QCOM_VENUS=m
 CONFIG_VIDEO_RCAR_CSI2=m

-- 
2.53.0

