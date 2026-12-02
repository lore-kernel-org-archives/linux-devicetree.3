Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199182;
	b=4U/JK4o74wHENNzgzeO/cSj3EaJhbyiAE7hvDXj/9xfs0cG/OEj1FIRbeT5WTNxYP6P6
	 6VoBsd8ZPkeLq++MRVdfcY1wvjdoXjh6TCS9hn36dHpbPKWWi3l74G/zTuUGZzSFZMphJ
	 PQFac7m1JYiw7eg5aYIOZj8kmK8pgfM1+r9wSEHAgNHpw8EDbCLG0zIOmXnL8LlffEzeD
	 YPuAveIS1mi1GqNcrriRnarJfVmskhUkZftvVrQfTBqzfUEhAXbgzM/ZueRY4g2kdHtQE
	 IBKS2l2qFsE63hEDAI4wjYoa77Nk0UGDcDrH+X+zKanCjAtxlk21z3HEs7TD+PMCl7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199182;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=esHBfF6NQraPnjlW+NwAj6Apq8c2uTfPKdcmKsk296k=;
	b=Is5Eo9tVMLdi0Xzet5HHtlkVJTcj1i3bZqNUHJSst4CwEDq5I2N3mKC5941eXA/PFQAO
	 B7Q74tHtYXWyUBYvU+D/D2/vWhpzPbxSKVSto9DfwHyb8kpfaL3BkQxCDYK8InBME9giL
	 dTBosxrEK5yZ5s/7RjJd1VL/iBD+yNB0rD0mVgUhTAz54UKVDCE8pnN1/8zMwkSea+RBx
	 xp0oB4xxGBgXdHtrGSu3dELvlRraeFwLA0JjSF1eucXYw6zEn0Na2Y4G2i/SFuS4HFIKn
	 bmoJTzMALXrHlWgNkw3YmzYnGKcX2pXTUlccqAfdZTDX9ooHggWha8QWyTbZtJcVJXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b019weUv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jc1M917E;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7662B606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 08:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7662B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b019weUv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jc1M917E
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p0co267771
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 08:13:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	esHBfF6NQraPnjlW+NwAj6Apq8c2uTfPKdcmKsk296k=; b=b019weUvoirnqbyZ
	KArXCeykTWOLrv4XUnMG4YGY324NNqqpvCCoL8Xt4HZRI8u2eEazf3tDO0ikQnPB
	FENE2phpKVRGh7CClle/T0nqjIrEhuzoiNhcpHQWt2S5z9Rxa6zRm4ydV5Ccg6O6
	pDjouf523fRCkWyWcPtL9PR+5YzDNE1C4tOu3ZJtzMtGpRSu27TCzL4vO4vdlVEU
	6gQbDmnR4BTAbQBoNtdzJ7kADVEli6iXqa3Kbcc8kenALGMlACS7oQBKZ9bSCd1E
	OGshrmZMpEtfNiMKW43fLQYu32YoFAif945dyAqgoPuCiB1OhEnY0oGHicX19u6W
	bEsG0A==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3ax2we4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 08:13:01 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd3b9e70f88so7956807a12.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 00:13:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796199181; x=1796803981; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=esHBfF6NQraPnjlW+NwAj6Apq8c2uTfPKdcmKsk296k=;
        b=jc1M917ERB4O36Wr0s7BXuSKrxoMZBDB56NwsbmR3x/s+w1M2/+wFVcvq+j6G9Bctd
         uecPntTjt4Z7bbyYQBWnDfP+1NWBozj1G2J0r6sBAE3JDNTdBarq3JJWC3hRKbcUe+34
         dlSGe+XBkhYALqQcIod/KCaEV2QhwWTNSMqh6Q86Gd9NROntga57KznL1tCVICIjCwbg
         nj1wpKELLaazoaoo+cLo7sb0bFbfmriJwMJsqk/i2dOBdgnz3KIYKDofM7lvjC8wiD2u
         VnievZxgwIR3q55iqWm5wz9cscjerrWyY4vzIh9yHe8aRnX+FutIPVQsvuqVYtZMZ2nZ
         UTPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199181; x=1796803981;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=esHBfF6NQraPnjlW+NwAj6Apq8c2uTfPKdcmKsk296k=;
        b=hc01JuyceBPj5i9IiQxpOvY2HAsGbEN2BLgZ0g/WhNGHIfwITrgIG0TYiE9CIHwO0h
         s/hsLxF7y9U1LiQTgkNm2ZDIW8mkdD2+VXvmUTKWez9h+IdlQ2bjTx4uj3HRY4Is5g5r
         entFaSNOeMqV3+5UoGGUC5asn3XKve20f6tMQmZQCX+CJE6chLSY5Ec7dgsulhoBBMN0
         /GPErNnMQ4A9buai3CjiulQ687D+c+Q7iDIgcmM/rFcIqTy84/jk1+DEsLdsyvO7xaNc
         oaNO5wMZFgvP8dDATJWzzEi8BsWkLp2iC8JCKu2kUrXY85oDkwi789FqjUq5Xa/6f0wj
         pvMw==
