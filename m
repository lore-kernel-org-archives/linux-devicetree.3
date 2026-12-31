Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709906;
	b=RYVk8leFfx7eyL7f2XZtzilx+wca2CTulZvf4GCfym6f8GzrKTftttGRuKerJZHSDfLk
	 A6bJJTe4EVz9PW2h5mrJ2W5ufW8mWmS6RGcjzDJY4iXpl+THGysP/4cMWR/jJ+fHfjFGX
	 WY6/td3nWRG8LcYsNc/0PN1Ldayf/g3YLHm9CDlUhiDtyeOOmTglDfjgLECBTAttCTHwN
	 lQThAq/oUK6EVo1N3Rlss4Nwq4LAVpjOfweAJJyqnFN+N0Pqj+MS4aW7a88PvKJK+Jpfk
	 qJNpl+1T2fqXNPu7eVirXl+ObaNia+HSsi3VACsTfkS14LOPFEphbeaBijreSNJ/CrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709906;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lxLx8ef6SEcpYbQ2H5JxOct58BQ7ibkuqDg5BgWq1LU=;
	b=u7qAxTqUSri7VZE4X6im7Eq57CVFD4TdfiD4eWmpGC2N8xFxBPAv3Lka3/XcHab8nvTh
	 BUNz4RZa+dxAA+NXbk0mA1W7iEooih+hiyiKZtO2LZZEHSJNvsi/mFlcJyPjthKhDoEnm
	 DGsJdCYWFnq4u2RmJ4mjc9OIM2TDbFtgYYx+CK9Fgpz5CMDSF6lpdLpg2zjRCs9mnzgce
	 jFlHPDk/C9MjXxJd51UI6/+GJLtnrXvufXuqsvETLiUNiUGDTXYotnJ1AsPaTS6q4/FWq
	 D+3+2Eudw0SJMWtiD/OMEasCw2SGMUwKPGNO/xQ/UqgBf7vMINuUKAbKMjJnPYkP/Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WKmqEt4d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E0Wqb5lf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B80E606A687
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B80E606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WKmqEt4d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E0Wqb5lf
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9V8Ul618690
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:38:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lxLx8ef6SEcpYbQ2H5JxOct58BQ7ibkuqDg5BgWq1LU=; b=WKmqEt4dHol4X8GK
	8fwtQKEIwLe5M+m510BEX9MaC2+Lwn4iee2xQocbyE0PFYbRS7MguHPCmko2IgZ5
	rjJo9KBOpoF3XJkqfV52Jlpq1JVlcvOb3+mrKlmHB4L/CTl+liLFwkw6r3Vwv0Uq
	MLfDMBACG2LhEtP7WZp/RhpFJGF4NwKIxcLC7XHnXvpFBRVPqGOenucCSGYNmuuY
	yXiFhMEgBtCTT5iigvyAeIkJL/+osFU5CGlwfUNYqduJm43IygqohJM2WiGem7NR
	f+sk1ynifL1lNOZX38257TEmjmQuPL9BjY5gmTtlYcJAw+9JNWv8hP+oBJH254NU
	tzYy8A==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw9bx9fr4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 09:38:24 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bc0ef5835eso8125815a91.1
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 01:38:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798709904; x=1799314704; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lxLx8ef6SEcpYbQ2H5JxOct58BQ7ibkuqDg5BgWq1LU=;
        b=E0Wqb5lfgagbjdX29UAoCXC7CKHP5FpEweUk3Frcr3OAvoFPqMzXj5rcO+4wI5rUt3
         osAIp3uoh5a+MrktuMpdo/rOX73RMNaQ6k7VSphhvR+odILiCgN4QWUlwHb+95YnQlZC
         ReJRXoKPMei7CgYNfEtN1rZ04/FmLLmo3f9/tR8UZigLuKTn+Om0tGVK8vu1Im0ITzWb
         89Xt3yKxdr4ia3ZcApIll46UyqUyHPO13HfAI2E8dam99AaWup2CJrft1OhO6UNbi2jK
         81IPWQVIZuMWnwEffT0/df3L9dIk0kjez3fMSmNKssSyC2Q8wjCyo/dm5F11CwyitK58
         YNXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709904; x=1799314704;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lxLx8ef6SEcpYbQ2H5JxOct58BQ7ibkuqDg5BgWq1LU=;
        b=WUoqMMZt0hbmfPxnvbz7G6zNoiPr7hI/llgcyq61SokcWFBXRgA2bz1XspRDY6pmzz
         st77SuoZ+rlsQhAt9jmfD04eHxBnErXbLB1ABbUO3qY+Ml2bJ7qybmqZY0pxSk9vbR4T
         EGg/Wk3idYF3ZjQAXFe7KQIJM0UfaEDjNTcig3UWkf60dgRGJitMBG6g2HxHDS4KFG8l
         eekB3fxp+mL0N+sYPgWdhK+1A1U74FFNyIB/VE9mEnpCiwMCFU3n/ldLwfVn8y8+u8yY
         U4UY546bYMJP2nlA0UpGmO2LdE1mU+UDqJ6aq5I56IX1389iaA9w9TclLyWiBKadzTND
         R3Og==
