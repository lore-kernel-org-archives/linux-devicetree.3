Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864125;
	b=SZcUBPsY5hFopqnxLr1jcA36/+ap1QmWM1jl0bFzJAK7Czcrdvv4cJ4GN3gqP7OYK3V1
	 6Nf07cSDZJG6PLIJI2Cq8HeHL9IBzvAwo0WoxJYcbZDgfo51/6WC+2c5f3Yznh2fsv8rC
	 RjLfJu1Irg4F/I9Hce5UyQ5cjGVOCShNfuv995EISOX3PTTposdajFn69qCf2XHm1amXZ
	 6fKuHM5vjkPe4X0KswX3Cbvpif1Jef7Fofz/NF0Mp3lerFZXHTFhV95vfxAG5xBXjA9Qz
	 HrYzEuVo0PSjvJGs1Pmcj819ZRXvNPhxHROFf2wJqciNNeLtnPqbi/yTjpwAOvrkSsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864125;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=P6d25IEsNFZyDCsIdvJv0DG/el9/oq5F/swzmpjhkG0=;
	b=xc+zJ9Th/c1yukxfk3yI9iB2rzylWlVQAKR4kWRRc8qSULHUis30/mjr5luSbXPT2zFy
	 2ddAv74CwBr8EXhtdSSRgGsRwNb/shGRx8UjXWIpcj0FitOl5dioREAm1QCfWMJeav0w5
	 9L5kFbfmidx3iZ0J3KD5fzpIVd0juv87Mx3svt8PU3bMXLbroRy9qWY7Z3YuNE9Uq0EeM
	 wRwdQxxNdmHghoSJukWOPzBbV/5Hkepz1TzwMBXF1Wb8AcuJO6DAsXn5CZDKooRktSiLB
	 WCE3hp2dWRPz+lG19JJCL0cVn+wvd3P52ZCckoMP212YhsIbo704g/JyelkvRdxRt9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hJkSfpAZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jg8JsXgk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38136606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:42:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38136606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hJkSfpAZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jg8JsXgk
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVF0b1036884
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:42:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=P6d25IEsNFZyDCsIdvJv0DG/
	el9/oq5F/swzmpjhkG0=; b=hJkSfpAZju8I3FYozqoOrmlFGfartyn47dpLmJnQ
	/5uGsjOZ1ccKlrceiGIo9YqvAv8CV7S1hy8alrS9UENULF5CPvEGEwJw9TO95erE
	MZXoz6iul6pSaI/9+fSbRL72Nrd2VqIom2CWvVYaIFJCCx2048ADvykT0BdMZWqO
	uiefaHfOttkJrhdey/sP3poXZFpS7xxGxlumgH+M+A/0YCoeVZNTpw6dqCLc9wJe
	ngliJ++Vl3hhdpQmpcd6Gfo16lsiZeeM5gKqlU0hudle4zQfxcAx538HeENU6MjH
	lK8BgR8G3u/ka0A9ETEndbiDXpnE2aVa3pt8HynqIrK0Sw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rhj7f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:42:03 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9525571f5ccso477049685a.3
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:42:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797864122; x=1798468922; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P6d25IEsNFZyDCsIdvJv0DG/el9/oq5F/swzmpjhkG0=;
        b=Jg8JsXgkGepiqL/yBdirCCTido2Ca2er1EUMjQ4g/rHlHzEGXtrt5EGZK++shfqhKQ
         LqGYDO/9UAz+ObPUajHAo1h3YezD1D2Vu9nkXg5CLxeX1Qt+XRE6jH3XOjno4BXTVSDN
         TddfcUJubwjA4KfQL+8G8tJWPRnLZruesC35qTUadGwmNtLLGry8YzjZchY1X3TswbJG
         OjRX7DFiFpIwdP1j/nmP/+QM5s3TttvN5o1+i81M55rVFNxKbPfAvLfPlQDEe84llf/Q
         kyd4ReO5/O99dfpMsaWchb7aXA7Hky8Fi7YYRGnCF2bN0V7inn/5F+HreWESwoQsI1de
         EIxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864122; x=1798468922;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P6d25IEsNFZyDCsIdvJv0DG/el9/oq5F/swzmpjhkG0=;
        b=J1EOapL3INMLgW5tCsWPX3g1HQ16Al28eh/sNwgipq9jPDQU8H1cCA8aSqZ0r4kHoH
         KCtCd1eaLL88UUlQvRN1y84iR7BXXyLMJKANus5dbflBKEuxHW+AewXDhDdp1GbdojPR
         bBvopvkL64iRGjEUSzlxR+FBc070byH5gX8DiFV3p3mKWAt/ksntZxnRG+karW3fXwUm
         jIOXn52q8gV+xgo9zuSCI4XKti4ZQM92kZSga6rteJvRNxpKvBEOJgXw44ryHQu1dGva
         6e1LzEherYVe1iksXOHT7qNu4v4eXNI6UtzruicgAy6vcRdwxD6I5D7RLhEy5c/54zMD
         GU4Q==
