Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856556;
	b=TWyPkT4k5zUkwMldsRlUkxs4OUzFZopFzDXSFV5Ug1mS7/PqmF900FykrZyIHufbr7Zd
	 QWAWs6KEjM5XupDmlXTo5HhiAA3791F4sOce3Klbq6tISs0PmD6PdULbakR4zjD/Rlq96
	 y8/PBF07bVy7V98J36zj52CDwHp0c6VTRx5iinnVU5uORs1t3LBttBllN4MxODFFefrLq
	 Kma+sHH4IYbs+e9s0TpHf/+dV1dihbjawa24U3j7ZmcDdmUz8m3iPo3Czs1COBGUkJ10P
	 uO2EHcXdwmpcP/wzpBaENNVzG3jzPEPldl6C/Emp7HT5MUTrzFQFnQ/Sn0hOgBEkebg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856556;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ITjYcjXqPI4mJegO9VM2K6xaL4OWeoQ880FJLes0h5E=;
	b=mAD1Qi0q/Y+2UnKYAgDyi8o8b0yQXHwqsuKZqCLGhEHGSf87Sn99U07ak0IR64WlktaC
	 657Xsne5miVVJ4bWqmkQyu3U4T1+mCGMqpHx1Bh0asTSmICAtCr4DbFcD1umPvlQVScMh
	 fEVghwRtYU8DJhgKSBVdFY3rmapMQruXIc/H5f/9cUvh5CcQ0+b6NROtdyDh71QYByVXp
	 ALMfqfCuXCSAkfrdDcN2Mey46Fmn7HGdlxWlwEaJLTPs72G+JsOaWf+oZzn9SCXZ4bS7/
	 ZLaDhnycRWzcGR9I1RmXWfmZ/RooPebHcrvNqg8Wf/CraMAQiNIlTsqgTEjqXgCn5Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NJUsPn/F";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hppA20BG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6FA8606A332
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6FA8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NJUsPn/F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hppA20BG
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVAjM2349937
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:35:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ITjYcjXqPI4mJegO9VM2K6xaL4OWeoQ880FJLes0h5E=; b=NJUsPn/FOhFPauOM
	sO9mglGq7sbEgxC0Y9gPreGazAYwpfzBKbA67mwwYevBGzAFB+LJeThF1HuvCX/5
	dANGHfbKNfYhi8mbwCEf9SsOtR6WFeBnyPWEUuMPlVH49CMVjJSb3kyH6C0FsF3/
	oUBeoQckKbUtRK9MSwiscYsp8/elreIephFBoPgSej0ncoZ+PL4wvO49qFOGrMOi
	gYjNgT3ykYHzFBhG3f4bgsTbC06S0TNK8z85JA993iR6Tq59PluRie1ilxSougPy
	Tw3mTxTxeXeC5L3/laYNXd+vQ4+x2gAXmrbr2Ruy5Q8TyOL47Rs4EP97SF09F5Ac
	jrr68Q==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j96kv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:35:55 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f1c573ca4fso195603e0c.2
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 04:35:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797856554; x=1798461354; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ITjYcjXqPI4mJegO9VM2K6xaL4OWeoQ880FJLes0h5E=;
        b=hppA20BGacAuV9NVBXlRlckiADzs7zHz2/yhEMKX+aauxuGn6gcwG1jZGQFXIGtDlZ
         zssGsGd+Buky51m285USHICZ4bzt/AKIClp32GdTmedyrtGeymO+IC29AKCF1REzdn3r
         dLs+YKZ7nddwbJSvfx90NcDiKzoigx2gDhCK6iALhT7wFzklFrkXkXzo1/z7/2dYtGSB
         RSvRPLYJGpox+YmsUSqJb5rXDaQ1MYFHriYiXVMg+xTs6jTUIQefrWkwNspxKv/H44v1
         RUhkWipgYP+kALTIXgzTMbJJVqAnAiqhO7IgyZz4O1CCp4JK2DMQmiRKlCwwFBmP3A1b
         +1tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856554; x=1798461354;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ITjYcjXqPI4mJegO9VM2K6xaL4OWeoQ880FJLes0h5E=;
        b=S8pdtMWuEVOZcACpMJ7sulOsXwzCKZq8WmZ4vTfNoUnmpxiR1inU9Rxnyenl268zsD
         0MdqbIi6DUfm0+nsKsJgPuiD6SUertKGk/rC/zqM0vfk1CbXzyCZAiYgP9ttowUuA5ew
         VPgC/TaZ0aiPxvBAp4IOF9KIO52T5MdH4FjlxSW37Wos+RfQwb5m3+TfW1/fHR/WxiXi
         ohYZ8PAYQHD5rpCg5TTY62csfpEqUsh6OJfPFspcuXZl4OmYO9z+d/Wjp+EB+4CnGRr4
         DELiMPOPTIRZIp8pVM9RX/cxHtR7hBcgk2F77cDdUV4GTjAWJRYKT2VsjaeEiieszasP
         7NYQ==