X-Forwarded-Encrypted: i=1; AL+hErEDfTmGLblx7QLY7Iicxxg8oDFkJhyzPwIup8PBRUsC+EOOAoi0xF78243p5YxAoBthVXRSbftRwh5m@vger.kernel.org
X-Gm-Message-State: APuU4Z+p4TGMHe31mgkuKATePvTSYfWFz3dzesLqUYLtOgGHZhtCyVFB
	Qgw8SvvMA2Fhx+4Tyk4MKu2vLLsLISyX/kduUD4VKThgwbUaFh/H8PS8Jd3aTDf/C/uL8gSTG6A
	3QY8ddoalFBxHpni05QB/BKPjk3bje63WmaDeUsoKeKMFd/AfQau8GZALeti9MmBq
X-Gm-Gg: AZFdTZdVzbP7GW3SjYHLQF5xLHXBshmw5Dxun3MMPwcThXp2UMoldJ3UOLzitGgIlBl
	XOOfj3pjgQuRfQMxn1fijIy/xvYthkmvUPc+XDrw/hWSYEo73SV1lbaf76Fhk8hYrkaeCDToQCg
	KL0aoZ6HEGMUM41DNgjjTXZs/r7GKixfg6zz4CCq5ukYw3hARX90Y/m6bg2Ga04WsD+uWJTa8y9
	5E6QLIU/OL11vV1t54NKC53HmlwOrY6rUZZrDiVisy5jaf7Wb/zczvDXjzN4E+RA/mOctQatyWX
	qlX1BhsPtwPx9pIZhDKAoQTcq05ucMOEO9J3zmSAAfrNCupczP7565REVR1/FQoWVQO5FZGdFgV
	Io7PVjq2P1QWgk0d0qFgJI0yLwI39Ite0TdeLd11enu+LV0aYK7AahO4md8G0dXCYncP650Iv1Y
	mW
X-Received: by 2002:a05:6300:614a:b0:3fb:5869:81f3 with SMTP id adf61e73a8af0-4014ca44550mr45151383637.25.1796199180995;
        Wed, 02 Dec 2026 00:13:00 -0800 (PST)
X-Received: by 2002:a05:6300:614a:b0:3fb:5869:81f3 with SMTP id adf61e73a8af0-4014ca44550mr45151368637.25.1796199180584;
        Wed, 02 Dec 2026 00:13:00 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm21135607b3a.14.2026.12.02.00.12.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 00:13:00 -0800 (PST)
