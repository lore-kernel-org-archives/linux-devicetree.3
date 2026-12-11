Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001500;
	b=mn53I8OIuxpN6nBw6X/1cNir2EnAHuajRuJ8D0lOzVGKRPx3jqVtA5r5rFGv3e+OiPsH
	 aE+diLZMm7A2ashqGUaLkS1oLJBLUEo3GJMPfwA43kVLM8u7z+LVZbuE2Apu/I/gheKAr
	 RGOeBX72dZabdh/i+TrF4ak4tI5gHz0BhIesEe94bDufxWBX+zEAQFL8qMNO6siQbMcsv
	 Hn7t/1ub4X+JcDMuwuU9jYhvDa65J8K0AbrZCFAw/miI4JPJp8PZ7ypW5DXXixQE3ZWGc
	 5ECCS1AfJXzaIYZKyc5/2CeLIilqCVDSYG1eQpv+DiIwOTOj5KzZVeh9T79dlYRjpJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001500;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3NYuCgIfRj1k+PhgdqtNWvP6PQP8J1CG4bB0spKK6OU=;
	b=lSG56cdJSnjDhk31lTpZHL88j4/jA+oouRzuA8x/K6Fb9G5hUCjKvqxrTLE/ya1pLDHd
	 06tAQ9PZViy6nzJS+4yrZgAFBEKr5b10oRVhytvm1daPkInQlYO7/ZBd5KhBXH/B45mbF
	 +g+ZoTILZXCSGfPM4Vv/N3ua6ZCPshqRAnRkWPbs+8XOxAzSds9w7uj1vPBt7I2c5tfIU
	 F1B67RClGTVuT1EMTlz7CjMpKUrczvJuT0/URNvGCfJC00vpG+d8WooeYhx4QS6zhSyKx
	 HljePR7jdUNK1NbEfyV6EamHXMO8/z2rDXf1l/D8tzwjQPwDzdgeM2cDA6hrr6z/WBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EbtJaUkA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j59leiWn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6996E606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:05:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6996E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EbtJaUkA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j59leiWn
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvLGt026457
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:04:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=3NYuCgIfRj1
	k+PhgdqtNWvP6PQP8J1CG4bB0spKK6OU=; b=EbtJaUkAcjLDiYOqMuZH36t3Xai
	aUz2aeCeCuD3Mh6imYSqga/EHLckYBXMzdYBE3lxMlfVZ930aHoZXbHueKty2hw5
	SzJ/l6LfOwAXw0eTP2PynkYOFVJmdM+1D6pK7kpQ1fd4nvb7+OsHBx96VyKsnAbq
	I2f1zwOwc9qfqQjG633o/MMdp7BTV/9+rd+3UoxnGFglFig5DvO4Gp71rj8Zau/n
	x5mUD4Agt3Ts7Rj9SnHgUSVXQCuLIZAp5h1ptIkO4/1Y4ttDxKq4kZicxhtaSQqX
	w5fd9uWmR3WaxSXW9U8hIOyi+y78fJViicxxhXeiStipwIzpull+qz9eccg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xbb09v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:04:59 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e2f8d587a0so769381b3a.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 07:04:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797001499; x=1797606299; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3NYuCgIfRj1k+PhgdqtNWvP6PQP8J1CG4bB0spKK6OU=;
        b=j59leiWnNm3YlSmnae1Rec4by5jzAolWadgGSeOPA0S8jOppQqQho1alf5kupiNls5
         tQc0Ioyc+R5M+1oH5YaUhJ6qq3vlW/7q1p+2SBG7nzPRN0MrbPWW/ghQp05760VLOHZQ
         6SBp3gHDqT2RsPkjatW47nxH2imMjeJCkYZq36Nd+MAmUWMO6c/Ede0Fj1p4uwyHN3Ow
         GS9zl+5VG7nTI2piRLegfQ7lj5/sPwSLKOu51ATVbF2pFc3+k/+Tf9+AdPXaDVx+8SYN
         +N/QlqZTFPSVySDecF/dL2eot8RPX29NxBnRktUExeNe42bqwRbOLJLdjn4yvFpH0JLO
         QNdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001499; x=1797606299;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3NYuCgIfRj1k+PhgdqtNWvP6PQP8J1CG4bB0spKK6OU=;
        b=LGnlbEcORhlnqliXPmpKwejPgOUNTq3sfU6zKPwO4UGlJRnnESoiRvqsV+vDG/N0xG
         IBYcCncGfEO25o79vrGratGJmRIpwl4K/wokoJN+/XIxlBeiWunfmws0KbQz4ISSaPN1
         Zf2R3Lc+2zNOjBoY+CAavnVpQ7AUMbwyh1YSJN0+jfhjGNfiwG3rF/v2SJ7pllu8v1gn
         JudQar54zw0bzskYhYTUtGX9H+69VUNPCd0htyMBw/znbaVhJyjjbmG4rI4pXjmNWEZV
         M+B/I+HECR5wBTcTWNvYZNMbT2N4ra0FpXaojBT1hNyiLZFSHsB7ZKluI7Go/M9HD1a7
         im6A==