X-Forwarded-Encrypted: i=1; AL+hErGBrm/Y+Y1kPng9F6AeSh8XdVu9r/SMt+74EFhSgNfClixC4juDvGi5Kl7hpURn5fc+lbhxUwYPuzQt@vger.kernel.org
X-Gm-Message-State: AB4q+uGH3ZbQZcl7+t+F1MVl/Jo1/sqlHRBDUMnevcFCG98N1TfYE0Vn
	FLy32VLDGO8AWeVVGoUNFpoqdflYMbiGSPBAMGKkef16jZPnpss0dUFqvL7SbQEigNflXLIbmEc
	10lAUnpQECgPkZnyB6WdYHU2yALLozIDdj6ibEVHaYrA6dPAvAMv/tFBw42NEaj22
X-Gm-Gg: AZFdTZfzz4BZZ6PnvNUePaYu2z5e+s97CgzSZzd3ocOMpKt7ZP6uClXO6bCAoLqCcUA
	PqqYCsYLQPQw4iteZ3VO+qclZ8tPMVDcHkBYApG5wRhEHa2y2uKzC9K3VfCw+uG7l73KrpUtHss
	3FQp+bU1n5ldB/JdEV1bExGnuRIDVOuFCC/s6vGsgUkOM0NQPENNOcHX3S+XAMoQxgyON24JMTC
	ciYeuhalENvp3iKLiuUbepn7YaYGFY9kV2XyGDrVxqwZQHMwnB7lKcni4AXZfoFMw16FcRC9E/V
	5AWL9I6WvR2CbzjzlGppx/dvGAB5rrsdm48lSBbUlhR6/b0tSgm0t6Kq3Nt1N6fWgh3CZi5mCsw
	97W2S+atUIQhXOcRbdgUhuchkSo3DDIok67Dy2Grw/ocRdZ64uq9CiGR5d5vqW8goKElO4O/qwM
	MPQWfyp4uEikfhQn+5vfCcmtBnQsz6CJsy5yDxOgrLRtp3O5zCgsn84e6cun+7UceTamhjIoaA
X-Received: by 2002:a05:620a:a01c:b0:953:5ec2:583 with SMTP id af79cd13be357-9535ec207f2mr756168285a.46.1797864122357;
        Mon, 21 Dec 2026 06:42:02 -0800 (PST)
X-Received: by 2002:a05:620a:a01c:b0:953:5ec2:583 with SMTP id af79cd13be357-9535ec207f2mr756160885a.46.1797864121762;
        Mon, 21 Dec 2026 06:42:01 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bf6ea53ce8sm13421731fa.5.2026.12.21.06.41.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:42:00 -0800 (PST)
Date: Mon, 21 Dec 2026 16:41:57 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Robert Marko <robimarko@gmail.com>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
        ilia.lin@kernel.org, rafael@kernel.org, viresh.kumar@linaro.org,
        ulfh@kernel.org, lgirdwood@gmail.com, broonie@kernel.org,
        angelogioacchino.delregno@somainline.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org
