Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856355;
	b=WHuGGZ31jvawCrG5lEF+rh8tKkZ4tLvsO3XYzDrxnXH9nR+rK/u8P57ExJ//Q35JNspA
	 gu1nV5dXvW1r+2z7zNAVeiiTxoXTuQBqBaWN5ZPInNIvHsgMVZVDdyBlw3MSDGr1nLUWO
	 zkz5aYzEC1xsNFKGjtmSWZ0c9VjeqRxuRsau6aiFhhhsxciJes6OI5EKoLtRAGn2UZUDs
	 LpXaIaJFFWlw9jw1kuCQe8nNoORm9LkUKudLC+z2de8NEXb/wmLtkGnNBGq2kfuCqshPv
	 2ONv7lgQ4XZcoBbucuEH8kRz6gy6jGreUyqwCaLvOR+04IgtKrbibR33DI6f/l068fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856355;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ftkyeCXcKTyX1z/gQsdmpTFVy0/51ZCjV9bgvKWgLTE=;
	b=SWCYwsMLQ5+ToiuzL3pDEQxA8XVXSG8lq5LbIWBwkCo4+f5rFcH1CMiyMjru5A7rp5xY
	 dBrGhJF8+jtcpXwvQzxtst5+jMnzMrM3yYB+oGMKATPDApt0r4ozaU7Gd+HbgmrsNFeFa
	 VOCJcsJEFQBjr02Wvxw3t2VoV5zJycTXIRhBQWRa6QpItJVYAFGFamBfI0bCCFA797YEt
	 nJw4jz2w1ZFgQcfaPJnIJ2fAdGtP8QSYJx8QugSOTV5bNRubq7gsaqZBGUzXpqS5NqKhL
	 WYvw79J479XQzp1yuL4hqQw+aG7ruqsmJKzcJRUd0Vn5AjHU/s0SUTQWjhU57b9d5Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Dt/FVnuG";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WnY73Hww;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF4D606A334
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDF4D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dt/FVnuG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WnY73Hww
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV9Q51036794
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:32:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ftkyeCXcKTyX1z/gQsdmpTFVy0/51ZCjV9bgvKWgLTE=; b=Dt/FVnuG/iup11OU
	hcxrBmu+j7ZWW9p7/nKwftRaG7lDHoq4fY+jMJlaaX9wVolXv1+51DnQff+19NMw
	udlctOjHwPxuuVzFpDNvppGP8nrjNEenzbXBr4kSvWEbLC/xSKLOZmmqOOKCcDgS
	QdVmKfj10/STW+qzPoZzmc46SJdluwZLhhOpMcEsvxwsHh75pdwpP3L0opgzBKE7
	iQbzkuSgt7cJtQGWf4bat4L0bHKmp3vJRQRR8uAhz2XwV5s0RDYWTblF4bFalxj4
	3PogfhwzOtkOJeVgCM2x3duIjHgXiGvvm5ANaqUsz6hIcJma6gvwuARYeKBad+vj
	bKx35Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rh671-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:32:34 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b08c7a969so104684685a.3
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 04:32:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797856353; x=1798461153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ftkyeCXcKTyX1z/gQsdmpTFVy0/51ZCjV9bgvKWgLTE=;
        b=WnY73Hww6gSmXV1pBLLRIAnIpjTj4zFWBqar+vm6Trhp63dyhditNkhMnOIIaqkBUp
         /aBv1rJke4jSIfdkvr5YrHnHmuckA5nLHspV9CU9ICIHZFwqcQxluS1kgy3Zcl1McZLV
         8dWj4UiGhal/7Jj/0kgW47mng7SLQZGQG0Dd6fOnTYRdVVtXrgUolV6NypEzGcRFBHZx
         MyV2Qjazur4oX8RU3avA+8ggqvj63+EUO0z0VwwWTNE2UZ143hNRY8XXnbYDQvucvqqX
         rBy1Uz3wdSE7byCK0QiKgVWQteo4ycm5Ic1DmewXh7uegJGpFC9Fidz2GYSW/lA7Vjth
         wYcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856353; x=1798461153;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ftkyeCXcKTyX1z/gQsdmpTFVy0/51ZCjV9bgvKWgLTE=;
        b=ekuw1fQk3Ov2LiV5GWoS2D51XXHgq+r9P5wyuFAeAcgjk8SKskG6YDOR2LhRfjbaSm
         9Uru7MF9XX83V68Ld8VM0Thi7Mytq4A335d1LvkrI7tsWmdajLb7imC4V17vYsMvKWFS
         7spYPY9bI0hchtdapiRZQw9KkUt+E4+QU6tuOwB6uqu/w6ZmcFXG+2p1EOBbH/1Y6wp5
         VpnQCuzQUZFPzTbO+ztLUUZubm/0VshtfZ+HuO8YIbvurMDFffXPVK/gXE6jPjGgezUS
         5w3efEISB54qH05k+hshh/QYLJSO843HDR1L3gtgBvoYHlawscMEBQ/X9uQerPz6Un8k
         23xA==
X-Forwarded-Encrypted: i=1; AL+hErHtdjDYbKO/tMaU4jUiaPxLBBZITTeuXv6XpMH5P38HOW9X8/QsL5WOM6k56V3z8s+l0E19lrdta0Fl@vger.kernel.org
X-Gm-Message-State: AB4q+uFbBHGSJm1AJtadh0SM3Q03rSTITSw1WCn7YaT9g2lnoMvOPYVN
	OPNZG5FWSx4ALGnjSTX/kO8T8s4AX1inIiGH/iuNRpR85mMHEYxLwBiuG4mfQEbMKDZDX82AiWG
	efOGlAinfkOha1N5ujqw+UM46eiEsXzNB0A3ZvqNvfrKajPGBZl4OVnVhNJLOopzs
