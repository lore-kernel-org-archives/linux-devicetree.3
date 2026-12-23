Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985070;
	b=e3Sa/Yfh8UDKwSJOzqLZmtulNvE6ubBpJx5QLfOoPd40Am9ddOcF8TcyLsvL1ejaKpM1
	 +wSGCi5ynNCuKLzwvPrpwR9NDNluwh+zmvcDAm8AEI44GYMkIU5U8lKwrwZgT1bGbIBCc
	 +fqNTgaJDa//8HA2y8lx4rj1mkDgde86klRjfTteZR1bI7TR0XD0+jrkgyC9+D4MCej6i
	 8pPem7vJVsXGz2fg1VAs0zdhIY/4AWctXD9dWLA4bsaX0jRcJw+v5KuV0QlcVM7JTa0fO
	 ueFMy0B1hzfavCWQv9CffTZXHKrr5UOoRje1WqLKKB9LZz1+E2xZ7GhSZ9KoPc3mVxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985070;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uX2qOEceYiMhbJkZqAoYPobXy+llgr3mDlWrdJ1kiiA=;
	b=Kx/fJ0cV2rPFIVuJUh8QhW1w3BEAapewI9KaOqTIXEwKjgX6MWmRzStNaWZGcJwgKllN
	 3OnAShTAtrahK7RRoNRTPW14cAVhTjNtrunk3GDiukbOX1lW76ADmW6w37x8vOvEJyo7u
	 gl54VvVM0/JgSvrVor8/sBY8ljw4xEEw4s+DaAnv8OjOct0QTq/FjW20upgnx+ND5BP3p
	 Bn5clQ4I5DfTRZKxVYiZgiqmdpfyFpcWvKBdEQTK8JiPr2hpTJx7ijlS+hwIFII4giH9R
	 SV2aLLaXj1ce+TPep0Oh+P08BCSM5TQMpAsBwqJPqw2TgOpDzZZWX/5R6N8oG4P7l+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nG350PPz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z4Ij7Txv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BD4F606A336
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:17:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BD4F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nG350PPz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z4Ij7Txv
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKbFr4668863
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:17:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uX2qOEceYiMhbJkZqAoYPobXy+llgr3mDlWrdJ1kiiA=; b=nG350PPzhNcj9QkV
	LaSVIZwdkRDvN6U3eVIvbHOrgeWOSpGSFCY/29kBQpxVTvV6TmjgAT61BoO9VFsS
	lDXGPyJ3FtEON0RkqipQFZ4+ICzEe/7Eimb/Ui6eyTsgwdHyvPMC0SsLFlx38EM3
	b8NXaKrMRggmoHOMzAg954LKP5zyQT5db7BqRCpy+dC3dCXSUSJdeRoYWFYDCMct
	9o1Nwe1ArJZLxgKDbEv60uqRA6kOvnvbfDoFX1ePeNgyjrV8lHnTYbaPWkxRjLiO
	pD5SKyCODRDfYksjqRLciTQP3MSL5ZknQfQTILQ9fIa4ihO4+ZB68hjS6c3wXc2/
	qu+b9A==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww2rdh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:17:48 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-954738da39bso217680985a.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 16:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985068; x=1798589868; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uX2qOEceYiMhbJkZqAoYPobXy+llgr3mDlWrdJ1kiiA=;
        b=Z4Ij7Txv0TBkyEVG71DQMYKdZBZL0GTMV2I8/IQf1rNFRGSy2Tnvn8QwvuWrNEJ9Kh
         p0Nfeiq2P5MesJnXCJCaKGOuEixhw8KdCyCrQLskfBsfYpyTLHF4zzEqLQxCNgZfat5J
         1j199z36Zpvvt/RH1RgahbQGfr0EMFcyr3InfUeRhp51vactGi5EjCxwmkrI4RzTdZUt
         nmZPBC8Rt2XLyCt09tPYyxJC0jWm5bnNeBgFzd+mjQDprRjrCM1skBrcv+XwkZB4j6Wt
         TkffDALKPT1lLlKYE+1JZPmwWZf2swQSaS1Diaz1+GVZaqznoFe797JgQkjNVqwYMSJC
         nmDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985068; x=1798589868;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uX2qOEceYiMhbJkZqAoYPobXy+llgr3mDlWrdJ1kiiA=;
        b=muCr8p7YSgqGqC1acDMAvBT5oRuOSmCThMYoPWfORWmz660/GfgvF9RrYc1U0XbieT
         RjmkpIHNOflL89w8Lt+Q9tY7o20FrHu6zNHi2y2cCA8IhHcb2m4JIU5l+O9taQfpABDO
         pgYB6ryrRbb4IbCtb+eGd8MbDTIkYWoUDsj7ccdqGCdhFpW9u4Oi42JyVoExz06+BW6h
         HCkZE2GY3EjXTdmjr9r9vCzh0eqoK+pORsHSJsIX47Xp1eNqkgpip3IGcZcoetJY8cNf
         WT1YUYz3hFi6H4QUanSPIMEwV/qH3N2FMU4fH0hhnckZsGMqHtFNyRjec+sKxjUMXh8p
         +5sw==
