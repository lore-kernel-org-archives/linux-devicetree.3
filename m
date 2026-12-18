Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576056;
	b=wlvwti6eYtQ3x2W7/rwM5kJAqugzC/qBiACjQLWqt/+3ryY+aT4Y7Mu0FX+ourvxyvta
	 PaabDVmK6iGwkd8c71KirkhFddLLbL4AmSsI/eXg7kj8usM2bLgoUCefPHqWWACRBc0NB
	 caatBBaQyZhMKyPtxxX+Icw5kuZHzP6C+cS3Gcfw4LqyF+uDwY7eZHPZBDrDCphOnSIcU
	 10hQFwTwj4ANkIldVpTb329aGDtM7z5Im+VkeD7U4VZ5LlMBaZ1ZqL0fdw1eNaocbTdlc
	 5GDmZUYj71C0WbuKC64z9Q2Fcd0H5vvCtlsG1CvK3ckouyXmwlbj2Vcuf3xzvkut2OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576056;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b0+R3JuIMhw2dlzS+TpMlvBM6PjUqA2Mo47Ev9rHjjM=;
	b=zxTSeJ9QzgY9B+FimB9ohu7+7dF43thGo1wAWWUZYe+il26ku+uqJhEn8N/A+S1uvVJh
	 PtckIiaWcF3ansZmeu7PJxZU5MkRcv2o4cTJLgOeb5h9zrIR4WQ+vuZfNMxkHEiunxTOb
	 wRtZM4XKu/iyAfYnWi8JIMTdmLzFCj1QqLEUOdE1jJB43escGERCUCQpMbVje+kGGqvMk
	 1jlokpEJ/MjZv7sGCI3BxgHz2SWZ19QSbTVenQVsbHtLUkKqmUDjAtZDD/8Mv5qWWqpts
	 fMsHcSd1DnMFgBc5/PKZtC0Mpn65t/O4v/PDdzWsWmWPziUQvRb/Oq+XU83UJrbuROg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YnyVF4LH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Jt79/AZt";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43DD1606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43DD1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YnyVF4LH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jt79/AZt
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3botw4144870
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:40:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=b0+R3JuIMhw2dlzS+TpMlv
	BM6PjUqA2Mo47Ev9rHjjM=; b=YnyVF4LHUMB5DCwNHnBsVaEWjKnI4bntE/JjaO
	zolyRcWuUOmzE3zrKGvoB2mlhrMnffG8Sr1sLInqWOnJpKmPSY+iBK5ceTDbQXhN
	7WD1zPenMKCIvqp2Ojj9eIxcE24HMiG88AYHU553zPggPt4rjBcwKvfUiWCVWZ2R
	fqd5CqURoJmqYxsgoeaHbJm0CvghKbxXZkL1xFemtLxqua+BNaPDswsf4IZxPXoe
	3oJXSQ26qV4HNj0HpZUpqzzLVV8Td7UOmbitM/LCExqnWfnagldvL+dtie2qJijd
	tfYKD6HsvZ84wXvB5CoqHeha/uyC5CHTznjAdIZa/F981/OA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7ha8yd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:40:55 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd65070d3feso304520a12.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:40:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797576054; x=1798180854; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=b0+R3JuIMhw2dlzS+TpMlvBM6PjUqA2Mo47Ev9rHjjM=;
        b=Jt79/AZtFKKZsFs76rykgiwDJmbnMmI259OqiC29TBW1bHLrHW/ubj5ypAZQMb5kZw
         vDA3sLPoWXHqjEFSEXvdxr+5og9xZKnB4CUTfYwbwfYN6oIvBSadbnHs6CqUHhHSPf1g
         Io/nZWeCDnr/jwoT6N+0n1Qdeq8dPrcBWk8n3SCkNII0pj+qcFSOLwmqhVpSvpWQ2Z0k
         9f9oqS5wik0oUo2g0qf1clULjUTGD7ymWDifVa4WKWEA2Mcb53JXwlyszodlJV/uCDZw
         xVR0N66q1ZzcR2aIOefSGWXZ/I7NuJjYMb5OFK5mnBopCIu3So/yZi3zPt/aiOC/YIE0
         xL2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576054; x=1798180854;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=b0+R3JuIMhw2dlzS+TpMlvBM6PjUqA2Mo47Ev9rHjjM=;
        b=m68nQFovUKrrIw9jOOHP+BF+11UMn77q64Hg37Crh3Y9tPvseFvBkT1Lic9z5PYOn6
         RXydMhPRa1xwbQAiNEx7Y89o7DEBRhTjIb1C1HPi5nMQzc3r5Ad+3Ob+kzRmZHwAYwWk
         X8zo6kpVFiD5OnRyTErA7a9t509uzf4fluJWCztg+BQaWzc7zsjuWjq5VTl1kkWHKm9Q
         3EhQxjY7bTuEYKeovbma0qDfVoNhO2TFN+zJwKxah8+8gw2IPYyNtv5TPp+AL2h7EAGG
         VVdBmpOLCtVIxE6yrs8SgMO4KrrcOTizMtK7VHbJXK/tKMZxPYOb5xQFTsMDzIIrTMGo
         6tcg==