X-Gm-Gg: AZFdTZfOQgyempsX3MiPyREu77Rc1Wjp3jjIjnXZEbkQWcnlW5vPXYHd6+35mEgihVA
	jgkoZ0OlVcXme4p7+6jLUIlSEHoVd+oYBaIP/wyqLehSmKBGE/dgLdl8OqTS5BOv6tg31yYnNGm
	MYnu8PgTJXiI71qF04B3UwL7r1C6QE6a+em5wlRIAsiIO+hySUXZzuAuC3OR7iwH6jUdJQEVysl
	QyjCKs9nqxq1a0CIHKjWFhHqEQjKBTf1vGe8M5pr2GTztajiglFcnc4D6bBRseHD7rvbREDqGEh
	6uW6SNr6S6Aq76pu7Ns6Rr2wcIotGfiFFh9N6O9GXz5/XA29W/rTk2SXGTBlYrxPDkQdIxFNY8E
	jCKUM0saaTtaRwTMZqlxFyzhXwGkV05Yztw83fXsVW5t8GrEZgZsArVzFx342Hf9yz57nTBj4V5
	rwBtiNlA==
X-Received: by 2002:a05:622a:5d0c:b0:560:79c9:dfef with SMTP id d75a77b69052e-56079c9e180mr81145081cf.2.1797856352920;
        Mon, 21 Dec 2026 04:32:32 -0800 (PST)
X-Received: by 2002:a05:622a:5d0c:b0:560:79c9:dfef with SMTP id d75a77b69052e-56079c9e180mr81144421cf.2.1797856352338;
        Mon, 21 Dec 2026 04:32:32 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f32f0sm172541066b.45.2026.12.21.04.32.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:32:31 -0800 (PST)
Message-ID: <f5b268dc-f88b-477d-b53d-4ab1d4a94a74@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:32:27 +0100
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
Subject: Re: [PATCH 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
To: Luca Weiss <luca.weiss@fairphone.com>, Lee Jones <lee@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
 <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
 <d415e1dd-831a-422c-bfb2-e0d3757e1955@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <d415e1dd-831a-422c-bfb2-e0d3757e1955@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX7bbWMqcfXHOo
 89HU55tIlymNpNiq5oYJWYU3YZX3wQfJq1SDtUfedTFUtQ4GityELp+I6zCZ2atqQ0JLkqlHFkN
 MWTvJNsiVMgSBxKTnqinCcwuzuh9Ae9XY+B29xHBZHSYY97bgjN1qWuKu3r0uFAfwIojcKnF3bq
 SqmNq368QUNpZnFkvTrOM7rcwHT1KbU5vIbXFpzdrnE0iquiAG5jr3mEQQjpVnsEbcxF8B/BBDp
 0DsrPkMpyS3RlrF9MtWfb5zGBYWjF/ModgE3NHNhysJlxeqDNM3up1BE9Gmiuh657ZYv4f33DOd
 UMYc4S/SvBgu6NaIovOzMCcJGSWIapG4jtzS3wMyYw2wPxKQIZIZkaa6VrAz2g2p7B/xfEeZBsf
 dCeA+dLojurOq+kR1bhjOGfF08bSHwtFWxJp0tYc0O487XQPXjkLYdBjU+8PGx4g8M0B/DJ9bMi
 c32hTgsfYZOr2mv+gtQ==
X-Proofpoint-GUID: P0CK4LGQiM_mCXUiADVFryLeGiIreBPd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX/how23yXlba9
 Nu7Xrz3r+wvc+d21f3o4vSzHd2sHIyVVqA5xF8okHV06lkaf5/QDlRidyojbF2ZbRMnplNYn8BN
 ION2JExoAmpCDScDugcF/XPLFpsPGnQ=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b291c62 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=6H0WHjuAAAAA:8 a=FearJ-wFB28NQ9P2VLgA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-ORIG-GUID: P0CK4LGQiM_mCXUiADVFryLeGiIreBPd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

On 12/21/26 1:31 PM, Konrad Dybcio wrote:
> On 12/21/26 1:29 PM, Konrad Dybcio wrote:
>> On 12/18/26 5:39 PM, Luca Weiss wrote:
>>> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
>>> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
>>> function 2).
>>>
>>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>>> ---
>>>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>>>  1 file changed, 10 insertions(+)
>>>
>>> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>> index 565752af2204..b846af3f5ec3 100644
>>> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>>>  			status = "disabled";
>>>  		};
>>>  
>>> +		pmk8350_clkdiv1: clock-controller@5e00 {
>>> +			compatible = "qcom,spmi-clkdiv";
>>> +			reg = <0x5e00>;
>>> +			#clock-cells = <1>;
>>> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
>>> +			clock-names = "xo";
>>
>> I think we can skip the -names here in bindings
>>
>>> +			qcom,num-clkdivs = <1>;
>>
>> This should be a hardware fact (# of instances of this block)
> 
> Or put another way, we could do it like SDAM and have a number of
> node like this, perhaps

Oh, this series doesn't add it.. it's been in tree since 2017,
somehow..

Konrad