X-Forwarded-Encrypted: i=1; AL+hErGiIecLJKNm/rauH+L7LuQOlTYafmi+cX/Q9qwt/RIn0ZKBFKOMn4jAKCDj+Q+j5NtnLYI5ccbRli+U@vger.kernel.org
X-Gm-Message-State: AB4q+uGvKQ0gq/mHemxv8CeJBhXYPKCxfH0fQ05i9boyLlJkvxJ6QqW7
	j8/W3AFd5Fsy77jZm1F4pIVb/5/3IvEwb+vZee7lHltRBxo0AIoEXRAtmpxo5F5KQToowdvkC80
	qgMdGGQyKKEnxHAb6Dr4HmItYU7bxFsP9E3WZjQwxcFX/Lr71x5gq5lknPeXDNupI
X-Gm-Gg: AZFdTZcLRQNP57uLXefoKOZmkXgSWyIVUeRIpqzemmaIYlZmsvVIuk0hkzeKqHwnnMc
	SwZ6vCYv+54oRuwjY9lpziZ6Z7cu8BY/u1GQMgZKtlRZ3HbkFatUeNbv9F5kfqnVdWb5koo9kem
	3YjtDVWeWIFrm6CkaZtaT7R/T36ldZ+ozCemf0ngKl0j4PSue3zoiaqB81vWCnxmowC17Jhgmw8
	f6/C++Qv8AzzUGhxdx0IB/OcK+l6KkSOvP+wZ0wKS0wc0bPW0LoRZNzMlHN3lPKLQ0E5fR5l0p8
	QAUsrxbMs2PxqPwTYD4O2RDWQKx5rIBPt4b9dt5QMWSTlJADf1kz8QcSTBntT/qbBmhT2c9VVYz
	MDTIOb+sw378kx/KdpAnb3yWo6HYaOlZQhmSkxsl3R2otQy1ehEjQ4fEInCP5IfC7Ln97rIS8hU
	gwWvc8/ywWX4Qw7r7KXktQ+wGi6ZVXLDLgzCvMwa/XIXfrX4j8aqrcPvKtFM6GS1Yr/RaVqMP+
X-Received: by 2002:a05:620a:318b:b0:949:8d02:38aa with SMTP id af79cd13be357-9562c9bdab4mr682830885a.51.1797985068014;
        Tue, 22 Dec 2026 16:17:48 -0800 (PST)
X-Received: by 2002:a05:620a:318b:b0:949:8d02:38aa with SMTP id af79cd13be357-9562c9bdab4mr682824885a.51.1797985067431;
        Tue, 22 Dec 2026 16:17:47 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:01 +0200