X-Forwarded-Encrypted: i=1; AL+hErFgIlzX0OM7X8GyZHUN4Co9ElQwVd5g0GQjkTFvMGFux6gw4sMSlYqPCZzU963q6Pc+ReK/VVsZU17C@vger.kernel.org
X-Gm-Message-State: AB4q+uGS50RxV20U3OTMD3U1uWymSUOmOVcJ6Tw8OGkrn3esqcx0P3LA
	OFLJck1Uc6HVSXUHTxsAHJxPjabCbMzWBAdWIrYOmIa2L+nrAUIg9hjGh/AinTl45I7qRM4JxiZ
	sdLXqCDyU29MI6ob5t6kciVWBCS9OSTAaDlGhV1mOd81l9RLOzp4Ebs6c8pODWK8G
X-Gm-Gg: AZFdTZeh8a/FU6tq9BE8fRi/wvCcGCbrZq03URmvX4t/XxW6I9KduRLDS9oYyi/GYnb
	WcePoslm3S5npwatTQhnoME1IWBgx3bmLXn0E5G8hh7On41rTVniFAqLYl8nEhoiiZMN+rLXxQO
	iwmUohfPVwdv1HzLXahXtCs4/bfM+7P2o9EWs6jwPRnnggIoXrml28k9RY87SV+gZBXqzRwHM8O
	I7tW/bKAvzEqjr0HDK2lBiMF2kkVwyqQUBtwR67Y/vn8tsvc2n9VDp0neHO2jZLymkGpAKxDthR
	lTP1qRwOmp5TRg6WAOrMK7p7o9NNnOifxEladWdg+ic2W7YaHl+nlyJI+e8Rz+YRLlDXYVqoiG0
	vA6HiFYkj/K0d6OdsCZ4rz3ZRKr9Btlmsfgysb/sDp/n4D4SIHJlCYuqTWyVqihqI/SLismlv+Q
	FcthtosiFftbZIR4M14C5Gra6cq4OG2I60vxI/tWlbfVNyfTJubj0VAp8X
X-Received: by 2002:a05:6a00:2e1c:b0:8e2:37c3:7824 with SMTP id d2e1a72fcca58-8e7c40b8c5dmr3392191b3a.11.1797001498965;
        Fri, 11 Dec 2026 07:04:58 -0800 (PST)
X-Received: by 2002:a05:6a00:2e1c:b0:8e2:37c3:7824 with SMTP id d2e1a72fcca58-8e7c40b8c5dmr3392155b3a.11.1797001498398;
        Fri, 11 Dec 2026 07:04:58 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f1f78748sm2018105b3a.22.2026.12.11.07.04.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:04:58 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH] scsi: ufs: dt-bindings: Add compatible for Seca UFS Host Controller
Date: Fri, 11 Dec 2026 20:34:52 +0530
Message-ID: <20261211150452.1265289-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <61136dcb5cde2c0cfe1b8f3a488e9edcf36043cf.1795517687.git.yadu.mg@oss.qualcomm.com>
References: <61136dcb5cde2c0cfe1b8f3a488e9edcf36043cf.1795517687.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: T_eBYmHL5dfAwac1bMC7jLtaa5H5LMIP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OSBTYWx0ZWRfX2VzcLLAfWkFS
 9q/AgFAgJ543Zuh7SOK0yJsFjXF3w0XOc81y7MkeoAEsIB2OlcHXu0sA2W3hMxbWZ2I6Mb6eM/E
 EP22OGz+nxd2LB7kgXRZ+yVQe3zvNZ3czwoFNaoIbWnC3u0wyMEMvQBtV3FdH5TcYVGQJSw5DQK
 5GYBkAkLfoizkv/+x0OI4jg8A4+A5wAXHojnJwkC1QQbjG9dBBghhTCHmThyy1CofGxyuK6m8Yx
 RVYD8d93FaUakBg5YCx3YBFStQ3hmTYNoT8fOLvKrC3jKgJPC0DIpOb/1ZZC3qIsR3FxGkhEThx
 Mk6gwkAvgh0T7PXj4tgm2gZyiTMUp1EfMWuNeDG9OV7/RgOxO6TSJHthgllM0ZLXo1LAyDOTxHe
 /oUC1YYh7LWd/0ypyP/gsgg+7DCChSepzJyK913ZnDYpyGMZhNBnMkErnc58GpQ6ZMJWlX+NY05
 F7NQlcST/O7KQSGWZgg==
X-Proofpoint-GUID: T_eBYmHL5dfAwac1bMC7jLtaa5H5LMIP
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1c111b cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=66HUWrymWYHPU2aT5R0A:9 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OSBTYWx0ZWRfX/KS8R9/Je4gn
 WjnDzOUCv0Aecoa6vdOvc6Cgp4M+BQiOVIWq7n8v9p0FaIqToqkSIa+psXTxObHV1oLX9UUF9RQ
 8Ss0dPnfeoALXfdy8QxCXJF2GKzvDHU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110059

Superseded by v4, please drop this one:
https://lore.kernel.org/r/89ff7849fac80d644e36c8df4f3da3c5e79069f7.1796993526.git.yadu.mg@oss.qualcomm.com

Yadu