Subject: Re: [PATCH 6/7] arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs
Message-ID: <k5zf6jhp3pefolblrrglrkg6fsfq2dbqzmqoc3sggkxsgxkr2u@jwc2uxqjm33y>
References: <20261201213534.343361-1-robimarko@gmail.com>
 <20261201213534.343361-7-robimarko@gmail.com>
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
In-Reply-To: <20261201213534.343361-7-robimarko@gmail.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX3ztoBfc0Yn0k
 7bMqJYCmJ2wT/7g7J6fbBDlMS/5KUwS0an/saQG6vNUBOH5vvzrhycJJgJAlD4YhOS09p3r5VOZ
 MU1lVYxevXRoV5pObnryr73CehlI13IbK25oxAS/E8xp9kTEI3/sepAUalFoNZTzHaMiirbHMyR
 Vpk20onOwzWSbQlpeqsdyrd97d5mik4TEERwVvKxV2g4EHgmIJkmViIXnTDKKbYk4TYmcaLeJ5N
 URqQWh4dpa/BXWTgr/MShq066oIdgV7QZug9XqQu9puExKzXxhcA3wcNPgfkvhVXlrk7mzwdq++
 mebIz5yWWWrgvfDI+wwMMTogwN5TKJLQCYwEtX40QaUuCDvksdacNeXbJqRD1lJRORzMhVwc03q
 MegE8enUQgxV3asXyOx+2sxlyAFCT46iMKs5k43wJC3Bb0hhp/DGyfTrMFyt1Pr+0ibMOjW27go
 F2ML25Fgi8tDYr4bxGg==
X-Proofpoint-GUID: RGnT_an2d9ZSq-AuYEecbZAJiG_E4vGW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX56xs3mPcNVFM
 aB/DysdmUfteowpDdAJT3z+zjIb9AAnk1/sDW5gEg5RntCmr/7DU7eTx8762i/wFczNeXm82kJe
 1Qa6jPRu6yQmIM9g/ZLnie1PzsZN7pI=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b293abb cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=pGLkceISAAAA:8
 a=saXbP1Hq_pybTW5HbtgA:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: RGnT_an2d9ZSq-AuYEecbZAJiG_E4vGW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210035