X-Forwarded-Encrypted: i=1; AL+hErEMgEFmIsh1VX6lSbMcWK2YwOtkL+jP8ZbJGtFk6aMcAdRMn92EpBV+hs4uYLCOxitVaerO2t1XujIf@vger.kernel.org
X-Gm-Message-State: AB4q+uEyOFONAKQneSAb4lrCfVH+WBB+Qo7nRqujMiZ8uI354RecwnZS
	kccLIr+Qcuh5IElA2nvS6h6kWcICAYnGZGXLchBJuLRns3svlSD2SQGa4ioV1YCD/jb5eY6YwKT
	Nd7V4M52QvpdOFxF7qIS2GBjn5hxBGtbJQV/XSHTvR9q7Dj7WcuIvUQDUdbJhwgcJ
X-Gm-Gg: AZFdTZc+GL1PgAkRvPBdwQ0OYlDxM2kVCym3D+er00eirR3Fb8ZT67dw4gfBDkTKbBy
	ipG9yVRVEEs0bCjXPUGajQrSsOB3z9rcFENxWDxnrSzYUgI9Hw6z6H0qSAbvP6B0pUnaLBOefra
	1Ajtfnmr0h39yDRmPjofAcwT+xkY6VsA7MjN5eNZmHLM0mGRLvdK3UQ/26rceshurnd8T4Pjwzg
	6g9YG2tczTObYph4CnrAeKRveK41QY0cI2z2UwvAzK+jxgRRVs9vjkuohWiLXZ6m3F+xlOnleL8
	WktGuDkHeV8a+E+06S84xjf80kTZbXDQX815+VrToBihg6lnE3ESn3zNxu8OknQ02Yj1sYHS5Ac
	6DAQ5mIWzaorT2BVlW30wr05Q6NyG18ddeTleSuxA4cepOTvaDaX998MrzO5guYXFt3rYmVoyu+
	Z4LUk=
X-Received: by 2002:a17:90b:224d:b0:3bb:af04:3f57 with SMTP id 98e67ed59e1d1-3bbbb49b6f2mr22997860a91.31.1798709903522;
        Thu, 31 Dec 2026 01:38:23 -0800 (PST)
X-Received: by 2002:a17:90b:224d:b0:3bb:af04:3f57 with SMTP id 98e67ed59e1d1-3bbbb49b6f2mr22997829a91.31.1798709902961;
        Thu, 31 Dec 2026 01:38:22 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm24041395a91.6.2026.12.31.01.38.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:38:22 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:07:33 +0530
