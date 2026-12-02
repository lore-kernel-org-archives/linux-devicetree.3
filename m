Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222007;
	b=pxDLe2YkHrRV9njwcz0qhDruFLnLlFRcw8/C4OIpKb9t92CI6dBwuq79Z1IirPPI4xDT
	 +cUPkw6orNi9KEC6KuaqJs0pOq6/Cfj/VRzt2EM8+8aZh24s8QbrR+8CgeV0K+PDyJ8Q0
	 ZxF4WkEa5wLuua2Ou0zKU8Jq/K3FbXVwy8IaAWIZZugRtKOc5wLSuHqn0EWmBc1gjydq8
	 8PCU46823m5L/jw3fYX8OfCz2qH4PE+d7iQNueWNhSGxHZJKSYZNofDDpTJcyu7Gs1+ca
	 llU7lgBrH78zmrpkpaGUvcRUTjNqi8DsdVdaN5H/9TUISz9CE6fQpKt/iOvb3feo/Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222007;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Z730F/lLgdPOEWBAWfQUz8qtEzEjKCH+cI7HG6uL7Rk=;
	b=dE0H0M/ZjOXc1raLOHVZg/GWtUWPJJcCxayifflIcY5bJDwrgObbX5Ne3D/UNIlbEBcj
	 2SQSCOI2hQcH0vZH4kAF4+ke87HOc9nPOzGgulMa1/g6A6s/xnI3seIUfRW+sGIDfzbNA
	 2MS65VhRLOi5pOmBfIXbHmYKE9r9aZWXM5I+3h8La/a6uovBhzeViTRV2O8+M7dllscLq
	 aDLBIVxOzVbO5z8L4YY4CLSpQBV4nGuo0/j9/VyJjdOxEuaT6pvycQGgJiqiSDsLZ8PTj
	 4cqlcsIj0I8mrgKy8vwUNDRlzZwXotzckVBIWj6LKekzh2bhMGeC4ISJtaUcJ1M23PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ctn/ACpT";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZRy1BjqN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C7D7606A323
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 14:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C7D7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ctn/ACpT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZRy1BjqN
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQIfT1054646
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 14:33:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Z730F/lLgdPOEWBAWfQUz8qtEzEjKCH+cI7HG6uL7Rk=; b=ctn/ACpTHrqVR3ii
	1kki8t+nhM81w8rmc9C0U8Wxbe7ACQZ1nKLaXzsH8JGBG38Cs2zBQ/1dOPeoPqeW
	+I0yHtvNhdkUKNYV/EccEqiP0jyp8n40i054c3yDPFYQIzS16s1GUbomJmIqVWd0
	Z4Abhbb5Tml3hs+l1XLK7D/+cF5w0i1Mv0SJcGMyK3lvCd+860w04VijegT2/6cW
	bgSwbq4+dMcZi0I2JiXwUYJfYUheyeh1uZ6znMcv0l0K+pm8DembzMH3ezOqKT0i
	74EqjbIVzGiHOrDKKf6k9PlBtx/KB2EJApHWyGLmg6guHpE5M7RjNsO8dY9ykI62
	i9CGVg==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamhyr8n4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 14:33:26 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99c3ff9015aso245161241.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 06:33:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796222004; x=1796826804; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z730F/lLgdPOEWBAWfQUz8qtEzEjKCH+cI7HG6uL7Rk=;
        b=ZRy1BjqNsJbYbDjPuxq9+b0HB/AVomE5Eoes1X3TnHfyfx2rDytbcbamx7Yjxp1hkM
         QXv+JYGtQyVHR6Bd6eDjkjOzEk4Sti6ZSmRYGuiVRc8oDwDTr8d7PlmoZ15NpdCb+sPl
         eES1x5UN3j1A94ueriBb6lM2lTPaPTUkpWnuRkHFigjmBtNqrEFHm9kTpM+W9xnsWPUA
         75jARK7hU1Ck56q2ozfUuE0EtUm4PE1wqR3NkirnuLOC8t5iVmCJMreSnymsLhP4VG2q
         3e1NuO38iXeScJaam3hpIiWbPVc5JNACLulgRehkUMH7XFATjQHUipReUA9EeL6pswKO
         GarA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222004; x=1796826804;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z730F/lLgdPOEWBAWfQUz8qtEzEjKCH+cI7HG6uL7Rk=;
        b=a3ffQxROIw73rfV8koCL/q6DPudL9gR61esEBbvdZ3ddiQ/4sCv3KITrPc5W5Nimoh
         vvH++Pt9wthYgglTop6RycQlaw/0T+ykrOUq/ikYJdofPQgWl//mceFAuWH1uuWOFgLu
         vz9f08qkmSyAWRYGOtRqv5SVIeA5GJCAOeTcorknRSzVlQhrN6/H4HACTftMs7LqF/YR
         iApmW4OqFWLoNTKov23/WNRW2/HVUWyPh5hGgZqigOEGVvvUsESE+Za1FM1XYIiOmDh4
         OAhfSglHZf17L9x4jlvbmIUWoS0mzFsnuLGa0tfU5bTLChhaaLr4NrWC1AiIa2q78DXf
         cH/Q==
