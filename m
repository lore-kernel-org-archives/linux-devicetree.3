Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422119;
	b=UMt7SLPfc5VVn1YalEAoI/GPbZ89xKatvVyo6WOUiiPJw+2AOhoBjwlp+zXUx4vUp0Rm
	 dZ3sqCZj8F2lMCszdKsV7+s6JZPimQ4yUkdvu1nzAmm8QQUOv8qRdPYD348NXDYGbgeje
	 zLyBCHPxfD4xvQ3p+Pe/nh11Ke04fLhmMA3e0ez+6PYoPBvE/p3XpMUa/bk/mpUWWNdBb
	 EkpPLkmD2TcFD/+ZnuBUMGFFrzeyaZ4RHPFsvhe3+JRXyJEsE9bDDBBX92FSGet/g5TcX
	 yqmrKKIULFFcBG79K1EZDTCvkrM/++El17Du5tiZpOavisq0sPsA1wqAJYNv7743JmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422119;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ri8SbrHT3vODJ+YppPJpLuxVDRcDl7L1Y7yw1Bb/QZM=;
	b=b1ryqUbOy1ud5bWxckdAAodINQGrN6Mba1DmaWrl5oxk8u3WcI9btsjHPHXTzogsECI4
	 d6SwWVi2jH09qXEVoOHDfg+xVFZe2uc/H7LtQXHjN4YjxtQEmosqyJkGXlcxo2gxH+AVS
	 3lCDOSgKr3e4XULhdoVLrraEriIKN68W24sflxKuQjapglUxW32wh2d9UNW90/FTf8/PR
	 lQYdoItLdJFU6QXnifWQxRIQ+knQ4iWsSX5TAeE35OzfTDVf79W9mMZyw48PxSJVG5aUL
	 2X/p2bJLRY952PVY+QhqngDd4VXDw8G54yBcQAADnwJNQlaOryAzN6h6EHB1OcG7KPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h66qhqgW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DQcAFYNG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4029D606A32D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:55:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4029D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h66qhqgW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DQcAFYNG
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbhn2900188
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:55:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ri8SbrHT3vODJ+YppPJpLuxVDRcDl7L1Y7yw1Bb/QZM=; b=h66qhqgWzuSY+WgV
	3K/ha9d/w6xgA2Ga/dfozYZWe3N2QSqRx+5bx00CQq5LIwOe9Kop/gEqwdmzciOa
	JY+Ff3MEDswVkgtm04nkbkRH5zTjh0jJG7+WayHRZFYUsR/+CR5Ql6QbCsxPNwlD
	i1c1t/RnnlhvbJw/c636kGT3BRxN8PPz8MYE5X6QIVEhEeJqJ5QOUvMB7A19po4g
	hOSLRI4lPZCeGWiKbQxexLiCpcZdjI6yscc+mlHNtRAmZYgczyPdvpqNGTu80DB7
	Y5xcKZvyL4c81zQdSZXHrtUI/h7oeU76p1zEZnZ9uFTWyg6s0QRJO92onWsLHG/H
	rUw5Wg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1snss-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:55:18 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94cb06009daso32380385a.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:55:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797422117; x=1798026917; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ri8SbrHT3vODJ+YppPJpLuxVDRcDl7L1Y7yw1Bb/QZM=;
        b=DQcAFYNGj/im9S5MJ8x+a+JetAYm7x0yMvonKN7PP1N2qLu1WNkUXb1FAB9bsaxzQt
         ZK68TVnhBvVOa0qDPLhfu7ERKSzQ7Us9YnCOqBK18OwkTJscmT3eDdV+XYTpH3jUnHGc
         m2GMmbno59daamwot6Gr0Q8lDWMERcIbKsVCTxfHpcBsdcozuUZjZqfE9kbLsA13/zFX
         9ZSTK0bMtBZwZWajaU0kBqmBAwBCijZk3QIzJvWvKSTWFXGmndG8S/rt3NwGz/8ca9eE
         zAvDkkdjCAue5+ClsaE1Jd1wMsC6/UZJGlY5t3aZpCqgXOjfDXLr6lA4yJ68wESxw++t
         GeHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422117; x=1798026917;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ri8SbrHT3vODJ+YppPJpLuxVDRcDl7L1Y7yw1Bb/QZM=;
        b=bzVwXxDcx2/Mu4dILHBinHx4CmvAHPP1kTsPeycbCs47cJDtNpFKs1zgXCDD6C+coX
         1oYG44vOONC+5GkVcl19eDVDKvREtR+zBqTF4quk60ZqdwmXmXO3wI4QQQrkkNLeRX/u
         dcKDgJKpWIbFJiiHs1/j1CCIRFfMhNYM0ESPcFAAAW7HLvzQmDy8mQBPkNmNvTAqzAPF
         eDkLrMjvy5dV1nkmYo2beLRwX5xsOYq5za1nljJLJ5cLJqKF3f93ymWcbajgksgXPTGE
         t3zFVHSERBOCELhm/M3zXs/4xIjH0looR6+KlLwLLMmF1Yn1hJTt6PtRfl7nxGaO96tZ
         6e4A==