X-Forwarded-Encrypted: i=1; AL+hErEIAA7lSky9hBsCtLzW9jEOqU73PZKrKh1lTEI6nhOc4iIfStDGO1R+PUC0E89zlQuOj80J5dAlY6ok@vger.kernel.org
X-Gm-Message-State: AB4q+uF70nY75V2B96ZUk9PA+3F+TXNuIygkUTYqnapKF8yzmDhUiuo0
	j8uTO8LsD1epwGV+NCAG57Sz8Ci6oFesy7+o/hBlNqzbhubNUDXMueE3VipX+7BagADc+QTfFiY
	ICaF7fshNMjwzWslooXJtX/iV8XORBLoRA0y1ZG0g88q5DovOD3P412wtKMWpmP+GYbveUI76
X-Gm-Gg: AZFdTZfIJt7gwj/5AVViupZz3chfTkJIWYgItb/Fe4lqyQMPYs1+3yV87P8xYzHIp4r
	PgwaOFf5UOTuhiM8uOnnCZuqj3CFWLuNrF6jCydL1d0Uxdup/H7OCQmuNHBeOqXL/gObK1eNI3I
	VCP4LDFTRrNBQCUlqmYjRPqQoSH9XNqXCTz52uYwqk4WUX4p5kdRw47nvy0EUm/utHhXv2JujN5
	j9IBN7rva7WBSgAqDKWXhbgVOA1mVsvbYFzhguMh/t+W8M8Kh89LmFr0rOcoxE1Lo/ubowgaZwW
	rA43W6YK2FitG+9Nb6Eiv4u6HydpArhkrn7BNxwl+adHtX3FnENnEMMg7Xepec5TnsjcWuNK5ex
	WJ41pkDQid4zzlgFHo7EOckCPAyRzt1RVqbFLhZOHKy3mM6jJWMrjP+QsQCPhGEGaFw/TFaNZOB
	bgdKVoz9Tiig+nahc=
X-Received: by 2002:a05:6a00:3695:b0:8b9:3df3:5106 with SMTP id d2e1a72fcca58-8f185bc2257mr3592172b3a.7.1797576054108;
        Thu, 17 Dec 2026 22:40:54 -0800 (PST)
X-Received: by 2002:a05:6a00:3695:b0:8b9:3df3:5106 with SMTP id d2e1a72fcca58-8f185bc2257mr3592148b3a.7.1797576053630;
        Thu, 17 Dec 2026 22:40:53 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm9779152b3a.34.2026.12.17.22.40.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:40:53 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Subject: [PATCH 0/2] arm64: dts: qcom: Add IMX577 support for Monaco
 Arduino Monza
