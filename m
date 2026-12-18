Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600310;
	b=QTvkzFDLDxh7wtR6iRjHwEJpRL2Vbkhk/BIT4QRTe3up84uweEbAbZq3G81pGktkyq27
	 /VQKCTbcRBaiGB2Ms5FZSqk6ItbvY8JgxOr7IPOMdflG2w7l3EYMGJyviTcojULcphdEB
	 dxETKP1lI4IuRLTf1zs+V00X6j6wLtiS/Ek13pHtWJPkhBrQO0slNVh0oEThd0oDuT4Ug
	 fSEOt5qLeHUDjHFKcglENr8Ka4ICLN6D4KysL++yD+9naP0AYbzVcEbWKStWdzBWi9q/9
	 CamiF4wjyI47c2Tzpa9Lndxhefoy9oc2Q0sRZ9TH/sx4TISORioeShJqRSwc006jBEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600310;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zLKruGfSCkrILoZNxTzei2NMO9RrcTiEL19v7DGkWO4=;
	b=z12tJnkTxoKK1HuvJ3VORJysfttSSJjJ94koALohDEl8DkicaX5pKIUDQmRlpBmPMTPy
	 mbavtJkH249jAJ08qFoWUpnSWmdCHRG9Zxo1GaZpjicIBfiTYtI2+At/AbXIA71BcTNok
	 /FO3FXEeyeIDhlHTQbBHqsW42ChZlMpC96uB1gzvGfGAnpx+mfcxi9r/H9F61iFsvTTGR
	 Azx9Ne3yLEwvRDc+o5h7hwKXxE+PxCqJxTpTD10cJN0KkIIqNIL0BbGRjnsQIVqibQDGn
	 OkyXophHhj0H/KKMIJDk0aeYRJcyiUX03zp58BPKVamNOQfrgiNqbNX5JghuT9qgyCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AVUvFPUu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TPPjKe6R;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5E70606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:25:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5E70606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AVUvFPUu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TPPjKe6R
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfros2075049
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:25:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zLKruGfSCkrILoZNxTzei2NMO9RrcTiEL19v7DGkWO4=; b=AVUvFPUuGUA4ZFU7
	M49xngMcD4A0XbqKnpPDfq+Fj2i6zuYOKHfBbUrdNQd308LJz7oL/zuWahYQG54V
	nMjMs/K7bN0TF1wChCdvZDjMh/2CRPR3fGsgS7ygBGxkm5hTNT41on3QBuB5V1PA
	6Okb6hIpX+sxi/STrnI2/WtntuH9aKc/svJtKWH9NtF87w/GS3YSVaKmJXsq5Whz
	T5KBJsdJ8OthYKXSUef0smysblkZFNryi1Ji7H/rh4pPzqhAtDfO06Jp3KPsqkP1
	z886luKz4poIr3XGMNg4Qiai03WO8ypZ+DrCZgzLJwzqaej0Y+qvClB2lov/beci
	D9ZSpw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5ahhv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:25:08 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7dd835c9fc4so12454137.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 05:25:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797600308; x=1798205108; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zLKruGfSCkrILoZNxTzei2NMO9RrcTiEL19v7DGkWO4=;
        b=TPPjKe6Rg4tuX8G+B+lXtaOsdYcoTU1eVzT1yWR+AhOndNSPZOuv/VrVZq1g6dYsRj
         u67p78vdSyxPVXt+gtEEg/m3Wt3D9OCmiZWbjWNl2XM6km38hjPRMq1xSpi2XURHZsAe
         3PqDBiHNMw1Eko+kbjQo7LkAp+f3qXIMSSchsd7mYefNo4MEruen/nbh3nxaw/flthb5
         ciGJQJ6BnBe+sl7VE2I784+eLOav1nV5ldBABizk5OoBgbZonSdLITxQl8FdwHP5LJNM
         sFTApQi+bJRzm9AZS6AFktndSHv9KZgWZIia/gUiDp5uLg5aRpy/EX3AUPeqgto84bN7
         loFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600308; x=1798205108;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zLKruGfSCkrILoZNxTzei2NMO9RrcTiEL19v7DGkWO4=;
        b=G89LbjMtAc+bIwhZWWuJzcYj7kNHA7XNHUkFMoXR36enfPT/pt0vAtIvWWrnFZqZgo
         G7ApmBz4IDbCFgcbHpsS/vVKm/pL8Rdj92R4yncz/jxiUbe/F7fKDNRtrqGBpAEWB+1X
         6THr5HfgU2G6hvGCDgQE0+TxPLMhF1C+NTXKUo0Gc/c7A99CseDb/zcaSYpIPqlq6hTm
         zb2V6aooe960c03ksp3/sq+s50zow8T52ygy5nHETSlqL5rkRPAXWjSpH/XL8m72vaE1
         MemheFRfnb9pdFD0l7XLxXibufGUgjjbFU8nJE6FYtQK6/xcG3c4+zuQXQfh1zSGgMlo
         LAUw==