X-Forwarded-Encrypted: i=1; AL+hErEzEZ1YFnsKChzsHFL61zFP/c+QJt2lILW3IWXB/TB+oqUnVkecGtOJAYdVgGYcbPoQjKaasjAt1uLv@vger.kernel.org
X-Gm-Message-State: AB4q+uHQU4MUC1ZkpthAFYnHhn4K6DymUQUlHpDP2yVZ0nUB/RVX3Pyp
	IBsCFW57bthAvPixC2IaJXh5/b6nxznZyZwn5d0LUCNuL0dMcuRf69Dy2c+F8aKJu9qk93FWj51
	++dxqshh80dFuwNfsYpYMq5VHj4SlagO4tVREUebee0M2wMYjPsXOtodYY9ziDWqk
X-Gm-Gg: AZFdTZfv1ons1KpthNXHfB/gTm+nPStyyOhHYilKiU5IXEGZh7ODx0uydW5Rof+fC7H
	qDDY0R6OW1SFLnEs3JO8+9AdjNI/MVRuOci1I+22D1u8PccIWflWTeZrBUISGO+gU+vY8wf5U4z
	pAoc8nIQYQ8cE6YPiUSa3xEUrwkpKdHsiloSaqLXus9mf0/86yMPcpVYrB9fL5w96Sz1Ymqs56F
	qmrjmPpb6GgBJtXl/ITz83S+mp8L/ysKWronABf2ABt3RAYpGzaWJ+KoZhy/iIT8qw9hMnxCVCi
	1QWpSDyhlNy2bhY4UvLen51qOsPOdeHTa/kuFXZebpwDjuuJBmOKCC/8Qm6G5a3TVIEyhkeW8bd
	T3lvEyT8rcHLYSnwG8SKZ2gadXcb7V1WGmqAip4jgpNrr8wVbBTLyRsbW/wpsx8QHpsT+VXVk7A
	OHas1yww==
X-Received: by 2002:a05:620a:a8c5:10b0:94a:ff6b:335e with SMTP id af79cd13be357-94d437f4151mr379943785a.2.1797422117263;
        Wed, 16 Dec 2026 03:55:17 -0800 (PST)
X-Received: by 2002:a05:620a:a8c5:10b0:94a:ff6b:335e with SMTP id af79cd13be357-94d437f4151mr379939285a.2.1797422116627;
        Wed, 16 Dec 2026 03:55:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d7f8bsm1654724a12.31.2026.12.16.03.55.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:55:15 -0800 (PST)
Message-ID: <c9317bdf-c2e6-42ea-874c-aa7bb989fa46@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:55:12 +0100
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
Subject: Re: [PATCH v3 3/3] arm64: dts: qcom: add Monaco Draco EVK board
To: Karthik S <karthik.s@oss.qualcomm.com>,
        Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Khalid Faisal Ansari <khalid.ansari@oss.qualcomm.com>,
        Dipa Mantre <dipa.mantre@oss.qualcomm.com>,
        Sravani Tella <tella@hu-tella-hyd.qualcomm.com>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>,
        Ajinkya Inchure <ainchure@qti.qualcomm.com>
