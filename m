Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334861;
	b=QSbiMM6oT5Loe7wAF1fCUCtUTnYY8kyWX/Uz4/Fu17U99Gy4XBkKAIwCR7dkFmGPwJBP
	 /RQJZnFiOwGpA2yLWH4+BaK70a2ZM5+cf0VUY/3jX1NssraBJOcuL0dddlr9rca4XH+4H
	 Pjz4TMVseyvw0L22AEr7qj5Quo9G0qhn3O/q9QuxA22/Yx/R46TIAxldfGaSzsBstSACj
	 1eND76FKo/3tEzh1uQ1Yq5xDKndEo2JaGst82V0z70LrF59dXz1MCX/x1mVZu1sm1CeTf
	 HRZwOnlL/NxzPgtNz5o9R4Wz+Oe5ut6B8m3+2D43K5Ya4p/88ArEcNUImqhmWAJYZEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334861;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zzFJthXX5ZcOLRFEiTrKB586cm+vQMxlONzmlEsK1Ro=;
	b=Vha7Jyinqb1gtjKyaJHeRMPFpbaNm0uVA3GiIyLCh+yS6eVAlHg2SbRfyVuqPPboXP5t
	 +j/KsY7OSX/53qmGr1s2KDgH9YX7cgI5Ox8XfzEva8tAbyr2dA+3E4ULjzmsqplcBHSfD
	 j2Dg2Z4STpBZCwUDbJNlqXg3536TRN2HXNZ1npmv9ipMrCoVhWCPMfEHHk43IrI7R4clo
	 YAchHhMfJwCEL0fjIJfy/swbfEVjx1SIWyO69r6osn53BDXHhZA/6Qoh2YV0BeyVpT47p
	 rX+EDxB91ijzNGnMuev5jdgFhrjhNvJ+wVSV/1uZRVp709lseR+nlG9T/RA9nzhDQvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QH5nFHDu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FXfsA6u4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8F46606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:41:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8F46606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QH5nFHDu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FXfsA6u4
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9C2eS4125722
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:41:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zzFJthXX5ZcOLRFEiTrKB586
	cm+vQMxlONzmlEsK1Ro=; b=QH5nFHDuGNI8R2XU7ZAWKh3X+xe5iMcVuLwxybHa
	BvQqIYnZZdJBRTcF8T+GYTMJdFec9Z0rlg+juTLb2ApvYAN8Nc6a3AxevIx7omYD
	aD0szrr7Sjkps3sRYGYXnhTlrZQfXjww4K1Kg3rRQq9aROGrbqfVkLun+MGQ40M4
	lKOuvUfqHBz7GlG98MLThs4zSLmJjqZmLZOQQdJzMtW3bsEzgDrODrgn+DCVFUDx
	Rh9y1nuWjLWa+SwegtSi2ETYodWa6Gm3Hou02Pq4oDoYKHSGq9Khm1YMTbFE9VgZ
	nExK361vhTITRBcSu1yEGsQlh5c+6HSY5CDtOhLo9SUBQw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf2hq5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:41:00 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5602c9d9e1aso8986771cf.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 03:41:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797334859; x=1797939659; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zzFJthXX5ZcOLRFEiTrKB586cm+vQMxlONzmlEsK1Ro=;
        b=FXfsA6u4dvoJP9fxdQGhwKEs/E5hU13wwnGy8zO4tCnhipwTHjdKoHq9BeNByEgGDV
         6i5qaq3C0yifagVkkkpWA5wnyKSdItm8IqZcA4uSF63Zq4Jz61PrGv/6bOP44lkFcZf3
         KSWW4M2GWtePK/A//majDATOxHwBMHO1kPqFRBuLrd1BJFIe0aOF4i6pXBz6O8oVdTnX
         FCwOdEPLoWhUJw00irZ9DPsR0UujmTCQzvLu2B8USzhZeK4IlLoc8iTV8+LbHAIQ6bGH
         R2nou/SLrF8pJxAPnhszstAhh6KwXPGzEhTSpQNeIMU0gCP70jiufe39xjDpsyz5pKsA
         8lAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334859; x=1797939659;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zzFJthXX5ZcOLRFEiTrKB586cm+vQMxlONzmlEsK1Ro=;
        b=ALB8NnRgOI4c4Wv+rU7/GQDdoQGtGHjCNiNyU8Rps2gJNsb+68vA0e+lP29t7+/s6Y
         eTLKh/xWlh6PpHpGuW3R0K0jYfmUPP2QG6mNt1Onbx/KlsxeRDnmh57Dg6xFd7VXGBRj
         V1i32g4843ImX2NM4omNzlaQxGa9MS0qy3IOt9BR2MBvZdRDAk0tGqWDcm4IG+j82iwt
         sQ5HFY/X37l6ucx2q0LWcwyw6G5lnwQ0Ks9B0S1H+JAQ8OAqloKTwP10Uz1tqTueZQe9
         qVwT1UrxzTM6dR13bMN4yn0FFz5lWBlYL7YRuu6AhyLYGjZ5rF9lVB4BoDNmpi/Wk/kI
         wmjA==
