Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023620;
	b=3BrhJxiQnkA5qs0QwqOZ9xHRkjQ+IJh/VEg3nBOl1OSsRHTXTrw74PvNu+QgqQDt1XEz
	 IALAkOwwZQiBFgoN0JW+RUrTKFGGBe38vpG2bog86SANVhdXfYKup3spq/rQtJYNqKjx0
	 LNBHImglPAFnLaybRT5aa6NYysCSqCozenWqCj4Vbg7r3tL6/MyrvUs1uBaZn2x1nehKR
	 i6W3IkptEGEb1cRbOOjQ7XH3mmA5xSL+1t1CNtItMi/Ra4VxVfqt+Gm9eyKnbkv0SUyfU
	 YNGWyUzgIMN42OSCpEckVrNqLWpaPt9ZEFFSJ6kUYUfvRCg5eoaLwyPk2YHEiZdUBlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023620;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GtgtvDXjHa+3yBv9eGWp4j8hWZ72rOj3znKFfEND7bI=;
	b=I28TJ5n4ACUiBJz6mGmlQpsOV/pGs5yjkByVtFD+aoUrwtO4Lkk9z7A3zQocAf+9BKrn
	 uh+6RHzifJa0LftHKmASyDtCBtQCEieObp61+I8GTiSXHcomEjy841n7FuY4+R3HcOGUj
	 4pDA2hu8lQeYsBXzTUggF+5j5H3rN936/qkFt1EsNaX9C28ha82kkAD/kfd+eAGRG0ZM2
	 GbfEO6piibq+YT5ctiMe/p/TKAOI+w3+nEX8Ldl0LvVFPYjrWn+hBXTTg+MBsXiqi+h9/
	 oPAQ+hpYcxoixYJ8NibI+ZZOW9aegFKbDjwIwTujcJqKWU1VVBXWrdAXYCCUCJbnZ4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nzR3Toma;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OeAHTPqt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F22D606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 11:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F22D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nzR3Toma;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OeAHTPqt
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pD501019912
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 11:00:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=GtgtvDXjHa+3yBv9eGWp4j
	8hWZ72rOj3znKFfEND7bI=; b=nzR3TomaCq8i9Sm1aUzeFmOswoAx7d14rfJEGc
	SIhN9FYrhCl/AiW2f/1d6Hvv6fCP9ktzoJNSOhcXee0y7+w7i/iZwP489fsYGCCa
	PdykYvmCBCbksEf0ckmKN7yDONW/8gg01adLYCU0frqKSVJd4yR7+dyo9k2+xMEt
	rBNhMxdv/tPTmgZNTdAy8Z45ipdTVwxoM7hpy/FQabyam7JVkmK2qKYigzQSQKuE
	4IGIvwq6OzPp6LUBm1v3kxtXatZXiwD5fLxBEeGxTRgAe7gxrJD/7vV4d5Fa8jIv
	ZgwgT3qz9m+QsBardjmiK6G9ZFStcVDd+cISgD0MfsACN1AQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr8q1ryp3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 11:00:18 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f69fa74768so19374235ad.2
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 03:00:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798023617; x=1798628417; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GtgtvDXjHa+3yBv9eGWp4j8hWZ72rOj3znKFfEND7bI=;
        b=OeAHTPqtLBSnbBcUw7WE22MzRrCv7ZoBUfjRl6F3F4egqKsYulsg+2s2W7ms9Ii4Cu
         Qtq+9WngNhHyOuY+cH5h5cWNmeJDFjgwY0gDcwatQWUaFh/qDlgIiNdS5FUlHHrjljoW
         EGRtkEbmifQ9pzaebjOjWkHyGL394zYTWsDDtC86GAVWSgYYoiRQAiCfrKLeEB5SyvaH
         8VvtaoQST5LLd0BLLWT3s1777iJNNYWJseQuq7g3FRDIV3MeaQRTfX2h30otDtCKN/gO
         rZgXd5j7lU3bH5ys1MNvi2ctovQS/9F7ZOGdI5rBFxXCb61hk5iWbRFhF6bcVnvP3VXn
         WiEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798023617; x=1798628417;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GtgtvDXjHa+3yBv9eGWp4j8hWZ72rOj3znKFfEND7bI=;
        b=LrPQLW2y24BNMa/35wgaTFG1guEhJpm0j7Vv6PIJncYmdpRIIAgcW+WB7rL/UqKk2/
         CYNFU2zaz7WUvNqJuv3fUyS+HSk5hVoT0XkR7+MXKyPMZZxnl7rLvbYKihq0NyysDHlx
         lBfzmZ0GMQNGd4eJqFJ1+ic+4qQ+fT8mx1fuPglRJGnIH/YGl/rH7frWpqNqlg7/6axe
         cAiGiYVEzwjDYMJBhh1z17Ie2rLAEE5H6HYqL5EQmM3G5rJMrMyFeuYJRGZlMpE7hFuK
         oBZHpzB0TIuRinD0I2lY9dYU49tRSW3yC5RuGDm5I2y4u6RpbT4zv5aIA3eN2LYdu6dL
         jY3Q==
