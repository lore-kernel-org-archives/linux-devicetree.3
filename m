Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042247;
	b=wDo5lC7hDsGHFvfZXTjyb8J7OBitsm6M6gIpmH6ivhg91kMm8yArudNvvwd8B12Cgiik
	 Eq4a+7l3E9X3DeQNXepPoefUzYYjQRTtpNcTsuKckU1ioP8TeijtlBFarFu2Z36Y+zY+N
	 sN/BM2D16KnCA64hRPcCvmJ7z6dF+6dP1tDjj8d5qgBWaXSBZRXzVy/6zuq2UAoxYc931
	 BWA8V5V6mLOgsbQFHPrOsg9A/Z4rAraVujVnEgXGg918Z5nWVd/IjNIn58+eWnuu6xSVh
	 Hy8PdcbwxgFvHJESjzOGnw66LMj0UlU9B6EF+D7oQU+svUKeCCJ8UadMNhMnI+8Cs4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042247;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=C07kZFaZ5FL/uc0uvOaoDLdlpYOEfralB+DPM1eNRbg=;
	b=wTrw4diPsloUhntrV2mEOKsbW9Ht87Sp7HIM5/6HJCmF6GuvNdHZDfATh1Jm066VpaE8
	 qkDISmaQWlbjAdsIgKe4K5/egT6MA2HdLyTysegw/IZygrr2rLDAo2GXBtvCpDEYSw1Uh
	 OK+h4Ge25t7T5SImUu2Ho4gpY2jEKwNSLu+V9BfiM0apPL7t9mG2ofrRzE1BesOoFtoEw
	 r6mhuUhB5j2nAx8shZ6QVLkYj/tKpbAEqDHk3jXyfa8iYVCkIbezFNs4CpCuiZWDpgtIU
	 9uq9TOiWwTJiVZk1+P91o4uFLPLRAwhS4u+QJl4uGPmJpNB0cdZ3ci7G897tjDz49xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j71GO86Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Om/MazyP";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5EB0606A320
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5EB0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j71GO86Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Om/MazyP
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUAHwE81970046
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:37:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	C07kZFaZ5FL/uc0uvOaoDLdlpYOEfralB+DPM1eNRbg=; b=j71GO86YMJFpZyCC
	desQePCmD4ef9SOxdikakzow31PS6aEKbn1kub/L8d5pekLl1C0XBfc90fVNGPQe
	uVxkEcOqzjvpooDDnkaRDvoT358Y9aQKFTf+1pnQ2D38uThKk6lxedsaak/of7HS
	69ZRg/3ly2/Ijrzuo7r4gjeQMSFTSvZWzr0+ZefS0opEXkNPRc2iTucQQeGWgGD4
	CcATILMq2Gue1mHYzE4xwX39NAxUu4m04kJhja/XlRFcUDcJrRNkGfFMUlXelbXL
	kDCgxqRMP2Re0WRf7lR7x6IMS+68mHJF1I4I+aHBd07X/GbgdsH5BGoxwJHN3mk7
	RwcLZQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793ghe2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:37:25 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55b9c41fc3cso28917921cf.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 04:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796042245; x=1796647045; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C07kZFaZ5FL/uc0uvOaoDLdlpYOEfralB+DPM1eNRbg=;
        b=Om/MazyPao/ScXz2hx1PfeIHSNs4r8+47bWUlao+Qzdm1dycY5OaA7ZSxGdq54Rh4d
         Dq6aClkgZ4dOI+WiGSAzaHcbMg7NLsfaiHONzipRbxQpO21XlCS5tU0nsWyXPbnrG0Qq
         ubxM6sYB0ZJYxvgP16qsbNyOr01ehSFqv1/TuWAq2cZuPBIYmtqJyXtYU8Z1G7duFdCp
         X9hn89N9eUJDudQ7dQQzpSXiyPlgjPn49eOlKIba3uzgep5Zlpo96C3RYy3p+aDGSN4A
         oWwXhEao9Wz2gu9rFa8+xfvZqm2fGRL5F2/09ggAK/eKgPGLTM2M1EwcTw3E90hOhDkr
         bdCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042245; x=1796647045;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C07kZFaZ5FL/uc0uvOaoDLdlpYOEfralB+DPM1eNRbg=;
        b=ue+9WF/KVgGeSSQLT+ZKYeBeDMZ8QL+zwNAF3uYXo6BEZK4d1CxuQTVgq3nL1MAtma
         JL5L7kAxU+wlALUoEU5yPAxjIOF56zat95Pb/3GtCKACUu/hrR3dOSNIa3L3ELXfwzEq
         59ag9S6KWsg6jSbS2cO/1Z31PGrjylqLBiRVYlCntNiCcNe6mtHskx5r/ErRjJFBOFse
         JzEbvT0FhJNMxjJWig/91sQy0E2sE5FLS9kM6BwynrZSispCf0REHFyGJDxJ8X4Jvr1T
         U1BcWtuWKYlfW6av0etSr+RdtQT7B37wu0fZaGyBKcNGjJfjdw4dKbmQ5GMazHDenbxM
         lcRA==