X-Forwarded-Encrypted: i=1; AL+hErEk9IC92idFu7YNtmAAgnWiZ7XUAHNpIBdOUfvxAVnKGnTEY1J+lFNVeCKBRmNXKUq7uqYuVL9+PVs9@vger.kernel.org
X-Gm-Message-State: AB4q+uEo7UzmlRBblCY1Er4yu+uYFWXkWVpeD+q11y8qcln+Yc8Dyaj3
	/VUJZhdhHjKcIVWepYaMrkAtFmx5IbkQzhsLStEN+q2meIfhDN3IIq5Munw9gZl/A3IoSlxVwrG
	0/KmrXmLhPgW812XGOWatigbcSRhMIzJB/YLONty01lGAFKkcbk0XkVLUTPMli5Pb
X-Gm-Gg: AZFdTZcctv5yxOeb25/6E9rsfJAMyfAMZENckXqarLl8aoBI1f+d7Z71T4um9cj59Rh
	tnBb/m9gz7vhRmdihhIyr0mq6vl8QybyzV6DUN2+OM7c/zxUy2tjncr2aPfzKPEZ+ykv6x8cTGs
	yOONBQqmgpkSSeeG1dlZFcpVXsFollR0/sS57aO0cY0hLXKfDoJMjI6BTze40VF8KHAwM5T9lRk
	Aw88Wc+SbSMITzR7WxkdIixXbZIRowKrQt3OTqt2JuvhC3a6FDDierMOrP6ZuwKpRAHgp7CnnkL
	CvFSDlcgrlxISXw1qA9Y1odc4wQLR/xf1oGQaMp7IOWcOHyCSKIDQSuwPBC2v9j1aQENQiJFyHb
	9Iy25UV3LiRCtJHBqy/zeLIRphbf6CYqkonSzSGwuHKCJe0/bmqB9iT4ldS0ORZEXhgGitARBcI
	oF91fN+A==
X-Received: by 2002:a05:6122:152:b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f1d89af037mr1626185e0c.4.1797856554151;
        Mon, 21 Dec 2026 04:35:54 -0800 (PST)
X-Received: by 2002:a05:6122:152:b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f1d89af037mr1626161e0c.4.1797856553709;
        Mon, 21 Dec 2026 04:35:53 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm168416566b.81.2026.12.21.04.35.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:35:52 -0800 (PST)
Message-ID: <54e83019-096f-4b15-9710-31b92025b8f8@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:35:48 +0100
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
 <DNQEVQQ2WN1A.LVM12XUTHJ08@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <DNQEVQQ2WN1A.LVM12XUTHJ08@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX7bhpOJmC9EoY
 2xl+pddAF4y+ZtkLFCIOE36/j6uTP3sCn4FzpUIhVX93YsWPJ91ocLyC+o19r6PAHo9I43ZUwr5
 553DuVlKNvDYUKTyzdyn5wx1ySGBu7w=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX4vVFLWB1SN7n
 oQTnYfF70sQU5yhMCn5B3cGav0M+kQiCBD9fBAd6WmYZg7GOJC1AZbtVhcRf9eGTG3xdvW5mqxz
 jrSK5JWXn8qw9WamSaVUCBNB3fIcFFzighrFQ+sNeBO0B7SpFmbrHWhKhm7fxajNm42XXp4FBJu
 2ga8r9EiOBS0fYZlVhbg/8BGaXwrEZRh9kcXlBtxK33dOrvqsKC5+p+l0LpOEbHVBPS00y7deWk
 VEEz4ItAs0q8Zsf9kApzQDt1WqrobrNY79tBRBg2H5hAy72Kh1gmwELfBO23apiTVbFrB5h1Tj/
 o2dBte0O3Jn/+7/VIedj9VlmjVE7Bw6FHQobZdtDO3zVel94KzPWXQmiorXHMDGG5aNqtbiodse
 iHOJLVrGCl3wWa1DPD0MciBQUDSUfesRcpmey1ngxeOvZLU6GFTCFF3ljFEvl65uYhsh0MX1LPq
 wOm0R8LV0JNqg6EmsqA==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b291d2b cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=6H0WHjuAAAAA:8 a=FearJ-wFB28NQ9P2VLgA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-ORIG-GUID: 9u9Ph1akUQJ6Hh7u1EZE6ixV_N3QGS9s
X-Proofpoint-GUID: 9u9Ph1akUQJ6Hh7u1EZE6ixV_N3QGS9s
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

On 12/21/26 1:32 PM, Luca Weiss wrote:
> On Mon Dec 21, 2026 at 1:29 PM CET, Konrad Dybcio wrote:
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
> Are you suggesting to update the bindings and driver? Both are a
> requirement by bindings+driver currently.

We can surely drop the -names requirement (as it doesn't impact
anyone) and use index-based lookup (since there's only one input
clk that's trivial)

For the other property, it seems like there are no in-tree users
of this anyway, so perhaps we should just add another compatible
(pmk8350-spmi-clkdiv or what have you) and not require it there.

We can then probably drop the generic compatible given it was
never exercised.. Krzysztof?

Konrad