Message-ID: <e9b28e74-660f-418a-a71c-0841cc096646@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:42:54 +0530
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
Subject: Re: [PATCH v4 2/5] phy: qcom-mipi-csi2: Make OPP table optional
To: Bryan O'Donoghue <bod@kernel.org>,
        Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        gjorgji.rosikopulos@oss.qualcomm.com,
        hariram.purushothaman@oss.qualcomm.com, akapatra@quicinc.com,
        jigarkumar.zala@oss.qualcomm.com, linux-phy@lists.infradead.org,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Suresh Vankadara <svankada@qti.qualcomm.com>
References: <20261201210207.1049452-1-anusha.nandi@oss.qualcomm.com>
 <CEfsiZFUiloKILrW63RgsDfwprRErwejn7pqfQvljSDMB2Gd7W_3-lwJciZwouH_pie9mj0TruYa-i_WuMw5Tw==@protonmail.internalid>
 <20261201210207.1049452-3-anusha.nandi@oss.qualcomm.com>
 <84c49f80-d7b2-40ba-bd39-ec209a1c431d@kernel.org>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <84c49f80-d7b2-40ba-bd39-ec209a1c431d@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfX7Sc6/1zRL26O
 +7O8/ulDex5CcJH9HtcNEYj6avJK24BHECJxlNBg/WzNhu1zvek6IvvT+sZHWmeIXMYepc2eYus
 EC4/MMtNGx7lvlFltG4Q6oZAFF9NUS0=
X-Authority-Analysis: v=2.4 cv=J5s/fwnS c=1 sm=1 tr=0 ts=6b0fd30d cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=uMP0J9TOaaoaFXW3yGkA:9 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-GUID: FwvyhrorRwOvWU9U_eJD9D0k2bwiWCRv
X-Proofpoint-ORIG-GUID: FwvyhrorRwOvWU9U_eJD9D0k2bwiWCRv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfXxCNwmnNlyjGs
 NywHs6ua9GEBVlmJb1RlUjt3GEiC59UKxt3OU7wxjd4nTH/TEpWMLvi2D5vDXga7cQ0o6u9c95z
 dSePg+7qz2OqDeB2ayJ//8vameZVGj0lfGcJUDLUGstfMrwU+ljC+C/vLncMC//CQNV3CXU2BiR
 oygAZvJ5/9ZLoVQRcX7kYSWlYzMdXvmf0iizY+o6yJQa4t/RnfgoVwePt5AVQvDHTNefTZD3v5h
 G2cokElcv71C0SDCM08zT1+Cuq0LCspvn5yvIO8XhG2VKmqGD/g9ZlQC5mH8Yh1m3EYkKLWfklS
 krAQmWMYUQh5auL0eyiPr0xlCzDybpxDTjhgBp+L7DX9VJ4o0gcrIRQtVZ04ygo06WcLs+rmfWO
 vIAhhnCJ4IAjIprq2poFbhoqMtmz3B/xGbTAyFoe6NjLwsUO+4R3GwLtUd3GqlvvT0oXc6UpH/L
 /7grK+LBPVuQ9iAncQg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 spamscore=0 clxscore=1015 bulkscore=0
 malwarescore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020032



On 02-12-2026 10:25, Bryan O'Donoghue wrote:
>> Not every SoC the generic MIPI CSI2 PHY driver supports needs an OPP
>> table: a CSIPHY with only a single, unscaled power-domain has no
>> performance state to vote on, so running its "core" clock through
>> the OPP framework buys nothing over a plain clk_set_rate(). Add a
>> no_opp flag to struct mipi_csi2phy_soc_cfg and skip
>> devm_pm_opp_set_clkname()/devm_pm_opp_of_add_table() in probe() and
>> the OPP/performance-state handling in
>> phy_qcom_mipi_csi2_set_clock_rates() when it's set, falling back to
>> clk_round_rate()/clk_set_rate() on the timer clock only.
> 
> There should definitely be a CX and MX rail for this hardware.

I checked: Lemans has both MXC and MMCX rails.
-- 
Regards,
Nihal Kumar Gupta