X-Forwarded-Encrypted: i=1; AL+hErHf2Ig69IfsBESrSF0pWifmgTy77RP2YKTG9bVAlhWEWvwNP0uA1omkaerG9oHu11IqHnxsQkJQ8GMe@vger.kernel.org
X-Gm-Message-State: APuU4Z92dnY4W1lxvIRjZMSs2LqHFDV0wbRCWaWdAvcOdzijPncHR32K
	FoWoQ8XYaa7Cyads1iPs8fq29DcmBPZZA9UHu9rmq6nOGTYOxCtyW76m/0MXjZ+DcfyrC7myWDD
	WhpfAjm6iVh9t6zHR7EsVnyVvwDUFGd6gHIC1sZKerC37WK4pUiJZwuo9PBtkPdZn6599Uj6f
X-Gm-Gg: AZFdTZcNexAaD8ZNgRGKpSTaE4zGd0jl/AV8S9EuHKY0YtWE/zb3gyoelwuOm5TKcfM
	Y0ShO0+IMMm8/lJ7gdkMWI7JCAh5Gubd9L0CU4A3EuKyBAGd+KtgbEnAUUqIGox3rIywHDbEDKu
	C8jkULJWeEcupyzGzEYsTrF6Wu0W7UC27fcJ9PcgNXcyw0EOpJj8rtjDJyt/sat48ZtIbCAYslr
	kW+iRx/jzPiGKFLeKbSmtpWeIjExPWmA2nvMGX0VVaVH9Ln8AYHXHRcYIO9iVMaz4dOliyqSTtW
	AIH4GaShomoGeSdXSlr13xR3Q8S4kUj08qrWH3/IjsWhfeYp1wxSDgM8f+428Q3K0DAEjtpyLPs
	wqOzqN6EXOJH2jIWBZaBg9jo7hK6uswC0n9sFnwWjCDikt9TFaHpM4p0ui07M8jix2W+qmoY=
X-Received: by 2002:a05:6214:4343:b0:921:7a0b:8c4c with SMTP id 6a1803df08f44-9217b19b4afmr450462416d6.1.1796042244973;
        Mon, 30 Nov 2026 04:37:24 -0800 (PST)
X-Received: by 2002:a05:6214:4343:b0:921:7a0b:8c4c with SMTP id 6a1803df08f44-9217b19b4afmr450461886d6.1.1796042244586;
        Mon, 30 Nov 2026 04:37:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae805751f4sm87326961fa.40.2026.11.30.04.37.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:37:23 -0800 (PST)
Message-ID: <8de59ddd-c797-4b34-886b-a76bece2e2c1@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:37:20 +0100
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
Subject: Re: [PATCH V2 2/3] arm64: dts: qcom: lemans: Add CQE register region
 for SDHC
To: Monish Chunara <monish.chunara@oss.qualcomm.com>, andersson@kernel.org,
        dmitry.baryshkov@oss.qualcomm.com, konradybcio@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        mani@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, sarthak.garg@oss.qualcomm.com,
        pradeep.pragallapati@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        shiraz.hashim@oss.qualcomm.com
References: <20261125082055.488583-1-monish.chunara@oss.qualcomm.com>
 <20261125082055.488583-3-monish.chunara@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125082055.488583-3-monish.chunara@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX2pgFoOFCkrsR
 UC23hwmWaCIlyeeUMZCEyEhXIQchCObWZFftIszdqoywcRUL2fFgjw7d5WByMAEoa35bJPdmdhC
 nJxVbcOR5LIL8dISG+SzSCuMGkwzXKM=
X-Proofpoint-ORIG-GUID: sgUBvo9iNJ-8MWykPXmuQuNr3pTRzvKF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX8SZvTHNm8euJ
 SjK3hCwrlsAlVJeR243ClL73VqOwOA0a6b4hZJCCgr+SQ41C+B0IUsUqYqOLb70Erl/b3ZAtkP6
 9xvxa++gwTGabhftU9zJzH1JAGa0PNR8JxeV9PB0m6WrgWN+TpUu+FEtBEfvOKpRKD08TXQTAVE
 xQtHTf3eCet6c6rnFgYprDbip2fYnHhQ85ZP3zfuFWhOozZzmb31aszgSnnrRVqJ/yQw3/31owu
 8ei1J1AFE9BoWKd4qlOO+Xb5xdzd6r1kgAKkBRKs/nASpn8+1MEdbubz7v5s4Qhomx3Gk2Y37Az
 C4Q+6C5/nZESTG8DAbc3BUna8Uo4TDrFUb+2RlxNKPu49wULnfDHL8Tr0l+P3EFReXmLZ8a8VPi
 hp8kcMrddkioaW0arUhw7iqSUYB15k+KxuPn89hWCcYHChk3HMdiF2/fdI7xw9DTcfJ1c5Xdty8
 D0mn0tB5b1eWVXLdYtA==
X-Proofpoint-GUID: sgUBvo9iNJ-8MWykPXmuQuNr3pTRzvKF
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0d6e05 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=x4N_RB_AA9w6VKicjzwA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300050

On 11/25/26 9:20 AM, Monish Chunara wrote:
> The SDHC controller on Lemans has a Command Queue Engine (CQE) whose
> registers sit in a separate region after the host controller registers.
> Describe this region in the sdhc node, along with matching reg-names, so
> the sdhci-msm driver can map it and enable command queuing support for
> eMMC.
> 
> The controller also needs the XO clock as a reference for its internal
> logic. Add RPMH_CXO_CLK as the "xo" clock for this purpose.
> 
> Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
> ---

Needs 'Fixes:'

Konrad