Subject: [PATCH v3 03/10] iio: adc: qcom-vadc-common: refactor code to
 limit code duplication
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
Message-Id: <20261231-pmic5_gen4_adc-v3-3-e0a9dd66e52a@oss.qualcomm.com>
References: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
In-Reply-To: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
To: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
        =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Priyansh Jain <priyansh.jain@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798709874; l=4878;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=RO3dQLmXzBNzs03Zb40f4dvmPVM24RLMoYQHVw5Upng=;
 b=jmkpvmXRw+U9/ohvuxNRfrAxIqU/J5Dg1XFe1zgFin0lG9Dy1AVd5vW/hXKbUoE37PQlnanxN
 NIwsKaS0lf2BJ/k6YoucmI6ahFDME5poz99De4CIyCUvrRbQ9brI4l0
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-GUID: akbO3Qr4AlxH9C1PgX7UcU7l1SxNVSy6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX7jTcFdU3fsaO
 Wq7vDxe5b3ZY8ANJBXYYavENe1rkqtBcdh+8vbAQxN7U+R/+lax8go+g4jBiUFCGCIMCSHNaahM
 b/W+VAY+7hRslSFSXru3WhdEgoK8oNyziZugGS+VrTZm+sHxxsdPq8WE1L8Ar2gMA3GPAF1Kdvd
 R1HhVBLDuLsBHLis7VkNqA01A1zyCUo3vWTHoubf0wJsj25UO4tvVYGjzPgrWryVY9IphoxaCol
 2ygtLRpezn4x9YIt6ZRJXjEsVXj5JffOedFNAJrEqpDc8gD5fz3aKV7P3ZIISVL25eApzUlt/H4
 evgXgtYcmev9zm9dhRGd837QkEeUIT7hP+mT70IMvwAqcUEx9qks8XR0BlQo5/E3Bz5bp8JYkb8
 UtSBWCqd3/ixsYiLfGc0sW2NbXY6r1/jPB3x4mfPB8KLS2YvoN/apidEQXN5q7JXt9OWaURP0Bz
 RVz2zzPQfrfW2drr0Zw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX8B0+H3Zl5Cmc
 AFhcZAqi69SD4CUojLruWx812Mjt7PDgUvifReVmFWb3sUbpv4Coqn6yACr4FOuqV2FpOxf+QEA
 li7vuHNRHPjGcV58cUGPvqWZPcGAyaY=
X-Proofpoint-ORIG-GUID: akbO3Qr4AlxH9C1PgX7UcU7l1SxNVSy6
X-Authority-Analysis: v=2.4 cv=e9qT2qp/ c=1 sm=1 tr=0 ts=6b362290 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=rNv69jze3mXwmMNHrWcA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 phishscore=0 priorityscore=1501
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310038

Add new helper function adc_code_to_resistance() as well as new
full_scale_code_raw parameter to adc5_data struct to limit code
duplication when converting adc_code values to resistance/temperature.

Also add a default_decimation parameter to adc5_data, so that each
adc5_data instance carries its own default decimation ratio index.
This avoids having to pick between generation-specific default
decimation values in the caller.

These are needed for the upcoming Gen4 ADC support.

Co-developed-by: Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>
Signed-off-by: Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 drivers/iio/adc/qcom-spmi-adc5-gen3.c    |  2 ++
 drivers/iio/adc/qcom-spmi-adc5.c         |  6 ++++++
 drivers/iio/adc/qcom-vadc-common.c       | 19 ++++++++++++++-----
 include/linux/iio/adc/qcom-vadc-common.h |  2 ++
 4 files changed, 24 insertions(+), 5 deletions(-)