Subject: [PATCH v3 07/19] iommu/qcom: detach the context banks when a
 device is released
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-7-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1346;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=IX4tz/L5KF1QTOcRtQlTAZiNL28OdCn+rq3X7FhvTBw=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7a2MEPwI7HsstBJ9hOUMp9G6U+euv4kv0Aa+yMtK/3Tm
 cuO6i3pZDRmYWDkYpAVU2TxKWiZGrMpOezDjqn1MINYmUCmMHBxCsBE9sdwMKyOU2e5wh1WN0+u
 Ip35QnimQLWeN1vVDOVVSsyv42MffXXh6Ipe9k3YRNL+5uVDMwyeKbRoMOlGfuX/EHnav0pS1cV
 nYdpHpSe1iqHbnyVlCn33DF27YM0Sp50zJ06vN+N8y3Gtj83D8qSVbldmoLvDsunWSky1Gw6yec
 g3cZ/USmT0OnXj4Q7ja08/ffx23dnNYMr+b9qRrU4dwuXTZJ5KHax/2qXE94J/x3ElrXJpkb/yz
 +U2s4n5LNjcfX6SyyWXJ2qFQaFcl0xCmGcv+5VQevLGVqtmXeNYmxrnJg2xf07qXJ2vfzz//G56
 68vQjjdfPj5feHaRtM7bjcv+Fmqs/mTPVd382r76Y0ofAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2b132c cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=b63D7KaSshglDgVTj1IA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: 9FmYeU6h1XPMgmN-YItMBjms76fcnvFz
X-Proofpoint-ORIG-GUID: 9FmYeU6h1XPMgmN-YItMBjms76fcnvFz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX8CodUlg/ttwE
 DXp71f3I0lXRo+MKlLV+aG/LzjEIhKJQsf3QqZ7IqIIZXxizyTCuxTuqyja4BXGuk5/0DF9vaCX
 SYJU41k878q2kRZb4ql8DjAxddTh53Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX4RFitYzwD4F/
 H4578v4REtC/DiYAoE/M3I898+z1/2Bam5sR/ceuA93Y/qBOsB/CWRs//ivAOV3U26UKXkWcQqg
 nrsKnajut5+VLbQISJ0xux1xB5vChg72IUy0CBs/zQR3TtwCo/VJDSztDFr4/I0KjvLSZU6O8pH
 TIgWNhqd7mPg0diIlE1LMuoJi0m647r5xQZ+A+L6gw/n+C1hE/eP4TyatggbGxzs13gNjiMsiX3
 0s9B9yjjR79qeXKeOH5JNZUPNpTmr2ZuA5KNNx4Ki0xTSCZPf7NoqL4kH+otCmtm8oHPb/t3IUH
 GQ2GgJZ06Pbre1VZ5GUyqQMgr09a2M+Y67dmzsXFzr/ZzWJX+OF1XQ/F6sPyuw+oZUTrtuAx8KE
 am2rPI0tT/0QE6ZkBH/zEyM9tYKGngRDQizeQ5fhqC2AIPbTG0amZ0ukIQT0/DTvaMnrIpmYFum
 5KZd282f/s2F9adfi7g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

The driver provides neither ->release_domain nor ->release_device, so
nothing detaches the domain of a client device when the device is
released: its context banks stay enabled, translating through page
tables the core frees together with the domain, and ctx->domain is left
pointing at the freed domain for the fault handler to report faults to.

Use the identity domain as the release domain, so that the core attaches
it before releasing the device, disabling the context banks and clearing
their domain pointers.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 26a8a94c64b0..841d09838c97 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -640,6 +640,7 @@ static int qcom_iommu_of_xlate(struct device *dev,
 
 static const struct iommu_ops qcom_iommu_ops = {
 	.identity_domain = &qcom_iommu_identity_domain,
+	.release_domain = &qcom_iommu_identity_domain,
 	.capable	= qcom_iommu_capable,
 	.domain_alloc_paging = qcom_iommu_domain_alloc_paging,
 	.probe_device	= qcom_iommu_probe_device,

-- 
2.47.3

