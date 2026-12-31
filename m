Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720530;
	b=u5uLApdJNUIzGF0k+tO2cB+urhRPLvpQjCm98PfAIc7c2hNwUJTLCn+sh2KVbTvhua9s
	 b0EVTGzDhjiE7gLhO0bxoTAYvdHDrd/HFaFlRBZE0wlEdjimZ6/DJsBGUI5HhAIZD1BDJ
	 qAtKQSVNOhv3KmbZMcuCUP68EMC67UGPcmh934r3gO7kdPM1R1O0C+S3flqoH56659gm6
	 PmUqps/Tvcz7qzpUPxQvx+We6hKEGVdRUVoKp+4ypvoMsVOt9k2GpOm7FNOQHpzoEAgmf
	 ZcztEXJLnPDCboBCBHJSwsdtAyj9Jf9KSmHzEoC6R3aaAddGrReI2rbeef1Zh+lLwyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720530;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=quA7dBZaI0sd6loHBKUQF37lrrstjrowNiGTC4OPv3A=;
	b=MELnqv3sLGkCe2r5AlQpO1y800RDKK/3LHy6i0tEM4Jsg1JIdQ5mWLKcTkr7kuCftJEG
	 r8V7209FRr4FajMnRK4cEOVJgdeDIuQ93Vfa7108w4ntnOqcFGTOk/wJQXmEu089rYJ4v
	 NlGU2JMT8hMHPB0UZUpStkpR0znshcjz/I181qOUsG+rb5VJzgpLEC5IAHaD1ptqGD8gk
	 F21XyqmthoXDo/Y8cHi4SVXG7yaIaeYRgVnMcnUNX/rzkeamLcG00IG8Xx/9ITT7YqsZn
	 SqhF27s0VqfdTKFzdIaEcH6LczSJHvwFxO3WjHXZWbb1OTcVv5K/ehBGXdogAD7F28A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="MAap0I/h";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="TFYL8/bW";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2233F606A31F
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 12:35:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2233F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MAap0I/h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TFYL8/bW
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVBX73w3562000
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 12:35:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	quA7dBZaI0sd6loHBKUQF37lrrstjrowNiGTC4OPv3A=; b=MAap0I/hgnHsrILW
	skmWzLIlR4GuFwJZoE8SmboA8JpEtQ0YZ6VKnf+btV7WuG6/qNnCfpoX5oREeFCo
	7EtfyqefHnND5r1WGQmnsSo/pp8+F+BpXv1g91CuB3NpsJTIEb5T2NOD6wmKEVP9
	zTCirxEvcLXB4UctL6QfuyOb5Fbd769xx2ka1DGJ/y0pcMcDGv6EMeQye0xPp2ky
	iD1qi3+eyCTaQvY2YDxteMZj+WXTaR+xvwozxpO2EaJrIqsokXCvhEVsw45TKHyX
	CL32/GxEVx+ZiPgrCmvmVr+eR6WtgZB0MqUMT3uQSgoBNKUy0Z94gDt6OOKx7M7B
	+MDT5Q==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwp9783su-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 12:35:29 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bc38e4292aso3832086a91.3
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 04:35:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798720528; x=1799325328; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=quA7dBZaI0sd6loHBKUQF37lrrstjrowNiGTC4OPv3A=;
        b=TFYL8/bWm4jl+3k/8Tn9pcqMm09kQA0Fly3bV/kp8umxGvjo0WJsMTQjEzwAZQs1fW
         EEYYjmarlyyy0D2j22ItS644gTtVKp7GHR7H3nsed9ohcW7aAVTUz52Gd+IRczaBLKj1
         TBtQLXFJuDdi6XNaMFHEBzkhh6KHt7ouXNKFNUVpMEpO0rjh+clumsWm/Canv1VYfM/3
         /iu3E5oPeBJ8D3hVF8pW2PdlXFfvAzESNgW5XW1PWJuas4ukO8BFnmgxErbhebuYeLjc
         pG8FPyAwVrAHP78Kb++1DJlJiZWo5wa9GEyFlvAH/5QJeQEAZyAGiqo6FO6Yk1Jr9L6K
         BUKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798720528; x=1799325328;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=quA7dBZaI0sd6loHBKUQF37lrrstjrowNiGTC4OPv3A=;
        b=P4NHS37JESBNvtgshXDdBOTcgN0KJ1cen8ly+aAcm4jZ87++OLNjBYDqVGYUbVTLqn
         fcSECRvmvJA/83+pycx8DLuX+KQp72Zs2xZHt0HolbuzMFR2A/rXwPIO69xiyzLMpmD5
         SBNOrrkCyRfT+YkLmu9DjTo3CAdkx0+pownr4NYKCGmAaMdW8wI9mEHr5qq1PcU64EUu
         vFX9WFHxiJcNpQQIE/13q6OpMkffJkiqDYXGbb3LBinzgiSYO+2tL8MeSUK9/OCDJNZX
         s44zwXBWZU3DXZVnRi/6faKxXrxL1uyjLWefU1iEus+VtqYZjhv18RllcXDC/Shgbp6D
         nRSw==
