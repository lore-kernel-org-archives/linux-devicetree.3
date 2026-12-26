Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798316469;
	b=bvSBMF+ZBDHxZyNQuonuU2oeKDIqk4LtDQJIelnfd44wvgfOwEGiKb6GjuD77rGs86yO
	 0pZViiO4fVqesxQIHzQ2xUH/vEi70Mw6Cg5lfTc6Hi3TfcrGLU5LyRuGQn3p+vo+EVHFi
	 eYMipELj0rWgrpxPZGKhTZ448yWyx93TAEFXJGFsogx1XzpSk0Xv0iVAus72Fyegu+Vcd
	 J1SUjZcKZcsLX1CvcreEEpYNibiSQ+Pqb5VcTEsJnDLZT/i9qdtUlk14lcOCW14ZrNdsm
	 NZ42D/ovd5e9rD1ey71GcEXbv7QxTEFkx7QJ3InaZFkbiw+tgdgm6swmGVKoXP3ALIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798316469;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xt5xx1THw2LxGLWRWr6Q3wD6b1Mlemh2zhMJTJ5ZXeo=;
	b=tzoFTEUBXuO7+VuyERcjqPMzd1vKTonwYfsS5jHeSyURW9sRdkdLdGEE337T7GW+5aU4
	 Zgy1M8JNGWyW0G15DRMXiUufES3TGDNkZM/nHIEbNuUX/8nCuYP+72Z0/v7qtsfnsej1H
	 +1pC39Jo5KZLtspmg8vimNvXfy3CMyR1EfjcSflF7aRrPyyBVLOCCqjnyBV1AUl3iaEHS
	 pXYVUkC1EV2DgtkUEfpxeKSPTalKWI0nEyrowg5EzRXMewimVjfo9sNg1T9VMBJn60N1K
	 yX2CUIIZ2OZBnLXhyF9Lfzpi+98Vxu8mv8BY0eohzeH1C1DWOUGE0sMhJT4lmCz/iuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JdZ96lly;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pljdbw9p;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48CC3606A31A
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 20:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48CC3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JdZ96lly;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pljdbw9p
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQGu96K2806414
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 20:21:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xt5xx1THw2LxGLWRWr6Q3wD6b1Mlemh2zhMJTJ5ZXeo=; b=JdZ96llyoOJcgj5E
	gY2Lskshx7/JBrkBWMCqzR75g0Rk44hcWyIP/3Djam/8f77f7xiBzTHPtjztdK+u
	QoBFh4vfNFEzTCn2KlbtxBaYGwJ/AVD7wNIjLK+IMCaQ9p9/1kSwVI7Hi9b/ir8H
	3Tqsp+iAL9i+4Od1v/iv0zgJi2QNfjCeTkK3xkZHH8vQR6CqgvWIhO+5AChqECgb
	0/zJ837JKbBc4SbImqpYUUhYuluou13iedP/FTvJBTpxTei2Pmz2aU0rtoelXUCY
	A74SP+7bbTGjvuuHhJuOQihC87v4NHEEPCE8/StcWIdESyLPFC1dX8REjSJaEnuo
	cJl4XA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt39f9evr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 20:21:06 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9524f0b3854so167594285a.1
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 12:21:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798316466; x=1798921266; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xt5xx1THw2LxGLWRWr6Q3wD6b1Mlemh2zhMJTJ5ZXeo=;
        b=Pljdbw9pwslOMhvzvQb440LwtBEJefN/pzgCUkefrdHvQpcKqI8I47C2aSJK+7jsWt
         7Y8+KGhpmeB2+pL8h/7B+pY4CIdGBSMM/7/qbqrsiQ4wcWh49zK8TAbhVgxzQ6KcSvTx
         hTj3Qg2uwu9RDCAju703LsyEPyAEzvyZ1UwJpHxm9r5QTIAob9aVT+Wu9P+31aynpNYs
         0wKhRALSrr07v60ak5d7PmMqA5cHlBlpIpHJ66zTZK4nFzpDzqz/c/3HPFy3qWPZu9zR
         SOrIEcfm1+aU4a78qoiSiR4e8HD2FB0CXq/wz3Z+UQgrKFh1/cjAdlVfEj3sy7Gy5GCc
         fLKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798316466; x=1798921266;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xt5xx1THw2LxGLWRWr6Q3wD6b1Mlemh2zhMJTJ5ZXeo=;
        b=vky7eYBb+VnIYw0urNFUTvh4x6gkTz7IVLeP9G6ibF+J0UZwJMnWPO51OIxesrvicb
         6FYQHB6p3raMeucfmUKi6TvKHKwl4DDbzjOROxPcMKGoug7PAlK82n9nO+9P7Y3v3a3x
         P9qoobRJa7pHiiZfb4j3wLaWoqYfFIxljbdE7+34/kfDr37dS/il1WuMDqCJzr9riUo5
         QtcCGcEMBG4Soy7vck9HyaEgCKpGvOxgSvA+rEORifkSaElAmIvBIkRud2V6Cejz2WEU
         IMwhkvPlG1d0DKJP0lx6pK3LYBU30QwkaH05Nczn6f0vpsQqhqbqOi2zd4gXei+3U8VM
         LjDw==