X-Forwarded-Encrypted: i=1; AL+hErH0sEhXPeX8Bi0R/8ow8ZW88qzJBvN5H0hBbcQyz+SbI+HQyfHGtPND2sacbp1lFgZAMGoA+/z5sA77@vger.kernel.org
X-Gm-Message-State: AB4q+uF+s/sXV90K6ERvBC3QejJPrUa9ZUYMl5SWgyqbx3R4u8JCRc7n
	r6NMHUFFx2g/wnRqmKB5Kd+llyBCP+d3XaGgvZCVeaF5XWpOxaYNLdWWhS2Ga3HzU/ndKlPyMPc
	2y+37Tc9PQGvc8YbR7jBpyMu7WDvsaB16cmI8YA5e8O7LaJQKrDA/9vS2jN7gcxwo
X-Gm-Gg: AZFdTZcpr6gW3SSZbi0ZrRIaCom7caRdhh7J0FycCee6pHMAIomkw7MVAROcaKq1owI
	2T1U366qPjHTHUUvVziSzNpwgqfuGaglfRmHvtkG7GFeh0ystfrSHe5WId3OX2FW9nEX6nO04t+
	JZYP/SGE34U/AbuF0kobdnuFCAgOCnBRAy0dPQkfOTAjRfmWVrfzImsi1TBHThZAJ0n3Tsa5lFT
	APHSNwNrCE1F81aAJo1BtP8nuwCFNNPzW9JdWBM3YLztYlxM4gpPufqocTA5/+6S3rrpK8AaGM6
	zCOlrX+1zWx2FxF+QpMDH5ifqynIPgkK9N7IrL8poYRYhW+LcQO6SeAkyw82G91O3AqKr0f/5EQ
	V2soYUJxS/aeWaBgSM1ULhDYsqqa2NCfeN7+FE+DKKy+SzSsvEdq2DB5+k27blEdQ4oyqDtCfRD
	B9S5xVD7HCYU22lS8=
X-Received: by 2002:a17:90b:39cc:b0:3bb:a373:d99f with SMTP id 98e67ed59e1d1-3bbbb225544mr4284258a91.11.1798023613456;
        Wed, 23 Dec 2026 03:00:13 -0800 (PST)
X-Received: by 2002:a17:90b:39cc:b0:3bb:a373:d99f with SMTP id 98e67ed59e1d1-3bbbb225544mr4284219a91.11.1798023612792;
        Wed, 23 Dec 2026 03:00:12 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm3296897a91.1.2026.12.23.03.00.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:00:12 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Subject: [PATCH v2 0/3] arm64: dts: qcom: Add IMX577 support for Monaco
 Arduino Monza
Date: Wed, 23 Dec 2026 16:30:02 +0530
Message-Id: <20261223-monza_sensor-v2-0-b1abc59269db@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIALKpK2sC/3WMQQrCMBBFr1JmbUonlLZx5T2kSBJTG7AZzWhQS
 +5u7N7Nh/fhvRXYRe8Y9tUK0SXPnkIBuavAzjpcnPDnwiAb2aHEQSwUPvrELjBF0SuFBlttet1
 BUW7RTf615Y5j4dnzg+J7qyf8vX9CCUUjjDS2HRRanOyBmOv7U18tLUtdBsac8xfXc7hurwAAA
 A==
