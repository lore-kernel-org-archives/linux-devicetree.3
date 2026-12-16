Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423981;
	b=e63k1LC5zPVWXp/jiuLzLbIhBqGsfFlp4MN+M43l4j6rdyKA4lKti/8xgPS+QZv/LC1s
	 RIZCuN8rTGLhUP5NVwvKjeXzPzNbFlJwGFxyHKUDbksO7OsZ4Bu2Du29jdmTfeC/2Fqik
	 Wg7XLryQO7fpKEAFDtrr8BTa1QJN+JUTA2PupyUxP08mSMAL5GtB2v9TqN6LOCz1C1nAE
	 jhjHfoBXMDCbw8xkxkXiVqLrVtiDSb8CWSIpTWhfjHhv2Normlfac9PdOoVK6WBx438fa
	 B+DJIQuWCs0tw+mDTNBQQaPRN0aWLQuBgYs4TYwd/AcnnFdz0azfJO1X1RJ/lXnSJPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423981;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LwehvgewRZ7cZ+32SBdkf6nA7g1Tj5cdMtsiMEg7rko=;
	b=HPT8N6BkGSk+jC21BL/97CXyPV2qpTFiNW4FZH0TkCnz1lEusoeNz20JUrnT4v5f5+Nt
	 Y8F6yXSnbEMKYDZC5cWsvNHNpL+i8UEMTKzGfXlKesxkOyfItT2agWYAA9fnIequhRHFy
	 oDVLOGu56P1SXkhWGa+58IeAk7GX4iYylQR04Hp65LyxLUaNRfo5AMk3Ptq2SPkmN2w7y
	 wDkEFq5i9hYfGNMYL3/hqPIvzbscvpz9kvj+IvvF3VLav9DJfdOJjydlz33vE0yCSxcDh
	 d8LPSuuZ2mQ/16WtQNGZQxqoqYeziB+LrCl74tRSZ/huT+Pnl97lFvcPRFU+9DiWRbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FFqVuLPv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MMTVd8wX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C8AD606A33B
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C8AD606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FFqVuLPv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MMTVd8wX
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbfa8900116
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:26:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LwehvgewRZ7cZ+32SBdkf6nA7g1Tj5cdMtsiMEg7rko=; b=FFqVuLPvOxZSJQHe
	ww6YiXp1uR2hRHXkrM1nnUGybhYiTVoHgkdskH3mhep8S2FNpO1SBtWCRqMMeRDg
	fK0ZxWeuQ6A3ooO9Cf2A4RD9mdu706SOPVHkXz0hSQMKMvQ8NfQP/mNpk1IjZNCr
	/E6faInnHKtIV7lRuuZgQoyggeC07WgRb7ZPeM22b9PuLCsG02IK8KkcsIgLxBa9
	/o9R5NvQBuxaQfVOsWjgG8LD/92yXgn9KlnbS5yhEAJCcxGVAxd+aCaJw7txoFyF
	TRlVj7IyPwecydEhTXfhntq/lcoF6Z7F6gH574a7itw1NcjUWCvYbPDC/tvWSurX
	BePGJg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1ssqe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:26:20 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so2605615a91.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 04:26:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423979; x=1798028779; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LwehvgewRZ7cZ+32SBdkf6nA7g1Tj5cdMtsiMEg7rko=;
        b=MMTVd8wXmKnlu+pJZuDVni4GwSExa4FyuGFuPNz+SQyBreD1NSWymz/yFhN8S6A8HS
         NIYSh4CPIVj4uP87W9lGSV8QJJ8Yt280ytyYObcbVGhSJjjHeGd6ppcAimbYzfp8CDy7
         EdhQVU1ZpdCE/Y9L1leIBmhd5mPOIR9OZB8bQ6gixOVzb1GmCAohhDzdwI/aJ3XHkjs0
         bze5t6Fp8nJvhzQbMPg1O2xYlK0ZxU7VDIZyh2C6Q5/R6zOwDB5vbUfi+YGrk58ymCr3
         i0+SsFFl70Ypu3BcEzlBKSuEH608tn70lZyV3iYKVt7TBEedMtr/8cF3kVXu/ISgV6JH
         hXYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423979; x=1798028779;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LwehvgewRZ7cZ+32SBdkf6nA7g1Tj5cdMtsiMEg7rko=;
        b=lhOMDwMC7nm12bg9TV410rocRCgcDpuqqthrykatp6CQMnDzDD3tcmxNPHP6qezs+6
         VP/aGKHmsIYRm9Keda7d7oE5ErZfyff0WFdS+zvzufMZS7SxSrha7XQgiSdsujvB2B14
         EkZw9aOBndJgixAhTvIHlriMWfnMQgYEsQgi2ivFH/OkT+HTsCVEvZeLkj21/beehPdY
         oD4VjAZ9Wx9Qbx1lTnapZCh1uvO5AvG5bbqyfZHth+qCSxkkg7j0v4PGKznZs1QMkR+Q
         QCVGQMnOxfE3E1SRlRsFFrhNHk1BeBJJbeCrdh3qduE5H5qnN9Q3C0OcWJwXralq2UIh
         fWHg==
