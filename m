Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999162;
	b=ZUJ9s9DyY9RGW7OV0ZYJHLwyWzIHG/14ySNL7LaiHbo2To3trGWpFO9O3YO3lBqAmLAA
	 IS1p6np1Oa+hTlt0E5YfuhyYAnH90rAgvKCepO7YF1cwRpOVYIDQ+nMUx1mSRphS+hntf
	 cij8l5QsggSGZKtCBVJz/Uv/uOBvsW9wHG2QG2Hu3EuGA+pETDMyNDs7tI87XWupLPbeX
	 PSfNxkQoI5dZYfj3zR8gmXdL06KqG6Nsz+tWBjs0LwWpylXXqlEo66ycjtgn+l3nWXjQ7
	 93zSPEAlsHKxyDKAyq6OimyWZ2fIcsEMGqLK8ZVAZohdo790bjHFvIbNtSiMHz74YGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999162;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=i/KjR3XlimMHa+GMxY7miVAaf0hguwki2xaR+FxLO6Y=;
	b=qq6c5BalI81xxp9b5QpdHSya/+WP0vDSRmf041eJFewgcSx+spJ5Yvv7wajyKCY11fzp
	 aQTy1qCZmWz7b9aI0Z2s5Dj6Xtdj/i7EKmu8O9J6iRflASboqmcpgmqhgrLWX3s4D1cRs
	 cyxo4YdUshoy2KyiKZJz1mXsXfMXDSZPDtIos9u5+9oRpAs+n5x1e7BOt68Rgg2EVU5BP
	 AldpgAZ8rFzEJFkpSEmK7EREnB05A1eQpQsaYcMWnLr1Uu+h45HKQqln3oip7Ozsd5CpF
	 OFJNc7M8XZPM1f67v6TFk8gTiQ9qdfCTBcmo3jcGhdO1OCPLxHOyhDg82ZX9OD+pI1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FY6uai5P;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K6dxUyZT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2706606A335
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:26:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2706606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FY6uai5P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K6dxUyZT
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pFwg074272
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:26:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=i/KjR3XlimM
	Ha+GMxY7miVAaf0hguwki2xaR+FxLO6Y=; b=FY6uai5PGrSpYcDhcJm/gI2GczQ
	r2gNF9w3bkqL0lLEJ4KcUNTw1jh6hBVhfDTDt4Zp+7mmPT9CgVYMiZxw9NuRxGLU
	mn9/Sh+UR0e6AQo+ORbW/KWv+9nogRVvlqeaPZcw+/jJWAATUSNm0Jeafjdgz2NT
	dCyCTyxrTLOSLHf1Q5UDFo2gm2XiuZkp22u6hxySfRT8jHektAowZZRa1kC44F0I
	NICnAj5FYy+2i5p0X+LHeLH/dvesHm8RDB0aSWoOSwkyfeWnjJy8PwxjMVYLURWs
	X9FPiWcMRALLeezRYB2+gQI6vVKrazhco777IDW7+MxPlBe6x8Dveq1sP1w==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt91n5c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:26:00 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0717e54b0so11808315ad.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:26:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796999159; x=1797603959; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i/KjR3XlimMHa+GMxY7miVAaf0hguwki2xaR+FxLO6Y=;
        b=K6dxUyZTiodOvEuJvpL7MIKmMT26lbWNyusIJtFgtJpZAfzd+vx5uizXKtIEN0bTSb
         tXIGWbXnnEMAyajNnBRMkatSi6ynugI2LYf43y4oStRvtfs/8E6F2Fg/XukZ0rZ+rLN8
         XmfS33ZB9NhfwwNLN7ejoXXs87pS4T+Tj0NSkpfA1Oywc9LV8ZU4FB36lFJXLMuLZQFK
         lSAkdgYU0qkT0SJQmka+ATMxP5AFhNEWamA39CgtLjj7P36ZNym8zzq/N+MAE94Dts/s
         LgseI8AOfTL6TWWKQKPbYrsSfxd9XoF3vBaUfY/iLFF22JQtbqkBX0ReY4AwnZUGF+kj
         7g6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999159; x=1797603959;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i/KjR3XlimMHa+GMxY7miVAaf0hguwki2xaR+FxLO6Y=;
        b=Gd81m77joXbVIyOdhbRNBuFJSraVdmT4zOKpdwlGSzZkAeoZ4rFrS2D5Nsi2pev9SX
         7vzF/Tvx/qps/s6M8Yty3nf5ITzPpNls5eN66FcVj5VpWWHymFX+bNbVYAGmM3R0cWXM
         JUx8znkHwBsDJy6AbVfGj7h2b/ezRFWI2zSec5shO5npAGsHOXu1DtGkbv+hvs9oGMc5
         psqcq1SWMtxW0pjFJr7BALUKaiUA0bKNXrG1ON/J7rScPtBmz2L4/1yjsbz39//MY8DR
         Hg2nChOazxHQxCedTuPVz39uBXCfnyp8GZMgzsBFq8AL3jt4RAYilUpHZbpPvBa1grTV
         mHlw==