X-Forwarded-Encrypted: i=1; AL+hErEodNSjW7/J6x2uWfhjO2+e4nXOdcvgeWVPOJXDgA5ICdT/OfbJ3P58uUu+L1PwR+t18w9yQgwc0V6q@vger.kernel.org
X-Gm-Message-State: AB4q+uEWc3y42VxFI9D/FXSUNLt62ckfzKALLcUXhaoBMlmo41tojZoN
	mwwtpVujV6TFvX1whOgxkjooiCdxe7MbZbOTN1BfOT9w/GGO7U87PXdGSLK8ZHzYqYlLn1EIi14
	bNS0/4VCRY8dq6gxLs5P2yeclOg7FoPKyK3DVt7GTRvMyH2DU7/HMmqSZ4BWCDayBq6tUVehz
X-Gm-Gg: AZFdTZe3ltY0bdGxZQuPFAoLll0Oxdy6+OPwIRMlIoqJ+Vz4OUva2VH/PIJZZNTTguN
	0GO8zo7GhCQ7RU1d6tae5+1qxuEZutilOhrHIq7Wo1rxKCriEKg7wBcnfOz0h8B/WiQhE/zPq3T
	Z+DwjBLHf1YlF8h6Ya4QiDFRQsVAC7Uf+EgtfjaHJrc/hJO85AuQYqmnzrkMj/b8kAXmvjvsnpN
	6hKIpz/VpAabKxR9XEfUyZbXLyNeqJ6H9i1UoeCwI60pevo/x/34z09XyXIjZ/6SAUJTuwdWE+6
	7+tNjDpUJQS6zK7qn5O1BaKVmbrJRY5iVOfTEjzw4tH2XYcp57zHNju3J1cWx3nJTIPBO2LJE++
	bbPK2cTKdnNn7fZbPf2nsRVUtVNkIh9ZKwS0bIWBuMr4gJgxsAcTiHHkPOU58KJQSC2kyVYElvC
	QgeFFwlfpNeC0pVDWS2z4=
X-Received: by 2002:a17:90a:149:b0:3bb:f479:e26a with SMTP id 98e67ed59e1d1-3bbf479e3b1mr13879507a91.11.1798720527953;
        Thu, 31 Dec 2026 04:35:27 -0800 (PST)
X-Received: by 2002:a17:90a:149:b0:3bb:f479:e26a with SMTP id 98e67ed59e1d1-3bbf479e3b1mr13879494a91.11.1798720527442;
        Thu, 31 Dec 2026 04:35:27 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm27129217b3a.22.2026.12.31.04.35.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:35:27 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 18:05:09 +0530
Subject: [PATCH v8 2/4] mmc: sdhci-msm: Add core_major, minor to msm_host
 structure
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
Message-Id: <20261231-sdhci_dll_presets-v8-2-e74ed06bbc97@oss.qualcomm.com>
References: <20261231-sdhci_dll_presets-v8-0-e74ed06bbc97@oss.qualcomm.com>
In-Reply-To: <20261231-sdhci_dll_presets-v8-0-e74ed06bbc97@oss.qualcomm.com>
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org,
        Monish Chunara <monish.chunara@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Sachin Gupta <quic_sachgupt@quicinc.com>,
        Ram Prakash Gupta <quic_rampraka@quicinc.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798720512; l=1350;
 i=monish.chunara@oss.qualcomm.com; s=20261028; h=from:subject:message-id;
 bh=kafvyW0Yuh7TNPPu2tXORrR0yxm515nGGKzp/WQlmIE=;
 b=ZT0rPqkd517nbMaTOk5OPqfVeRLpIof+02+oBWJcfUjHtbGvbfErnE+KWr5kSV7Kd6xBPnbzX
 wIewe793wbkA+dB2qEN8lmH7CeI6eJpg40/ihF5oI+OfPQoDeRJkFZQ
