Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226882;
	b=HHFybF5YWc85JBcentS0usXJGDhjTwJR0Qb0+VTdUY6XL7Sahd96ydsTSNq9oK0JNe7/
	 9kWmfKhqMHXfrup8GwUmW159yF90qdi80DmovQiMudAutq++NLwSkfCUuUvIIbW8nXJL6
	 zvdw82GIlnsiAdhj4mx7+maZl3B5fiQRwTwDBkyyJWAf8LCPX6EKCfHd9uEpNjGaRl9ws
	 cbkY6vtxBxkBRHAtGkBf5KLyf70rVgdSRhW0KVlrs1gNPu9FnGQnhH8giBY8beLM1ApO+
	 OgZLgN5xtonbTA46oLYLoIeufq50Uu6I/5p23c8xmVDu1j+tBEErmfTo2GAobW4EEoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226882;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Zly3EjH6kjqbPOenYhLDUg70RxXwk3Gxo0Mtrt4gLBQ=;
	b=mJFrUzr/oCoeMTJCXRfFcxJQo/WT21GOzjK+eXi1laaKN9cIpPZT28/2QPkjKxRFWPcL
	 iIeCLVDMM87qU9N4mfb47xjgMJd7SzjeyiD/JeB6OoLH1xlgkRjbhMK0GDWxTGLxm6Je9
	 Qo6okkS66j12Sa2ms9EFrEzPbjYyfVpm19Tws3ejMI2p20X7yeTgOmAb1QFuHvVcjhTHC
	 4DG+TuiwmpYazEJdZfPLGMrbeFOXkuKsUfzNnqyEw+BkHxvVEzdpH4prRVl9+nNyhrMEj
	 IRR9jU20g9fMSr81Gf5KHZQoDeKMRqU4MRGTZRr1bb9EUeNun19BlQpiIKaaZR6BKmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b82BOK2b;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="jkmDMi/1";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F3D2606A32D
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 15:54:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F3D2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b82BOK2b;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jkmDMi/1
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2FAO201807326
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 15:54:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Zly3EjH6kjqbPOenYhLDUg70RxXwk3Gxo0Mtrt4gLBQ=; b=b82BOK2bqh+Hqmon
	G6JwV4BgMZr20adO9qehNL3UXcOgNszSUku9G7uyKY/S16dklR+mkcSwumztVZAe
	UepwWUJZdZ+U/QRKtaw6+SAzRYNuCvm9xTcxuegtnyhcROGfMEL4TNzlBTBL37GI
	opIFwRdByP/1POmMxBhfTCYUX0+vRxDzXZHMHpByjVmyuGuN2wLTbtI8jTM+33eA
	pzG1rZ9mk2rEBp5S0AU2sES2G84VxpAG+0EfnrzmOt5P9RfFS9LF5OPHYnwN2Z2c
	TYIWmvFa5jUf/EWn2CQ0LvunYmmsm7DPU96qlmzFmi46aOGrkfVXD8yiyo6p/DNv
	Ok/rew==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4janr7068s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 15:54:40 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-945e8a244bfso147790085a.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 07:54:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796226880; x=1796831680; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zly3EjH6kjqbPOenYhLDUg70RxXwk3Gxo0Mtrt4gLBQ=;
        b=jkmDMi/1gRReZ9cbGwW0M2Plqfacu/uglzkF8Cx1pLgnUqnSgd0/qzIygE8yijqXAA
         hk+atSq8mE33pQlphnnc10QfZGpcdcqE7641yChcvxVtIXKXMLJ8FyarGkC/xYcOyTKH
         3Ui/P/RraHs8+qm5/zmIkmZBRMU2q3PtNznb4/R1sS8DcsDV1bc8Kvb8fuN+zbUVxWPc
         4tDPb6bTdZO7XxQo2GnEcg8sxK0VOSZd1kZtixOOLQqKA0xZbJBXYiFzg2zUkCKcTARK
         jL/DXh+LM4HqVMrF3UqbxNVAUHlfA2snGoAcfw77yyO+fCY+KLcADDjJcYj1lGiqZ/RM
         HFzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226880; x=1796831680;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zly3EjH6kjqbPOenYhLDUg70RxXwk3Gxo0Mtrt4gLBQ=;
        b=RDzjYouMiRRoEASfIxY710Tdhywb+8fzdsje3JSmSVadDV4YEFG8HUGLRreS3U3kF3
         gWuaQTYMpMBk3FHJSNAITaVrP2D7WHbqkyIzb5syguXThZpFecZVvWC+IbXQ6idgaYMK
         Qq+Fip8wVPjIFRBw68kqfUib4WRPsSBLAkORdSP/rh4QRCjqUKLKFjPvB50l7Y04mfCL
         5hy7HCcchl0mFzOkF8C5g3pRxS85jg4yIXA47aewZCf3FjgU31MSvraGoQNFBqiF/fHe
         InUkSrGbG0KsXHog9wncBhgkvhrPAS476QI6yls17RMITlgczodiOiRQrp18BwiMV1C3
         H85w==