X-Forwarded-Encrypted: i=1; AL+hErHwVqc+OofeHzlkCS3iQweI/OPjQjcpaH15+xA2LC1GrqSJ2NqnceWiSaYykEhtkkOZUWv53P0TF9lJ@vger.kernel.org
X-Gm-Message-State: AB4q+uFPp54pGsU6IX/K9muVnW/WsQ5dNziPCfXg7jz3dexLJnG/MpgZ
	O3Ddp92ficNGMfdMUhGOBgmXZwOQTf6aP8vixJ/EP+bKGP+EHV6PCrAKgekr+i7sdkMk1nsUWI9
	CHoz7oIlI+unfJ3RhbqQTFay1D80QxJ1lXnCj4xxqZgJdNGOOVnglXqvTzL+WBx+T
X-Gm-Gg: AZFdTZcGc4a+mxnxwbdO8uTtBqSKYJgd6tjz9DVaaTzwpy9G8M6KtcDwWKvfNor8zEC
	sI4AxwFfJUAnMJe7S9Txt+651M/yobOfDex9ERFel7xh7wwObZBJj5ovG1oZG8l9zaUVZTfcQL6
	alSCIg4wi/vdli3zWUTQPeMCS1Jm90ZbqFQ1o6NvJVPwQKy//vA4thFxMc4TargO1V7mhlZcXTp
	BCK7S0xqce6seYWatx2aH4X/oIlDG17hYIdw5ilCfJmwrd6ffGAjLSquXjV3G5r87r8f9snM4YQ
	cfVWwlyfe6zo19Ve5yhuthQpoMhRBa8MFsJa7x8B4VRp8vM2qJrj19TV8LZNGaBo9Or4VjVW9dl
	jzcGzOyBAPyCbmoYjS9AWKI2E2MvGXC4hnubi+z+IYBnESROfZqAbs3sVOkSxWiD0fzOH/H+I0x
	MYICTx9O/WlBAic6Q=
X-Received: by 2002:a17:90b:4c8d:b0:3b9:592c:38f1 with SMTP id 98e67ed59e1d1-3b9592c39acmr521513a91.44.1797423978804;
        Wed, 16 Dec 2026 04:26:18 -0800 (PST)
X-Received: by 2002:a17:90b:4c8d:b0:3b9:592c:38f1 with SMTP id 98e67ed59e1d1-3b9592c39acmr521492a91.44.1797423978322;
        Wed, 16 Dec 2026 04:26:18 -0800 (PST)
Received: from hu-imrashai-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm10253467a91.16.2026.12.16.04.26.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:26:17 -0800 (PST)
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:55:40 +0530
Subject: [PATCH v3 05/10] arm64: defconfig: Enable Qualcomm TSC driver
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
Message-Id: <20261216-tscss-v3-5-28cc093b4321@oss.qualcomm.com>
References: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
In-Reply-To: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Imran Shaik <imran.shaik@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX12HyF7L3FjiD
 7zzk05gJxEM63JKD4RlIgU7iBJhMG9otbXAloSkvXnISed7vZ7XEZGTO1uxeeJTOCR7QvOQEVqn
 FrURX9yQPbxZVkMtmCxVuWi2UN5d4oiTBwUlYlqUXv0gDcWXCLBGCcgixek0PHQ8XiJE1nwZYvd
 TaKs6qvpuUWfMksF2f9qnxvNR8IHZCppkwxQjNryK8rXrFwEYYQ93yhAETn9PZjVGFflMnpfJcu
 IJn14JkDMUnL0+WAuRgHjSGw2K8mF+Q4xw9L9SgqPMvvPMBQCAs/794UtCB64GGKfRwvk2LtpM4
 QeNkSkBgNXFyZGB4O2y0Un2TtKZp85k5MlJbBYS3Jzbkz87eUvdCPVC9MHsP/3kQMe50evxZP02
 IwJf7V+qu2D6ndVK5tuDDIzkpvMGSVi38QyhdQfFi2xvduoA4J19qo2Y5GLtAdyMcYhVWRv9Rgb
 aoSFAlUQo2Dlgjm0/Eg==
X-Proofpoint-ORIG-GUID: 4IoUEPY-TQgzuavgTLe1Q9rWn58w8aO1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfXzQqV+548JJuM
 EzMVNtNhnRK3ktwCtFx3pKDvBAJrm0Oma2YhN4L9m2F0yFvtt4CcWYXtPf8mrorueWsR1geS1tz
 J/EljhDfqUpGk95wNlJb9XwjIiSABkA=
X-Proofpoint-GUID: 4IoUEPY-TQgzuavgTLe1Q9rWn58w8aO1
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b22836c cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=VwNPhHur-d9dQeroUnUA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

Enable PTP_QCOM_TSC as a module to support the Timestamp Counter (TSC)
synchronization functionality on Qualcomm Lemans, Monaco and QDU1000
platforms.

Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..28a9dfde1a68 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -691,6 +691,7 @@ CONFIG_SPI_SPIDEV=m
 CONFIG_SPMI=y
 CONFIG_SPMI_APPLE=m
 CONFIG_SPMI_MTK_PMIF=m
+CONFIG_PTP_QCOM_TSC=m
 CONFIG_PINCTRL_APPLE_GPIO=m
 CONFIG_PINCTRL_DA9062=m
 CONFIG_PINCTRL_MAX77620=y

-- 
2.34.1