X-Forwarded-Encrypted: i=1; AL+hErH0Vdujr2khG4h07u2P88dDxhB4AOjZCQXmWf4xe8jcuej458lWWvjkcK7/BSxBA+DJDqT7Ha84XHmW@vger.kernel.org
X-Gm-Message-State: APuU4Z9m32EJTWRl8X/hXeNCfVipRQynzOvbWhJxA+tuXeKIktV1I2wF
	uYitZ3aMItNRp4Uxs2FOHFB82eR2XiODw9J6HAYMZldozV8i3zd5HA2Gkg0TDjX1+LcFCJnDBTg
	tpgAtcdtnv1pcxQiFA/u6Q6SfzV4y2WlNLxWfzcpTO33XBZLsi43TJnr7XUJBKcNF
X-Gm-Gg: AZFdTZegutu9f+hrTMnkS/GgvT4Mwjddn9hcvQ5rXthKnvZakaVOHqEluckye6+XTMm
	gwc8PHkuWn9ONdYlKR7uMSLS4GaTRFpA55KKBU5EV2KKdXXq0qW7s3H2lEe3JjhDTUsyVtL4akn
	rUZJwVV4/Oqy195vZ70mD79PveHC4VUwZLEyiWif/NyotqR1rVeyzL9l04F1LCeaTwqzaIT2kVl
	/zdRBS9DoU+0Beq90Ud5WV6vMWq9y8aM5UMs4LsYxgd6vJ3SJGIDoBVssEc27ntt7H1pS8Y/JRi
	Ki8ipAD3991W2ruIQwNbEew37iXvqydeP0lB7nDJRkzsf09JsqqpgcDpWvSwXgX7G/nS+StmAi3
	BqpHIP2UG2GsKySJSy/aP2y6RBigKcLQuibnezfWXaY3Fd/ZPhbRsxVzoVqZE69/6/VRZMQ==
X-Received: by 2002:a05:6123:424b:20b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5ee8adf2d02mr29228698e0c.1.1796222004521;
        Wed, 02 Dec 2026 06:33:24 -0800 (PST)
X-Received: by 2002:a05:6123:424b:20b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5ee8adf2d02mr29228628e0c.1.1796222004097;
        Wed, 02 Dec 2026 06:33:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba37108c8esm16711846a12.31.2026.12.02.06.33.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 06:33:23 -0800 (PST)
Message-ID: <d90dbf38-421c-4b36-8fe7-bda138a1488a@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 15:33:20 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: mahua-qcb: Enable UFS
To: Pradeep P V K <pradeep.pragallapati@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        nitin.rawat@oss.qualcomm.com
References: <20261130-mahua-qcb-ufs-changes-v2-1-35d6b0650d23@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-mahua-qcb-ufs-changes-v2-1-35d6b0650d23@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Z4N72pmM_iGqJRNzDo7uT1KKQ3OdT1hz
X-Proofpoint-ORIG-GUID: Z4N72pmM_iGqJRNzDo7uT1KKQ3OdT1hz
X-Authority-Analysis: v=2.4 cv=EYBd0/mC c=1 sm=1 tr=0 ts=6b102c36 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=dkJRisfzClMIM8_DeaUA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NyBTYWx0ZWRfX1jr1UCUBmLou
 2J6H20UhRQVFDA00OFo1/c0gESar5ffNz4AHiPYma3n5N7cGVw8U2anc5xxra7lXhAwRxBifOYJ
 MUag5oE48q+PUcxgLABU6u26AA95R54=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NyBTYWx0ZWRfX7tBHVon6Ogsl
 PWa3N/RAmc/yycqrCEq1J+LBu2yzZszI3PNQkQ4PflzyoCEuOgQ9PZcwpwEOURL9p6aGCf/fNer
 oeYZl8GLAHtry1IyWMjasyZQ3WUQJGIvwiGsRFBu+P/yVUEFqaF8/F/4/DpOYws+OhTp5Rs3eJH
 8t6jf1PbYFdDSbC5/01xtu0cwWNs2vbI92+UZbR3khWkRE6FF+gynbGsbdl/NL2pNDECSgih00s
 tAu+aZt13R4eHNnkG6bTQ9WLz8NiOM/dhO52DoI6oVngP3IjUhIZBUMRc4dZU/Ov2dyDkf6p4K3
 AhHPHtIvRQNzNasRczQ0sO3/pWXuyTJG8mp1/ncvPeyqGpMGR1vr3fAuDp5tzdsdrFkorvEsv0b
 Glgm19ra2pIoAVx3HrJCZFFJugACUpASGBlOA+R7mYN2XsR4zcigHQ9+leD4T3e4OsMvXbKswhM
 XIePce78t+Egor8kWpg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 bulkscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020057

On 11/30/26 3:11 PM, Pradeep P V K wrote:
> Mahua reuses the Glymur UFS configuration without any changes.
> Move the UFS controller and UFS PHY nodes from glymur-qcb.dts to
> glymur-qcb.dtsi so they can be shared by both Glymur and Mahua QCB
> platforms. Also update the UFS PHY handle for the symbol clocks in
> the GCC node.
> 
> Signed-off-by: Pradeep P V K <pradeep.pragallapati@oss.qualcomm.com>
> ---

[...]

> +&ufs_mem_hc {
> +	reset-gpios = <&tlmm 250 GPIO_ACTIVE_LOW>;
> +
> +	vcc-supply = <&vreg_l17b0>;
> +	vcc-max-microamp = <1200000>;
> +	vccq-supply = <&vreg_l12b0>;
> +	vccq-max-microamp = <1200000>;
> +
> +	status = "okay";
> +};
> +
> +&ufs_mem_phy {
> +	vdda-phy-supply = <&vreg_l1c1>;
> +	vdda-pll-supply = <&vreg_l4f1>;

Please move the supply assignments to glymur-cob.dtsi (I think the
microamp values belong there too)

Konrad