X-Forwarded-Encrypted: i=1; AL+hErHTg9slHcIzdVCXVPK7QbjNy0cSAMCw6ycKIzGcoK/PaZ6UFQquBQY3IF8MiZPwgHHEyisTaSrkj6oy@vger.kernel.org
X-Gm-Message-State: APuU4Z9MBweVu2nlfZMhpWHeZTSquzsATbts+YGoMlR6kAo78Re+4hZC
	qMdvfln8ZNjqdFiyHxdP2hPFGACpAm/CI7k2qj7H8kB141UthRCyvo4K3FQxivJw09hwCYxc5YK
	WrW68cWlA39QnanB8bm+WtLpSVTGZoMfGfVrX6Bln1Lpu6I4Mq2q/ANjOx5Uudux+
X-Gm-Gg: AZFdTZcr+G3fCi/i4TjfPt57QBsVmR1YdyRkmsu5o35HvYH7V+9j5saXlkF1/VvJgV9
	UBoJ1n+ymyGE1661SRuaQ17wDUrKfKMOzdRgh4XkueJNmG922RZfIHBgzxqpO+EOJi7+FgJwqHZ
	uhR7IN2D18DpNIXHGAJqM5R3hRDHuI065aZn4/JXWz3gNpmUFWJzUQ6f4qiXSBPM9bx7QuRfnOR
	kZEm4mlsOxi2+kZ/4u40/8E79bDoyWCtGcbixSqHxRjD1sfXaQ8PWBNTHa4wkiW/3P3njyd96CA
	02t9lWeYStXFOhY1I1fxpl2KM1QwzbocSryc1WBCMR1YyxAsk1plNX8JHLMXsWvN/dgx0pIEv2i
	mu+ppyPKVXvHIoZ75ICZ6kuewGSsr17HSZIsl+xHPl8BTQiZ4NPwVU0WPEdLtzFCuugs7PQ==
X-Received: by 2002:a05:620a:7f9:b0:94a:3a7c:f21d with SMTP id af79cd13be357-94a3a7cf24emr2210892885a.1.1796226880456;
        Wed, 02 Dec 2026 07:54:40 -0800 (PST)
X-Received: by 2002:a05:620a:7f9:b0:94a:3a7c:f21d with SMTP id af79cd13be357-94a3a7cf24emr2210888085a.1.1796226879973;
        Wed, 02 Dec 2026 07:54:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370e8ad0sm16416701a12.18.2026.12.02.07.54.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 07:54:38 -0800 (PST)
Message-ID: <d0c790ce-defc-4f5a-b443-332c136f4d01@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 16:54:36 +0100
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
Subject: Re: [PATCH] clk: qcom: gcc-shikra: Use retention for USB power
 domains
To: Akash Kumar <akash.kumar@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261117170854.3257471-1-akash.kumar@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261117170854.3257471-1-akash.kumar@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MyBTYWx0ZWRfX0JAMbNXLdjp7
 0UsqOSyBS0+NP6+ZfmjVMIWnTqReq924n5Rz495USGRhz/R3jeuVd4SeqkJhYQTcrZPzi1+f8JU
 qA+jjEHcwX+PZlxZVlxIXJ2MkwCenTo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MyBTYWx0ZWRfX8ocumdvGqhCe
 PRdTuv2Uj3NkSp28HKEdV3yFh0rWYVKjOG/boVTLcx7n0+FoKdRiX/CtWmtoX+xh8IXjn2oIqp0
 OvxKtnsT3n4Z8OKRGIu0UsmlbFLBDhhA3tSM2OtYJBRfxx6CMJeZqe8MBZ6u62MoYayy4++hwRn
 gJT+DacPJ49TaBt+H7JZBgBExKEaLyFoK49GytN/+jjtCY4/wabXGe0nwBTXkgE4vzfL2fOgFDh
 9XFn/uWewXuhth/KZT60YgGZwZJGKWz++jIElD1B5r+u7dncKnlGyj90pXTiunzs9DF9+Tbz1Da
 hcyKbNIHg49BqxzeuttcJ2nrqQeoJn04Zy+IqPi89jtom84A+v8gzNJLqSFv0u0uVwmdenoP4Ug
 0HOxhiO1QJQpWV2AhGU5z/b83CVjPQI4U5bAXhqhfUNwoTB2kM9iphQBbaYTXwt3/UZfyCrbijw
 8P0Q4/2b+UMQFGFcJtg==
X-Proofpoint-ORIG-GUID: HiPWraLHoFjdrD0tByXv5veKDoLIs-7V
X-Proofpoint-GUID: HiPWraLHoFjdrD0tByXv5veKDoLIs-7V
X-Authority-Analysis: v=2.4 cv=fYY4WEQF c=1 sm=1 tr=0 ts=6b103f41 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=EVpmFBKafh4NfMgf9iQA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020063

On 11/17/26 6:08 PM, Akash Kumar wrote:
> The USB subsystem does not expect to lose its state on suspend:
> 
>   xhci-hcd xhci-hcd.1.auto: xHC error in resume, USBSTS 0x401, Reinit
>   usb usb1: root hub lost power or was reset
> 
> To maintain state during suspend, the relevant GDSCs need to stay in
> retention mode, like they do on other similar SoCs. Change the mode to
> PWRSTS_RET_ON to fix.
> 
> Fixes: 01cf3e27824d ("clk: qcom: Add Global clock controller support on Qualcomm Shikra SoC")
> Signed-off-by: Akash Kumar <akash.kumar@oss.qualcomm.com>
> ---

As a workaround:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
