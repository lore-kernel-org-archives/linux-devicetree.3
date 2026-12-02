Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211561;
	b=i6imIzpqN0K2/2Fe6tcQdAr4uxfahaAeZp6K/aeyyVn0CwSTsHrCM3bazlKHTbTpuFcM
	 NBQjEZPtw76d7/IowhXc+NAtrwJDC0AqrSI9r7ezRb5PQRjIEZXE2IlrgioPT55ar2rqS
	 fRj/XyysciWVX+SOjtFX+LTR0so80vlrR480hX+cN2WE2gs2to6SauK2fs0c+HyP1jgt9
	 O0YeM1JDbTGEVHoX5tOK32VokFdfQyH9W61PKAqLdd4n1dkMwmQezWTcOZiNvFeXSIkZd
	 JYnz55gy8cefOYlDsgoWli1NG62S6l8FDhuttnDmkHcWPllO4dz08m8QnbANFx/7flQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211561;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mOzjkULak+RQZcyn1BhLGKx9+35uErIkB9hLm0XIi98=;
	b=r4zwkiTtJsKfpepn21QKm1T+fi586GmTKpTsDcPliSqDQo36FIMPovNZUklvC406yJTY
	 oxDYbTtLXJGKdweQVbbS4zwDh2HuO4IPeODLNLhK6iNgqGeADSaEx+nYmbbxKsXTPXzGc
	 GFDy/SHVNZTerti5joMR6u6LdJOzvc3Pwl3OAuh8oNRRHefdQ112TnuXu7dF5RbIbRZ6Q
	 dT7He1P14JDqAqO7344Q+Dm1P5CP/aacfOTUHx8jv20diCuhc3++aX6Xje0KkzIsQ5HSl
	 DqYDRLfmqzB5idKYNPb8VeBhe0NdRiQbEYW58+YP8UlEQ+m6R4ihPI6rm9CmQ3Aw6yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZpEjI9sd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OzPk2bRn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D353606A32F
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 11:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D353606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZpEjI9sd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OzPk2bRn
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B55M52144033
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 11:39:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mOzjkULak+RQZcyn1BhLGKx9+35uErIkB9hLm0XIi98=; b=ZpEjI9sdn/iUUXti
	JiVLug3cHYF3jvq+KBhnjyVsdO3a5oRjSn67CvstP9iGkjzuVyKXMyI/fGvR+GFB
	93IvfxRnwzWBAuiWsaJXdt/lB+WUR2PKdJL7G7q1p6s+ApAvicjJ+x8UhhYmFogJ
	IfiLFYQWkzKSRKGRKypx9h0QT1ul9jtpynw+6dw0ledMpFcANnCDpyNJOIBWQnhT
	60u/I/B0WBKRZXl21UFoom1TD/eNKb+asp5q2PxGX4k5U8rC1CeJ6ZM+0kum3o+k
	bUgS7zlq84ZO5jss/529gKevPt/Rfem4ebTGODNNoSb3fTvTGU1CoMotRDq56ffV
	icjtew==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj56g3he-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 11:39:20 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5476f5bd009so41141521cf.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 03:39:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796211560; x=1796816360; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mOzjkULak+RQZcyn1BhLGKx9+35uErIkB9hLm0XIi98=;
        b=OzPk2bRninRNPoZoCUGyTBkFsRsk0Ezac6V9sNPq/+CCRtcfXfpGDsm17kqxbniQG+
         J74tWLtcmMUUM4bDpmLES9NQbNfVyhQtbOMuNWayhdU++QM4xzoaIfrToMEjRYeQcXe9
         yzME/RZGHoertvEYXvYX52VOBes116kIpaLUQxVRlSQ4le7EVokqOqtITdzkUVfZhxs0
         Uil8ha1jKM8ZLvh9toMjHoSY0pSQ0tDSfCBrWxXG9mLBL6U0Zof2/z3c+QvpvvP/tYFJ
         VfZFHk66g6hMBRiwGDUTkT8plhUV9+6+DbYwoL6WeR/yUn/RNX4RzQoayYkwd/y5ahtA
         K/ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211560; x=1796816360;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mOzjkULak+RQZcyn1BhLGKx9+35uErIkB9hLm0XIi98=;
        b=Kzwdsl00tViUftrKteWi8CQopIL0UE11+0P37p/fE3BtOiIuGQDbBFPPm/kvW848zv
         cMma8sAgCwu6aROuJN9I4iBWfphUeI1TQUF73+reAmbIR7TMYIHu5XdfmjUSJplLhzuv
         NQHydmhbZVnQpjdHqbdrATUcSnMd+f8KmBv9fwHTQ7Slrv3F2zLFrXa+p7j2Jy0wYKTn
         F6JZPEjxI+/ID9BuEEWpSPmNDNlrio/h2kp++P4Rf+jIIo5bfh/bnLkK8N2JaWGzy5TI
         1yRdFwuOHQU/JnaXI+WN/QZh09QK2fcY9qrU67chwM2Tx3+S0hMz/yFvn6E1mVClClr5
         NY5Q==
X-Forwarded-Encrypted: i=1; AL+hErE9LTgmlKVDHIigIWo1B8a6RiO4cEQoBtd2yfBt7qlzcgu3Fkif7rID3aqtxZwJ97OAyeDav/NUNfKb@vger.kernel.org
X-Gm-Message-State: APuU4Z+2wy6NFwXE/Bqz6qJ6TB1TIssijvhKCZcQCJ8Jgu3NuMTsNneT
	iErqZ6OPqlNGxyXa5EFDF/JCM9ildK1UzqNnYEZxsrBJKPynBsrStkOCU9wj+qavndnFpGFsef8
	TmbAds4CXUwSsDVkfnonNYodniLXJp1DCFnjRQRThXQb1rW9xz1lGU6czmNyNRV50