X-Forwarded-Encrypted: i=1; AL+hErFBVmBHVqa9AJoVafpzlAKtws0GVlNfIKKJgNQ2yaLpPKtsJWT+ImWugKbAt9nzHb1NplAiktIENRS4@vger.kernel.org
X-Gm-Message-State: AB4q+uHU0UJiEwlwlAPBH8vZb1jEtVV5A74Kz1WKOvoc1HmSRGrC6QUq
	yxel+mBZP1DmXtKJiNeZZr0zzbT2Oh+rTBdkoqvm2fFEN23IXocNWMm7giha1p1HNN/bLxx7l5j
	M4D2qGDmLHRVFVGYxsH/gOdVYRQzbZMCKHH4wW7kOoyn0k22+dIgdrJN2EJ41P71q
X-Gm-Gg: AZFdTZdHcq6/ngfg5VBEg2vn0wmT3GPVySeWnytO6v2OXIS6Y3Jc7X97qzXE50uw8Jx
	pecBCBAxxDFS8RxSR1Z/IBvs9Pj8/RYwGQFIRcuGkCbgaQDpzhxpB+z7t2TVsI1k9g5kfddexXQ
	vMtd7o156NdIADfqEXcVqeeL8JagY3x0O8HKHb2EaM+f5JWnXuiI6RQgSk9bdInCjIXZSrDWQq+
	/hwiU03nLiDAnJfkw6OYNO3prsvgDA6Bj85h4ealeYoSWZ/ar7UUxr3OKvJLGJtdVecBjB47v80
	/DHWKdQQw6WLOYSNBjoGysuJElP0lNFIiXD/UC7ZTFa13nvhxRyj/D8HSyJWd3sUA0TYNYlTgx4
	XRCacLx2rdkg5hdiqSKtsx0TtzRlwmtXXh3zJ0J8y7TaOqZAPxxFfSnaR00TiEb4KQN72BRJ2n3
	jBKVfGOg==
X-Received: by 2002:a67:eb5a:0:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dd6bd400e7mr2809715137.0.1797600307791;
        Fri, 18 Dec 2026 05:25:07 -0800 (PST)
X-Received: by 2002:a67:eb5a:0:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dd6bd400e7mr2809683137.0.1797600307334;
        Fri, 18 Dec 2026 05:25:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb55f0f2adsm1620486a12.32.2026.12.18.05.25.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:25:05 -0800 (PST)
Message-ID: <cc9e601e-8574-49b5-bd00-385dc5a77402@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:25:01 +0100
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
Subject: Re: [PATCH v3 4/4] arm64: dts: qcom: ipq5210: Add NSS clock
 controller node
To: Luo Jie <jie.luo@oss.qualcomm.com>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org, netdev@vger.kernel.org,
        quic_kkumarcs@quicinc.com, quic_linchen@quicinc.com,
        quic_leiwei@quicinc.com
References: <20261116-qcom_ipq5210_nsscc-v3-0-1eaf92698379@oss.qualcomm.com>
 <20261116-qcom_ipq5210_nsscc-v3-4-1eaf92698379@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261116-qcom_ipq5210_nsscc-v3-4-1eaf92698379@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX9Bq7TejKGwIv
 fQTKojOwwGZeGeqAjYzJSo5i7tkkerkV8c8mPC/ssfb0me6R1Abq77m7mTnbS7UAssX7DJisjnQ
 kbvKIYzq8VO0l3kK2INp77pntDIYxDI3Zed6IAqwWscKpfrsAkyGrTXSAeZeetsxCwMaH3vSB/O
 D8Frp35k6hm9Rc2RAVFPkKYmM/nTFT9gIqggXIpD5qD6La472kJQiGa7riHTL98vpgzQUSVM/Ag
 srWcK6QxyHyN9pPaCR/DQmZvrX3V4LlEHC64cddcqDRS9D6hYw2FBW+OWdzVuTooxLPPAxeHDIA
 SiLsCFmFEe0VOdY6fMjigYKqvj+emk/VwCNEcxNW96mXUuOnZLsdnyB5tGwpAR7iay2gIrmEO9j
 hnPL8n6Cg4n8EbNy22Tb68d3CmqYfuWIwZIf8KZGHDNUF3YAcUXimsySzOvBvLqYtajRpbQE+It
 +oC4XfDc9IWaSy5uLMQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX316H7mBe4iAq
 e0AXCWn9yks7dt+SGGwcpTuMvmyC5FL76f+2MgfpOjp54Cggzw1DQFo/Bd4SF69d1KcqZ7ihb6R
 47xwPym3nZ5M0w4IcCvICuV2qw0v8bY=
X-Proofpoint-ORIG-GUID: TyLouxZuAZ7-0NZzzF9K-ctVDK2zut68
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b253434 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=ZWAtO4WHPcvey9G0lJUA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-GUID: TyLouxZuAZ7-0NZzzF9K-ctVDK2zut68
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180053

On 11/16/26 11:19 AM, Luo Jie wrote:
> NSS clock controller provides the clocks and resets to the networking
> hardware blocks on the IPQ5210, such as PPE (Packet Process Engine) and
> the integrated EPHY.
> 
> Note that the CMN PLL output clock names are reversed with respect to the
> hardware block they actually feed: IPQ5210_PPE_CLK is wired to the NSS
> hardware block, and IPQ5210_NSS_CLK is wired to the PPE hardware block.
> Documentation is added in the DTS file to call this out and avoid
> confusion.

But is that a SoC-level confusion, i.e. are the internal connections
mislabeled, or is that just a mistake in the Linux driver?

Konrad