X-Forwarded-Encrypted: i=1; AL+hErF91L2aNPMlSjBTg7PVMbfBniGRI/GBLR/Itt9dXH4u6EViPI1k99Lk9H+IhTfrWopQRo3vsWRfVwa+@vger.kernel.org
X-Gm-Message-State: AB4q+uFx6kblJSPrSpjXC6Rr6ObS/r+yGuKb+RJsgrXjsiCwUJF+cYPK
	SmYPp/2Zeo7/RwKg3aDp8f9A5G1RfSPwaOYVCvBDjJL2MtX2gtcOcJmgMOCYejD0KtuuWPs68Yg
	+eyNhgUJtHBSkKM0cqZL/CTa30u4QM5/zzFDk6wQFqSzESUfYZtWxjOUWrF5vhMU2
X-Gm-Gg: AZFdTZdAxkUOdjWfb4riST/mo/Bd0iV3vg99dqZUrc7es94rcgoI2CyujBl7mt0Sjb5
	5M3WAhR8vCHIgLDeieHGmQcqo2z3/JJzkucTzA1WwA96Wv+GAaZNKUGpiaPbEjn5/SxHVCmfdKH
	axfhn9BKT6okGArb49CndLxgdzsoTSFXHRTBpPIHX+Pn8c2y0ZA+hlIWTHXIB7a8g/UgxMqtnqb
	+4f6KrLTSCj9Ae5lGDBLCdqE4Hd9LBr5icCuDYhO36c8xKUzIKymTP+2tD9zDuJbpvl6D3nl3Ou
	rZyuMTTB9tBEBfjyexoE4weCxd8dVBn2gz/wzrdpZVeeXR9sNH1scQD9wjOpyDOODebDZdbHRAo
	c7vAfTO3uDWPoLpXQoWCdGixrA/D70SPcrrswx/KdBI3S72yFEACJH/VfSPVrX6WaU/PBT/hAvn
	2mYNiKqSOQRJhgzZ7IDPGrptcnZZlk+FmQA390Dl3PTdd4CnA/QLjwWKc=
X-Received: by 2002:a17:903:1a4d:b0:2ed:146c:cbad with SMTP id d9443c01a7336-2f47bb0f5c1mr29896675ad.19.1796999159315;
        Fri, 11 Dec 2026 06:25:59 -0800 (PST)
X-Received: by 2002:a17:903:1a4d:b0:2ed:146c:cbad with SMTP id d9443c01a7336-2f47bb0f5c1mr29896375ad.19.1796999158729;
        Fri, 11 Dec 2026 06:25:58 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a44c6sm19723105ad.52.2026.12.11.06.25.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:25:58 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH] dt-bindings: mailbox: Add Seca CPUCP mailbox compatible
Date: Fri, 11 Dec 2026 19:55:53 +0530
Message-ID: <20261211142553.1238359-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <5bfd311f596ea5945b7c2251199d2d0ccff41133.1795517617.git.yadu.mg@oss.qualcomm.com>
References: <5bfd311f596ea5945b7c2251199d2d0ccff41133.1795517617.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfX8vGNW7jzFz/C
 b7v5Q3D0mG3rakwi8vB+WdcfZBRlEzu7AoaiqGsgFGLnQV64ALKOIgJvtq/VV+fKBaoXAB4k3sj
 teno+txpIzK/QEvXyop2hSwYnbOxxYU=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c07f8 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=nMnFlzKntiaO6Jat-1kA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: zRAzxR3R0mw80oArSWo0uM9nfjljTAMi
X-Proofpoint-ORIG-GUID: zRAzxR3R0mw80oArSWo0uM9nfjljTAMi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfXxNLHqSpu75l3
 tU0ocRHC9fpaMKP7kii/Vq/S1hII/4u2Cvfwe7eEgDY0xcwX+/B1rg+1AJ9SKv74mdmCT/e2bWO
 PIg1+ITsetDcvnSOyVujVfHb2DPPIxVFy0korytb/DhyCz74Bwc4+SfYRywfhZU3mazoM/3PC1j
 ol1Fl3u/9bF9vy1pmi0VYjfa2D9KqVCzvewNfqVvN+Ye4+5hLaPuu8MKBtqlvtk1cmoLEnzkrgr
 dLH83TuibCxlCKBSpYpOvolpJkS+g2AXMaUwpheBgZdmOOl4bziUSEfc4+HrHab3GZpyE6VEEv2
 TtSrGerRXhmXhTe391DEuALdmNFh9S3J7Lb8yuCWy80P/Rbz0d59TLptNmaJkXbXaPyHBxR7vTv
 PrLSUDshmNrfxdP0d+WsD/UmZIc23Evy7VV353swNtJg5PlE3IEBanCHp4/Ekoy7h3gpcLTDT4p
 tUWCTdAs/ih/9GAl2Ag==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110057

Superseded by v2, please drop this one:
https://lore.kernel.org/r/cover.1796215830.git.yadu.mg@oss.qualcomm.com

Yadu
