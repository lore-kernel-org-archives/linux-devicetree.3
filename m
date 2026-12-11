Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997243;
	b=lJ0aFC5zJUvCzcOLUR3Lc/3r9CLNd6/W1p02ROcHBvqLbkSmZ3MtjJFQZkQ4WiejBxYB
	 sI/5RjuUJZICnE5W5OSefbd8jjEVTYXKIbAUei5ibZoc8ZCJ/p78uD1qBgnJu9Z8mtbvI
	 vjIJHQEkt5D+7n0fCIIsjLqrWN4js8pHftkJfd5DXkHWY0RtwBc8d36U6WJH8weuf85EI
	 GlKfkiK4IhgHKkjTcXRGRsUct0XY0CuZoyoHrnkbGW1eVaFGAGNBuUNbr0cQF2dCq+uHg
	 0UxgknPw16eQ8VplYYWAsAW71dV9tIQBa48wFSnQAJFLohBNpcgkuuSxN3qhTxevsVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997243;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kzI/3tSf7REJOHWyzlM+DFIYZOuO8BdgP+SncRGE22Y=;
	b=YKRgvn9i/GESN/5JNtExcstx9GwzjQrw8+fF5MykaTBP16CZKFwCM6cN1VW+dNXDtaHZ
	 V28P7/Q9JtYGkDil0jxYlqGP4NAEvbWaIOJPBBOKNUp1k06/3RC8MyqBykhg9XhmRmk8W
	 ju63gH+mriwKiRJczPUfaZL+DoofmMepzNpUS0beyP+yGA/C2YWNbDqGn6uKckh7v6yrs
	 bVEb1iFqgMBUC3vCMMbHFr5TPmBSy0HNtY3i6+REa5RI13mIsCbTgnMVynuV12DBEdymF
	 0Fch7galFNmwHyWGwrB8M8vZMmdQvbRpr+YHt01hznOv7NEf8r6KiTbwbQ4y40eaduQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jkHwF+GF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="H/4vWhDl";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E96606A325
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3E96606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jkHwF+GF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H/4vWhDl
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pAvY074121
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:54:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kzI/3tSf7REJOHWyzlM+DFIYZOuO8BdgP+SncRGE22Y=; b=jkHwF+GFM2btWiPs
	UCOf/mGof60Kuy85cc/OZct6r2w7s+GGdP5y/ynw6BfLtfouvZczxk0E7YTA3JJG
	2FFvY733lplTDwtGdNsShWefhZVrZ/oLDV4nllEg2mKZFI+0XK+yGRVR8YkU8aTI
	8C9tG5qjk4SCADf6i+j4xQwD4vqwNKSYVCfy4UZWK+dORjdazpj4/FMsdzWkyZhD
	BUM9U6aFa2X27dpf7RrOljc0zF5Lvq6eatjBvca5RvG/LjIqYeQflqGKp3qqxtZe
	LxC+NBa2l23Fo83TBLpVKZ7wGPcn3MTAA0glWyn8Obkdqi2/dgd8Uv3xUu0ztKlb
	z00BZA==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt91hb3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:54:02 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-73a1cf1638fso40956137.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:54:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796997241; x=1797602041; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kzI/3tSf7REJOHWyzlM+DFIYZOuO8BdgP+SncRGE22Y=;
        b=H/4vWhDliiwJWvX5RhZOacK/Szj5D0+xXnAF7/E6iDEaJWSkdXlDbdy++8qW50gKu1
         rto/2n0psMnQBYE8HjacYTznoVTa0mZNZdLjHw/do8q6VtDDDTK9bc/6WtAiUdYTacVL
         qx+yNo0xmPmQlOHFnKEGRHySO70OHxz4r5X/OdAEPhdwopJQS5CWIx6gRR880VUQt5KM
         vg1qltfxDnkY+J2nCJwYRnp9ZpSI4YUnNnB/PvqAN79z2NH0pSsy/QprUY4XBpiLcSpm
         qi2NgkdddZhAPsCgUoStg5lZKewmGi1Am9CNR/G+H8ZZWjjOTgcikRSP6betGUYbwgP2
         g7Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997241; x=1797602041;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kzI/3tSf7REJOHWyzlM+DFIYZOuO8BdgP+SncRGE22Y=;
        b=LL7llX8CQGiux8E7m12JGdKEVkzZ0EsX5IatGvinAXD5UZsGcLx+HNWWx/2UpLKYpM
         yvoldL94jAqss71SK1P6gv/Ygv1pyOE/ZmU3WWQWA5P7kiqEApuokY/25oStfCiDScNZ
         BXcu1r2bqK4/pOpBWwKnArMAmPJXAO54T2Vj8iYbH3WU4jb8SlSXF49XN4OM6WrpKHlv
         ZDbTwtErjvO21bAf0nG3r+snHAIA1NMXMF2s0C7qXigIqFe5BV6vSILIuWqbd/QEHhIl
         OwoZ2LOh30KmZ/GYKiq+UIVuVE49+nQt47SzPwt2JcNcACpDgrkdh6uf7vjcO35mpBo3
         bcbg==
X-Forwarded-Encrypted: i=1; AL+hErGLCL3DS/pvCyuWuWch+YmYQtlFCc71URSjdBx/k5BlRWRfeqhHLqbkgXHuyDVZMikCoKF3LtUT/4go@vger.kernel.org
X-Gm-Message-State: AB4q+uGd4vHJ6XkHYXEVc58atXj7e/z+7vOTI4AGMJUhEI6HTZcD0WVF
	gcyp4g/YK1Looh6vQvF6VQWcOGzFwTRR0AxbX3Wh7MNl0evMZpoKYlAwuMq7hKO9D04N3icQCaS
	JKcrYUJntEreGKAyZbhZMd/cRQ8rqS6/NN7M/Pbeqr5Oozoxag8UaIAZ7l3lV8r6M
