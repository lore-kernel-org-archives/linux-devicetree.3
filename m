Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693066;
	b=GD3NMNHsdI3h41nS7fiHhL0sMbpmByBx8g/yxFlmjN80GVaBJG+Kbt7iYPdJXVR7CYiq
	 d5GK9ipDct62E5cN6aT0D8ra8E0c2gyhyt9cTfeogDerKQUf3q2/KTOdvDZ/iZeHz8nYF
	 7abElYVMiDMkPVLtCHfk21CYOrKxdlnWZ1ARlJPtnclSWpwGkQY2fGJ9VfGmBuEU46AKr
	 RtWQb1nCsb3lvIBvufsIJmDezIgMMFQVaIB2fxKnqLhJ4+s63Gkk8vIybJZGfnEtpV/3h
	 GztPpcMiowV+a3Sv56CPbEwfDwg22DmV9o6dlJnEatFVeVCl9PYVrP6RORUqeKxMGNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693066;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nfnD4pU+/zwb+t7ZgXDdmy8vRHm8s9zn9Av9twK89RU=;
	b=EXqibIov/5RzmGbLp7DphY4B++O8aLZi5CZpZJINjjC5H9JE+DFOr+Y4C0/1BEOd896a
	 +ctGzICqvXpnLLxIaJxCzMuWhXGG0iuaxjV95uEjgeTrmXpiEs007KPxUbzzggKOtEsK6
	 TzqJH0yWVaTf2jqqVNbOgl0HGy0xFDPGj08YWvzunm60HRCyI8OG6zJNiuyzI9mzTsEKk
	 cbBF6tS0BTGa6rqUdDWCZYZOoYIllyiCxYn7JfS1KTE1VauI1tn9yWSLrGnhP0Jh8meQe
	 afaatwvPY+v42XOlJStlfNH2nkiDp/K72cLqt1iioraEPrM26nqQ6OF8xswwacDIzQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=itcj4Az9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DgryGQJo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 880F0606A683
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 04:57:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 880F0606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=itcj4Az9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DgryGQJo
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV26P1f2347258
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 04:57:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nfnD4pU+/zwb+t7ZgXDdmy8vRHm8s9zn9Av9twK89RU=; b=itcj4Az96zZvf9A0
	3puch8+wqOJ9NinURuwbZJtp3xcYlu5yp0qoZOA0JtVwrKlAyFu3ttv0m1h5TpoW
	30O2lDix51c3vA3V/jJgtKOQereIUY8NW4Emsi/cjEZUeUYPjy2WWv0BFgQyrECZ
	Hw2ughdLVSGpH0rvTTgTJix1UINmY3YU535WmHjWxNe321wubsIrKa5vkYLixuPS
	W84q2S3G32JdcFHUFfk/jDitGhD9j6a2l3xjxbyNIw9JdXJ6mPFqFB88GQVrfMA+
	+nZZbp8BBZs0cQ+ujha8CIj1/eC3kTAamxvA2RcCapyWM28R0IIFilgFsDS/JjT1
	d5VKig==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvmawmfjy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 04:57:44 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bcb3eec85aso1596915a91.0
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 20:57:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798693064; x=1799297864; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nfnD4pU+/zwb+t7ZgXDdmy8vRHm8s9zn9Av9twK89RU=;
        b=DgryGQJoT3fohn18/702u77Qdh72KP5tFLewDz7ORwfSTJter7D+CP7ClrzaUOY91D
         LrfyJtTMUfvbfWT+Bu9vloHaf9z4tmg4gYgwolRvKlV46ouGnn8DEh5mLbSEbek/s3jI
         AE+cLOH7+VF9Oo85Li3xWeV9Z1SvqmXLS5uxnFrwcAoUKCHQ7MKuSOmSX9K3Crayowb7
         wPoAwrFJF0hd1chzzKQRKEvHSmr7TXT5WDEVNjSLGtcGSXC4v2aVSMCegVahnHu20a98
         OVCA2V/T5jxebhnQz9lyEXXCx0Ytsaq7fk5QWbiE0SIiV+0Eb1ZkhTl9X7jsfvvgKq6k
         bGNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798693064; x=1799297864;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nfnD4pU+/zwb+t7ZgXDdmy8vRHm8s9zn9Av9twK89RU=;
        b=F5nVw4uWR5lCNVyRJB/6+lrzpxM8+dl1SOh2rYy9glLhCzZctJpQzsxrYu2+s9SgWI
         szZIJDA1ywxMNaj0WDARD+yKxDvodZlpttpZNkc7ucPYEcWRp26QMQThYT1oo8dVnVKQ
         /dHq+U6gxjHKoGqvHiAOWnbxqB+X5WoRBcu1BcMvhDaCmNa6N1tsegPwk/8Oh/QLdadD
         wkD+F1O/dvLsUQtu6Y6dtmGNr+PYOZBkXkaWq7/426j6g6OebTOai/y82VQPZv572RVm
         tHMt+CCp8vpPb9+QgCXSkvA+Vl0Fu8DhvhGaoljylouDVhw8HKGWfVLACJKDS7yrmF4l
         R+gA==
X-Forwarded-Encrypted: i=1; AL+hErFq/eck6YX3V5DaetR3BuNEykT4aANPH7QQrns4Ny2XkBBFgcIlFw2KHK1Jsflg+p38HRMWAhO/5qHD@vger.kernel.org
X-Gm-Message-State: AB4q+uHmOf07CSXk/YrxkhCfZh+AXmOhpGj/RplSchFDTUn+Puo76AMo
	Y1OHMFI6R++8/etiCY/vez4HEBh74NsfbNdc8HelTwnP1F/g2wdU7vIFUlYBosXtzcNQ1EF525W
	A/JY/6atV7LjDTsSz+UxyCqPSrAyoDC62Yepy07bnitP+dDMikh59pZVc98iyrPGf
