Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246226;
	b=VbhvfJqXK1FlOffjJ3Fkx+AWScYksC3itNOQqrsduE8EuGEarxqAEb7XlC1OZOzSl3P0
	 kUJqerCYJECUl6DYsN4O1SpEaJK3+QwKZ0xQLPsyfiKGdlrPuAiH2/KIBYa8p4J5JLR3l
	 umoVKshlYAx5/EWjWJGAlQyBuGAqydSQgUvn7Lm/88dk/jLOOT6FvvPrQPIDto1HhMsC4
	 cuGL5ZPRMiBrWU5prmGBj4tAlUZvay8gCxDArLnhKultiweOurTFRgcTXXY0rriKYoGQg
	 eQTb+o3FepTx/Yo41IizEYG84Tv2Vz1o4r6U9dySDEEj1PNg8DsLhhODk/4+fkdAW4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246226;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=onqS0LeAZDbEFAJnCXPqKS4xPvGkuPkEbKQiU4WX+b0=;
	b=Mja7YB9qtMGhj8XJlTExRdo7cYeIT/8p2W2x7ecEeCBkmlpf5NU0+YK843KCkZgaIzMM
	 c60cp7hISVrK7u8FNalDbr1wdi3cUovj8SpqbBh4xMpTSYM7lusSkCx56apH37YVo+6DS
	 YCgIIqKuPdKA3Te66BMCQDCvn833HLpPesPo1+OEppdiSjDw3OSgNHxTswpD7AegktocQ
	 Df0nD6F/Zbr0JK+DFGl2EN2QPofSKSpyGgV/uTmooLWTXLhAJ5kMPq1awUHO99esBGDfl
	 75nM7BN1vPAN4FfjUpLA2Yg75fu5ncWzdizkiOhVwVAAJVnYNLaQYfSMApGao2t7aPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N9kc2Dd3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="cB/s3aZ6";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C967D606A339
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C967D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N9kc2Dd3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cB/s3aZ6
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAh3pV1509833
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:03:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	onqS0LeAZDbEFAJnCXPqKS4xPvGkuPkEbKQiU4WX+b0=; b=N9kc2Dd3KLeVwgdy
	MQs5m6oNY2Le9Xz83v6sV3x7Lp7c0kV3UW0uLpdUc3dKjIXdHTLARd9nT0xe+VDC
	LrFlwnZIItqFv1kO5qj7p6CmHQJRfbo5c3Wl1c2cCA92oC/b/rCT2gishWTv0ODg
	zIgmEejMfv4WEATF1wZQ43uxDR8rLtY6Lcx8MePBm8CnLlUWpJYYUc9IPMa1dcY0
	dKn9MizTUdv9CpETTMAmA0JwvG+exKxyCWA+pWaw9LJTtM6BQ5LT0cUV/TS/Dj4L
	7fX51NPH0TbcMcmRDdw/GaYKcABzByofH1n1PupQFWZrjvDKvpqfitxHS6aOZ/33
	AxlSrg==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje9887v0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:03:45 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2b1f60da7so107732137.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 03:03:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797246224; x=1797851024; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=onqS0LeAZDbEFAJnCXPqKS4xPvGkuPkEbKQiU4WX+b0=;
        b=cB/s3aZ6hd1WOKrxm4/0m0tPRBNrygHcNLPD5not82ZKDmaocYlK98pDXWVuU6OC8x
         sQJcOfkKynGCIwky+o00UgCJc2pIxrlTxnYDS8cc/j8HJOADrWMCUlS6q06TPGZ8pW7P
         1aoE1t5WDxMuO2SI3uxEWEOGSfEvyOq/lMlhT6fbwdhzNGuQYpeHFajtMTS80BSjCtJa
         3Nxic8qD4V6Y5mwlQzfvFpxsmII/E5m0A6zVWQm4MP2QMEqTtVNM9l/T4mzSiNuXJnAI
         7COvyv528nwSnL8wKMq0sX6h4QjF+aiAHWUVS8u1QB+buOX6bFfJti/xDJK1Cd5ygCP0
         aJxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246224; x=1797851024;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=onqS0LeAZDbEFAJnCXPqKS4xPvGkuPkEbKQiU4WX+b0=;
        b=u55iQo5uL7rpp4Sk7RjS6pITs+g93s+0MCOaQBETE0N91lVs98fwwFHIEuh7zo0mgK
         +UJdqP1lmV3U4oHslVungqnoLJVyCKmS8J8XAXcoZKFxd9yfIXeLOobwzuHPwEMBd3Kv
         mEAtKeIEY1isW8EWSr7djucTnSL0t1EUPyDDB6hQvUgsKgd7xxjq8OsXBngliBynjfCT
         ZmlfI5zmK7ThlXMEg4bSkaqK9btqW75wgvDxBLVmxAgMKdnUvJ/waTLM5tMVN1+x3nXp
         gbyowvJvIzkbYsBAIg1eu2vwOXwXWorLkdFIHkD1kBYkOaff2RTNZKsEYUSmhHP0vm5n
         W8Yg==