X-Gm-Gg: AZFdTZd7km1Z4H1BtcWplzquWZCT3dCSFMJMbY5/mLO1Uy/t9aXuRKQUSjGBywjZskf
	u1+C638UC1f1YhuvZYFJqnjeW+8v2uaJ9JoJHSFHuP+fz02Ae5QLzdWPEBZ0UJYYA/yXhvup48U
	LB8aT4WM7TXMhsLJ1sDPI12mwg8OfLy0MQIoKEGdpolmL0EH234Rk1ZT/epdpwEUu2ZJfkcyuKi
	10BKFSROA/40p/PzJ8vNnFlgFeQFszjCqCv0wzKbv+yBWI+liHFrW5Ff03SNYeQ18tMyQnyvaU2
	fVt4Z6ZqWPFujsBUldSgU7dAlE6Ub8pOAe+49rOCdaLhF5ThSqWm90TwdDPtVL1mVaDHOwIBMUp
	p25XywTnQ2DDkONr2AThyuSzQrXiR1Q13a25UIHlu6OxxAginBy/ASa90jUCJexqBiDIZElw=
X-Received: by 2002:a05:6122:a50e:b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f06736e22emr2348408e0c.0.1796997241311;
        Fri, 11 Dec 2026 05:54:01 -0800 (PST)
X-Received: by 2002:a05:6122:a50e:b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f06736e22emr2348388e0c.0.1796997240753;
        Fri, 11 Dec 2026 05:54:00 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d065687csm84295466b.1.2026.12.11.05.53.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:53:59 -0800 (PST)
Message-ID: <82341f93-575f-4d81-ae06-8e6578e32740@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:53:56 +0100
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
Subject: Re: [PATCH v2 5/6] arm64: dts: qcom: add devicetree for the Seca
 Embedded variant
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com>
 <20261202-seca-base-dts-v2-5-43d1951f68e7@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202-seca-base-dts-v2-5-43d1951f68e7@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX8X/6mpcuwQfg
 EDikx5HaEvO/MYoUPfgmJF8jmPSWyDGg4I3qdF6crUdpMbpVeDjaxabGIB+P8hwCp/nyWx2UhVj
 K7qg9BERAa9/UQ6eGnMRxMNCAHnq/Yc=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c007a cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=Sv0kMCm7tMvieHkFxUEA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-GUID: mc_0iX2I_2J-uE05sXdgpi6Xy-p1dehW
X-Proofpoint-ORIG-GUID: mc_0iX2I_2J-uE05sXdgpi6Xy-p1dehW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX4Rc9Ocuq4LTa
 SMbeZsCfSIkMXhWMwEAKFaWEIkkoXgdMEAo/z6vcfkqHZYneupTtnvELBBaxg6L3xWKYwRsNXSc
 CL1k8xDBW86K3EJUuhskHjIx1OBWNvveNeD5wWTlPkSSDxDjRjwhgWcuLHLOU21L9QQqCHYZQOQ
 r79l43tsLHYtilFhZzKZrB4MH93TN8ohPapG/8yvvANrJfiaXLZf/vKMG18pVxpM2PEeYGIbq1b
 1nDXd2emk4THGv8FYZklGYnTe7OBzYaxLTuMZ18OCp6XO8eTK4kevSfE4A3Vf6QhAzNO1FL2lAu
 tJAEr/hyCMPqOX0Y2B4y2w56Cc/3D78s7vJpOHWBHbgPvDs6iSZL9KFF4JFuEO5y4VAvwPTry0J
 OSMZRx1PTUwrdN6wskaEN4m8E29dkLc3e41ijCRx7lO4lUWVYJxh0pZ4xn2xmQmuMQb2JqBxp6n
 KRK80zVLoxTJBI4c2tw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110055

On 12/2/26 4:27 PM, Bartosz Golaszewski wrote:
> Unlike the GearVM variant, Seca Embedded variant has platform resources
> (clocks, regulators, powerdomains, pins, etc.) directly controlled by
> the operating system. Add a separate dtsi file extending the existing
> top-level seca.dtsi with nodes representing these peripherals as well as
> describing how they are wired up with the already defined components.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---

[...]

> +&qupv3_0 {
> +	clocks = <&nwgcc NW_GCC_QUPV3_WRAP0_M_AHB_CLK>,
> +		 <&nwgcc NW_GCC_QUPV3_WRAP0_S_AHB_CLK>;
> +	clock-names = "m-ahb",
> +		      "s-ahb";
> +
> +	interconnects = <&clk_virt MASTER_QUP_CORE_0 QCOM_ICC_TAG_ALWAYS
> +			 &clk_virt SLAVE_QUP_CORE_0 QCOM_ICC_TAG_ALWAYS>;
> +	interconnect-names = "qup-core";
> +
> +	iommus = <&apps_smmu_0 0x1400 0x0>;
> +	/* SE DMA coherency is not proven with Linux owning the SMMU */
> +	/delete-property/ dma-coherent;

Just see if it kabooms?

[...]



> +&tlmm {
> +	qup_i2c0_default: qup-i2c0-default-state {
> +		pins = "gpio111", "gpio112";

Please sort by pin idx

Konrad