On Tue, Dec 01, 2026 at 10:34:19PM +0100, Robert Marko wrote:
> Describe the IPQ8074 APSS CPRv4 controller, its calibration fuses and
> voltage corner OPPs. Supply the controller from PMP8074 S3 and connect
> it to the APCS array power mux.
> 
> Add a CPU OPP table and connect all four Cortex-A53 CPUs to the APSS
> clock and CPR power domain. This enables CPU frequency scaling, with
> each CPU OPP requiring the corresponding CPR voltage corner.
> 
> The cpufreq driver uses the SoC ID to select AC or HK frequencies. AC
> supports up to 1.3824 GHz and HK up to 2.208 GHz.
> 
> Signed-off-by: Robert Marko <robimarko@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/ipq8074.dtsi | 138 ++++++++++++++++++++++++++
>  1 file changed, 138 insertions(+)
> 
> @@ -79,6 +100,89 @@ l2_0: l2-cache {
>  		};
>  	};
>  
> +	cpr_opp_table: opp-table-cpr {
> +		compatible = "operating-points-v2-qcom-level";
> +
> +		cpr_opp1: opp-1 {
> +			opp-level = <1>;
> +			qcom,opp-fuse-level = <1>;

Please move fuse-levels into the driver. There seem to be no flexibility
here, so there is no point in having them in DT. It also saves you from
having separate compat string for these OPP tables and removes a need to
involve other maintainers

> +		};
> +
> +		cpr_opp2: opp-2 {
> +			opp-level = <2>;
> +			qcom,opp-fuse-level = <2>;
> +		};
> +
> +		cpr_opp3: opp-3 {
> +			opp-level = <3>;
> +			qcom,opp-fuse-level = <2>;
> +		};
> +
> +		cpr_opp4: opp-4 {
> +			opp-level = <4>;
> +			qcom,opp-fuse-level = <3>;
> +		};
> +
> +		cpr_opp5: opp-5 {
> +			opp-level = <5>;
> +			qcom,opp-fuse-level = <3>;
> +		};
> +
> +		cpr_opp6: opp-6 {
> +			opp-level = <6>;
> +			qcom,opp-fuse-level = <4>;
> +		};
> +	};
> +
> +	/* HK and AC speed grades share corners; the SoC ID selects OPPs. */
> +	cpu_opp_table: opp-table-cpu {
> +		compatible = "operating-points-v2-kryo-cpu";
> +		nvmem-cells = <&cpr_efuse_speedbin>;
> +		opp-shared;
> +
> +		opp-1017600000 {
> +			opp-hz = /bits/ 64 <1017600000>;
> +			required-opps = <&cpr_opp1>;
> +			opp-supported-hw = <0xf>;
> +			clock-latency-ns = <200000>;
> +		};
> +
> +		opp-1382400000 {
> +			opp-hz = /bits/ 64 <1382400000>;
> +			required-opps = <&cpr_opp2>;
> +			opp-supported-hw = <0xf>;
> +			clock-latency-ns = <200000>;
> +		};
> +
> +		opp-1651200000 {
> +			opp-hz = /bits/ 64 <1651200000>;
> +			required-opps = <&cpr_opp3>;
> +			opp-supported-hw = <0x1>;
> +			clock-latency-ns = <200000>;
> +		};
> +
> +		opp-1843200000 {
> +			opp-hz = /bits/ 64 <1843200000>;
> +			required-opps = <&cpr_opp4>;
> +			opp-supported-hw = <0x1>;
> +			clock-latency-ns = <200000>;
> +		};
> +
> +		opp-1920000000 {
> +			opp-hz = /bits/ 64 <1920000000>;
> +			required-opps = <&cpr_opp5>;
> +			opp-supported-hw = <0x1>;
> +			clock-latency-ns = <200000>;
> +		};
> +
> +		opp-2208000000 {
> +			opp-hz = /bits/ 64 <2208000000>;
> +			required-opps = <&cpr_opp6>;
> +			opp-supported-hw = <0x1>;
> +			clock-latency-ns = <200000>;
> +		};
> +	};
> +
>  	pmu {
>  		compatible = "arm,cortex-a53-pmu";
>  		interrupts = <GIC_PPI 7 (GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_HIGH)>;
> @@ -902,6 +1006,40 @@ watchdog: watchdog@b017000 {
>  			timeout-sec = <30>;
>  		};
>  
> +		apc_cpr: power-controller@b018000 {
> +			compatible = "qcom,ipq8074-cpr4";
> +			reg = <0x0b018000 0x4000>;
> +			interrupts = <GIC_SPI 15 IRQ_TYPE_EDGE_RISING>;
> +			clocks = <&xo>;
> +			vdd-supply = <&s3>;
> +			#power-domain-cells = <1>;
> +			operating-points-v2 = <&cpr_opp_table>;
> +			nvmem-cells = <&cpr_efuse_ro_sel0>,
> +				      <&cpr_efuse_init_voltage0>,
> +				      <&cpr_efuse_quot0>,
> +				      <&cpr_efuse_ro_sel1>,
> +				      <&cpr_efuse_init_voltage1>,
> +				      <&cpr_efuse_quot1>,
> +				      <&cpr_efuse_quot1_offset>,
> +				      <&cpr_efuse_ro_sel2>,
> +				      <&cpr_efuse_init_voltage2>,
> +				      <&cpr_efuse_quot2>,
> +				      <&cpr_efuse_quot2_offset>,
> +				      <&cpr_efuse_ro_sel3>,
> +				      <&cpr_efuse_init_voltage3>,
> +				      <&cpr_efuse_quot3>,
> +				      <&cpr_efuse_quot3_offset>;
> +			nvmem-cell-names = "cpr0_ring_osc1", "cpr0_init_voltage1",
> +					   "cpr0_quotient1", "cpr0_ring_osc2",
> +					   "cpr0_init_voltage2", "cpr0_quotient2",
> +					   "cpr0_quotient_offset2", "cpr0_ring_osc3",
> +					   "cpr0_init_voltage3", "cpr0_quotient3",
> +					   "cpr0_quotient_offset3", "cpr0_ring_osc4",
> +					   "cpr0_init_voltage4", "cpr0_quotient4",
> +					   "cpr0_quotient_offset4";
> +			qcom,apm-ctrl = <&apcs_glb>;
> +		};
> +
>  		apcs_glb: mailbox@b111000 {
>  			compatible = "qcom,ipq8074-apcs-apps-global",
>  				     "qcom,ipq6018-apcs-apps-global";
> -- 
> 2.56.1
> 

-- 
With best wishes
Dmitry