X-Forwarded-Encrypted: i=1; AL+hErG7i1XHQDYw4MVrrMNBC2oisME5MnCJ9mVFxkc46lErTs9CE7SAA2Hmjk4tUo99290nK+WW7E68Yp3h@vger.kernel.org
X-Gm-Message-State: AB4q+uE0oIzophaSjHTvEipp9T33yTs6W2YvTedYu9oomgg97YUoIC0E
	ZBatDEp/4uWRfWCsN1PTI3cCLIPntYJqNTXq60ZzATsiPw4Df9zZN5dDgWepP2c/W2Zt/E9LF5Q
	qZa7cBbG13KBLL08lzpa6zPrfQR3AGWiGAdKe/0NCBdh0oSeVkCsZDbOY5jTcpiTT
X-Gm-Gg: AZFdTZcRtX0RcVGf6cXx2tz/dr56fQ6lXTtLfzto0wS2BE3WQ4uchNJH4k64fEeAK6t
	Xj3AiIzSBEwMyEluF2Yt2HhKK24GW5iYtkXmd+wJpKfoqkk4yu6T93wKhkxKSwj7Lief0mtclbl
	YrMWF1yunBDaGKSFwk/CVmvgPUTEJQc3CBAH9iVI8EkMTsuAlUZ0l1eonbBlNHsQx37Bq1aFSN/
	Fd8N7/9/sfCvwaw/GfUl3CEKEGz7ZzM276amFncGpVUJyFXPddK9hR2XyJcVXlOSx9VeRoBTaSP
	hs/4pzBOqr0eOs2k4FU1FVyUVajWSK/wWk9YLdfw1OiD15Iiwqsg2c+7htM/6Oyy6UADWrl+5nb
	g9zuhbfSj3fufFXSumcJ9zqpfLikFLgk3K+ZyTduxZHkoQToThpUWJSbY+yzmOB2nXD9/qpt1Rz
	tjXf2iVRmh1nU/8ER0ur4011Ff3Vh1RjunWWebBhY31XGmuz8nibxzvufrENHHNrGm2nQyRaJN
X-Received: by 2002:a05:620a:460b:b0:955:7e23:ca14 with SMTP id af79cd13be357-9562ad9215fmr3154927585a.41.1798316465852;
        Sat, 26 Dec 2026 12:21:05 -0800 (PST)
X-Received: by 2002:a05:620a:460b:b0:955:7e23:ca14 with SMTP id af79cd13be357-9562ad9215fmr3154924885a.41.1798316465471;
        Sat, 26 Dec 2026 12:21:05 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea270e8sm4287792e87.82.2026.12.26.12.21.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:21:03 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 26 Dec 2026 22:20:51 +0200