X-Developer-Key: i=monish.chunara@oss.qualcomm.com; a=ed25519;
 pk=R2RFu13c+46gfzaTikqwEg+aoiYYnnwa2sLE2QOs+lY=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0OSBTYWx0ZWRfX7xyr4uVMqtef
 I64lme7oEcqvS+LJnLQQcP5jiXlB3NTk0rRuq/rFu9gPCnNGlwGW2BK2Cy0uVdKz2R21uFg1/4l
 Mu4qlCyPZ3X0E42kkOUIsS3/rFDL+TA=
X-Proofpoint-GUID: rWSVJMzhXEFQJo3awuQaGnDWI_HeVKPm
X-Authority-Analysis: v=2.4 cv=ZZ6IpcVA c=1 sm=1 tr=0 ts=6b364c11 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=PK7NwhktG5IhTMEw4kUA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-ORIG-GUID: rWSVJMzhXEFQJo3awuQaGnDWI_HeVKPm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0OSBTYWx0ZWRfX3QpjZ1CVZoLp
 BJZ9GVMJWbNzRoH/UiVAJ/eLdoI6hvM3UBcYl44EhFia1xrNNXwaS6kigTtwjn4i/mlznKxpplK
 cL6JbwKNX/MxREVv9Wzj+iRt4PS/0eOij+TT3B1x3IhvMJ0AXgBGfdPqnFNSihcAl/cWihPlZc2
 zZwct4mCPd/1Xa134f/ZsUbuaWkjZTkMVnkjy2j8VKXsaUAjBU3V3O9+COmWtizjv28bhueV+ip
 6jpR971ILOI5lPU1M/sO1O1EkawVM5PvjugZe9MH2452Nkr1C/EWlJ215EDneQzxsDQfQ9jq9qP
 so06b8V3OwC6sB6i6VSdZ0D/b5pgzbMrrMp2fuAwcXpQ3yWJZZb/XaY3cC40rufk2H8bBsw6f4O
 T7YPnwD8dHSWHKuwJ8OAVLn4SOS7zxqMjaDiokE6rrMtSKLhMFQkn5yZ2xvju35KC775H97Q59b
 eURUz+KDi9MG8dTa9Pw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0 suspectscore=0
 malwarescore=0 spamscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310049

From: Sachin Gupta <quic_sachgupt@quicinc.com>

Add the core_major and core_minor variables to
the msm_host structure, allowing these variables to be
accessed more easily throughout the msm_host context.
This update is necessary for an upcoming follow-up patch.

Signed-off-by: Sachin Gupta <quic_sachgupt@quicinc.com>
Signed-off-by: Ram Prakash Gupta <quic_rampraka@quicinc.com>
Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
---
 drivers/mmc/host/sdhci-msm.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
index d4957d41760b..364786d95661 100644
--- a/drivers/mmc/host/sdhci-msm.c
+++ b/drivers/mmc/host/sdhci-msm.c
@@ -294,6 +294,8 @@ struct sdhci_msm_host {
 	bool tuning_done;
 	bool calibration_done;
 	u8 saved_tuning_phase;
+	u8 core_major;
+	u16 core_minor;
 	bool use_cdclp533;
 	u32 curr_pwr_state;
 	u32 curr_io_level;
@@ -2811,6 +2813,10 @@ static int sdhci_msm_probe(struct platform_device *pdev)
 	core_major = (core_version & CORE_VERSION_MAJOR_MASK) >>
 		      CORE_VERSION_MAJOR_SHIFT;
 	core_minor = core_version & CORE_VERSION_MINOR_MASK;
+
+	msm_host->core_major = core_major;
+	msm_host->core_minor = core_minor;
+
 	dev_dbg(&pdev->dev, "MCI Version: 0x%08x, major: 0x%04x, minor: 0x%02x\n",
 		core_version, core_major, core_minor);
 

-- 
2.34.1