X-Gm-Gg: AZFdTZdh0vi8RtDwu7h58Vz49auq8RJxHxV2FgWgQKqZ9Vt1Jx8qyoGMo30NfEhE+VG
	wu9K3YZZHdCa+uPhvkz2z50Me8liQZSVyapNYvy5wdAgxUKpw0vVNGVqJIF/AM8JVU+S6s57Wva
	Eje24zAGEnpXkp8I86VLhWd5FYDe21xuNspUPJLg5XDb4KV4UjyTTnlascqLfZd+PhVqdxX1eHu
	rNHmuVokeSVEjkCVcgRTT2iCm4aafBpx1plVtUgjbmIiNgKGtNfM+SwmGVU113Ft+2J1+mYwjZ5
	FnEvrKDM9QEXX4wmbV7P3n9NomgmKi/73izCgWYKZTGUsf08CXNjg5wm5xI9jEeF5+GhBiNQdR9
	42OoeNlNaeekR737MViQ37RA0YLVAdQUH9cWJp8wiUhG8UYZvNN3ClxwGlRcxckA7cwNVwNCzGy
	2tee/XRgec
X-Received: by 2002:a17:90b:5590:b0:3bb:88b7:ff74 with SMTP id 98e67ed59e1d1-3bbbaead447mr16114466a91.4.1798693063623;
        Wed, 30 Dec 2026 20:57:43 -0800 (PST)
X-Received: by 2002:a17:90b:5590:b0:3bb:88b7:ff74 with SMTP id 98e67ed59e1d1-3bbbaead447mr16114441a91.4.1798693063065;
        Wed, 30 Dec 2026 20:57:43 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc28525b77sm15942909a91.2.2026.12.30.20.57.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:57:42 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 10:26:31 +0530
Subject: [PATCH 09/10] arm64: dts: qcom: nord-rrd: Enable Adreno a735 GPU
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
Message-Id: <20261231-nord-gpu-2-v1-9-e21650131973@oss.qualcomm.com>
References: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
In-Reply-To: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Shivam Rawat <shivrawa@qti.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798692990; l=954;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=tk3F6il6Fu/rhJQrylaYbliG/qRDuGaguIbLJWdh4x8=;
 b=fV6kCxMMnqxGKlEMG1o1g3TcSqOt33a8pM1RZu0Iwm8iXI8fR9awr9E1YTqi32g5lKYxHciE5
 4vhJwwLGyN2BujtK5aYrLbhh1OXciRige+o6IJOzq3TvwlhwvmKva7I
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-GUID: O-Y6wps05Nyp8VmfqgOF9XtMCmdAmT7P
X-Proofpoint-ORIG-GUID: O-Y6wps05Nyp8VmfqgOF9XtMCmdAmT7P
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfXwQKOtNFnM4DM
 KNRNsdJImu6FcMAded2uUu5d+SWSGLR3PJRLZm64qi69gDEhq19EoE2Hz453q/f4FbXKyIWxISc
 F/Xb8eIXoMK40KHWbmmCHbcelaBNS4k=
X-Authority-Analysis: v=2.4 cv=I+/w19gg c=1 sm=1 tr=0 ts=6b35e0c8 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=Xl3f10jGzgz6Ja07nhwA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX87C5locrsDeb
 tyw/DUguln0MrN5yybRUOBb0pD3HfBP8obgWKn0Kryeh+4S5Shyj0K0C0DlL9sJNiylkxYfc1Gv
 /JQazMK4U4w/F26e8AZ9gcgtTSkfdBvGJktpRDRs8Zfts03xdypXicHKSDhKbFgqshhT3fvHPTG
 kFqdFKBXHuoM5R15D8pBAG0dPbgDJ9rv/ykgD7f6s/QcFwf+DCoVZsEpKGj/Q85NMlNZRVDryCW
 EyCQAv5mb3Scw17kUEaG30Wuo5UCzIHiLSIbVEBIlBFdryurah58xqX0goC0Y8LNnFrHIaO0HVs
 cUZPVW0jfpuBtJFpVxOcFNFrfokqnbOJuQMI9ULCoMKajb9aLfHfs8Iz/B+LIQbg4+X5urpzEXp
 tXfnjXp/FbW6UFALq4sr2IebCsXJxPdmJpFxNcctC9/8LEnmDzfJa2n+DcIy5tzVXHMyQX862ep
 GWcZzfBIKGq7j4UFIhA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310019

From: Shivam Rawat <shivrawa@qti.qualcomm.com>

Enable the Adreno 735 GPU and its GMU on the Nord RRD board and provide
the zap shader firmware path.

Signed-off-by: Shivam Rawat <shivrawa@qti.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-rrd.dts | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-rrd.dts b/arch/arm64/boot/dts/qcom/nord-rrd.dts
index b496fadee123..86b979248369 100644
--- a/arch/arm64/boot/dts/qcom/nord-rrd.dts
+++ b/arch/arm64/boot/dts/qcom/nord-rrd.dts
@@ -626,6 +626,10 @@ &gmu_0 {
 	status = "okay";
 };
 
+&gmu_1 {
+	status = "okay";
+};
+
 &gpu_0 {
 	status = "okay";
 };
@@ -634,6 +638,14 @@ &gpu_0_zap_shader {
 	firmware-name = "qcom/nord/gen71300_zap.mbn";
 };
 
+&gpu_1 {
+	status = "okay";
+};
+
+&gpu_1_zap_shader {
+	firmware-name = "qcom/nord/gen71600_zap.mbn";
+};
+
 &i2c7 {
 	clock-frequency = <400000>;
 

-- 
2.55.0