Subject: [PATCH 2/2] arm64: dts: qcom: sda660-inforce-ifc6560: enable the
 CDSP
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
Message-Id: <20261226-sdm660-cdsp-v1-2-c3d66a1e2ee6@oss.qualcomm.com>
References: <20261226-sdm660-cdsp-v1-0-c3d66a1e2ee6@oss.qualcomm.com>
In-Reply-To: <20261226-sdm660-cdsp-v1-0-c3d66a1e2ee6@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Nickolay Goppen <setotau@mainlining.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=957;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=oXc8rN+R0Ny3CIjUAsD+D5KRcs+HNKShlAZi86d6RYE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMCGkgnZgK6HvNla/0DWGbwMtcTWRUFJCgX4uq
 EexxTEDameJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazAhpAAKCRCLPIo+Aiko
 1UG6B/92aVt6kHvV8bRHp9FixQU923RzM43RgWl1SoLLIvOmQ0hYvXn2FaFcI9eJEYtr7bEDud/
 MbyDQResW7vUAjyzZobGhvfwcwbuZkcuaToHEpbpN2z0PJqncRk3l7bM6hGowKQ4KpiVGG9Uccn
 NI9aRL4qwd3XlSlFRnXC+d/DHQ1e7U5nIqzABv2l9OzIsPx45tl7AgIssq6+l8wSYJCAvALBf8a
 +us1Fpp3jRpv3fRlDXTzmEcEL8h1SWB6bt6Z4UQxz+60fcitItMTcbGH5fHuELZ8zO3kvzvGMFj
 ZYy5BbLi57sbKx2c8ezhDrpJtIM/++PGuuWcioyYfOW5dJ90
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: BlD5o-bssu_2Hxnn9ow8D-u-jUjqnRsF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA4MSBTYWx0ZWRfX2829362AgMMw
 N9XIhcPa5XmQ9PRl1OLtWKLZ0tAhheHeB7JKyBH/KUiyPOycxNr9uMq0LmwAl1pXX3tq7m7yN/0
 JYSx3AeTE9TXYRN7bN76rj3IiMs043Y5DneE5EUcG3aq4wn+JGdudBTXWn64Of8nmP+0TEsjfAK
 T43DRPCCIAzbRiaTC43tLMai6GoXAjsDa2Rc+MzeTzcsGwt952/xSozW70V0dim2fu+gaQlWr2n
 Fi4l5BYvBtYVXNNQhBI0AYHBaFiDica7bTWwLXCnInO2xmeN2A0M20DoqPM/t+dbskXaxtko3BC
 rnKRtsBnpcfGuSdAYgRbnGkcNIk2W3Pk63o3Yax9lxtsCHdnqfrKEeODBTJ+EAKibNAlEGbY/hj
 cJsu2XcLKHUhxkYqSOMId0+vqtcYKVAnPGydAH1lPbfUsGjXW0oVO3DKHAkCMgIVGIwy9VBNHMI
 pWAHQ1XA93MeQebX0gw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA4MSBTYWx0ZWRfXzhQo3ZJiUeJ1
 spaXvygi3IJuzuMcdiT4y6+Z0ul5QFiFTZl+PYgH9xSCEKJ/05rcqQ+coZF8zY4tYRubKJp8+K8
 Bo4gcSag005ujyk954GB+8qBjh//3pA=
X-Proofpoint-ORIG-GUID: BlD5o-bssu_2Hxnn9ow8D-u-jUjqnRsF
X-Authority-Analysis: v=2.4 cv=G/OJgNk5 c=1 sm=1 tr=0 ts=6b3021b2 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=p8D_klUslefDql32VHsA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 impostorscore=0 spamscore=0 adultscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260081

The IFC6560 has a CDSP, but its firmware isn't named, so the kernel
requests cdsp.mdt instead of the signed firmware of the board, and the
CDSP doesn't start.

Enable the CDSP with its firmware.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sda660-inforce-ifc6560.dts | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sda660-inforce-ifc6560.dts b/arch/arm64/boot/dts/qcom/sda660-inforce-ifc6560.dts
index b3e4a7c378b4..8f075d2db59e 100644
--- a/arch/arm64/boot/dts/qcom/sda660-inforce-ifc6560.dts
+++ b/arch/arm64/boot/dts/qcom/sda660-inforce-ifc6560.dts
@@ -313,6 +313,11 @@ &qusb2phy1 {
 	vdda-phy-dpdm-supply = <&vreg_l7b_3p125>;
 };
 
+&remoteproc_cdsp {
+	firmware-name = "qcom/sda660/cdsp.mbn";
+	status = "okay";
+};
+
 &remoteproc_mss {
 	firmware-name = "qcom/sda660/mba.mbn", "qcom/sda660/modem.mbn";
 	status = "okay";

-- 
2.47.3