References: <20261126-monaco-draco-v3-0-0b603afa1328@oss.qualcomm.com>
 <20261126-monaco-draco-v3-3-0b603afa1328@oss.qualcomm.com>
 <5826e50d-d1ce-486f-a3ea-9310ea660b4e@oss.qualcomm.com>
 <13afecce-9f5f-498d-b820-9e3ee0546759@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <13afecce-9f5f-498d-b820-9e3ee0546759@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX85/mpiMwWLEM
 stBI6ilx3aoiDBaCt6e4qne6a0IbTyIcz36DkrIgc8OKsL/zg5+4gkzMhqa0rmOuHeKvSeJVWsw
 l1JxWZWG5y7iVOvljOb0mKuMuUSn9w21wionvnxizpQf2ZZoXnm+U8MxWB6Mqn0DIaMUroYPF2/
 bhJcvfcyJ63nU8kwmjNwW3YgtlPBVImSpHhXo21aNOzxIV17l3YHl0C3C+K53XI0ebfDugaoO5N
 yoVPiiOttZDYtO6h6yCrthoxghl8Up0hZv9Hjh9yGceHxyXrbshVcwuym9cM85mSFzjJqGdW+NC
 XVXv2hlOnVDoqv2OJGxz2sftedu1uIZV85gyF7Raxc17wUDHYtL7jUG8lbBRfGjetnpIwnWW+xu
 4ZA/QutbOODXryoG9dakek7xbmmwAijaJekN3fJ2KH8YXFm2IpXkYFSJ5DTSF0hPbMtAqucDTpW
 eU3+MMWEM9DFlsm6GNg==
X-Proofpoint-ORIG-GUID: yy6LcnfMxoW2o20mmqmLO9ywulCLEDjf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfXzQhZzJeCXS7r
 cnq9hFk+EJH9f+DTvtgZYapjqVLeiEKWnKln4tOQdUi2vndhy5FdeGt2FO23yea+9yuw5mVlKjz
 l7yapGNveFvVtVO+G8QruWgfm0s1ZOw=
X-Proofpoint-GUID: yy6LcnfMxoW2o20mmqmLO9ywulCLEDjf
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b227c26 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=qgzyzCSUDnQUnFa6LEMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

On 12/15/26 12:11 PM, Karthik S wrote:
> 
> 
> On 12/3/2026 5:57 PM, Konrad Dybcio wrote:
> 
> Hi Konrad,
> 
>> [...]
>>
>>> +    sound {
>>> +        compatible = "qcom,qcs8300-draco-sndcard";
>>> +        model = "MONACO_DRACO_EVK";
>>> +        pinctrl-names = "default";
>>> +        pinctrl-0 = <&mi2s_mclk_a>, <&mi2s2_data0>, <&mi2s2_data1>,
>>> +                <&mi2s2_sck>, <&mi2s2_ws>;
>> property-n
>> property-names
>>
>> in this order, file-wide, please
> 
> sure will fix order as mentioned above, across the file
> 
>>
>> [...]
>>
>>> +&soc {
>>> +    lpass_va_macro: codec@33F0000 {
>>> +        compatible = "qcom,sc7280-lpass-va-macro";
>>> +        reg = <0 0x33F0000 0 0x1000>;
>> I am not reviewing this further.
> 
> codec@33F0000 will be changed to codec@33f0000
> [reg = <0 0x33F0000 0 0x1000>] will be fixed to use 0x0
> lpass_tlmm node will also be fixed to referencially redefine rather then overwrite

No, you missed the point. a board DT must not define hardware that
belongs to the SoC - that belongs in monaco.dtsi. The board DT
should only enable (and perhaps add some specific wiring).

+ you must use a SoC-specific compatible. If the hardware is
perfectly identical between kodiak and monaco (which I doubt it
is), you still need to introduce a fallback compatible in
dt-bindings

Konrad