X-Forwarded-Encrypted: i=1; AL+hErGMnk5qUUQMZnk6ItSKP+jfn5v9lYF7NgA4c5pUvC9BrOgNNcOTSCY1uERXN7fi146Foa0cw0RDyiJS@vger.kernel.org
X-Gm-Message-State: AB4q+uEC4Wotl2bWw1lAnMHZunRNo4jhwd2M87I2fFyGhP+0V6cRl07o
	03K7bGLuEQVlT2Y2/u6vO+3qoIbvhr4+dUCGgpfAIdpkjgiYziwvpN2t5ZfTgjdZjNGyXl7ytKV
	4bCRllpz9yIeILadZC+17/88L/eCti5zwQMR/+XAxrAx1G49JiomfQtFDLKTjRiHB
X-Gm-Gg: AZFdTZdOEDUTqd+bxUm1/bUzH1u/myBG3AfvRADh9q9+UIWjNcddRMdYCW/94OU+DfD
	HJWfbxm6nzhwgwyJPYWjJpHavP40fGOBKvIa4rs0/HDn2Z5956K2wveJ/i3VHaA51izDnleaSy1
	8eunRuCmYVy/TuNYhnZQcwLAUrEh7wlWgVGz3SvbcEo0BGO2yVIzTcTrruze+3ybpCJDqfKGcXB
	ezijdXi3sBCxDnxURuP+s+up4Qfjcv7oEHRn3n9uL+RBZw9ClPuAxrOtvehC+qp9/569bHKzFQN
	M7DEc2S39X87YGrMzMzZHqLpSGA7rONbn2xni9aminEQ4h/G1zLNvBRdcrQV8PrsZnz0gLxIkN9
	Z1LuBsfgCQshs1blKmhrupZ6fQ8JlFbFdXE09MK4aiXZ5DluJ1iq+zeLcRFFVpQ43JA59Vtc=
X-Received: by 2002:a05:6122:8705:b0:5ec:b681:f4ca with SMTP id 71dfb90a1353d-5f17c9f852bmr3662375e0c.4.1797246224001;
        Mon, 14 Dec 2026 03:03:44 -0800 (PST)
X-Received: by 2002:a05:6122:8705:b0:5ec:b681:f4ca with SMTP id 71dfb90a1353d-5f17c9f852bmr3662359e0c.4.1797246223606;
        Mon, 14 Dec 2026 03:03:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601681413sm162936566b.12.2026.12.14.03.03.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:03:42 -0800 (PST)
Message-ID: <fa4ee6b0-8da6-4b24-80b4-a0185fe1291d@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:03:39 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 6/7] arm64: dts: qcom: sc7180: Add CDSP remoteproc
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Stephen Boyd <swboyd@chromium.org>, Nikita Travkin <nikita@trvn.ru>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        stable@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Vitalii Skorkin <nikroks@mainlining.org>
References: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
 <20261211-sm7125-samsung-remoteprocs-v4-6-6373edc3cf60@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-sm7125-samsung-remoteprocs-v4-6-6373edc3cf60@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b1fcd11 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=OuZLqq7tAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=Uc7zbK68glLzCzRwQ7AA:9
 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-GUID: SpEmUSoFQ3ol_KHNbHyGX269qZewnBeT
X-Proofpoint-ORIG-GUID: SpEmUSoFQ3ol_KHNbHyGX269qZewnBeT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX8TOFB1XLXnfj
 ykibKFv4XKseX41BtwwRbJ4nwSbpyGHSNq/hOUwjA+ABrDrTmA4PYBpSd1f0Aq2OP2yRFgtHLHc
 bh6oYCMyqCTPaljkLM93N8H/rTTU9xecjdYxDVsDMfgettJoV0ipIrzG/jBI4KL/6tNfM1K5hHy
 pG6mC9e2csmJLDoVpYC4Tq/z9cRArtGWpoXyoGvPw2D4ykPsWzB3k3PWK65foprN6RIVCgYGTPx
 uapuGWyhX61jf3668+anjYECHf8HgqN46nF6DV80c7Eo7BCCqJysM26OrFYj/8JiMopwhV7O+o9
 16vRoj1qkGin8RMXDlho26o4eViVgbL5dhzbIKFFvIleLABKhaeqnr0RYuTK3an0VPpV6RGEqJd
 0aEiLg7x+1n181Z6dX2c031DrJOn9CsyEf4hOc9j9Z9frUSDTBVhId+d1iURGG8HRvOQ3+a/g8j
 4T2UlcH8o2WLKCx/JJg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX8E3U9BtIZqGZ
 9ma1kLiiW7dyS/1wcl+Z4m29Onx5odUXCZ2ytfhwn9SPtfUSUZ7GHD9drY05/+G4NEIpizBNPwM
 qggMvuOP50CGmrEUnysegiQkTru/Dso=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140043

On 12/11/26 5:48 PM, Erikas Bitovtas wrote:
> From: Vitalii Skorkin <nikroks@mainlining.org>
> 
> Add SC7180 CDSP peripheral authentication service. It is fully
> compatible with the one found in SM6350.
> 
> Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