diff --git a/drivers/iio/adc/qcom-spmi-adc5-gen3.c b/drivers/iio/adc/qcom-spmi-adc5-gen3.c
index 308d431e6217..7c3ec914f0d1 100644
--- a/drivers/iio/adc/qcom-spmi-adc5-gen3.c
+++ b/drivers/iio/adc/qcom-spmi-adc5-gen3.c
@@ -528,6 +528,8 @@ static int adc5_gen3_get_fw_channel_data(struct adc5_chip *adc,
 
 static const struct adc5_data adc5_gen3_data_pmic = {
 	.full_scale_code_volt = 0x70e4,
+	.full_scale_code_raw = 0x4000,
+	.default_decimation = ADC5_DECIMATION_DEFAULT,
 	.adc_chans = adc5_gen3_chans_pmic,
 	.info = &adc5_gen3_info,
 	.decimation = (unsigned int [ADC5_DECIMATION_SAMPLES_MAX])
diff --git a/drivers/iio/adc/qcom-spmi-adc5.c b/drivers/iio/adc/qcom-spmi-adc5.c
index d57ba8526e0c..6608e09028b2 100644
--- a/drivers/iio/adc/qcom-spmi-adc5.c
+++ b/drivers/iio/adc/qcom-spmi-adc5.c
@@ -763,6 +763,8 @@ static int adc5_get_fw_channel_data(struct adc5_chip *adc,
 static const struct adc5_data adc5_data_pmic = {
 	.full_scale_code_volt = 0x70e4,
 	.full_scale_code_cur = 0x2710,
+	.full_scale_code_raw = 0x4000,
+	.default_decimation = ADC5_DECIMATION_DEFAULT,
 	.adc_chans = adc5_chans_pmic,
 	.info = &adc5_info,
 	.decimation = (unsigned int [ADC5_DECIMATION_SAMPLES_MAX])
@@ -777,6 +779,8 @@ static const struct adc5_data adc5_data_pmic = {
 
 static const struct adc5_data adc7_data_pmic = {
 	.full_scale_code_volt = 0x70e4,
+	.full_scale_code_raw = 0x4000,
+	.default_decimation = ADC5_DECIMATION_DEFAULT,
 	.adc_chans = adc7_chans_pmic,
 	.info = &adc7_info,
 	.decimation = (unsigned int [ADC5_DECIMATION_SAMPLES_MAX])
@@ -790,6 +794,8 @@ static const struct adc5_data adc7_data_pmic = {
 static const struct adc5_data adc5_data_pmic_rev2 = {
 	.full_scale_code_volt = 0x4000,
 	.full_scale_code_cur = 0x1800,
+	.full_scale_code_raw = 0x4000,
+	.default_decimation = ADC5_DECIMATION_DEFAULT,
 	.adc_chans = adc5_chans_rev2,
 	.info = &adc5_info,
 	.decimation = (unsigned int [ADC5_DECIMATION_SAMPLES_MAX])
diff --git a/drivers/iio/adc/qcom-vadc-common.c b/drivers/iio/adc/qcom-vadc-common.c
index b03cf584b165..14843b41d64c 100644
--- a/drivers/iio/adc/qcom-vadc-common.c
+++ b/drivers/iio/adc/qcom-vadc-common.c
@@ -530,20 +530,29 @@ static int qcom_vadc_scale_code_voltage_factor(u16 adc_code,
 	return (int) voltage;
 }
 
+static s64 adc_code_to_resistance(u16 adc_code, int pull_up, u16 full_scale_code)
+{
+	/* Resistance = (ADC code * R_PULLUP) / (full_scale_code - ADC code) */
+	s64 resistance = div64_s64((s64)adc_code * pull_up, full_scale_code - adc_code);
+
+	if (resistance > INT_MAX)
+		resistance = INT_MAX;
+
+	return resistance;
+}
+
 static int qcom_vadc7_scale_hw_calib_therm(
 				const struct u32_fract *prescale,
 				const struct adc5_data *data,
 				u16 adc_code, int *result_mdec)
 {
-	s64 resistance = adc_code;
+	s64 resistance;
 	int ret, result;
 
-	if (adc_code >= RATIO_MAX_ADC7)
+	if (adc_code >= data->full_scale_code_raw)
 		return -EINVAL;
 
-	/* (ADC code * R_PULLUP (100Kohm)) / (full_scale_code - ADC code)*/
-	resistance *= R_PU_100K;
-	resistance = div64_s64(resistance, RATIO_MAX_ADC7 - adc_code);
+	resistance = adc_code_to_resistance(adc_code, R_PU_100K, data->full_scale_code_raw);
 
 	ret = qcom_vadc_map_voltage_temp(adcmap7_100k,
 				 ARRAY_SIZE(adcmap7_100k),
diff --git a/include/linux/iio/adc/qcom-vadc-common.h b/include/linux/iio/adc/qcom-vadc-common.h
index 3bf4c49726a7..81e2f77ad6d8 100644
--- a/include/linux/iio/adc/qcom-vadc-common.h
+++ b/include/linux/iio/adc/qcom-vadc-common.h
@@ -127,6 +127,8 @@ enum vadc_scale_fn_type {
 struct adc5_data {
 	const u32	full_scale_code_volt;
 	const u32	full_scale_code_cur;
+	const u32	full_scale_code_raw;
+	const unsigned int default_decimation;
 	const struct adc5_channels *adc_chans;
 	const struct iio_info *info;
 	unsigned int	*decimation;

-- 
2.43.0