X-Forwarded-Encrypted: i=1; AL+hErGMQ9mkWcwUlmu7DdDtDrvzKHOznBdCMy+oEDdViwTA+h9QyKP7JkoWuzqylvADKFzF1myQ0qZqSWIE@vger.kernel.org
X-Gm-Message-State: AB4q+uHzqtg2Y+oUwNwt4B8n4ClgfyIZD+v3QyGOhNQEc3OEkUC+++7W
	odv6Qxgfhg2ozf9EarPVB96a4vjN2DxAfe5Y8jCSPzEahPDm8LhwIZhCXouAiHqL8nmgP+r0cHY
	8ChcAV+bKixh1vTtwK0uxXER9FL4TbxNHRwzvV6JsdsBRIAnKhYI1S+jA8fZXThdC
X-Gm-Gg: AZFdTZf/yFjOyQOsmFBY+qVab8bZj1I7DeoOuw4q4Whgid7bhRGvqVn87uhz6tJ88pn
	r5C8jeytMx026oC7Rh/q3Mt+FKs3/6tZjrCFL2gE1geU3aBsLRDcVKmpIHy1zT2EK1YuxIlnDlk
	Eu6zTobfis6X5NKRk/k6ln+GS78zWqw8rYlfHMg/Fy7wmx+R6G9nlpF2lJeQuqlhoX7fKrQv35U
	Bj+XwCIPMGU2xu9wHuZfM4Iejn/67gfcQEOBbWJ3ki3Rk6nhUpV2GutwQYv3AuA9hPPkcG2xd8X
	fl3FSW/Ec12I/qhXToguCnIMQPN/Pvo74YbfeMRB9sCTdLV+nFPr4AsYzBWizsD8XVo4MJPmbfX
	DF9p4sV84SztvGS/Lfz6ryVj6H2BrL8gENeBqn0Jhyl4rqIDQgjOGC2+fac5lGEGScH96xb6W
X-Received: by 2002:a05:622a:5446:b0:560:27b3:9851 with SMTP id d75a77b69052e-56027b39accmr77390241cf.13.1797334858886;
        Tue, 15 Dec 2026 03:40:58 -0800 (PST)
X-Received: by 2002:a05:622a:5446:b0:560:27b3:9851 with SMTP id d75a77b69052e-56027b39accmr77389891cf.13.1797334858331;
        Tue, 15 Dec 2026 03:40:58 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc7070sm3239780f8f.42.2026.12.15.03.40.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:40:57 -0800 (PST)