X-Gm-Gg: AZFdTZcs7WZoTCEz6glUqxlDvwJL5idQzMpIfjA/cKhL/Y4le1/wTzrGTAF4HrH9un7
	8uGOYAL4LVaQmyT+Xq75iodMKzbGdMaHorpXlnCbn95P7k7svWOO6fUygM+rqzJSgqCPhbBiKz9
	TqI6TrvrDVu4V0b5n+IVoCSXgvZE/28tmM2L+F6L3O56n1cnS7TODwS+2q0s3JM3Jor9Hcu9eIR
	3mqRkq3DBlmFNSyDyfeoAbvaODqJio9W2vqWGUIUipTXr309QVlNf4FzfHRSjmz2MyvJsmGw5Y7
	bbyny59mZIUsWDkf3Vi1hYFJtKDMd9uzSFg7oO70qmVj7FNJnKejd06Z2IMbtDjbqMuSjKBnzm6
	111W78Wrmxj0OCPLt9p774fD0T6z4Q1MyIClVa+1zRzbClI91BQDVK2bhxH/MnOnAbuHhPA==
X-Received: by 2002:a05:622a:e31a:20b0:54a:a0ae:795b with SMTP id d75a77b69052e-55d76a3601dmr685425461cf.3.1796211559524;
        Wed, 02 Dec 2026 03:39:19 -0800 (PST)
X-Received: by 2002:a05:622a:e31a:20b0:54a:a0ae:795b with SMTP id d75a77b69052e-55d76a3601dmr685424871cf.3.1796211559061;
        Wed, 02 Dec 2026 03:39:19 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1317105466b.37.2026.12.02.03.39.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:39:18 -0800 (PST)
Message-ID: <6af5da6d-28b5-4cfe-af44-85ff1034bb29@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 12:39:14 +0100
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
Subject: Re: [PATCH v3 03/10] clk: qcom: Add a driver for PDM GP_MN fractional
 clock divider
To: Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran
 <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org
References: <20261124-b4-pdm_clk_gp_mnd_v2-v3-0-98db26a87500@oss.qualcomm.com>
 <20261124-b4-pdm_clk_gp_mnd_v2-v3-3-98db26a87500@oss.qualcomm.com>
 <6we47fk45276tlk6xnfbwytrnhxbfs6jld7ywtkcqa5yoqcpn4@g4ixfloipunm>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <6we47fk45276tlk6xnfbwytrnhxbfs6jld7ywtkcqa5yoqcpn4@g4ixfloipunm>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NiBTYWx0ZWRfX0ToULF7Ob6xu
 tgTMxUSjsUuLag+Ef9NmxkRW9q8dzS3pQFk9KpljZ4oHm6rl/Gcs/d4elv1Pa+4uRD2aMMOfy5P
 oW6vPFULXDU38TBRkOyZkXcSpENvXHn8ij4g/u0VmQFqSXvia2+OUPkoebC50bK6WjSVeDf1gEo
 C7of2Gpqjk7/xGEkxThLXQLQ5Y+yjacJASSCMAS2CfCxQoKNXwojxRkelDBUhZ9RuHI1dWxBk9M
 W9K1BhSuK4uMFW+rNZ4DlM4Ojr+2NrzRGJx51oVlnRqXhRA0p5NLOmCDPa0J4Stxc3IaU2OBiH+
 /9RN994U2k2+1zkVb7BIs32hiRNlzhunWwoF/VvhnOdqvl7j1HRTfGLgESxQ/WNVphkuzV+iIBr
 8ap4uU+tyNuR7x8/Ysb9GWCr7V4vFEF3cbIGDJzIdhGW4v0pmxnGZ4AQvru/a+j5VTVA3T42ZI8
 XZISPri5C9gaJJ9n7HQ==
X-Authority-Analysis: v=2.4 cv=OtXaWC/t c=1 sm=1 tr=0 ts=6b100368 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=DmLa_iL47MCeHTWdcScA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: l_umXEO1bosYStPJa6O-E2Xcm1HsQ3b9
X-Proofpoint-ORIG-GUID: l_umXEO1bosYStPJa6O-E2Xcm1HsQ3b9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NiBTYWx0ZWRfX9laiX6DrqXwm
 lES9ue6xEMkF/YwHsBg0G+JETsRqZc35Et8saJDKXT7Vgqe0Y7oeQ7ZfzE/4E+7UPfX13kiG51r
 bFE2P2yh9y3NCpsujfBkTwOpQWfzRQQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020046

On 11/24/26 6:54 AM, Abel Vesa wrote:
> On 26-11-24 01:21:34, Taniya Das wrote:
>> The PDM (Pulse Density Modulation) hardware block on Qualcomm SoCs
>> contains a GP_MN clock divider that produces a fractional output
>> frequency from a fixed input clock (typically TCXO4):

[...]

>> +	/* Set default rate if not already configured */
>> +	if (!clk_get_rate(clk)) {
>> +		ret = clk_set_rate(clk, 19200000);
>> +		if (ret)
>> +			dev_warn(dev, "failed to set default pdm clock rate\n");
>> +	}
> 
> Why are we setting the parent clock rate from here ?
> 
> And then we just don't do anything with it.
> 
> I think this bypasses CCF clock tree and that's not good.

Right, isn't this just CLK_SET_RATE_PARENT?

Konrad