X-Change-ID: 20261218-monza_sensor-7991b14ab7a6
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Sashiko <sashiko-bot@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798023605; l=1635;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=KgR5yK+QoyEgP3wJR7vMSkGDko7a5MInT1eASpi9+JI=;
 b=1oovBeTLALEtSYfGFRIWAKo4vMcZlviXLguIhFSmQlChruYFD4rm0ciIQTB00DhpgfUDZFNDT
 cBPTgr7yDMuDpxa92tzyi/s5D2EVxlIQATmofRxRRzaKgxxjR1gijZy
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-ORIG-GUID: tAqfVyEJCWVRUeivdylPqjcKPbg8N5DQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfX8Shy5IooztrQ
 Ay0jaJlKIcK4VMabm0FOrld/Gd0Fn49Eq1XmKLj70eD4zYY7rycFOFOwCILeUiW/Q5T9xTSiol1
 VpJnPMOc1TX42d/3FEE0WgyeWa3qTM0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfX4N1YjIl8Pwj1
 04toMhMJ9U12poE3KUZbFsF7/ctvvvIUf9V/29iXiRwifqS6S3U5+2xKqu+kRB2Jc4Xf7xTw5VN
 pCEhjE1+wmysu/AO5Y0tH15eko4l+qw9IwUFTceI+tF3HPNknpZkCwxp59PtR6TKqjgUehFclLi
 shR77hxuNiXEflnKOLhgtgfkT51CHdbf7KGEOWuPgVdNOlLqjVEes1V+CG6C/DqJUqwHEU2R+oW
 DRDALt65mm2GfhWcbyj4l2GC1eHA1zXPm3DhBglymuyYBSUzKATYdYb31hixRwP287egNktItkC
 CkJsSjsEw36fiHlOMq0in4PuzGYk0rD/5a30SdM7txYFcakawTso3n4tSsmyYdbTJHnCahSBI4o
 cwdryeYmhxfcYwtan5b+JK4uCkATv2m7bkJ8TBfXXiV6qfiOCsO5oyOdcNnJUvDMPp3bSJDnWX1
 DQ4xWECz+S40yj4VqWQ==
X-Authority-Analysis: v=2.4 cv=eZ6o7LEH c=1 sm=1 tr=0 ts=6b2ba9c2 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=AIaEhjwAKverxwsRFK4A:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: tAqfVyEJCWVRUeivdylPqjcKPbg8N5DQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230041

Monaco Arduino Monza is based on the Qualcomm QCS8300 SoC and does not
include a camera sensor in its default configuration.

This series enables an optional IMX577 sensor via CSIPHY0 through a
device tree overlay. It also adds the board-level camera reset pinctrl
states for the three flat camera connectors.

The overlay was tested with an IMX577 module using libcamera:

  cam -c 1 --stream width=4056,height=3040,pixelformat=SRGGB10P --capture=30 --file

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
Changes in v2:
- Add a GPIO line-name fix patch for FLAT0_P17_GPIO; camera reset is wired
  to TLMM GPIO64, not GPIO65.
- Drop the unused qcom,sa8775p-camcc.h include from the IMX577 overlay.
- Add Reviewed-by tags from Konrad.
- Link to v1: https://lore.kernel.org/r/20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com

---
Nihal Kumar Gupta (3):
      arm64: dts: qcom: monaco-arduino-monza: Fix camera GPIO line name for Monza
      arm64: dts: qcom: monaco-arduino-monza: Add camera reset pinctrl
      arm64: dts: qcom: monaco-arduino-monza-camera-imx577: Add DT overlay

 arch/arm64/boot/dts/qcom/Makefile                  |  3 +
 .../qcom/monaco-arduino-monza-camera-imx577.dtso   | 71 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts  | 25 +++++++-
 arch/arm64/boot/dts/qcom/monaco.dtsi               |  2 +-
 4 files changed, 98 insertions(+), 3 deletions(-)
---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261218-monza_sensor-7991b14ab7a6

Best regards,
-- 
Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