Date: Tue, 15 Dec 2026 13:40:54 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/3] arm64: dts: qcom: mahua: add iris video codec node
Message-ID: <6vxpn6dpgs4eguz5y6fgouyv2okquiyzavzxte5th4mdzrsln5@6pnjjhp3znyb>
References: <20261130-mahua_iris_enable-v3-0-311fdb15a11e@oss.qualcomm.com>
 <20261130-mahua_iris_enable-v3-3-311fdb15a11e@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-mahua_iris_enable-v3-3-311fdb15a11e@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b21274c cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=SIEDkH9lp5pcqqo7mPgA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: ms6-geo8voQNwcOKrqwAjccT5NN4zK1b
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX74clUoUuFtLa
 75BGagfmrZnLa1Zv+HaAm3VS6Has3ldrLL2IGWtPcMjY1O8+dOPfW9ME9o6dF1TJ/J/BzUle+Ox
 WHHonhXgX9LXifv9AMWhgGc8Y+eg4q8LCZlJG+rpd7uQj4r/kiUYwXD3pAzepK7MV0eY7dT723/
 3tN5TkClaU6mMhpt+/GDFkN3QVUXgUgldJkEw3YS9YihuTvSOigoUnjTug2AYk2V+xA8/zwaqd7
 I3J8QiBIz6IEQtneGJhORshKib6z+F8moXCU3HxaYir6ikRWyppnAYbb2LcB7hxsPsFcOp3rj+s
 MwmkHOAu/z75qfasYdGRorI4PURNIBBSGOOJedqdiIJvtojev1Fij8Z6GyNYQdhPgVqFxVTuXwj
 Y+/5Vd+FvyqBxZbDNVGu2brCWVBoLOOFIkbPHZ2TND/B3fQvgJu3QfXqbWYsH8sNmL/u+VJdn5V
 76kAU7ced1QlkIz8Ckw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX36/Q03EniiwX
 YS9kpZ9XGeqUcBadWZPKL9NNa/29I3G0sm/3dO/Mk8kLXDXcYB4APKAnjvAPgubazXwlQI49yug
 +0NUq3hJcFhwP9VO3aeIlXwohr4CCXg=
X-Proofpoint-ORIG-GUID: ms6-geo8voQNwcOKrqwAjccT5NN4zK1b
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150046

On 26-11-30 16:00:18, Deepa Guthyappa Madivalara wrote:
> Add the iris video codec device node for the mahua SoC, overrriding the
> fields clocks, power-domains, resets and opp-table reflecting single core.
> 
> Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/mahua.dtsi | 77 +++++++++++++++++++++++++++++++++++++
>  1 file changed, 77 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/mahua.dtsi b/arch/arm64/boot/dts/qcom/mahua.dtsi
> index e7141f8c9e0d372aa30f2ac1ecdc5941d249311d..f87f651d7bcc544a94c5c02e3c23be78dfb3d651 100644
> --- a/arch/arm64/boot/dts/qcom/mahua.dtsi
> +++ b/arch/arm64/boot/dts/qcom/mahua.dtsi
> @@ -150,6 +150,83 @@ &hsc_noc {
>  	compatible = "qcom,mahua-hscnoc";
>  };
>  
> +&iris {
> +	compatible = "qcom,mahua-iris";
> +
> +	clocks = <&gcc GCC_VIDEO_AXI0C_CLK>,
> +		 <&videocc VIDEO_CC_MVS0C_CLK>,
> +		 <&videocc VIDEO_CC_MVS0_CLK>,
> +		 <&gcc GCC_VIDEO_AXI0_CLK>,
> +		 <&videocc VIDEO_CC_MVS0C_FREERUN_CLK>,
> +		 <&videocc VIDEO_CC_MVS0_FREERUN_CLK>;
> +	clock-names = "core_iface",
> +		      "core",
> +		      "vcodec0_core",
> +		      "vcodec0_iface",
> +		      "core_freerun",
> +		      "vcodec0_core_freerun";
> +
> +	power-domains = <&videocc VIDEO_CC_MVS0C_GDSC>,
> +			<&videocc VIDEO_CC_MVS0_GDSC>,
> +			<&rpmhpd RPMHPD_MXC>,
> +			<&rpmhpd RPMHPD_MMCX>;
> +	power-domain-names = "venus",
> +			     "vcodec0",
> +			     "mxc",
> +			     "mmcx";
> +
> +	resets = <&gcc GCC_VIDEO_AXI0C_CLK_ARES>,
> +		 <&gcc GCC_VIDEO_AXI0_CLK_ARES>,
> +		 <&videocc VIDEO_CC_MVS0C_FREERUN_CLK_ARES>,
> +		 <&videocc VIDEO_CC_MVS0_FREERUN_CLK_ARES>;
> +	reset-names = "core_bus",
> +		      "vcodec0_bus",
> +		      "core",
> +		      "vcodec0_core";
> +
> +	/delete-node/ opp-table;
> +	iris_opp_table: opp-table {
> +

Nit: drop this empty line here.

> +		compatible = "operating-points-v2";
> +
> +		opp-240000000 {
> +			opp-hz = /bits/ 64 <240000000 360000000>;
> +			required-opps = <&rpmhpd_opp_svs>,
> +					<&rpmhpd_opp_low_svs>;
> +		};
> +

[...]

The rest looks good to me, so:

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