Date: Fri, 18 Dec 2026 12:10:30 +0530
Message-Id: <20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAF7VJGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ML3dz8vKrE+OLUvOL8Il1zS0vDJEOTxCTzRDMloJaCotS0zAqwcdG
 xtbUAQPsF+F4AAAA=
X-Change-ID: 20261218-monza_sensor-7991b14ab7a6
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797576047; l=1212;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=UL40kB6F51D7y/OzGj+7zS6a0Zl7naW7MQC0Wdx8UeY=;
 b=eO+vGz19zQOagYXOypZKMkzhiiv3uLOaVelYpnu+Ewvz7QwpIcjdRqnO7a4FbSqXajdLrdNH9
 8WgfVe5YcRVBlzhyWPOBtcLS3YvjrleAKXisJMw/z10fHMf7Hz/p20c
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNiBTYWx0ZWRfX3ezm6V84lVLH
 HmAT6B67OtsQCDHmpDZO5PU83UobTIHc26apBLY4m32pWQ8PDSNOR1iZdwGF1ixVc4knzW++3Mg
 cGERi8TTgg88m+a1tGNGLRD/8oSofYhhqcy5SHGJhtY+pCRqvRvjJeesyZHRJjAmvPrdDFBnkkg
 U66CCNRspEry5IBiu5A/z98EJZvAvVHPtTlXZ8i5U60gBvxSh1FdLA6IxEIjQQmcCQxVlP8wMtG
 Qm8ah7lcTJCrPd2vYGWUk6Ku8LnmLka9r0Fvu63TLsy84CXM1KvdZ71KTyZUSmjv7G9l5HtSagR
 Qa4O0YtyJcnsZPuwNKAhiPFR+uw88ZZJ/1EcTke7HkzstEo26nFq5aGw5rhJyY/6wJgc8o0oF0r
 ri8rzeLTn64x8yxewq7h7q++SgFOJX9VvaEMMaW3lsbbCmQCZBFt/aKCjMkXiKZkdpnz4rGbZJh
 dQxgmqKBEEaqNL/oONw==
X-Proofpoint-ORIG-GUID: 7JaFL7b7kmcR9QMTCn2hy2NrNa4Zk75Q
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b24d577 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=AIaEhjwAKverxwsRFK4A:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNiBTYWx0ZWRfX9kDNzoqa0HOx
 RDVJVPT9gPoO72Do3V8JESHvHCGVr0lafjZbzEaVnpHcSz2jgtW7PwLGZPvjBzVnDXknDov/E4e
 ZK6hsaIh6Gqfa0hKs6/E/PwAvU09rcw=
X-Proofpoint-GUID: 7JaFL7b7kmcR9QMTCn2hy2NrNa4Zk75Q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180026

Monaco Arduino Monza is based on the Qualcomm QCS8300 SoC and does not
include a camera sensor in its default configuration.

This series enables an optional IMX577 sensor via CSIPHY0 through a
device tree overlay. It also adds the board-level camera reset pinctrl
states for the three flat camera connectors.

The overlay was tested with an IMX577 module using libcamera:

  cam -c 1 --stream width=4056,height=3040,pixelformat=SRGGB10P --capture=30 --file

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
Nihal Kumar Gupta (2):
      arm64: dts: qcom: monaco-arduino-monza: Add camera reset pinctrl
      arm64: dts: qcom: monaco-arduino-monza-camera-imx577: Add DT overlay

 arch/arm64/boot/dts/qcom/Makefile                  |  3 +
 .../qcom/monaco-arduino-monza-camera-imx577.dtso   | 72 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts  | 21 +++++++
 arch/arm64/boot/dts/qcom/monaco.dtsi               |  2 +-
 4 files changed, 97 insertions(+), 1 deletion(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-monza_sensor-7991b14ab7a6

Best regards,
-- 
Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

